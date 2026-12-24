# Design decisions and implementation

This HTML R Markdown vignette updates the classic *Design decisions and
implementation* document to describe both the inherited design of
**vegan** and the **veganrs** architecture (tidy API + Rust backend).

## 1. Native Backend Architecture (Rust)

`veganrs` replaces all legacy C numerical kernels with a zero-dependency
Rust static library (`src/rust/vegan_rs`), exposed via stable C-ABI
shims so that all R entry points in `src/init.c` remain backward
compatible:

| Module | Original C File | Rust Implementation |
|:---|:---|:---|
| Dissimilarity indices (`vegdist`, `minterms`, `chaoterms`) | `src/vegdist.c` | `src/rust/src/vegdist.rs` |
| Factor goodness-of-fit & weighted centering | `src/goffactor.c` | `src/rust/src/goffactor.rs` |
| Point-in-polygon (`pnpoly`) | `src/pnpoly.c` | `src/rust/src/pnpoly.rs` |
| CEP sparse conversion (`data2hill`) | `src/data2hill.c` | `src/rust/src/data2hill.rs` |
| Graph traversal (`stepacross`, `stepabyss`, Dijkstra, Prim) | `src/stepacross.c` | `src/rust/src/stepacross.rs` |
| Permutation pseudo-F, QR, SVD & eigen | `src/getF.c` | `src/rust/src/get_f.rs` |
| Null models & random rarefaction | `src/nestedness.c` | `src/rust/src/nestedness.rs` |
| Detrended Correspondence Analysis (`decorana`) | `src/decorana.f` | `src/rust/src/decorana.rs` |
| Non-metric / hybrid MDS (`monoMDS`) | `src/monoMDS.f` | `src/rust/src/monomds.rs` |

Zero Fortran source files remain in `src/`.

``` r

vrs_backend()
#> # A tibble: 1 × 4
#>   package version native_backend                   fortran_retained
#>   <chr>   <chr>   <chr>                            <chr>           
#> 1 veganrs 0.1.0   rust (C-ABI staticlib: vegan_rs) none (100% Rust)
```

## 2. Numerical Compatibility & RNG

- `get_f.rs` calls R’s linked BLAS/LAPACK/LINPACK routines directly so
  constrained ordination permutation tests match `vegan` bit-for-bit.
- `nestedness.rs` calls R’s `GetRNGstate()`, `PutRNGstate()`, and
  `R_unif_index()` so [`set.seed()`](https://rdrr.io/r/base/Random.html)
  in R yields identical null-model matrices and rarefactions.
- `stepacross.rs` uses an iterative DFS to avoid stack overflow on large
  connected graphs.

## 3. Parallel Processing and Tidy API

All parallel workers load `veganrs` explicitly
([`library(veganrs)`](https://paulesantos.github.io/veganrs/)), and the
`vrs_*` tidy helpers plus
[`generics::tidy()`](https://generics.r-lib.org/reference/tidy.html),
[`generics::glance()`](https://generics.r-lib.org/reference/glance.html),
and
[`generics::augment()`](https://generics.r-lib.org/reference/augment.html)
methods allow `veganrs` to coexist cleanly alongside classic `vegan`.

``` r

data(dune, dune.env)
mod <- vrs_rda(dune ~ Management, data = dune.env)
glance(mod)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        84.1                29.2                  54.9               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
```

## 4. Vignettes as HTML

Converting all legacy Sweave `.Rnw` vignettes to HTML `.Rmd` removes the
dependency on LaTeX and Ghostscript during `R CMD check --as-cran` and
provides native browser rendering on GitHub Pages via `pkgdown`.
