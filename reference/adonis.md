# Permutational Multivariate Analysis of Variance Using Distance Matrices

Analysis of variance using distance matrices — for partitioning distance
matrices among sources of variation and fitting linear models (e.g.,
factors, polynomial regression) to distance matrices; uses a permutation
test with pseudo-\\F\\ ratios.

## Usage

``` r
adonis2(formula, data, permutations = 999, method = "bray",
    sqrt.dist = FALSE, add = FALSE, by = NULL,
    parallel = getOption("mc.cores"), na.action = na.fail,
    strata = NULL, ..., permustat = c("pseudo-F", "modified-F"),
    groups = NULL)
```

## Arguments

- formula:

  Model formula. The function can be called only with the formula
  interface. Most usual features of
  [`formula`](https://rdrr.io/r/stats/formula.html) hold, especially as
  defined in
  [`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) and
  [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md). The
  LHS must be either a community data matrix or a dissimilarity matrix,
  e.g., from
  [`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
  or [`dist`](https://rdrr.io/r/stats/dist.html). If the LHS is a data
  matrix, function
  [`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
  will be used to find the dissimilarities. The RHS defines the
  independent variables. These can be continuous variables or factors,
  they can be transformed within the formula, and they can have
  interactions as in a typical
  [`formula`](https://rdrr.io/r/stats/formula.html). The RHS can have a
  special term `Condition` that defines variables to be “partialled out”
  before constraints, just like in
  [`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) or
  [`cca`](https://paulesantos.github.io/veganrs/reference/cca.md). This
  allows the use of partial \`adonis2\`.

- data:

  the data frame for the independent variables, with rows in the same
  order as the community data matrix or dissimilarity matrix named on
  the LHS of `formula`.

- permutations:

  a list of control values for the permutations as returned by the
  function
  [`how`](https://gavinsimpson.github.io/permute/reference/how.html), or
  the number of permutations required, or a permutation matrix where
  each row gives the permuted indices.

- method:

  the name of any method used in
  [`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
  to calculate pairwise distances if the left hand side of the `formula`
  was a data frame or a matrix.

- sqrt.dist:

  Take square root of dissimilarities. This often euclidifies
  dissimilarities.

- add:

  Add a constant to the non-diagonal dissimilarities such that all
  eigenvalues are non-negative in the underlying Principal Co-ordinates
  Analysis (see
  [`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md)
  for details). Choice `"lingoes"` (or `TRUE`) use the recommended
  method of Legendre & Anderson (1999: “method 1”) and `"cailliez"` uses
  their “method 2”.

- by:

  `by = NULL` will assess the overall significance of all terms
  together, `by = "terms"` will assess significance for each term
  (sequentially from first to last), setting `by = "margin"` will assess
  the marginal effects of the terms (each marginal term analysed in a
  model with all other variables), `by = "onedf"` will analyse
  one-degree-of-freedom contrasts sequentially. The argument is passed
  on to
  [`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md).

- parallel:

  Number of parallel processes or a predefined socket cluster. With
  `parallel = 1` uses ordinary, non-parallel processing. The parallel
  processing is done with parallel package.

- na.action:

  Handling of missing values on the right-hand-side of the formula (see
  [`na.fail`](https://rdrr.io/r/stats/na.fail.html) for explanation and
  alternatives). Missing values are not allowed on the left-hand-side.
  NB, argument `subset` is not implemented.

- strata:

  Groups within which to constrain permutations. The traditional
  non-movable strata are set as Blocks in the
  [permute](https://CRAN.R-project.org/package=permute) package, but
  some more flexible alternatives may be more appropriate.

- permustat:

  The permutation statistic. The default `"pseudo-F"` retains the
  ordinary pseudo-\\F\\ test. `"modified-F"` compares groups while
  allowing their within-group variation (dispersion) to differ. The
  argument name must be supplied in full.

- groups:

  A factor identifying the groups to compare when
  `permustat = "modified-F"`. For a formula containing a single factor,
  that factor is used automatically. For a model with several factors
  and all their interactions, supply a factor identifying each
  combination of factor levels, for example `interaction(A, B)` for the
  model `Y ~ A * B`. See Details for the supported models.

- ...:

  Other arguments passed to
  [`vegdist`](https://paulesantos.github.io/veganrs/reference/vegdist.md).

## Details

`adonis2` is a function for the analysis and partitioning sums of
squares using dissimilarities. The function is based on the principles
of McArdle & Anderson (2001) and can perform sequential, marginal and
overall tests. The function also allows using additive constants or
squareroot of dissimilarities to avoid negative eigenvalues, but can
also handle semimetric indices (such as Bray-Curtis) that produce
negative eigenvalues. The `adonis2` tests are identical to
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
of [`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md).
With Euclidean distances, the tests are also identical to
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
of [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md).

With `permustat = "modified-F"`, the modified pseudo-\\F\\ statistic of
Anderson et al. (2017) compares all groups in a one-way analysis,
allowing their within-group variation to differ. A model containing
several factors and all their interactions can also be used for an
overall test, treating each combination of factor levels as a group. For
example, `Y ~ A * B` with `groups = interaction(A, B)` gives the same
overall test as a one-way analysis using the combined grouping factor.
Supply this factor in `groups`; it does not need to be added to the
model formula. All factors are treated as fixed. Separate tests of
individual factors or interactions are not currently supported.

There must be at least two groups and at least two observations in every
group. The modified test does not support continuous predictors, models
that omit interactions between factors, `Condition` terms, `by` tests,
or `model = "full"` permutations. Tests for mixed or random-factor
models would require further development. The modified test is not
available for `cca` or `capscale`. Chi-square dissimilarities can
instead be supplied explicitly to `adonis2` or `dbrda` when those
dissimilarities are appropriate for the analysis.

The modified test uses the same between-group and within-group sums of
squares as the ordinary pseudo-\\F\\ test. Instead of pooling
within-group variation across all observations, it estimates variation
separately for each group and combines these estimates using weights
based on group sizes. The test statistic is recalculated for every
permutation.

The residual degrees of freedom reported for the modified test use the
Brown–Forsythe/Satterthwaite approximation and may be non-integer. The
residual and total sums of squares, and hence \\R^2\\, retain their
usual definitions.

For a one-way model with a single response variable (and Euclidean
distances for distance-based analyses), `permustat = "modified-F"`
reduces to the Brown–Forsythe statistic for testing equality of group
means under unequal variances. This differs from Welch's test used by
[`oneway.test`](https://rdrr.io/r/stats/oneway.test.html) with
`var.equal = FALSE`. With two groups, the modified statistic equals the
square of Welch's \\t\\ statistic from
[`t.test`](https://rdrr.io/r/stats/t.test.html), and its effective
denominator degrees of freedom agree with those of Welch's test. With
three or more groups, the statistics and denominator degrees of freedom
generally differ because the Brown–Forsythe and Welch methods use
different variance weighting and degrees-of-freedom approximations. The
univariate Brown–Forsythe statistic and denominator degrees of freedom
can be compared with `onewaytests::bf.test()`, described by Dag et al.
(2018).

The function partitions sums of squares of a multivariate data set, and
they are directly analogous to MANOVA (multivariate analysis of
variance). McArdle and Anderson (2001) and Anderson (2001) refer to the
method as “permutational MANOVA” (formerly “nonparametric MANOVA”).
Further, as the inputs are linear predictors, and a response matrix of
an arbitrary number of columns, they are a robust alternative to both
parametric MANOVA and to ordination methods for describing how variation
is attributed to different experimental treatments or uncontrolled
covariates. The method is also analogous to distance-based redundancy
analysis and algorithmically similar to
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
(Legendre and Anderson 1999), and provides an alternative to AMOVA
(nested analysis of molecular variance, Excoffier, Smouse, and Quattro,
1992; `amova` in the ade4 package) for both crossed and nested factors.

## Value

The function returns an
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
result object with a new column for partial \\R^2\\: This is the
proportion of sum of squares from the total, and in marginal models
(`by = "margin"`) the \\R^2\\ terms do not add up to 1.

## Note

Anderson (2001, Fig. 4) warns that the method may confound location and
dispersion effects: significant differences may be caused by different
within-group variation (dispersion) instead of different mean values of
the groups (see Warton et al. 2012 for a general analysis). However, it
seems that `adonis2` is less sensitive to dispersion effects than some
of its alternatives
([`anosim`](https://paulesantos.github.io/veganrs/reference/anosim.md),
[`mrpp`](https://paulesantos.github.io/veganrs/reference/mrpp.md)).
Function
[`betadisper`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
is a sister function to `adonis2` to study the differences in dispersion
within the same geometric framework.

## References

Anderson, M.J. 2001. A new method for non-parametric multivariate
analysis of variance. *Austral Ecology*, **26**: 32–46.

Anderson, M.J., Walsh, D.C.I., Clarke, K.R., Gorley, R.N. and Guerra-
Castro, E. 2017. Some solutions to the multivariate Behrens–Fisher
problem for dissimilarity-based analyses. *Australian & New Zealand
Journal of Statistics*, **59**: 57–79.

Dag, O., Dolgun, A. and Konar, N.M. (2018). onewaytests: An R Package
for One-Way Tests in Independent Groups Designs. *The R Journal*,
**10**(1): 175–199.
<https://journal.r-project.org/articles/RJ-2018-022/>.

Excoffier, L., P.E. Smouse, and J.M. Quattro. 1992. Analysis of
molecular variance inferred from metric distances among DNA haplotypes:
Application to human mitochondrial DNA restriction data. *Genetics*,
**131**:479–491.

Legendre, P. and M.J. Anderson. 1999. Distance-based redundancy
analysis: Testing multispecies responses in multifactorial ecological
experiments. *Ecological Monographs*, **69**:1–24.

McArdle, B.H. and M.J. Anderson. 2001. Fitting multivariate models to
community data: A comment on distance-based redundancy analysis.
*Ecology*, **82**: 290–297.

Warton, D.I., Wright, T.W., Wang, Y. 2012. Distance-based multivariate
analyses confound location and dispersion effects. *Methods in Ecology
and Evolution*, 3, 89–101.

## Author

Martin Henry H. Stevens and Jari Oksanen.

## See also

[`mrpp`](https://paulesantos.github.io/veganrs/reference/mrpp.md),
[`anosim`](https://paulesantos.github.io/veganrs/reference/anosim.md),
[`mantel`](https://paulesantos.github.io/veganrs/reference/mantel.md),
[`varpart`](https://paulesantos.github.io/veganrs/reference/varpart.md).

## Examples

``` r
if (FALSE) { # \dontrun{
data(dune)
data(dune.env)
## default is overall (omnibus) test
adonis2(dune ~ Management*A1, data = dune.env)
## sequential tests
adonis2(dune ~ Management*A1, data = dune.env, by = "terms")
## Published omnibus test allowing heterogeneous dispersions
data("norwegianShelf")
take23 <- norwegianShelf$area %in% c("2", "3")
shelf23 <- 1L * (norwegianShelf$comm[take23, , drop = FALSE] > 0L)
area23 <- droplevels(norwegianShelf$area[take23])
shelf.perms <- rbind(rev(seq_len(nrow(shelf23))),
                     c(2:nrow(shelf23), 1))
adonis2(shelf23 ~ area23, method = "jaccard", binary = TRUE,
        permutations = shelf.perms, permustat = "modified-F")

### Example of use with strata, for nested (e.g., block) designs.
dat <- expand.grid(rep=gl(2,1), NO3=factor(c(0,10)),field=gl(3,1) )
dat
Agropyron <- with(dat, as.numeric(field) + as.numeric(NO3)+2) +rnorm(12)/2
Schizachyrium <- with(dat, as.numeric(field) - as.numeric(NO3)+2) +rnorm(12)/2
total <- Agropyron + Schizachyrium
Y <- data.frame(Agropyron, Schizachyrium)
mod <- metaMDS(Y, trace = FALSE)
plot(mod)
### Ellipsoid hulls show treatment
with(dat, ordiellipse(mod, NO3, kind = "ehull", label = TRUE))
### Spider shows fields
with(dat, ordispider(mod, field, lty=3, col="red", label = TRUE))

### Incorrect (no strata)
adonis2(Y ~ NO3, data = dat, permutations = 199)
## Correct with strata
with(dat, adonis2(Y ~ NO3, data = dat, permutations = 199, strata = field))
} # }
```
