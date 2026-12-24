# Tidy community dissimilarity table (veganrs)

Computes pairwise dissimilarities with
[`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
(accelerated by the Rust backend) and returns either a classic `dist`
object or a long-format `tibble`.

## Usage

``` r
vrs_dist(.data, method = "bray", as_tibble = FALSE, ...)
```

## Arguments

- .data:

  Community matrix or data frame (sites x species).

- method:

  Dissimilarity index passed to
  [`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md).

- as_tibble:

  Logical; if `TRUE`, return a long tibble with columns `item1`,
  `item2`, and `distance`.

- ...:

  Additional arguments passed to
  [`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md).

## Value

A `dist` object when `as_tibble = FALSE`, or a `tibble` with columns
`item1`, `item2`, and `distance` when `as_tibble = TRUE`.

## Examples

``` r
data(dune)
dune |> vrs_dist(method = "bray", as_tibble = TRUE) |> head()
#> # A tibble: 6 × 3
#>   item1 item2 distance
#>   <chr> <chr>    <dbl>
#> 1 1     2        0.467
#> 2 1     3        0.448
#> 3 1     4        0.524
#> 4 1     5        0.639
#> 5 1     6        0.636
#> 6 1     7        0.552
```
