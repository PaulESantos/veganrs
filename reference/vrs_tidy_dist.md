# Convert a dist object into a long tibble (veganrs)

Reshapes a `dist` object (such as the output of
[`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
or
[`vrs_dist`](https://paulesantos.github.io/veganrs/reference/vrs_dist.md))
into a tidy three-column `tibble`.

## Usage

``` r
vrs_tidy_dist(x, diag = FALSE, upper = FALSE)
```

## Arguments

- x:

  A `dist` object.

- diag:

  Logical; include diagonal entries?

- upper:

  Logical; include upper-triangle entries?

## Value

A `tibble` with columns `item1`, `item2`, and `distance`.

## Examples

``` r
data(dune)
dune |> vrs_dist(method = "bray") |> vrs_tidy_dist() |> head()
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
