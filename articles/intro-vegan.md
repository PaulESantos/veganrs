# Introduction to ordination in vegan

This document is an HTML R Markdown adaptation of the classic
*Introduction to ordination in vegan* vignette, updated to run with
**`veganrs`** (tidy API and Rust-accelerated backend).

## 1. Unconstrained Ordination

We use the classic `dune` meadow vegetation dataset:

``` r

data(dune)
data(dune.env)
```

### Non-metric Multidimensional Scaling (NMDS)

[`metaMDS()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
performs NMDS with random starts, data transformation, and species
scores added via weighted averaging:

``` r

set.seed(42)
ord_nmds <- vrs_metaMDS(dune, k = 2, trace = 0)
ord_nmds
#> 
#> Call:
#> (function (comm, distance = "bray", k = 2, try = 20, trymax = 20,      engine = monoMDS, autotransform = TRUE, noshare = FALSE,      wascores = TRUE, expand = TRUE, trace = 1, plot = FALSE,      previous.best, ...)  {     if (try > trymax)          try <- trymax     commname <- deparse1(substitute(comm))     commname <- gsub("[ ]{2,}", " ", commname)     if (any(autotransform, noshare > 0, wascores) && any(comm <          0, na.rm = TRUE)) {         message("'comm' has negative data: 'autotransform', 'noshare' and 'wascores' set to FALSE")         wascores <- FALSE         autotransform <- FALSE         noshare <- FALSE     }     if (inherits(comm, "dist")) {         dis <- comm         if (is.null(attr(dis, "method")))              attr(dis, "method") <- "user supplied"         wascores <- FALSE     }     else if ((is.matrix(comm) || is.data.frame(comm)) && isSymmetric(unname(as.matrix(comm)))) {         dis <- as.dist(comm)         attr(dis, "method") <- "user supplied"         wascores <- FALSE     }     else {         if (trace > 2)              cat(">>> Calculation of dissimilarities\n")         dis <- metaMDSdist(comm, distance = distance, autotransform = autotransform,              noshare = noshare, trace = trace, commname = commname,              ...)     }     if (missing(previous.best))          previous.best <- NULL     if (trace > 2)          cat(">>> NMDS iterations\n")     maker <- deparse1(substitute(engine))     out <- metaMDSiter(dis, k = k, try = try, trymax = trymax,          trace = trace, plot = plot, previous.best = previous.best,          engine = engine, maker = maker, ...)     out$engine <- maker     if (out$stress < 0.001) {         warning("stress is (nearly) zero: you may have insufficient data")     }     if (trace > 2)          cat(">>> Post-processing NMDS\n")     points <- postMDS(out$points, dis, plot = max(0, plot - 1),          ...)     if (out$engine == "monoMDS" && !is.null(scl <- attr(points,          "internalscaling"))) {         out$dist <- out$dist/scl         out$dhat <- out$dhat/scl     }     if (is.null(rownames(points)))          rownames(points) <- rownames(comm)     wa <- if (wascores) {         comm <- attr(dis, "comm")         if (anyNA(comm) || anyNA(points)) {             warning("WA scores were not calculated due to missing values")             NA         }         else wascores(points, comm, expand = expand)     }     else {         NA     }     out$points <- points     out$species <- wa     out$call <- match.call()     if (is.null(out$data))          out$data <- commname     class(out) <- c("metaMDS", class(out))     out })(comm = dune, k = 2, trace = 0) 
#> 
#> global Multidimensional Scaling using monoMDS
#> 
#> Data:     dune 
#> Distance: bray 
#> 
#> Dimensions: 2 
#> Stress:     0.1183186 
#> Stress type 1, weak ties
#> Best solution was repeated 4 times in 20 tries
#> The best solution was from try 3 (random start)
#> Scaling: centring, PC rotation, halfchange scaling 
#> Species: expanded scores based on 'dune'
glance(ord_nmds)
#> # A tibble: 1 × 5
#>   stress  ndim converged distance n_sites
#>    <dbl> <int> <lgl>     <chr>      <int>
#> 1  0.118     2 FALSE     bray          20
plot(ord_nmds, type = "t")
```

![](intro-vegan_files/figure-html/nmds-1.png)

### Correspondence Analysis (CA) and Detrended CA (DCA)

``` r

ord_ca <- vrs_cca(dune)
vrs_eigenvals(ord_ca) |> head(6)
#> # A tibble: 6 × 4
#>   axis  eigenvalue proportion cumulative
#>   <chr>      <dbl>      <dbl>      <dbl>
#> 1 CA1        0.536     0.253       0.253
#> 2 CA2        0.400     0.189       0.443
#> 3 CA3        0.260     0.123       0.565
#> 4 CA4        0.176     0.0832      0.649
#> 5 CA5        0.145     0.0684      0.717
#> 6 CA6        0.108     0.0510      0.768

ord_dca <- vrs_decorana(dune)
glance(ord_dca)
#> # A tibble: 1 × 6
#>   n_sites n_species  eig1  eig2  eig3  eig4
#>     <int>     <int> <dbl> <dbl> <dbl> <dbl>
#> 1      20        30 0.512 0.304 0.121 0.143
```

## 2. Fitting Environmental Variables

[`envfit()`](https://paulesantos.github.io/veganrs/reference/envfit.md)
fits environmental vectors and factors onto an ordination and assesses
significance by permutation:

``` r

set.seed(42)
ef <- vrs_envfit(ord_nmds ~ A1 + Moisture + Management, data = dune.env, permutations = 199)
tidy(ef)
#> # A tibble: 3 × 4
#>   term       type      r2 p.value
#>   <chr>      <chr>  <dbl>   <dbl>
#> 1 A1         vector 0.365   0.015
#> 2 Moisture   factor 0.501   0.005
#> 3 Management factor 0.413   0.01
plot(ord_nmds, display = "sites")
plot(ef, p.max = 0.05)
```

![](intro-vegan_files/figure-html/envfit-1.png)

## 3. Constrained Ordination

### Redundancy Analysis (RDA) and Canonical Correspondence Analysis (CCA)

``` r

ord_rda <- vrs_rda(dune ~ A1 + Moisture + Management, data = dune.env)
glance(ord_rda)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        84.1                48.9                  35.2               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
vrs_eigenvals(ord_rda) |> head(6)
#> # A tibble: 6 × 4
#>   axis  eigenvalue proportion cumulative
#>   <chr>      <dbl>      <dbl>      <dbl>
#> 1 RDA1       21.6      0.257       0.257
#> 2 RDA2       14.2      0.169       0.426
#> 3 RDA3        4.26     0.0506      0.477
#> 4 RDA4        3.63     0.0432      0.520
#> 5 RDA5        2.42     0.0287      0.549
#> 6 RDA6        1.63     0.0194      0.568

ord_cca <- vrs_cca(dune ~ A1 + Moisture + Management, data = dune.env)
glance(ord_cca)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        2.12                1.14                 0.976               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
```

### Distance-based RDA (`capscale` / `dbrda`)

``` r

ord_dbrda <- vrs_capscale(dune ~ A1 + Moisture + Management,
                      data = dune.env, distance = "bray")
glance(ord_dbrda)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        4.30                2.87                  1.72               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
```

## 4. Permutation Tests

``` r

set.seed(42)
anova(ord_cca, permutations = 199)
#> Permutation test for cca under reduced model
#> Permutation: free
#> Number of permutations: 199
#> 
#> Model: cca(formula = dune ~ A1 + Moisture + Management, data = dune.env)
#>          Df ChiSquare      F Pr(>F)   
#> Model     7    1.1392 2.0007  0.005 **
#> Residual 12    0.9761                 
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
anova(ord_cca, by = "term", permutations = 199)
#> Permutation test for cca under reduced model
#> Terms added sequentially (first to last)
#> Permutation: free
#> Number of permutations: 199
#> 
#> Model: cca(formula = dune ~ A1 + Moisture + Management, data = dune.env)
#>            Df ChiSquare      F Pr(>F)   
#> A1          1   0.22476 2.7632  0.005 **
#> Moisture    3   0.51898 2.1267  0.005 **
#> Management  3   0.39543 1.6205  0.025 * 
#> Residual   12   0.97610                 
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

## 5. Tidy Integration

With `veganrs`, ordination scores can be extracted straight into tibbles
for downstream pipelines:

``` r

augment(ord_rda, data = dune.env, choices = 1:2) |> head()
#> # A tibble: 6 × 8
#>      A1 Moisture Management Use      Manure .label    RDA1    RDA2
#>   <dbl> <ord>    <fct>      <ord>    <ord>  <chr>    <dbl>   <dbl>
#> 1   2.8 1        SF         Haypastu 4      1       1.02    0.0670
#> 2   3.5 1        BF         Haypastu 2      2       1.67    0.946 
#> 3   4.3 2        SF         Haypastu 4      3       0.481   2.57  
#> 4   4.2 2        SF         Haypastu 4      4      -0.0146  2.18  
#> 5   6.3 1        HF         Hayfield 2      5       1.71   -0.133 
#> 6   4.3 1        HF         Haypastu 2      6       2.20   -0.659
```
