# Prefixed zero-conflict API wrappers (`vrs_*`)

All classic vegan functions reimplemented with the Rust backend are
exported exclusively with the `vrs_` prefix and return S3 objects tagged
with `vrs_*` classes. This guarantees zero function masking and zero S3
method collisions when vegan and veganrs are loaded in the same R
session.

## Usage

``` r
vrs_anova(object, ...)
```

## Arguments

- object:

  A `vrs_cca` or `vrs_rda` object returned by `vrs_cca()` or
  `vrs_rda()`.

- ...:

  Arguments forwarded to the corresponding internal veganrs
  implementation (see the classic documentation pages in this manual for
  each function's exact parameters and options).

## Details

Each `vrs_<fn>()` wrapper forwards its call to the internal `<fn>()`
function and tags returned S3 objects with `vrs_*`. Standard generics
([`print()`](https://rdrr.io/r/base/print.html),
[`plot()`](https://rdrr.io/r/graphics/plot.default.html),
[`summary()`](https://rdrr.io/r/base/summary.html),
[`anova()`](https://rdrr.io/r/stats/anova.html),
[`predict()`](https://rdrr.io/r/stats/predict.html),
[`residuals()`](https://rdrr.io/r/stats/residuals.html),
[`tidy()`](https://generics.r-lib.org/reference/tidy.html),
[`glance()`](https://generics.r-lib.org/reference/glance.html),
[`augment()`](https://generics.r-lib.org/reference/augment.html), etc.)
dispatch cleanly to methods registered on `vrs_*` classes.

## Value

The same return value as the corresponding internal veganrs function,
with any non-base S3 class prefixed with `vrs_`.

## See also

[`vrs_backend`](https://paulesantos.github.io/veganrs/reference/vrs_backend.md),
[`vrs_dist`](https://paulesantos.github.io/veganrs/reference/vrs_dist.md),
[`vrs_diversity`](https://paulesantos.github.io/veganrs/reference/vrs_diversity.md),
[`vrs_specnumber`](https://paulesantos.github.io/veganrs/reference/vrs_specnumber.md),
[`vrs_scores`](https://paulesantos.github.io/veganrs/reference/vrs_scores.md),
[`vrs_eigenvals`](https://paulesantos.github.io/veganrs/reference/vrs_eigenvals.md)
