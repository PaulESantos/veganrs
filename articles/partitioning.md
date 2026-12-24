# Partition of Variation

This HTML R Markdown vignette adapts Pierre Legendre’s *Partition of
Variation* guide for **`veganrs`**.

## 1. Two-Table Variation Partitioning

Using the `mite` community dataset with environmental (`mite.env`) and
spatial PCNM (`mite.pcnm`) predictors:

``` r

data(mite)
data(mite.env)
data(mite.pcnm)

mite_hel <- vrs_decostand(mite, method = "hellinger")

vp2 <- vrs_varpart(
  mite_hel,
  ~ SubsDens + WatrCont,
  ~ Substrate + Shrub + Topo,
  data = mite.env
)
vp2
#> 
#> Partition of variance in RDA 
#> 
#> Call: (function (Y, X, ..., data, chisquare = FALSE, transfo, scale =
#> FALSE, add = FALSE, sqrt.dist = FALSE, permutations = 1000) { if
#> (missing(data)) data <- parent.frame() X <- list(X, ...)  if
#> ((length(X) < 2 || length(X) > 4)) stop("needs two to four explanatory
#> tables") if ((is.matrix(Y) || is.data.frame(Y)) &&
#> isSymmetric(unname(as.matrix(Y)))) Y <- as.dist(Y) if (inherits(Y,
#> "dist")) { inert <- attr(Y, "method") if (sqrt.dist) Y <- sqrt(Y) if
#> (is.logical(add) && add) add <- "lingoes" if (is.character(add)) { add
#> <- match.arg(add, c("lingoes", "cailliez")) if (add == "lingoes") { ac
#> <- addLingoes(as.matrix(Y)) Y <- sqrt(Y^2 + 2 * ac) } else if (add ==
#> "cailliez") { ac <- addCailliez(as.matrix(Y)) Y <- Y + ac } } else { ac
#> <- 0 } inert <- inertstring(inert, sqrt.dist, 1, ac, add) RDA <-
#> "dbRDA" if (!missing(transfo) || !missing(scale)) message("arguments
#> 'transfo' and 'scale' are ignored with distances") } else if
#> (chisquare) { inert = "scaled Chi-square" RDA = "CCA" permutations =
#> getPermuteMatrix(permutations, nrow(Y)) } else { inert <- "variance"
#> RDA <- "RDA" if (!missing(transfo)) { Y <- decostand(Y, transfo)
#> transfo <- attr(Y, "decostand") } if (!missing(transfo) &&
#> (is.null(dim(Y)) || ncol(Y) == 1)) warning("transformations are
#> probably meaningless with a single variable") if (scale &&
#> !missing(transfo)) warning("Y should not be both transformed and scaled
#> (standardized)") Y <- scale(Y, center = TRUE, scale = scale) } Sets <-
#> list() for (i in seq_along(X)) { if (is.data.frame(X[[i]]) ||
#> is.factor(X[[i]])) { mf <- as.data.frame(X[[i]]) mf <- model.matrix(~.,
#> mf) Sets[[i]] <- mf[, -1, drop = FALSE] } else if (inherits(X[[i]],
#> "formula")) { mf <- model.frame(X[[i]], data, na.action = na.fail,
#> drop.unused.levels = TRUE) trms <- attr(mf, "terms") Sets[[i]] <-
#> model.matrix(trms, mf) if (any(colnames(Sets[[i]]) == "(Intercept)")) {
#> xint <- which(colnames(Sets[[i]]) == "(Intercept)") Sets[[i]] <-
#> (Sets[[i]])[, -xint, drop = FALSE] } } else Sets[[i]] <-
#> as.matrix(X[[i]]) Sets[[i]] <- scale(Sets[[i]], center = TRUE, scale =
#> TRUE) } out <- list() out$part <- switch(length(Sets), NULL,
#> varpart2(Y, Sets[[1]], Sets[[2]], chisquare, permutations), varpart3(Y,
#> Sets[[1]], Sets[[2]], Sets[[3]], chisquare, permutations), varpart4(Y,
#> Sets[[1]], Sets[[2]], Sets[[3]], Sets[[4]], chisquare, permutations))
#> if (inherits(Y, "dist")) { out$part$ordination <- "dbrda" } else { if
#> (chisquare) out$part$ordination <- "cca" else { out$part$ordination <-
#> "rda" } } if (RDA == "RDA") { out$scale <- scale if (!missing(transfo))
#> out$transfo <- transfo } else { if (scale || !missing(transfo))
#> message("arguments 'scale' and 'transfo' ignored: valid only in RDA") }
#> out$inert <- inert out$RDA <- RDA out$call <- match.call() mx <- rep("
#> ", length(X)) for (i in seq_along(X)) mx[i] <- deparse(out$call[[i +
#> 2]], width.cutoff = 500) mx <- gsub("~", "", mx, fixed = TRUE)
#> out$tables <- mx class(out) <- c("varpart", class(out)) out })(Y =
#> mite_hel, X = ~SubsDens + WatrCont, ~Substrate + Shrub + Topo, data =
#> mite.env)
#> 
#> Explanatory tables:
#> X1:  SubsDens + WatrCont
#> X2:  Substrate + Shrub + Topo 
#> 
#> No. of explanatory tables: 2 
#> Total variation (SS): 27.205 
#>             Variance: 0.39428 
#> No. of observations: 70 
#> 
#> Partition table:
#>                      Df R.squared Adj.R.squared Testable
#> [a+c] = X1            2   0.32677       0.30667     TRUE
#> [b+c] = X2            9   0.40395       0.31454     TRUE
#> [a+b+c] = X1+X2      11   0.52650       0.43670     TRUE
#> Individual fractions                                    
#> [a] = X1|X2           2                 0.12216     TRUE
#> [b] = X2|X1           9                 0.13003     TRUE
#> [c]                   0                 0.18451    FALSE
#> [d] = Residuals                         0.56330    FALSE
#> ---
#> Use function 'rda' to test significance of fractions of interest
plot(vp2, bg = c("steelblue", "darkorange"))
#> labels do not fit the space, switching to X1...
```

![](partitioning_files/figure-html/mite-data-1.png)

## 2. Three- and Four-Table Variation Partitioning

[`varpart()`](https://paulesantos.github.io/veganrs/reference/varpart.md)
partitions the adjusted $`R^2`$ among up to four explanatory tables
using partial RDA (or dbRDA with `distance`):

``` r

vp3 <- vrs_varpart(
  mite_hel,
  ~ SubsDens + WatrCont,
  ~ Substrate + Shrub + Topo,
  mite.pcnm[, 1:4],
  data = mite.env
)
vp3$part$indfract
#>                  Df R.square Adj.R.square Testable
#> [a] = X1 | X2+X3  2       NA   0.07297269     TRUE
#> [b] = X2 | X1+X3  9       NA   0.06412304     TRUE
#> [c] = X3 | X1+X2  4       NA   0.04464327     TRUE
#> [d]               0       NA   0.01912823    FALSE
#> [e]               0       NA   0.06590929    FALSE
#> [f]               0       NA   0.04918679    FALSE
#> [g]               0       NA   0.16538379    FALSE
#> [h] = Residuals  NA       NA   0.51865290    FALSE
plot(vp3, bg = c("steelblue", "darkorange", "seagreen"))
#> labels do not fit the space, switching to X1...
```

![](partitioning_files/figure-html/vp3-1.png)

## 3. Testing Individual Fractions

Individual pure fractions can be tested with partial
[`rda()`](https://paulesantos.github.io/veganrs/reference/cca.md) and
[`anova()`](https://rdrr.io/r/stats/anova.html):

``` r

mod_pure <- vrs_rda(
  mite_hel ~ SubsDens + WatrCont + Condition(Substrate + Shrub + Topo),
  data = mite.env
)
glance(mod_pure)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1       0.394              0.0483                 0.187           0.159
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
set.seed(42)
anova(mod_pure, permutations = 199)
#> Permutation test for rda under reduced model
#> Permutation: free
#> Number of permutations: 199
#> 
#> Model: rda(formula = mite_hel ~ SubsDens + WatrCont + Condition(Substrate + Shrub + Topo), data = mite.env)
#>          Df Variance     F Pr(>F)   
#> Model     2  0.04832 7.506  0.005 **
#> Residual 58  0.18669                
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

## 4. Reference Diagrams

The original vector diagrams are bundled in `vignettes/varpart23.pdf`
and `vignettes/varpart4.pdf` for reference.
