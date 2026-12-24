# Advanced Ordination, PERMANOVA, and Restricted Permutations with veganrs

## Introduction

This vignette adapts core topics from Gavin Simpson’s advanced community
ecology workshop
([`gavinsimpson/esa-advanced-vegan`](https://github.com/gavinsimpson/esa-advanced-vegan))
to the modern **`veganrs`** workflow:

1.  **Constrained ordination**: RDA, CCA, and dbRDA
    ([`capscale()`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
    /
    [`dbrda()`](https://paulesantos.github.io/veganrs/reference/dbrda.md)).
2.  **Restricted permutations**: block, plot/strata, and time-series
    designs with
    [`permute::how()`](https://gavinsimpson.github.io/permute/reference/how.html).
3.  **Multivariate group tests**: PERMANOVA
    ([`adonis2()`](https://paulesantos.github.io/veganrs/reference/adonis.md)),
    homogeneity of dispersion
    ([`betadisper()`](https://paulesantos.github.io/veganrs/reference/betadisper.md)),
    [`anosim()`](https://paulesantos.github.io/veganrs/reference/anosim.md),
    and
    [`mantel()`](https://paulesantos.github.io/veganrs/reference/mantel.md).
4.  **Diagnostics, environmental fitting, and variance partitioning**
    ([`envfit()`](https://paulesantos.github.io/veganrs/reference/envfit.md),
    [`varpart()`](https://paulesantos.github.io/veganrs/reference/varpart.md)).

``` r

library(veganrs)
#> Loading required package: permute
library(permute)

data(dune, package = "veganrs")
data(dune.env, package = "veganrs")
data(varespec, package = "veganrs")
data(varechem, package = "veganrs")
```

## 1. Constrained Ordination: RDA, CCA, and dbRDA

### Redundancy Analysis (RDA) with Hellinger Transformation

For community datasets with many zeros, applying a Hellinger
transformation prior to RDA avoids the horseshoe effect and makes
Euclidean distance ecologically interpretable:

``` r

dune_hel <- vrs_decostand(dune, method = "hellinger")

mod_rda <- vrs_rda(dune_hel ~ A1 + Moisture + Management, data = dune.env)

glance(mod_rda)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1       0.556               0.323                 0.233               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
vrs_eigenvals(mod_rda)
#> # A tibble: 19 × 4
#>    axis  eigenvalue proportion cumulative
#>    <chr>      <dbl>      <dbl>      <dbl>
#>  1 RDA1    0.150       0.269        0.269
#>  2 RDA2    0.0894      0.161        0.430
#>  3 RDA3    0.0279      0.0503       0.480
#>  4 RDA4    0.0220      0.0397       0.520
#>  5 RDA5    0.0138      0.0248       0.545
#>  6 RDA6    0.0113      0.0203       0.565
#>  7 RDA7    0.00912     0.0164       0.581
#>  8 PC1     0.0611      0.110        0.691
#>  9 PC2     0.0416      0.0749       0.766
#> 10 PC3     0.0368      0.0661       0.832
#> 11 PC4     0.0253      0.0456       0.878
#> 12 PC5     0.0189      0.0340       0.912
#> 13 PC6     0.0152      0.0273       0.939
#> 14 PC7     0.0113      0.0204       0.960
#> 15 PC8     0.00951     0.0171       0.977
#> 16 PC9     0.00566     0.0102       0.987
#> 17 PC10    0.00438     0.00787      0.995
#> 18 PC11    0.00214     0.00384      0.999
#> 19 PC12    0.000800    0.00144      1
```

### Canonical Correspondence Analysis (CCA)

``` r

mod_cca <- vrs_cca(dune ~ A1 + Moisture + Management, data = dune.env)

glance(mod_cca)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        2.12                1.14                 0.976               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
tidy(mod_cca, display = "sites", choices = 1:2) |>
  head()
#> # A tibble: 6 × 4
#>   label display  CCA1   CCA2
#>   <chr> <chr>   <dbl>  <dbl>
#> 1 1     sites   1.25   0.402
#> 2 2     sites   0.862  0.164
#> 3 3     sites   0.316  0.979
#> 4 4     sites   0.241  0.870
#> 5 5     sites   1.14  -0.262
#> 6 6     sites   1.06  -0.404
```

### Distance-based RDA (dbRDA / `capscale`)

When a non-Euclidean ecological dissimilarity (such as Bray-Curtis,
computed by the Rust backend of `veganrs`) is preferred:

``` r

mod_dbrda <- vrs_capscale(
  dune ~ A1 + Moisture + Management,
  data = dune.env,
  distance = "bray"
)

glance(mod_dbrda)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        4.30                2.87                  1.72               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
```

## 2. Restricted Permutations with `permute::how()`

Ecological datasets commonly exhibit spatial, temporal, or hierarchical
dependence (plots, blocks, repeated measures). Free permutations on
non-independent observations inflate the Type I error rate.

### Blocks (e.g., Management Regime)

Restrict exchangeability **within** each level of `Management`:

``` r

ctrl_blocks <- how(
  blocks = dune.env$Management,
  nperm = 499
)

set.seed(123)
anova(mod_rda, permutations = ctrl_blocks, by = "term")
#> Permutation test for rda under reduced model
#> Terms added sequentially (first to last)
#> Blocks:  dune.env$Management 
#> Permutation: free
#> Number of permutations: 499
#> 
#> Model: rda(formula = dune_hel ~ A1 + Moisture + Management, data = dune.env)
#>            Df Variance      F Pr(>F)  
#> A1          1 0.072151 3.7215  0.014 *
#> Moisture    3 0.142117 2.4434  0.012 *
#> Management  3 0.108979 1.8737  0.650  
#> Residual   12 0.232654                
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

### Plot / Strata Design (`Plots`)

For split-plot or repeated-measures designs, `permute` requires
**balanced** strata when permuting whole plots (`type = "free"`):

``` r

# Balanced example: 5 plots with 4 subplots each (20 sites)
plot_id <- gl(5, 4)

ctrl_plots <- how(
  within = Within(type = "free"),
  plots = Plots(strata = plot_id, type = "free"),
  nperm = 499
)

set.seed(123)
anova(mod_rda, permutations = ctrl_plots)
#> Permutation test for rda under reduced model
#> Plots: plot_id, plot permutation: free
#> Permutation: free
#> Number of permutations: 499
#> 
#> Model: rda(formula = dune_hel ~ A1 + Moisture + Management, data = dune.env)
#>          Df Variance      F Pr(>F)   
#> Model     7  0.32325 2.3818  0.004 **
#> Residual 12  0.23265                 
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

> **Note**: If groups are unbalanced (such as `dune.env$Use`), use
> `Plots(strata = dune.env$Use, type = "none")` to permute strictly
> **within** each stratum (or `blocks = dune.env$Use`).

### Time Series or Ordered Gradients

For time series or equally spaced transects, cyclic shifts
(`type = "series"`) preserve autocorrelation:

``` r

ctrl_series <- how(
  within = Within(type = "series", mirror = FALSE),
  nperm = 199
)

ctrl_series
#> 
#> Permutation Design:
#> 
#> Blocks:
#>   Defined by: none
#> 
#> Plots:
#>   Defined by: none
#> 
#> Within Plots:
#>   Permutation type: series
#>   Mirrored?: No
#>   Different permutation within each Plot?: Yes
#> 
#> Permutation details:
#>   Number of permutations: 199
#>   Max. number of permutations allowed: 9999
#>   Evaluate all permutations?: No.  Activation limit: 5040
```

## 3. Group Tests: PERMANOVA, `betadisper`, ANOSIM, and Mantel

### PERMANOVA (`adonis2`)

``` r

set.seed(42)
perm_res <- vrs_adonis2(
  dune ~ Management + Moisture,
  data = dune.env,
  method = "bray",
  permutations = 499,
  by = "terms"
)
#> Warning in att$heading[2] <- deparse(match.call(), width.cutoff = 500L): number
#> of items to replace is not a multiple of replacement length

perm_res
#> Permutation test for adonis under reduced model
#> Terms added sequentially (first to last)
#> Permutation: free
#> Number of permutations: 499
#> 
#> (function (formula, data, permutations = 999, method = "bray", sqrt.dist = FALSE, add = FALSE, by = NULL, parallel = getOption("mc.cores"), na.action = na.fail, strata = NULL, ..., permustat = c("pseudo-F", "modified-F"), groups = NULL) 
#>            Df SumOfSqs      R2      F Pr(>F)   
#> Management  3   1.4686 0.34161 3.7907  0.006 **
#> Moisture    3   1.1516 0.26788 2.9726  0.002 **
#> Residual   13   1.6788 0.39051                 
#> Total      19   4.2990 1.00000                 
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

### Multivariate Dispersion Check (`betadisper`)

A significant PERMANOVA result can reflect differences in location
(centroids), dispersion (within-group variance), or both.
[`betadisper()`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
checks this assumption:

``` r

d_bray <- dune |>
  vrs_dist(method = "bray")

bd <- vrs_betadisper(d_bray, group = dune.env$Management)
anova(bd)
#> Analysis of Variance Table
#> 
#> Response: Distances
#>           Df  Sum Sq  Mean Sq F value Pr(>F)
#> Groups     3 0.13831 0.046104  1.9506 0.1622
#> Residuals 16 0.37816 0.023635
```

### ANOSIM and Mantel with `tidy()` Summaries

``` r

set.seed(42)
an <- vrs_anosim(d_bray, grouping = dune.env$Management, permutations = 499)
tidy(an)
#> # A tibble: 1 × 4
#>   statistic p.value permutations method
#>       <dbl>   <dbl>        <int> <chr> 
#> 1     0.258   0.006          499 ANOSIM

d_chem <- varespec |>
  vrs_dist(method = "bray")
d_env <- dist(scale(varechem[, c("N", "P", "K", "pH")]))

set.seed(42)
mn <- vrs_mantel(d_chem, d_env, method = "pearson", permutations = 499)
tidy(mn)
#> # A tibble: 1 × 4
#>   statistic p.value permutations method                              
#>       <dbl>   <dbl>        <int> <chr>                               
#> 1     0.177   0.034          499 Pearson's product-moment correlation
```

## 4. Diagnostics with `envfit()` and Variance Partitioning (`varpart`)

``` r

set.seed(42)
ef <- vrs_envfit(mod_rda ~ A1 + Moisture + Manure, data = dune.env, permutations = 499)
tidy(ef)
#> # A tibble: 3 × 4
#>   term     type      r2 p.value
#>   <chr>    <chr>  <dbl>   <dbl>
#> 1 A1       vector 0.361   0.012
#> 2 Moisture factor 0.511   0.002
#> 3 Manure   factor 0.512   0.004

# Partition variance between soil (A1, Moisture) and management (Management, Use)
vp <- vrs_varpart(
  dune_hel,
  ~ A1 + Moisture,
  ~ Management + Use,
  data = dune.env
)
vp$part$indfract
#>                 Df R.squared Adj.R.squared Testable
#> [a] = X1|X2      4        NA     0.1141156     TRUE
#> [b] = X2|X1      5        NA     0.0646433     TRUE
#> [c]              0        NA     0.1074461    FALSE
#> [d] = Residuals NA        NA     0.7137950    FALSE
```

## References

- Simpson, G. L. *Advanced Community Data Analysis Using Vegan* (ESA
  Workshop): <https://github.com/gavinsimpson/esa-advanced-vegan>
- Simpson, G. L. *permute: Functions for Generating Restricted
  Permutations of Data*.
- Oksanen, J. et al. *vegan: Community Ecology Package*.
