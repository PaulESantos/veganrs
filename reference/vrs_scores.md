# Tidy ordination scores (veganrs)

Extracts ordination scores via
[`scores`](https://paulesantos.github.io/veganrs/reference/scores.md)
into a tidy `tibble` with columns `label`, `display`, and axis columns.

## Usage

``` r
vrs_scores(x, display = "sites", choices = 1:2, ...)
```

## Arguments

- x:

  An ordination object supported by
  [`scores`](https://paulesantos.github.io/veganrs/reference/scores.md).

- display:

  One or more score sets (e.g. `"sites"`, `"species"`).

- choices:

  Integer vector of ordination axes to extract.

- ...:

  Additional arguments passed to
  [`scores`](https://paulesantos.github.io/veganrs/reference/scores.md).

## Value

A `tibble` containing `label`, `display`, and one numeric column per
extracted axis.

## Examples

``` r
data(dune, dune.env)
mod <- vrs_rda(dune ~ Management, data = dune.env)
vrs_scores(mod, display = "sites", choices = 1:2) |> head()
#> # A tibble: 6 × 4
#>   label display  RDA1   RDA2
#>   <chr> <chr>   <dbl>  <dbl>
#> 1 1     sites   0.754  0.297
#> 2 2     sites   2.15   1.12 
#> 3 3     sites   2.09  -1.92 
#> 4 4     sites   1.31  -2.12 
#> 5 5     sites   1.31   1.69 
#> 6 6     sites   1.53   2.74 
```
