# Tidy diversity metrics (veganrs)

Pipe-friendly wrapper around
[`diversity`](https://paulesantos.github.io/veganrs/reference/diversity.md)
returning a `tibble` with columns `site`, `index`, and `value`.

## Usage

``` r
vrs_diversity(.data, index = "shannon", ...)
```

## Arguments

- .data:

  Community matrix or data frame (sites x species).

- index:

  Diversity index (`"shannon"`, `"simpson"`, `"invsimpson"`).

- ...:

  Additional arguments passed to
  [`diversity`](https://paulesantos.github.io/veganrs/reference/diversity.md).

## Value

A `tibble` with columns `site`, `index`, and `value`.

## Examples

``` r
data(dune)
dune |> vrs_diversity(index = "shannon")
#> # A tibble: 20 × 3
#>    site  index   value
#>    <chr> <chr>   <dbl>
#>  1 1     shannon  1.44
#>  2 2     shannon  2.25
#>  3 3     shannon  2.19
#>  4 4     shannon  2.43
#>  5 5     shannon  2.54
#>  6 6     shannon  2.35
#>  7 7     shannon  2.47
#>  8 8     shannon  2.43
#>  9 9     shannon  2.49
#> 10 10    shannon  2.40
#> 11 11    shannon  2.11
#> 12 12    shannon  2.11
#> 13 13    shannon  2.10
#> 14 14    shannon  1.86
#> 15 15    shannon  1.98
#> 16 16    shannon  1.96
#> 17 17    shannon  1.88
#> 18 18    shannon  2.08
#> 19 19    shannon  2.13
#> 20 20    shannon  2.05
```
