### Backward-compatible tidyverse layer for veganrs
###
### Adopts tidyverse design principles:
###   - Data-first arguments suitable for `|>` and `%>%` pipelines
###   - Predictable, type-stable `tibble` outputs with `snake_case` columns
###   - Standard `generics::tidy()`, `generics::glance()`, and
###     `generics::augment()` S3 methods for core ordination & test objects
###   - Prefixed with `vrs_*` to coexist cleanly with classic `vegan`

# Internal helper: convert matrix with optional rownames to a tibble with
# an explicit character identifier column.
.matrix_to_tibble <- function(x, id_col = "label", prefix = NULL) {
    mat <- as.matrix(x)
    if (!is.null(prefix) && is.null(colnames(mat))) {
        colnames(mat) <- paste0(prefix, seq_len(ncol(mat)))
    }
    rn <- rownames(mat)
    if (is.null(rn)) {
        rn <- as.character(seq_len(nrow(mat)))
    }
    df <- as.data.frame(mat, stringsAsFactors = FALSE, check.names = FALSE)
    out <- tibble::as_tibble(df)
    id_df <- tibble::tibble(rn)
    names(id_df) <- id_col
    tibble::as_tibble(c(id_df, out))
}

# ---- Runtime backend info ----

#' Report veganrs backend and version information
#'
#' Returns a single-row \code{tibble} identifying the package name, version,
#' active Rust acceleration backend, and retained Fortran routines.
#'
#' @return A single-row \code{tibble} with columns \code{package},
#'   \code{version}, \code{native_backend}, and \code{fortran_retained}.
#' @examples
#' vrs_backend()
#' @export
vrs_backend <- function() {
    tibble::tibble(
        package = "veganrs",
        version = as.character(utils::packageVersion("veganrs")),
        native_backend = "rust (C-ABI staticlib: vegan_rs)",
        fortran_retained = "none (100% Rust)"
    )
}

# ---- Pipe-friendly tidy wrappers (vrs_* prefix avoids conflicts with vegan) ----

#' Tidy community dissimilarity table (veganrs)
#'
#' Computes pairwise dissimilarities with \code{\link{vegdist}} (accelerated by
#' the Rust backend) and returns either a classic \code{dist} object or a
#' long-format \code{tibble}.
#'
#' @param .data Community matrix or data frame (sites x species).
#' @param method Dissimilarity index passed to \code{\link{vegdist}}.
#' @param as_tibble Logical; if \code{TRUE}, return a long tibble with columns
#'   \code{item1}, \code{item2}, and \code{distance}.
#' @param ... Additional arguments passed to \code{\link{vegdist}}.
#' @return A \code{dist} object when \code{as_tibble = FALSE}, or a
#'   \code{tibble} with columns \code{item1}, \code{item2}, and
#'   \code{distance} when \code{as_tibble = TRUE}.
#' @examples
#' data(dune)
#' dune |> vrs_dist(method = "bray", as_tibble = TRUE) |> head()
#' @export
vrs_dist <- function(.data, method = "bray", as_tibble = FALSE, ...) {
    d <- vegdist(.data, method = method, ...)
    if (isTRUE(as_tibble)) {
        return(vrs_tidy_dist(d))
    }
    d
}

#' Convert a dist object into a long tibble (veganrs)
#'
#' Reshapes a \code{dist} object (such as the output of \code{\link{vegdist}}
#' or \code{\link{vrs_dist}}) into a tidy three-column \code{tibble}.
#'
#' @param x A \code{dist} object.
#' @param diag Logical; include diagonal entries?
#' @param upper Logical; include upper-triangle entries?
#' @return A \code{tibble} with columns \code{item1}, \code{item2}, and
#'   \code{distance}.
#' @examples
#' data(dune)
#' dune |> vrs_dist(method = "bray") |> vrs_tidy_dist() |> head()
#' @export
vrs_tidy_dist <- function(x, diag = FALSE, upper = FALSE) {
    if (!inherits(x, "dist")) {
        stop("'x' must inherit from class 'dist'.", call. = FALSE)
    }
    n <- attr(x, "Size")
    labs <- attr(x, "Labels")
    if (is.null(labs)) {
        labs <- as.character(seq_len(n))
    }
    idx <- which(
        lower.tri(matrix(FALSE, n, n), diag = diag) |
            (upper & upper.tri(matrix(FALSE, n, n), diag = FALSE)),
        arr.ind = TRUE
    )
    mat <- as.matrix(x)
    tibble::tibble(
        item1 = labs[idx[, 2L]],
        item2 = labs[idx[, 1L]],
        distance = as.numeric(mat[idx])
    )
}

#' Tidy diversity metrics (veganrs)
#'
#' Pipe-friendly wrapper around \code{\link{diversity}} returning a
#' \code{tibble} with columns \code{site}, \code{index}, and \code{value}.
#'
#' @param .data Community matrix or data frame (sites x species).
#' @param index Diversity index (\code{"shannon"}, \code{"simpson"},
#'   \code{"invsimpson"}).
#' @param ... Additional arguments passed to \code{\link{diversity}}.
#' @return A \code{tibble} with columns \code{site}, \code{index}, and
#'   \code{value}.
#' @examples
#' data(dune)
#' dune |> vrs_diversity(index = "shannon")
#' @export
vrs_diversity <- function(.data, index = "shannon", ...) {
    vals <- diversity(.data, index = index, ...)
    sites <- names(vals)
    if (is.null(sites)) {
        sites <- as.character(seq_along(vals))
    }
    tibble::tibble(
        site = sites,
        index = rep_len(as.character(index), length(vals)),
        value = as.numeric(vals)
    )
}

#' Tidy species richness (veganrs)
#'
#' Pipe-friendly wrapper around \code{\link{specnumber}} returning a
#' \code{tibble} with columns \code{site} and \code{richness}.
#'
#' @param .data Community matrix or data frame (sites x species).
#' @param ... Additional arguments passed to \code{\link{specnumber}}.
#' @return A \code{tibble} with columns \code{site} (character) and
#'   \code{richness} (integer).
#' @examples
#' data(dune)
#' dune |> vrs_specnumber()
#' @export
vrs_specnumber <- function(.data, ...) {
    vals <- specnumber(.data, ...)
    sites <- names(vals)
    if (is.null(sites)) {
        sites <- as.character(seq_along(vals))
    }
    tibble::tibble(
        site = sites,
        richness = as.integer(vals)
    )
}

#' Tidy ordination scores (veganrs)
#'
#' Extracts ordination scores via \code{\link{scores}} into a tidy
#' \code{tibble} with columns \code{label}, \code{display}, and axis columns.
#'
#' @param x An ordination object supported by \code{\link{scores}}.
#' @param display One or more score sets (e.g. \code{"sites"},
#'   \code{"species"}).
#' @param choices Integer vector of ordination axes to extract.
#' @param ... Additional arguments passed to \code{\link{scores}}.
#' @return A \code{tibble} containing \code{label}, \code{display}, and one
#'   numeric column per extracted axis.
#' @examples
#' data(dune, dune.env)
#' mod <- vrs_rda(dune ~ Management, data = dune.env)
#' vrs_scores(mod, display = "sites", choices = 1:2) |> head()
#' @export
vrs_scores <- function(x, display = "sites", choices = 1:2, ...) {
    res <- scores(.vrs_unwrap(x), display = display, choices = choices, ...)
    if (is.list(res) && !is.data.frame(res)) {
        parts <- lapply(names(res), function(nm) {
            tbl <- .matrix_to_tibble(res[[nm]], id_col = "label", prefix = "axis")
            tibble::tibble(
                label = tbl$label,
                display = rep_len(nm, nrow(tbl)),
                tbl[, -1L, drop = FALSE]
            )
        })
        return(tibble::as_tibble(do.call(rbind, parts)))
    }
    tbl <- .matrix_to_tibble(res, id_col = "label", prefix = "axis")
    disp_label <- if (length(display) == 1L) as.character(display) else "scores"
    tibble::tibble(
        label = tbl$label,
        display = rep_len(disp_label, nrow(tbl)),
        tbl[, -1L, drop = FALSE]
    )
}

#' Tidy eigenvalues table (veganrs)
#'
#' Summarizes eigenvalues, proportion of variance explained, and cumulative
#' proportion into a \code{tibble}.
#'
#' @param x An ordination object or \code{eigenvals} vector.
#' @param ... Additional arguments passed to \code{\link{eigenvals}}.
#' @return A \code{tibble} with columns \code{axis}, \code{eigenvalue},
#'   \code{proportion}, and \code{cumulative}.
#' @examples
#' data(dune, dune.env)
#' mod <- vrs_rda(dune ~ Management, data = dune.env)
#' vrs_eigenvals(mod)
#' @export
vrs_eigenvals <- function(x, ...) {
    x_raw <- .vrs_unwrap(x)
    ev <- if (inherits(x_raw, "eigenvals")) x_raw else eigenvals(x_raw, ...)
    vals <- as.numeric(ev)
    nms <- names(ev)
    if (is.null(nms)) {
        nms <- paste0("axis", seq_along(vals))
    }
    tot <- sum(vals, na.rm = TRUE)
    prop <- if (is.finite(tot) && tot != 0) vals / tot else rep(NA_real_, length(vals))
    cum <- cumsum(ifelse(is.na(prop), 0, prop))
    tibble::tibble(
        axis = nms,
        eigenvalue = vals,
        proportion = prop,
        cumulative = cum
    )
}

# ---- generics::tidy() S3 methods (registered on vrs_* classes) ----

#' @exportS3Method generics::tidy
tidy.vrs_cca <- function(x, display = "sites", choices = 1:2, ...) {
    vrs_scores(x, display = display, choices = choices, ...)
}

#' @exportS3Method generics::tidy
tidy.vrs_metaMDS <- function(x, display = "sites", choices = 1:2, ...) {
    vrs_scores(x, display = display, choices = choices, ...)
}

#' @exportS3Method generics::tidy
tidy.vrs_monoMDS <- function(x, display = "sites", choices = 1:2, ...) {
    vrs_scores(x, display = display, choices = choices, ...)
}

#' @exportS3Method generics::tidy
tidy.vrs_decorana <- function(x, display = "sites", choices = 1:4, ...) {
    vrs_scores(x, display = display, choices = choices, ...)
}

#' @exportS3Method generics::tidy
tidy.vrs_anosim <- function(x, ...) {
    x <- .vrs_unwrap(x)
    tibble::tibble(
        statistic = as.numeric(x$statistic),
        p.value = as.numeric(x$signif),
        permutations = as.integer(x$permutations),
        method = "ANOSIM"
    )
}

#' @exportS3Method generics::tidy
tidy.vrs_mantel <- function(x, ...) {
    x <- .vrs_unwrap(x)
    tibble::tibble(
        statistic = as.numeric(x$statistic),
        p.value = as.numeric(x$signif),
        permutations = as.integer(x$permutations),
        method = as.character(x$method)
    )
}

#' @exportS3Method generics::tidy
tidy.vrs_envfit <- function(x, ...) {
    x <- .vrs_unwrap(x)
    rows <- list()
    if (!is.null(x$vectors) && !is.null(x$vectors$arrows)) {
        vec_tbl <- .matrix_to_tibble(x$vectors$arrows, id_col = "term", prefix = "axis")
        rows[["vectors"]] <- tibble::tibble(
            term = vec_tbl$term,
            type = "vector",
            r2 = as.numeric(x$vectors$r),
            p.value = as.numeric(x$vectors$pvals)
        )
    }
    if (!is.null(x$factors) && !is.null(x$factors$r)) {
        fac_names <- names(x$factors$r)
        rows[["factors"]] <- tibble::tibble(
            term = fac_names,
            type = "factor",
            r2 = as.numeric(x$factors$r),
            p.value = as.numeric(x$factors$pvals)
        )
    }
    if (length(rows) == 0L) {
        return(tibble::tibble(
            term = character(),
            type = character(),
            r2 = numeric(),
            p.value = numeric()
        ))
    }
    tibble::as_tibble(do.call(rbind, rows))
}

#' @exportS3Method generics::tidy
tidy.vrs_specpool <- function(x, ...) {
    .matrix_to_tibble(.vrs_unwrap(x), id_col = "pool")
}

# ---- generics::glance() S3 methods (registered on vrs_* classes) ----

#' @exportS3Method generics::glance
glance.vrs_cca <- function(x, ...) {
    x_raw <- .vrs_unwrap(x)
    tot <- x_raw$tot.chi
    constrained <- if (!is.null(x_raw$CCA)) x_raw$CCA$tot.chi else 0
    unconstrained <- if (!is.null(x_raw$CA)) x_raw$CA$tot.chi else 0
    partial <- if (!is.null(x_raw$pCCA)) x_raw$pCCA$tot.chi else 0
    tibble::tibble(
        tot_inertia = as.numeric(tot),
        constrained_inertia = as.numeric(constrained),
        unconstrained_inertia = as.numeric(unconstrained),
        partial_inertia = as.numeric(partial),
        r_squared = if (isTRUE(tot > 0)) as.numeric(constrained / tot) else 0,
        method = paste(class(x_raw)[1L])
    )
}

#' @exportS3Method generics::glance
glance.vrs_metaMDS <- function(x, ...) {
    x <- .vrs_unwrap(x)
    tibble::tibble(
        stress = as.numeric(x$stress),
        ndim = as.integer(x$ndim),
        converged = isTRUE(x$converged),
        distance = as.character(x$distance),
        n_sites = as.integer(nrow(x$points))
    )
}

#' @exportS3Method generics::glance
glance.vrs_monoMDS <- function(x, ...) {
    x <- .vrs_unwrap(x)
    tibble::tibble(
        stress = as.numeric(x$stress),
        ndim = as.integer(x$ndim),
        converged = isTRUE(x$converged),
        n_sites = as.integer(nrow(x$points))
    )
}

#' @exportS3Method generics::glance
glance.vrs_decorana <- function(x, ...) {
    x <- .vrs_unwrap(x)
    ev <- as.numeric(x$evals)
    tibble::tibble(
        n_sites = as.integer(nrow(x$rproj)),
        n_species = as.integer(nrow(x$cproj)),
        eig1 = ev[1L],
        eig2 = ev[2L],
        eig3 = ev[3L],
        eig4 = ev[4L]
    )
}

#' @exportS3Method generics::glance
glance.vrs_anosim <- function(x, ...) {
    tidy.vrs_anosim(x, ...)
}

#' @exportS3Method generics::glance
glance.vrs_mantel <- function(x, ...) {
    tidy.vrs_mantel(x, ...)
}

# ---- generics::augment() S3 methods (registered on vrs_* classes) ----

#' @exportS3Method generics::augment
augment.vrs_cca <- function(x, data = NULL, display = "sites", choices = 1:2, ...) {
    sc <- .matrix_to_tibble(
        scores(.vrs_unwrap(x), display = display, choices = choices, ...),
        id_col = ".label", prefix = ".axis"
    )
    if (is.null(data)) {
        return(sc)
    }
    data_tbl <- tibble::as_tibble(data)
    if (nrow(data_tbl) != nrow(sc)) {
        stop("'data' must have the same number of rows as extracted scores.",
             call. = FALSE)
    }
    tibble::as_tibble(c(data_tbl, sc))
}

#' @exportS3Method generics::augment
augment.vrs_metaMDS <- function(x, data = NULL, display = "sites", choices = 1:2, ...) {
    augment.vrs_cca(x, data = data, display = display, choices = choices, ...)
}
