# Tidy eigenvalues table (veganrs)

Summarizes eigenvalues, proportion of variance explained, and cumulative
proportion into a `tibble`.

## Usage

``` r
vrs_eigenvals(x, ...)
```

## Arguments

- x:

  An ordination object or `eigenvals` vector.

- ...:

  Additional arguments passed to
  [`eigenvals`](https://paulesantos.github.io/veganrs/reference/eigenvals.md).

## Value

A `tibble` with columns `axis`, `eigenvalue`, `proportion`, and
`cumulative`.

## Examples

``` r
data(dune, dune.env)
mod <- vrs_rda(dune ~ Management, data = dune.env)
vrs_eigenvals(mod)
#> # A tibble: 19 × 4
#>    axis  eigenvalue proportion cumulative
#>    <chr>      <dbl>      <dbl>      <dbl>
#>  1 RDA1      14.9      0.177        0.177
#>  2 RDA2      10.7      0.127        0.304
#>  3 RDA3       3.67     0.0437       0.347
#>  4 PC1       15.3      0.182        0.529
#>  5 PC2        8.43     0.100        0.629
#>  6 PC3        6.90     0.0820       0.711
#>  7 PC4        5.67     0.0675       0.779
#>  8 PC5        3.99     0.0474       0.826
#>  9 PC6        3.12     0.0371       0.863
#> 10 PC7        2.59     0.0308       0.894
#> 11 PC8        2.38     0.0283       0.922
#> 12 PC9        1.82     0.0216       0.944
#> 13 PC10       1.38     0.0164       0.960
#> 14 PC11       0.995    0.0118       0.972
#> 15 PC12       0.785    0.00933      0.981
#> 16 PC13       0.661    0.00786      0.989
#> 17 PC14       0.467    0.00555      0.995
#> 18 PC15       0.283    0.00336      0.998
#> 19 PC16       0.159    0.00189      1    
```
