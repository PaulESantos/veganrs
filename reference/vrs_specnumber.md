# Tidy species richness (veganrs)

Pipe-friendly wrapper around
[`specnumber`](https://paulesantos.github.io/veganrs/reference/diversity.md)
returning a `tibble` with columns `site` and `richness`.

## Usage

``` r
vrs_specnumber(.data, ...)
```

## Arguments

- .data:

  Community matrix or data frame (sites x species).

- ...:

  Additional arguments passed to
  [`specnumber`](https://paulesantos.github.io/veganrs/reference/diversity.md).

## Value

A `tibble` with columns `site` (character) and `richness` (integer).

## Examples

``` r
data(dune)
dune |> vrs_specnumber()
#> # A tibble: 20 × 2
#>    site  richness
#>    <chr>    <int>
#>  1 1            5
#>  2 2           10
#>  3 3           10
#>  4 4           13
#>  5 5           14
#>  6 6           11
#>  7 7           13
#>  8 8           12
#>  9 9           13
#> 10 10          12
#> 11 11           9
#> 12 12           9
#> 13 13          10
#> 14 14           7
#> 15 15           8
#> 16 16           8
#> 17 17           7
#> 18 18           9
#> 19 19           9
#> 20 20           8
```
