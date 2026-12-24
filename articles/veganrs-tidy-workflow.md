# Tidy Workflow with veganrs

## Introduction

**`veganrs`** modernizes the classic `vegan` package around two pillars:

1.  **Tidyverse design principles**: data-first arguments compatible
    with the native pipe `|>`, predictable `tibble` outputs with
    `snake_case` columns, and standard `generics` S3 methods
    ([`tidy()`](https://generics.r-lib.org/reference/tidy.html),
    [`glance()`](https://generics.r-lib.org/reference/glance.html), and
    [`augment()`](https://generics.r-lib.org/reference/augment.html)).
2.  **Rust-accelerated native backend**: performance-critical numerical
    kernels (`vegdist`, `goffactor`/`wcentre`, `pnpoly`, `data2hill`,
    `stepacross`/`stepabyss`/`dijkstra`/`prim`, `getF`, `nestedness`,
    `decorana`, and `monoMDS`) compiled as a zero-dependency C-ABI
    static library (`vegan_rs`).

All new helper functions use the **`vrs_`** prefix so `veganrs` can
coexist cleanly alongside CRAN `vegan`.

## 1. Check the Active Backend

``` r

library(veganrs)
#> Loading required package: permute

vrs_backend()
#> # A tibble: 1 × 4
#>   package version native_backend                   fortran_retained
#>   <chr>   <chr>   <chr>                            <chr>           
#> 1 veganrs 0.1.0   rust (C-ABI staticlib: vegan_rs) none (100% Rust)
```

## 2. Diversity and Richness as Tibbles

Using the classic `dune` meadow vegetation dataset:

``` r

data(dune, package = "veganrs")
data(dune.env, package = "veganrs")

shannon <- dune |>
  vrs_diversity(index = "shannon")

simpson <- dune |>
  vrs_diversity(index = "simpson")

richness <- dune |>
  vrs_specnumber()

shannon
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
richness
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

With `dplyr` (optional), combining diversity metrics and environmental
covariates is straightforward:

``` r

library(dplyr)
#> 
#> Attaching package: 'dplyr'
#> The following objects are masked from 'package:stats':
#> 
#>     filter, lag
#> The following objects are masked from 'package:base':
#> 
#>     intersect, setdiff, setequal, union

dune_metrics <- dune.env |>
  tibble::as_tibble() |>
  mutate(
    site = rownames(dune),
    shannon = shannon$value,
    simpson = simpson$value,
    richness = richness$richness
  )

dune_metrics |>
  group_by(Management) |>
  summarise(
    n = n(),
    mean_richness = mean(richness),
    mean_shannon = mean(shannon)
  )
#> # A tibble: 4 × 4
#>   Management     n mean_richness mean_shannon
#>   <fct>      <int>         <dbl>        <dbl>
#> 1 BF             3         10.3          2.25
#> 2 HF             5         12.6          2.46
#> 3 NM             6          8            2.00
#> 4 SF             6          9.17         2.04
```

## 3. Rust-Accelerated Ecological Dissimilarities

[`vrs_dist()`](https://paulesantos.github.io/veganrs/reference/vrs_dist.md)
calls the Rust
[`vegdist()`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
kernel and returns either a classic `dist` object or, with
`as_tibble = TRUE`, a long-format tibble ready for downstream analysis
or plotting:

``` r

# Classic dist object (Rust-accelerated)
d_bray <- dune |>
  vrs_dist(method = "bray")

# Long tidy tibble (item1, item2, distance)
d_tbl <- dune |>
  vrs_dist(method = "bray", as_tibble = TRUE)

head(d_tbl)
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

You can also convert any existing `dist` object:

``` r

d_bray |>
  vrs_tidy_dist(diag = FALSE, upper = FALSE) |>
  head()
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

## 4. Ordination with `tidy()`, `glance()`, and `augment()`

``` r

ord_rda <- vrs_rda(dune ~ Management + Moisture, data = dune.env)

# Model-level summary (1 row)
glance(ord_rda)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        84.1                46.4                  37.7               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>

# Eigenvalues and proportion of variance explained
vrs_eigenvals(ord_rda)
#> # A tibble: 19 × 4
#>    axis  eigenvalue proportion cumulative
#>    <chr>      <dbl>      <dbl>      <dbl>
#>  1 RDA1      21.6      0.257        0.257
#>  2 RDA2      14.1      0.167        0.424
#>  3 RDA3       4.12     0.0490       0.473
#>  4 RDA4       3.16     0.0376       0.511
#>  5 RDA5       2.37     0.0282       0.539
#>  6 RDA6       1.11     0.0132       0.552
#>  7 PC1        8.24     0.0980       0.650
#>  8 PC2        7.14     0.0849       0.735
#>  9 PC3        5.35     0.0637       0.798
#> 10 PC4        4.41     0.0524       0.851
#> 11 PC5        3.14     0.0374       0.888
#> 12 PC6        2.77     0.0329       0.921
#> 13 PC7        1.88     0.0223       0.943
#> 14 PC8        1.74     0.0207       0.964
#> 15 PC9        0.952    0.0113       0.975
#> 16 PC10       0.909    0.0108       0.986
#> 17 PC11       0.627    0.00745      0.994
#> 18 PC12       0.311    0.00369      0.997
#> 19 PC13       0.227    0.00270      1

# Site scores as a tibble
tidy(ord_rda, display = "sites", choices = 1:2) |>
  head()
#> # A tibble: 6 × 4
#>   label display     RDA1   RDA2
#>   <chr> <chr>      <dbl>  <dbl>
#> 1 1     sites    1.02     0.103
#> 2 2     sites    1.68     0.935
#> 3 3     sites    0.491    2.61 
#> 4 4     sites   -0.00604  2.22 
#> 5 5     sites    1.72    -0.203
#> 6 6     sites    2.20    -0.747

# Species scores
vrs_scores(ord_rda, display = "species", choices = 1:2) |>
  head()
#> # A tibble: 6 × 4
#>   label    display   RDA1    RDA2
#>   <chr>    <chr>    <dbl>   <dbl>
#> 1 Achimill species  0.581 -0.0867
#> 2 Agrostol species -1.20   0.879 
#> 3 Airaprae species -0.119 -0.198 
#> 4 Alopgeni species -0.568  1.38  
#> 5 Anthodor species  0.411 -0.301 
#> 6 Bellpere species  0.354  0.0106

# Augment original metadata with ordination coordinates
augment(ord_rda, data = dune.env, choices = 1:2) |>
  head()
#> # A tibble: 6 × 8
#>      A1 Moisture Management Use      Manure .label     RDA1   RDA2
#>   <dbl> <ord>    <fct>      <ord>    <ord>  <chr>     <dbl>  <dbl>
#> 1   2.8 1        SF         Haypastu 4      1       1.02     0.103
#> 2   3.5 1        BF         Haypastu 2      2       1.68     0.935
#> 3   4.3 2        SF         Haypastu 4      3       0.491    2.61 
#> 4   4.2 2        SF         Haypastu 4      4      -0.00604  2.22 
#> 5   6.3 1        HF         Hayfield 2      5       1.72    -0.203
#> 6   4.3 1        HF         Haypastu 2      6       2.20    -0.747
```

### Environmental Fitting (`envfit`) and Non-metric MDS (`metaMDS`)

``` r

set.seed(42)
nmds <- vrs_metaMDS(dune, k = 2, trace = 0)
glance(nmds)
#> # A tibble: 1 × 5
#>   stress  ndim converged distance n_sites
#>    <dbl> <int> <lgl>     <chr>      <int>
#> 1  0.118     2 FALSE     bray          20

ef <- vrs_envfit(nmds ~ A1 + Moisture + Management, data = dune.env, permutations = 199)
tidy(ef)
#> # A tibble: 3 × 4
#>   term       type      r2 p.value
#>   <chr>      <chr>  <dbl>   <dbl>
#> 1 A1         vector 0.365   0.015
#> 2 Moisture   factor 0.501   0.005
#> 3 Management factor 0.413   0.01
```

## 5. Visualization with `ggplot2` (Optional)

``` r

library(ggplot2)

augment(ord_rda, data = dune.env, choices = 1:2) |>
  ggplot(aes(x = RDA1, y = RDA2, colour = Management)) +
  geom_point(size = 3) +
  theme_minimal() +
  theme(
    plot.title.position = "plot",
    plot.margin = margin(10, 16, 10, 10)
  ) +
  labs(
    title = "Vegetation RDA (dune)",
    subtitle = "Tidy workflow with veganrs"
  )
```

![](veganrs-tidy-workflow_files/figure-html/ggplot-1.png)
