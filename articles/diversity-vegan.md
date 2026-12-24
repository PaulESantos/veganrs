# Diversity analysis in vegan

This document is an HTML R Markdown adaptation of *Vegan: ecological
diversity*, updated for **`veganrs`** (tidy `vrs_*` helpers and
Rust-accelerated kernels).

## 1. Diversity Indices

[`diversity()`](https://paulesantos.github.io/veganrs/reference/diversity.md)
computes Shannon, Simpson, and inverse Simpson indices, while
[`vrs_diversity()`](https://paulesantos.github.io/veganrs/reference/vrs_diversity.md)
returns the same results as a tidy `tibble`:

``` r

data(BCI)
data(dune)
data(dune.env)

H <- vrs_diversity(BCI)$value
simp <- vrs_diversity(BCI, "simpson")$value
inv <- vrs_diversity(BCI, "invsimpson")$value

dune |>
  vrs_diversity(index = "shannon") |>
  head()
#> # A tibble: 6 × 3
#>   site  index   value
#>   <chr> <chr>   <dbl>
#> 1 1     shannon  1.44
#> 2 2     shannon  2.25
#> 3 3     shannon  2.19
#> 4 4     shannon  2.43
#> 5 5     shannon  2.54
#> 6 6     shannon  2.35
```

## 2. Species Richness and Rarefaction

``` r

S <- vrs_specnumber(BCI)$richness
raremax <- min(rowSums(BCI))
Srare <- vrs_rarefy(BCI, raremax)
head(data.frame(richness = S, rarefied = Srare))
#>   richness rarefied
#> 1       93 84.33992
#> 2       84 76.53165
#> 3       90 79.11504
#> 4       94 82.46571
#> 5      101 86.90901
#> 6       85 78.50953

# Random rarefaction (Rust backend: rs_do_rrarefy)
set.seed(42)
rr <- vrs_rrarefy(BCI[1:5, ], sample = raremax)
rowSums(rr)
#>   1   2   3   4   5 
#> 340 340 340 340 340
```

Tidy richness summary:

``` r

dune |>
  vrs_specnumber() |>
  head()
#> # A tibble: 6 × 2
#>   site  richness
#>   <chr>    <int>
#> 1 1            5
#> 2 2           10
#> 3 3           10
#> 4 4           13
#> 5 5           14
#> 6 6           11
```

## 3. Rényi and Tsallis Diversity Profiles

``` r

k <- sample(nrow(BCI), 6)
R <- vrs_renyi(BCI[k, ])
plot(R)
```

![](diversity-vegan_files/figure-html/renyi-1.png)

## 4. Beta Diversity

Using the Rust-accelerated
[`vegdist()`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
/
[`vrs_dist()`](https://paulesantos.github.io/veganrs/reference/vrs_dist.md)
backend and
[`betadisper()`](https://paulesantos.github.io/veganrs/reference/betadisper.md):

``` r

d_bray <- dune |>
  vrs_dist(method = "bray")

bd <- vrs_betadisper(d_bray, dune.env$Management)
anova(bd)
#> Analysis of Variance Table
#> 
#> Response: Distances
#>           Df  Sum Sq  Mean Sq F value Pr(>F)
#> Groups     3 0.13831 0.046104  1.9506 0.1622
#> Residuals 16 0.37816 0.023635
```

## 5. Species Accumulation and Pool Estimators

``` r

sac <- vrs_specaccum(BCI, method = "random", permutations = 50)
plot(sac, ci.type = "poly", lwd = 2, ci.lty = 0, ci.col = "lightblue")
```

![](diversity-vegan_files/figure-html/specaccum-1.png)

``` r


sp <- vrs_specpool(dune, dune.env$Management)
tibble::as_tibble(sp, rownames = "pool")
#> # A tibble: 4 × 10
#>   pool  Species  chao chao.se jack1 jack1.se jack2  boot boot.se     n
#>   <chr>   <int> <dbl>   <dbl> <dbl>    <dbl> <dbl> <dbl>   <dbl> <int>
#> 1 BF         16  17.2   1.59   19.3     2.21  19.8  17.7    1.65     3
#> 2 HF         21  21.5   0.951  23.4     1.88  22.0  22.6    1.82     5
#> 3 NM         21  22.9   2.16   26       3.29  25.7  23.8    2.30     6
#> 4 SF         21  29.9   8.64   27.7     3.50  31.4  24.0    1.85     6
```
