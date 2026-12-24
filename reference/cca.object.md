# Result Object from Constrained Ordination

Ordination methods
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) and
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
return similar result objects. All these methods use the same internal
function `ordConstrained`. They differ only in (1) initial
transformation of the data and in defining inertia, (2) weighting, and
(3) the use of rectangular rows \\\times\\ columns data or symmetric
rows \\\times\\ rows dissimilarities:
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md)
initializes data to give variance or correlations as inertia,
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) is based
on double-standardized data to give Chi-square inertia and uses row and
column weights,
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
maps the real part of dissimilarities to rectangular data and performs
RDA, and
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
performs an RDA-like analysis directly on symmetric dissimilarities.

Function `ordConstrained` returns the same result components for all
these methods, and the calling function may add some more components to
the final result. However, you should not access these result components
directly (using `$`): the internal structure is not regarded as stable
application interface (API), but it can change at any release. If you
access the results components directly, you take a risk of breakage at
any vegan release. The vegan provides a wide set of accessor functions
to those components, and these functions are updated when the result
object changes. This documentation gives an overview of accessor
functions to the `cca` result object.

## Usage

``` r
ordConstrained(Y, X = NULL, Z = NULL, method = c("cca", "rda",
    "capscale", "dbrda", "pass"), arg = FALSE)
ordiYbar(x, model = c("CCA", "CA", "pCCA", "partial", "initial"))
# S3 method for class 'cca'
model.frame(formula, ...)
# S3 method for class 'cca'
model.matrix(object, ...)
# S3 method for class 'cca'
weights(object, display = "sites", ...)
```

## Arguments

- Y, X, Z:

  Input matrix of responses (`Y`) and model matrices of constraints
  (`X`) and conditions (`Z`). `NULL` matrices are ignored.

- method:

  Ordination method. If `"pass"`, method is defined by `Y` of fitted
  ordination model.

- arg:

  Possible extra argument passed to `method`; in
  [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md) this
  is `scale`.

- object, x, formula:

  A result object from
  [`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
  [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
  [`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
  or
  [`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md).

- model:

  Show constrained (`"CCA"`), unconstrained (`"CA"`) or conditioned
  “partial” (`"pCCA"`) results. In `ordiYbar` the value can also be
  `"initial"` for the internal working input data, and `"partial"` for
  the internal working input data after removing the partial effects.

- display:

  Display either `"sites"` or `"species"`.

- ...:

  Other arguments passed to the the function.

## Details

Function `ordConstrained` is used as the basic analysis engine in all
\[partial\] constrained ordination methods
([`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
\_etc\_). Those higher-level functions set up the data for
`ordConstrained` and add items used in printing or further analysis of
the results. Function `ordConstrained` can also be called directly, but
the user should be very careful in setting up the input arguments and in
processing the result. All supported ordination methods have an
`initXXX` function that transforms the data for analysis and sets data
attributes for analytic steps. These arguments include attribute
`METHOD` and for
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) row and
column weights (attributes `RW` and `CW`). These are used to select the
branch of analysis in further steps. Argument `method` selects the
ordination type. `method = "pass"` is used when the dependent matrix `Y`
already was processed with an `initXXX` method. This allows embedding
`ordConstrained` in other functions with any constrained ordination
method or using your own `initXXX` method (see Examples). Dependent
matrix `Y` must be supplied but conditions `Z` and constraints `X` can
be `NULL` and then this analysis step is skipped (if both are `NULL`,
unconstrained ordination is performed). Steps for conditions
(partialling) and constraints return residuals of input `Y` for the next
step, and all methods return their analysis results.

The internal (“working”) form of the dependent (community) data can be
accessed with function `ordiYbar`. The form depends on the ordination
method: for instance, in
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) the data
are weighted and Chi-square transformed, and in
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) they
are Gower-centred dissimilarities. The input data in the original
(“response”) form can be accessed with
[`fitted.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
and
[`residuals.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md).
Function
[`predict.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
can return either working or response data, and also their lower-rank
approximations.

The model matrix of independent data (“Constraints” and “Conditions”)
can be extracted with `model.matrix`. In partial analysis, the function
returns a list of design matrices called `Conditions` and `Constraints`.
If either component was missing, a single matrix is returned. The
redundant (aliased) terms do not appear in the model matrix. These terms
can be found with
[`alias.cca`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md).
Function `model.frame` tries to reconstruct the data frame from which
the model matrices were derived. This is only possible if the original
model was fitted with `formula` and `data` arguments, and still fails if
the `data` are unavailable.

The number of observations can be accessed with
[`nobs.cca`](https://paulesantos.github.io/veganrs/reference/nobs.cca.md),
and the residual degrees of freedom with
[`df.residual.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md).
The information on observations with missing values can be accessed with
[`na.action`](https://rdrr.io/r/stats/na.action.html). The terms and
formula of the fitted model can be accessed with
[`formula`](https://rdrr.io/r/stats/formula.html) and
[`terms`](https://rdrr.io/r/stats/terms.html).

The weights used in
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) can be
accessed with `weights`. In unweighted methods
([`rda`](https://paulesantos.github.io/veganrs/reference/cca.md)) all
weights are equal.

The ordination results are saved in separate components for partial
terms, constraints and residual unconstrained ordination. There is no
guarantee that these components will have the same internal names as
currently, and you should be cautious when developing scripts and
functions that directly access these components.

The constrained ordination algorithm is based on QR decomposition of
constraints and conditions (environmental data), and the QR component is
saved separately for partial and constrained components. The QR
decomposition of constraints can be accessed with
[`qr.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md).
This will also include the residual effects of partial terms
(Conditions), and it should be used together with
`ordiYbar(x, "partial")`. The environmental data are first centred in
`rda` or weighted and centred in `cca`. The QR decomposition is used in
many functions that access `cca` results, and it can be used to find
many items that are not directly stored in the object. For examples, see
[`coef.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`coef.rda`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`vif.cca`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md),
[`permutest.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md),
[`predict.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`predict.rda`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`calibrate.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md).
See [`qr`](https://rdrr.io/r/base/qr.html) for other possible uses of
this component. For instance, the rank of the constraints can be found
from the QR decomposition.

The eigenvalues of the solution can be accessed with
[`eigenvals.cca`](https://paulesantos.github.io/veganrs/reference/eigenvals.md).
Eigenvalues are not evaluated for partial component, and they will only
be available for constrained and residual components.

The ordination scores are internally stored as (weighted) orthonormal
scores matrices. These results can be accessed with
[`scores.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
and
[`scores.rda`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
functions. The ordination scores are scaled when accessed with
[`scores`](https://paulesantos.github.io/veganrs/reference/scores.md)
functions, but internal (weighted) orthonormal scores can be accessed by
setting `scaling = FALSE`. Unconstrained residual component has species
and site scores, and constrained component has also fitted site scores
or linear combination scores for sites and biplot scores and centroids
for constraint variables. The biplot scores correspond to the
`model.matrix`, and centroids are calculated for factor variables when
they were used. The scores can be selected by defining the axes, and
there is no direct way of accessing all scores of a certain component.
The number of dimensions can be assessed from
[`eigenvals`](https://paulesantos.github.io/veganrs/reference/eigenvals.md).
In addition, some other types can be derived from the results although
not saved in the results. For instance, regression scores and model
coefficients can be accessed with
[`scores`](https://paulesantos.github.io/veganrs/reference/scores.md)
and [`coef`](https://rdrr.io/r/stats/coef.html) functions. Partial
component will have no scores.

Distance-based methods
([`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md))
can have negative eigenvalues and associated imaginary axis scores. In
addition, species scores are initially missing in
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) and
they are accessory and found after analysis in
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
(and may be misleading). Function
[`sppscores`](https://paulesantos.github.io/veganrs/reference/sppscores.md)
can be used to add species scores or replace them with more meaningful
ones.

## See also

The core function is `ordConstrained` which is called by
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
as well as by unconstrained methods
[`pca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`ca`](https://paulesantos.github.io/veganrs/reference/cca.md) and
[`pco`](https://paulesantos.github.io/veganrs/reference/dbrda.md). The
basic class is `"cca"` for all methods, and the following functions are
defined for this class:
[`add1.cca`](https://paulesantos.github.io/veganrs/reference/add1.cca.md),
[`alias.cca`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md),
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md),
[`as.mlm.cca`](https://paulesantos.github.io/veganrs/reference/vegan-defunct.md),
[`biplot.cca`](https://paulesantos.github.io/veganrs/reference/biplot.rda.md),
[`bstick.cca`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md),
[`calibrate.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`coef.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`cooks.distance.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`deviance.cca`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md),
[`df.residual.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`drop1.cca`](https://paulesantos.github.io/veganrs/reference/add1.cca.md),
[`eigenvals.cca`](https://paulesantos.github.io/veganrs/reference/eigenvals.md),
[`estVar.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`extractAIC.cca`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md),
[`fitted.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`goodness.cca`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md),
[`hatvalues.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`labels.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md),
`model.frame.cca`, `model.matrix.cca`,
[`nobs.cca`](https://paulesantos.github.io/veganrs/reference/nobs.cca.md),
[`permutest.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md),
[`plot.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md),
[`points.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md),
[`predict.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
`print.cca`,
[`qr.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`residuals.cca`](https://paulesantos.github.io/veganrs/reference/predict.cca.md),
[`RsquareAdj.cca`](https://paulesantos.github.io/veganrs/reference/RsquareAdj.md),
[`rstandard.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`rstudent.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`scores.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md),
[`screeplot.cca`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md),
[`sigma.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`simulate.cca`](https://paulesantos.github.io/veganrs/reference/simulate.rda.md),
[`SSD.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
[`stressplot.cca`](https://paulesantos.github.io/veganrs/reference/stressplot.wcmdscale.md),
[`summary.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md),
[`text.cca`](https://paulesantos.github.io/veganrs/reference/plot.cca.md),
[`tolerance.cca`](https://paulesantos.github.io/veganrs/reference/tolerance.md),
[`vcov.cca`](https://paulesantos.github.io/veganrs/reference/influence.cca.md),
`weights.cca` . Other functions handling `"cca"` objects include
[`inertcomp`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md),
[`intersetcor`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md),
[`mso`](https://paulesantos.github.io/veganrs/reference/mso.md),
[`ordistep`](https://paulesantos.github.io/veganrs/reference/ordistep.md),
[`ordiR2step`](https://paulesantos.github.io/veganrs/reference/ordistep.md)
and
[`vif.cca`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md).
Functions that can be regarded as special cases of `"cca"` methods
include
[`adonis2`](https://paulesantos.github.io/veganrs/reference/adonis.md)
and
[`varpart`](https://paulesantos.github.io/veganrs/reference/varpart.md).

## Note

The latest large change of result object was made in release 2.5-1 in
2016. You can modernize ancient stray results with
`modernobject <- update(ancientobject)`.

## References

Legendre, P. and Legendre, L. (2012) *Numerical Ecology*. 3rd English
ed. Elsevier.

## Author

Jari Oksanen

## Examples

``` r
if (FALSE) { # \dontrun{
  data(dune, dune.env)
  mod0 <- cca(dune ~ Management + Moisture, dune.env)
  ## refit the model in ordConstrained
  mrefit <- ordConstrained(ordiYbar(mod0, "initial"),
                         model.matrix(mod0),
                         NULL,
                         "pass")

  ## implement weighted RDA (weights w)
  initWPCA <- function(Y, w) {
    Y <- as.matrix(Y)
    Y <- .Call("do_wcentre", Y, w)
    attr(Y, "RW") <- w
    attr(Y, "METHOD") <- "WPCA"
    Y
  }
  mod <- rda(dune ~ Management + Moisture, dune.env)
  mod
  w <- rowSums(dune)/sum(dune)
  adjust <- 1 + 1/(nrow(dune) - 1)
  wmod <- ordConstrained(initWPCA(dune, w * adjust),
                         model.matrix(~ Management + Moisture,dune.env)[,-1],
                         NULL, "pass")
  class(wmod) <- c("wrda", "cca") # for clean print.cca
  wmod

  ## CCA as weighted RDA (species scores differ, though).
  dchi <- decostand(dune, "chi.sq")
  ccmod <- ordConstrained(initWPCA(dchi, w), model.matrix(mod),
                          NULL, "pass")
  class(ccmod) <- c("wrda", "cca")
  ccmod # wrda
  mod0  # cca
} # }
```
