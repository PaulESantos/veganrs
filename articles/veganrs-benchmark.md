# Benchmark: Classic vegan (C/Fortran) vs veganrs (Rust)

## Objective

This vignette provides a reproducible comparison between **classic
`vegan`** (C/Fortran native backend) and **`veganrs`** (100% **Rust**
backend exposed through the static C-ABI library `vegan_rs`) across two
dimensions:

1.  **Numerical equivalence**
    ([`all.equal()`](https://rdrr.io/r/base/all.equal.html) within
    floating-point tolerance).
2.  **Execution speed** across multiple matrix scales, dissimilarity
    indices, graph algorithms, diversity/rarefaction routines,
    permutation tests, and ordination kernels.

``` r

if (requireNamespace("veganrs", quietly = TRUE)) {
  print(veganrs::vrs_backend())
}
#> # A tibble: 1 × 4
#>   package version native_backend                   fortran_retained
#>   <chr>   <chr>   <chr>                            <chr>           
#> 1 veganrs 0.1.0   rust (C-ABI staticlib: vegan_rs) none (100% Rust)
if (requireNamespace("vegan", quietly = TRUE)) {
  cat("vegan version:", as.character(utils::packageVersion("vegan")), "\n")
}
#> vegan version: 2.7.8
```

## Measurement Helper

If the `bench` package is installed, timings use
[`bench::mark()`](https://bench.r-lib.org/reference/mark.html)
(reporting medians in milliseconds); otherwise, a base R fallback using
[`system.time()`](https://rdrr.io/r/base/system.time.html) is applied.

``` r

measure_pair <- function(expr_vegan, expr_veganrs, label,
                         category = "other", reps = 10L,
                         extract = as.numeric, tol = 1e-12,
                         check_eq = TRUE) {
  ev_v <- substitute(expr_vegan)
  ev_r <- substitute(expr_veganrs)
  pf <- parent.frame()

  eq <- NA
  if (isTRUE(check_eq)) {
    res_v <- eval(ev_v, envir = pf)
    res_r <- eval(ev_r, envir = pf)
    eq <- isTRUE(all.equal(extract(res_v), extract(res_r), tolerance = tol))
  }

  if (requireNamespace("bench", quietly = TRUE)) {
    bm <- bench::mark(
      vegan_classic = eval(ev_v, envir = pf),
      veganrs_rust = eval(ev_r, envir = pf),
      iterations = reps,
      check = FALSE
    )
    t_v <- as.numeric(bm$median[1L]) * 1000
    t_r <- as.numeric(bm$median[2L]) * 1000
  } else {
    tv <- replicate(reps, system.time(eval(ev_v, envir = pf))[["elapsed"]])
    tr <- replicate(reps, system.time(eval(ev_r, envir = pf))[["elapsed"]])
    t_v <- stats::median(tv) * 1000
    t_r <- stats::median(tr) * 1000
  }

  tibble::tibble(
    category = category,
    benchmark = label,
    vegan_ms = round(t_v, 3),
    veganrs_ms = round(t_r, 3),
    speedup_x = if (t_r > 0) round(t_v / t_r, 2) else NA_real_,
    exact_match = eq
  )
}

make_comm <- function(n_sites, n_species, seed = 101L) {
  set.seed(seed)
  m <- matrix(
    stats::rpois(n_sites * n_species, lambda = 2.5),
    nrow = n_sites,
    ncol = n_species
  )
  # Introduce realistic ecological sparsity (~60% zeros)
  mask <- matrix(stats::runif(n_sites * n_species) < 0.6, nrow = n_sites)
  m[mask] <- 0
  # Guarantee non-empty rows for dissimilarity and ordination indices
  empty_rows <- which(rowSums(m) == 0)
  if (length(empty_rows) > 0L) {
    for (r in empty_rows) {
      m[r, sample.int(n_species, 1L)] <- 2L
    }
  }
  rownames(m) <- paste0("site_", seq_len(n_sites))
  colnames(m) <- paste0("sp_", seq_len(n_species))
  m
}
```

## 1. `vegdist()` Scaling Across Matrix Sizes

We evaluate Bray-Curtis dissimilarity across five increasing matrix
sizes (`50x30` up to `800x200`):

``` r

size_specs <- list(
  list(n = 50L,  p = 30L,  reps = 20L),
  list(n = 150L, p = 75L,  reps = 12L),
  list(n = 300L, p = 120L, reps = 8L),
  list(n = 500L, p = 150L, reps = 5L),
  list(n = 800L, p = 200L, reps = 3L)
)

res_sizes <- do.call(rbind, lapply(size_specs, function(s) {
  mat <- make_comm(s$n, s$p)
  out <- measure_pair(
    vegan::vegdist(mat, method = "bray"),
    veganrs::vrs_dist(mat, method = "bray"),
    label = paste0("bray ", s$n, "x", s$p),
    category = "vegdist size",
    reps = s$reps
  )
  out$n_sites <- s$n
  out$n_pairs <- s$n * (s$n - 1L) / 2
  out
}))

res_sizes[, c("benchmark", "n_pairs", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")]
#> # A tibble: 5 × 6
#>   benchmark    n_pairs vegan_ms veganrs_ms speedup_x exact_match
#>   <chr>          <dbl>    <dbl>      <dbl>     <dbl> <lgl>      
#> 1 bray 50x30      1225    0.092      0.093      1    TRUE       
#> 2 bray 150x75    11175    1.09       1.14       0.96 TRUE       
#> 3 bray 300x120   44850    6.80       3.75       1.81 TRUE       
#> 4 bray 500x150  124750   22.0       12.4        1.78 TRUE       
#> 5 bray 800x200  319600   95.4       48.6        1.96 TRUE
```

## 2. `vegdist()` Across Dissimilarity Indices (`250x120`)

We compare 12 widely used ecological dissimilarity indices implemented
in `src/rust/src/vegdist.rs`:

``` r

m_idx <- make_comm(250L, 120L)
methods <- c(
  "bray", "jaccard", "euclidean", "manhattan",
  "hellinger", "canberra", "gower", "kulczynski",
  "horn", "morisita", "raup", "binomial"
)

res_methods <- do.call(rbind, lapply(methods, function(mtd) {
  measure_pair(
    suppressWarnings(vegan::vegdist(m_idx, method = mtd)),
    suppressWarnings(veganrs::vrs_dist(m_idx, method = mtd)),
    label = paste0("250x120 ", mtd),
    category = "vegdist index",
    reps = 8L
  )
}))

res_methods[, c("benchmark", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")]
#> # A tibble: 12 × 5
#>    benchmark          vegan_ms veganrs_ms speedup_x exact_match
#>    <chr>                 <dbl>      <dbl>     <dbl> <lgl>      
#>  1 250x120 bray           4.66       2.63      1.77 TRUE       
#>  2 250x120 jaccard        4.92       2.79      1.76 TRUE       
#>  3 250x120 euclidean      4.15       2.97      1.4  TRUE       
#>  4 250x120 manhattan      3.97       2.13      1.86 TRUE       
#>  5 250x120 hellinger     12.2        6.53      1.87 TRUE       
#>  6 250x120 canberra      40.7        9.80      4.15 TRUE       
#>  7 250x120 gower          6.16       4.48      1.38 TRUE       
#>  8 250x120 kulczynski     4.61       2.49      1.85 TRUE       
#>  9 250x120 horn           5.74       2.86      2    TRUE       
#> 10 250x120 morisita       9.14       5.39      1.69 TRUE       
#> 11 250x120 raup          52.3       19.6       2.67 TRUE       
#> 12 250x120 binomial      66.2       22.4       2.95 TRUE
```

## 3. Graph Traversal: `stepacross()` and `spantree()`

These routines are backed by `src/rust/src/stepacross.rs` (Dijkstra
shortest paths, extended dissimilarities, and Prim’s minimum spanning
tree):

``` r

m_gr <- make_comm(120L, 60L)
d_gr <- veganrs::vrs_dist(m_gr, method = "bray")

res_graphs <- do.call(rbind, list(
  measure_pair(
    suppressWarnings(vegan::stepacross(d_gr, path = "shortest", toolong = 0.85, trace = FALSE)),
    suppressWarnings(veganrs::vrs_stepacross(d_gr, path = "shortest", toolong = 0.85, trace = FALSE)),
    label = "stepacross shortest (120)",
    category = "graph",
    reps = 5L
  ),
  measure_pair(
    suppressWarnings(vegan::stepacross(d_gr, path = "extended", toolong = 0.85, trace = FALSE)),
    suppressWarnings(veganrs::vrs_stepacross(d_gr, path = "extended", toolong = 0.85, trace = FALSE)),
    label = "stepacross extended (120)",
    category = "graph",
    reps = 5L
  ),
  measure_pair(
    vegan::spantree(d_gr),
    veganrs::vrs_spantree(d_gr),
    label = "spantree Prim (120)",
    category = "graph",
    reps = 10L,
    extract = function(x) as.numeric(x$dist)
  )
))

res_graphs[, c("benchmark", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")]
#> # A tibble: 3 × 5
#>   benchmark                 vegan_ms veganrs_ms speedup_x exact_match
#>   <chr>                        <dbl>      <dbl>     <dbl> <lgl>      
#> 1 stepacross shortest (120)   10.1        8.29       1.21 TRUE       
#> 2 stepacross extended (120)    0.881      0.722      1.22 TRUE       
#> 3 spantree Prim (120)          0.067      0.078      0.86 TRUE
```

## 4. Diversity & Rarefaction (`rarefy()` and `diversity()`)

[`rarefy()`](https://paulesantos.github.io/veganrs/reference/rarefy.md)
exercises the hypergeometric kernel ported to
`src/rust/src/nestedness.rs`:

``` r

m_div <- make_comm(200L, 100L, seed = 202L)
min_n <- max(2L, min(rowSums(m_div)))

res_div <- do.call(rbind, list(
  measure_pair(
    suppressWarnings(vegan::rarefy(m_div, sample = min_n)),
    suppressWarnings(veganrs::vrs_rarefy(m_div, sample = min_n)),
    label = "rarefy (200x100)",
    category = "diversity",
    reps = 10L
  ),
  measure_pair(
    vegan::diversity(m_div, index = "shannon"),
    veganrs::vrs_diversity(m_div, index = "shannon"),
    label = "diversity shannon (200x100)",
    category = "diversity",
    reps = 15L,
    extract = function(x) if (is.data.frame(x)) as.numeric(x$value) else as.numeric(x)
  )
))

res_div[, c("benchmark", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")]
#> # A tibble: 2 × 5
#>   benchmark                   vegan_ms veganrs_ms speedup_x exact_match
#>   <chr>                          <dbl>      <dbl>     <dbl> <lgl>      
#> 1 rarefy (200x100)                5.32       5.32      1    TRUE       
#> 2 diversity shannon (200x100)     1.99       2.74      0.73 TRUE
```

## 5. Constrained Ordination & Permutation Tests (`get_f.rs`)

Permutation ANOVA
([`anova.cca()`](https://paulesantos.github.io/veganrs/reference/anova.cca.md))
and PERMANOVA
([`adonis2()`](https://paulesantos.github.io/veganrs/reference/adonis.md))
rely on the Rust linear algebra and permutation kernel in
`src/rust/src/get_f.rs`:

``` r

m_ord <- make_comm(100L, 60L, seed = 303L)
env_ord <- data.frame(
  x1 = stats::rnorm(100L),
  x2 = stats::rnorm(100L),
  grp = factor(rep(LETTERS[1:4], each = 25L))
)
rda_v <- vegan::rda(m_ord ~ x1 + x2 + grp, data = env_ord)
rda_r <- veganrs::vrs_rda(m_ord ~ x1 + x2 + grp, data = env_ord)

res_perm <- do.call(rbind, list(
  measure_pair(
    vegan::rda(m_ord ~ x1 + x2 + grp, data = env_ord),
    veganrs::vrs_rda(m_ord ~ x1 + x2 + grp, data = env_ord),
    label = "rda (100x60)",
    category = "ordination & perm",
    reps = 5L,
    extract = function(x) as.numeric(x$CCA$eig)
  ),
  measure_pair(
    { set.seed(42); vegan::anova.cca(rda_v, permutations = 199L) },
    { set.seed(42); stats::anova(rda_r, permutations = 199L) },
    label = "anova.cca (199 perms)",
    category = "ordination & perm",
    reps = 5L,
    extract = function(x) as.numeric(x$F[1L]),
    tol = 1e-8
  ),
  measure_pair(
    { set.seed(42); vegan::adonis2(m_ord ~ x1 + grp, data = env_ord, permutations = 199L) },
    { set.seed(42); veganrs::vrs_adonis2(m_ord ~ x1 + grp, data = env_ord, permutations = 199L) },
    label = "adonis2 (199 perms)",
    category = "ordination & perm",
    reps = 3L,
    extract = function(x) as.numeric(x$F[1L]),
    tol = 1e-8
  )
))
#> Warning in att$heading[2] <- deparse(match.call(), width.cutoff = 500L): number
#> of items to replace is not a multiple of replacement length
#> Warning in att$heading[2] <- deparse(match.call(), width.cutoff = 500L): number
#> of items to replace is not a multiple of replacement length
#> Warning in att$heading[2] <- deparse(match.call(), width.cutoff = 500L): number
#> of items to replace is not a multiple of replacement length
#> Warning in att$heading[2] <- deparse(match.call(), width.cutoff = 500L): number
#> of items to replace is not a multiple of replacement length
#> Warning in att$heading[2] <- deparse(match.call(), width.cutoff = 500L): number
#> of items to replace is not a multiple of replacement length

res_perm[, c("benchmark", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")]
#> # A tibble: 3 × 5
#>   benchmark             vegan_ms veganrs_ms speedup_x exact_match
#>   <chr>                    <dbl>      <dbl>     <dbl> <lgl>      
#> 1 rda (100x60)              4.08       4.14      0.98 TRUE       
#> 2 anova.cca (199 perms)    22.4       12.3       1.82 TRUE       
#> 3 adonis2 (199 perms)      22.2       19.6       1.13 TRUE
```

## 6. Unconstrained Ordination (`decorana.rs` & `monomds.rs`)

Both
[`decorana()`](https://paulesantos.github.io/veganrs/reference/decorana.md)
(formerly Fortran `decorana.f`) and
[`monoMDS()`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
(formerly Fortran `monoMDS.f`) run directly in Rust:

``` r

m_dca <- make_comm(80L, 40L, seed = 404L)
d_mds <- veganrs::vrs_dist(m_dca, method = "bray")
set.seed(7)
init_pts <- matrix(stats::rnorm(nrow(m_dca) * 2L), ncol = 2L)

res_ord <- do.call(rbind, list(
  measure_pair(
    vegan::decorana(m_dca),
    veganrs::vrs_decorana(m_dca),
    label = "decorana (80x40)",
    category = "unconstrained ord",
    reps = 5L,
    extract = function(x) as.numeric(x$evals),
    tol = 1e-6
  ),
  measure_pair(
    vegan::monoMDS(d_mds, y = init_pts, k = 2L, trace = 0L),
    veganrs::vrs_monoMDS(d_mds, y = init_pts, k = 2L, trace = 0L),
    label = "monoMDS (80 sites)",
    category = "unconstrained ord",
    reps = 5L,
    extract = function(x) as.numeric(x$stress),
    tol = 1e-5
  )
))

res_ord[, c("benchmark", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")]
#> # A tibble: 2 × 5
#>   benchmark          vegan_ms veganrs_ms speedup_x exact_match
#>   <chr>                 <dbl>      <dbl>     <dbl> <lgl>      
#> 1 decorana (80x40)       1.36       1.75      0.78 TRUE       
#> 2 monoMDS (80 sites)    21.5       41.5       0.52 FALSE
```

## 7. Visualization of Results

``` r

library(ggplot2)

res_methods |>
  ggplot(aes(x = stats::reorder(benchmark, speedup_x), y = speedup_x, fill = speedup_x >= 1)) +
  geom_col(show.legend = FALSE) +
  geom_hline(yintercept = 1, linetype = "dashed", colour = "grey30") +
  geom_text(
    aes(label = sprintf("%.2fx", speedup_x)),
    hjust = -0.15,
    size = 3.2
  ) +
  scale_fill_manual(values = c("TRUE" = "#2C6E49", "FALSE" = "#B7410E")) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.18))) +
  coord_flip() +
  theme_minimal(base_size = 11) +
  theme(
    plot.title.position = "plot",
    plot.margin = margin(10, 18, 10, 10)
  ) +
  labs(
    title = "veganrs (Rust) Speedup vs Classic vegan (C) by Index",
    subtitle = "250 x 120 sparse community matrix | Values > 1x indicate faster execution in veganrs",
    x = NULL,
    y = "Speedup (median vegan / median veganrs)"
  )
```

![](veganrs-benchmark_files/figure-html/plot-methods-1.png)

``` r

size_long <- data.frame(
  n_sites = rep(res_sizes$n_sites, 2L),
  backend = rep(c("vegan (C)", "veganrs (Rust)"), each = nrow(res_sizes)),
  median_ms = c(res_sizes$vegan_ms, res_sizes$veganrs_ms)
)

size_long |>
  ggplot(aes(x = n_sites, y = median_ms, colour = backend)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2.5) +
  scale_colour_manual(values = c("vegan (C)" = "#B7410E", "veganrs (Rust)" = "#2C6E49")) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title.position = "plot",
    legend.position = "top",
    plot.margin = margin(10, 18, 10, 10)
  ) +
  labs(
    title = "Bray-Curtis Runtime Scaling with Matrix Size",
    subtitle = "Median elapsed time across increasing site counts",
    x = "Number of sites (rows)",
    y = "Median runtime (ms)",
    colour = "Backend"
  )
```

![](veganrs-benchmark_files/figure-html/plot-sizes-1.png)

``` r

all_kernels <- do.call(rbind, list(
  res_sizes[res_sizes$n_sites %in% c(150L, 500L), c("category", "benchmark", "vegan_ms", "veganrs_ms", "speedup_x", "exact_match")],
  res_graphs,
  res_div,
  res_perm,
  res_ord
))

all_kernels |>
  ggplot(aes(x = stats::reorder(benchmark, speedup_x), y = speedup_x, fill = category)) +
  geom_col() +
  geom_hline(yintercept = 1, linetype = "dashed", colour = "grey30") +
  geom_text(
    aes(label = sprintf("%.2fx", speedup_x)),
    hjust = -0.15,
    size = 3.1
  ) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.18))) +
  coord_flip() +
  theme_minimal(base_size = 11) +
  theme(
    plot.title.position = "plot",
    legend.position = "bottom",
    plot.margin = margin(10, 18, 10, 10)
  ) +
  labs(
    title = "Overview: veganrs (Rust) Speedup Across Kernel Families",
    subtitle = "Values > 1x indicate faster execution in veganrs",
    x = NULL,
    y = "Speedup (median vegan / median veganrs)",
    fill = "Kernel family"
  )
```

![](veganrs-benchmark_files/figure-html/plot-overview-1.png)

## Methodological Notes

- Exact timings depend on CPU architecture, the C/Fortran compiler
  optimization level used when installing `vegan` (`gcc`/`clang`), and
  the Rust release profile (`opt-level = 3`, `lto = "thin"`).
- All core numerical kernels in `veganrs` are now implemented in Rust
  with zero external crate dependencies: `vegdist`,
  `goffactor`/`wcentre`, `pnpoly`, `data2hill`,
  `stepacross`/`stepabyss`/`dykstrapath`/`primtree`, `getF`,
  `nestedness`, `decorana`, and `monoMDS`.
- Future performance work may evaluate optional multi-threading
  (e.g. `rayon`) for very large dissimilarity and permutation matrices.
