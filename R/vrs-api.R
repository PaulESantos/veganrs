### Auto-generated zero-conflict public API wrappers (Option C).
### All exported functions use the `vrs_` prefix and wrap returned
### veganrs S3 objects in `vrs_*` classes so `vegan` and `veganrs`
### can be attached simultaneously with zero masking and zero S3 collisions.

.vrs_base_classes <- c(
    "list", "matrix", "array", "data.frame", "tbl_df", "tbl",
    "numeric", "integer", "double", "character", "logical", "factor",
    "dist", "anova", "htest", "formula", "function", "call", "names",
    "NULL", "mcmc", "ts", "hclust", "dendrogram", "glm", "lm",
    "prcomp", "princomp", "lda", "table", "summary.lm", "summary.glm",
    "TukeyHSD", "multicomp", "environment", "name", "symbol",
    "expression", "pairlist", "raw", "complex", "Date", "POSIXct", "POSIXt"
)

.vrs_wrap <- function(x) {
    if (is.null(x) || !is.object(x)) {
        return(x)
    }
    cls <- class(x)
    is_base <- cls %in% .vrs_base_classes
    already <- startsWith(cls, "vrs_")
    to_tag <- !is_base & !already
    if (any(to_tag)) {
        cls[to_tag] <- paste0("vrs_", cls[to_tag])
        class(x) <- cls
    }
    x
}

.vrs_unwrap <- function(x) {
    if (is.null(x) || !is.object(x)) {
        return(x)
    }
    cls <- class(x)
    tagged <- startsWith(cls, "vrs_")
    if (any(tagged)) {
        cls[tagged] <- substring(cls[tagged], 5L)
        class(x) <- cls
    }
    x
}

# Unwrap a vrs_* object referenced inside a formula LHS (e.g. vrs_envfit(ord ~ A1))
.vrs_unwrap_formula_lhs <- function(f, env) {
    if (inherits(f, "formula") && length(f) == 3L && is.name(f[[2L]])) {
        nm <- as.character(f[[2L]])
        if (exists(nm, envir = env)) {
            val <- get(nm, envir = env)
            if (is.object(val) && any(startsWith(class(val), "vrs_"))) {
                tmp_env <- new.env(parent = env)
                assign(nm, .vrs_unwrap(val), envir = tmp_env)
                environment(f) <- tmp_env
            }
        }
    }
    f
}

# ---- vrs_* public wrappers for classic vegan functions ----

`vrs_adipart` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `adipart`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_adonis` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `adonis`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_adonis2` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `adonis2`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_anosim` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `anosim`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_as.fisher` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `as.fisher`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_as.mcmc.oecosimu` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `as.mcmc.oecosimu`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_as.mcmc.permat` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `as.mcmc.permat`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_as.mlm` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `as.mlm`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_as.preston` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `as.preston`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_as.rad` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `as.rad`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_avgdist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `avgdist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_beals` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `beals`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_betadisper` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `betadisper`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_betadistances` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `betadistances`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_betadiver` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `betadiver`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_bgdispersal` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `bgdispersal`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_bioenv` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `bioenv`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_bioenvdist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `bioenvdist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_bstick` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `bstick`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ca` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ca`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_calibrate` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `calibrate`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_capscale` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `capscale`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_cascadeKM` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `cascadeKM`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_cca` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `cca`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_CCorA` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `CCorA`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_chaodist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `chaodist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_cIndexKM` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `cIndexKM`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_clamtest` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `clamtest`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_commsim` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `commsim`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_commsimulator` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `commsimulator`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_contribdiv` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `contribdiv`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_coverscale` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `coverscale`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_cutreeord` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `cutreeord`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_dbrda` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `dbrda`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_decobackstand` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `decobackstand`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_decorana` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `decorana`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_decostand` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `decostand`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_designdist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `designdist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_designdist2` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `designdist2`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_dispindmorisita` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `dispindmorisita`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_dispweight` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `dispweight`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_dist2xy` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `dist2xy`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_distconnected` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `distconnected`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_downweight` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `downweight`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_drarefy` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `drarefy`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_eigengrad` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `eigengrad`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_envfit` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `envfit`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_estaccumR` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `estaccumR`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_estimateR` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `estimateR`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_eventstar` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `eventstar`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_factorfit` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `factorfit`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_fieller.MOStest` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `fieller.MOStest`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_fisher.alpha` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `fisher.alpha`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_fisherfit` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `fisherfit`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_fitspecaccum` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `fitspecaccum`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_gdispweight` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `gdispweight`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_goodness` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `goodness`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_hiersimu` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `hiersimu`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_indpower` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `indpower`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_inertcomp` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `inertcomp`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_initMDS` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `initMDS`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_intersetcor` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `intersetcor`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_isomap` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `isomap`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_isomapdist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `isomapdist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_kendall.global` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `kendall.global`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_kendall.post` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `kendall.post`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_linestack` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `linestack`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_make.cepnames` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `make.cepnames`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_make.commsim` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `make.commsim`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_mantel` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `mantel`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_mantel.correlog` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `mantel.correlog`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_mantel.partial` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `mantel.partial`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_MDSaddpoints` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `MDSaddpoints`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_MDSrotate` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `MDSrotate`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_meandist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `meandist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_metaMDS` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `metaMDS`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_metaMDSdist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `metaMDSdist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_metaMDSiter` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `metaMDSiter`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_metaMDSredist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `metaMDSredist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_monoMDS` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `monoMDS`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_MOStest` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `MOStest`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_mrpp` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `mrpp`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_mso` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `mso`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_msoplot` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `msoplot`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_multipart` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `multipart`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nestedbetajac` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nestedbetajac`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nestedbetasor` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nestedbetasor`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nestedchecker` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nestedchecker`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nesteddisc` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nesteddisc`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nestedn0` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nestedn0`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nestednodf` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nestednodf`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nestedtemp` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nestedtemp`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_no.shared` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `no.shared`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_nullmodel` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `nullmodel`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_oecosimu` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `oecosimu`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_optspace` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `optspace`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordConstrained` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordConstrained`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiareatest` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiareatest`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiArrowMul` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiArrowMul`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiarrows` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiarrows`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiArrowTextXY` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiArrowTextXY`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordibar` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordibar`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordicloud` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordicloud`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordicluster` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordicluster`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiellipse` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiellipse`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordigrid` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordigrid`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordihull` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordihull`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordilabel` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordilabel`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiplot` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiplot`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordipointlabel` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordipointlabel`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiR2step` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiR2step`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiresids` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiresids`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordisegments` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordisegments`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordispider` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordispider`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordisplom` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordisplom`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordistep` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordistep`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordisurf` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordisurf`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_orditorp` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `orditorp`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordixyplot` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordixyplot`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_ordiYbar` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `ordiYbar`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_pasteCall` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `pasteCall`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_pca` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `pca`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_pcnm` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `pcnm`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_pco` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `pco`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_permatfull` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `permatfull`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_permatswap` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `permatswap`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_permulattice` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `permulattice`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_permustats` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `permustats`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_permutest` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `permutest`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_poolaccum` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `poolaccum`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_postMDS` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `postMDS`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_prc` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `prc`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_prestondistr` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `prestondistr`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_prestonfit` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `prestonfit`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_procrustes` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `procrustes`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_protest` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `protest`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rad.lognormal` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rad.lognormal`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rad.null` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rad.null`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rad.preempt` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rad.preempt`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rad.zipf` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rad.zipf`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rad.zipfbrot` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rad.zipfbrot`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_radfit` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `radfit`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_radlattice` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `radlattice`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rankindex` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rankindex`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rarecurve` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rarecurve`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rarefy` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rarefy`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rareslope` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rareslope`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_raupcrick` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `raupcrick`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rda` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rda`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_read.cep` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `read.cep`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_renyi` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `renyi`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_renyiaccum` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `renyiaccum`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_rrarefy` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `rrarefy`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_RsquareAdj` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `RsquareAdj`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_showvarparts` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `showvarparts`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_simper` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `simper`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_simpson.unb` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `simpson.unb`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_smbind` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `smbind`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_spandepth` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `spandepth`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_spantree` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `spantree`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_specaccum` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `specaccum`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_specpool` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `specpool`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_specpool2vect` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `specpool2vect`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_specslope` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `specslope`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_spenvcor` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `spenvcor`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_sppscores` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `sppscores`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_sppscores<-` <- function(object, value) {
    res <- `sppscores<-`(.vrs_unwrap(object), value)
    .vrs_wrap(res)
}

`vrs_SSarrhenius` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `SSarrhenius`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_SSgitay` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `SSgitay`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_SSgleason` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `SSgleason`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_SSlomolino` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `SSlomolino`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_stepacross` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `stepacross`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_stressplot` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `stressplot`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_swan` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `swan`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_tabasco` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `tabasco`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_taxa2dist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `taxa2dist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_taxondive` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `taxondive`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_toCoda` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `toCoda`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_tolerance` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `tolerance`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_treedist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `treedist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_treedive` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `treedive`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_treeheight` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `treeheight`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_tsallis` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `tsallis`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_tsallisaccum` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `tsallisaccum`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_varpart` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `varpart`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_vectorfit` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `vectorfit`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_vegandocs` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `vegandocs`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_vegdist` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `vegdist`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_vegemite` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `vegemite`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_veiledspec` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `veiledspec`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_vif.cca` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `vif.cca`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_wascores` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `wascores`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_wcmdscale` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `wcmdscale`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

`vrs_wisconsin` <- function(...) {
    cl <- match.call()
    pf <- parent.frame()
    if (length(cl) >= 2L) {
        arg1 <- cl[[2L]]
        if (is.name(arg1) && exists(as.character(arg1), envir = pf)) {
            v <- get(as.character(arg1), envir = pf)
            if (is.object(v) && any(startsWith(class(v), "vrs_"))) {
                cl[[2L]] <- .vrs_unwrap(v)
            }
        } else if (is.call(arg1) && identical(arg1[[1L]], as.name("~")) && length(arg1) == 3L && is.name(arg1[[2L]])) {
            f_eval <- eval(arg1, envir = pf)
            cl[[2L]] <- .vrs_unwrap_formula_lhs(f_eval, pf)
        }
    }
    cl[[1L]] <- `wisconsin`
    res <- eval(cl, envir = pf)
    .vrs_wrap(res)
}

# Convenience wrapper for permutation ANOVA on vrs_cca / vrs_rda objects
`vrs_anova` <- function(object, ...) {
    anova.cca(.vrs_unwrap(object), ...)
}

