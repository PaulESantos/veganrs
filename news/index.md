# Changelog

## veganrs 0.1.0

### Major Changes

- **100% Rust native backend**: reimplemented all performance-critical C
  and Fortran kernels from classic `vegan` 2.8-0 (`vegdist`,
  `goffactor`/`wcentre`, `pnpoly`, `data2hill`,
  `stepacross`/`stepabyss`/`dijkstra`/`prim`, `getF`, `nestedness`,
  `decorana`, and `monoMDS`) in a zero-dependency Rust static library
  (`src/rust/vegan_rs`) exposed via a stable C-ABI.
- **Zero-conflict `vrs_*` public API**: all exported functions and
  returned non-base S3 classes use the `vrs_` prefix so `veganrs` can
  coexist cleanly alongside CRAN `vegan` with zero function masking and
  zero S3 method collisions.
- **Tidyverse integration**: added pipe-friendly helpers
  ([`vrs_backend()`](https://paulesantos.github.io/veganrs/reference/vrs_backend.md),
  [`vrs_dist()`](https://paulesantos.github.io/veganrs/reference/vrs_dist.md),
  [`vrs_tidy_dist()`](https://paulesantos.github.io/veganrs/reference/vrs_tidy_dist.md),
  [`vrs_diversity()`](https://paulesantos.github.io/veganrs/reference/vrs_diversity.md),
  [`vrs_specnumber()`](https://paulesantos.github.io/veganrs/reference/vrs_specnumber.md),
  [`vrs_scores()`](https://paulesantos.github.io/veganrs/reference/vrs_scores.md),
  [`vrs_eigenvals()`](https://paulesantos.github.io/veganrs/reference/vrs_eigenvals.md))
  and
  [`generics::tidy()`](https://generics.r-lib.org/reference/tidy.html),
  [`generics::glance()`](https://generics.r-lib.org/reference/glance.html),
  and
  [`generics::augment()`](https://generics.r-lib.org/reference/augment.html)
  S3 methods on `vrs_*` classes.
- **Documentation & benchmarks**: added HTML vignettes in English
  covering the tidy workflow, advanced ordination/PERMANOVA, and
  reproducible benchmarks against classic `vegan`, plus `pkgdown` site
  configuration.

------------------------------------------------------------------------
