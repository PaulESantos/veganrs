# Linear Model Diagnostics for Constrained Ordination

This set of function extracts influence statistics and some other linear
model statistics directly from a constrained ordination result object
from [`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
or [`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md).
The constraints are linear model functions and these support functions
return identical results as the corresponding linear models
([`lm`](https://rdrr.io/r/stats/lm.html)), and you can use their
documentation. The main functions for normal usage are leverage values
([`hatvalues`](https://rdrr.io/r/stats/influence.measures.html)),
standardized residuals
([`rstandard`](https://rdrr.io/r/stats/influence.measures.html)),
studentized or leave-one-out residuals
([`rstudent`](https://rdrr.io/r/stats/influence.measures.html)), and
Cook's distance
([`cooks.distance`](https://rdrr.io/r/stats/influence.measures.html)).
Function `influence` returns all these. In addition,
[`vcov`](https://rdrr.io/r/stats/vcov.html) returns the
variance-covariance matrix of coefficients, and its diagonal values the
variances of coefficients. Other functions are mainly support functions
for these, but they can be used directly.

## Usage

``` r
# S3 method for class 'cca'
influence(model, type = c("response", "canoco"),
    addFit = FALSE, tidy = FALSE, ...)

# S3 method for class 'cca'
hatvalues(model, ...)
# S3 method for class 'cca'
rstandard(model, type = c("response", "canoco"), ...)
# S3 method for class 'cca'
rstudent(model, type = c("response", "canoco"), ...)
# S3 method for class 'cca'
cooks.distance(model, type = c("response", "canoco"), ...)

# S3 method for class 'cca'
sigma(object, type = c("response", "canoco"), ...)
# S3 method for class 'cca'
SSD(object, type = c("response", "canoco"), ...)
# S3 method for class 'cca'
estVar(object, type = c("response", "canoco"), ...)
# S3 method for class 'cca'
vcov(object, type = c("response", "canoco"), ...)

# S3 method for class 'cca'
qr(x, ...)
# S3 method for class 'cca'
df.residual(object, ...)
```

## See also

Similar linear mmodel functions
[`influence.measures`](https://rdrr.io/r/stats/influence.measures.html),
[`hatvalues`](https://rdrr.io/r/stats/influence.measures.html),
[`rstandard`](https://rdrr.io/r/stats/influence.measures.html),
[`rstudent`](https://rdrr.io/r/stats/influence.measures.html),
[`cooks.distance`](https://rdrr.io/r/stats/influence.measures.html),
[`sigma`](https://rdrr.io/r/stats/sigma.html),
[`SSD`](https://rdrr.io/r/stats/SSD.html),
[`estVar`](https://rdrr.io/r/stats/SSD.html),
[`vcov`](https://rdrr.io/r/stats/vcov.html),
[`df.residual`](https://rdrr.io/r/stats/df.residual.html).

## Arguments

- model, object, x:

  A constrained ordination result object.

- type:

  Type of statistics used for extracting raw residuals and residual
  standard deviation (`sigma`). Either `"response"` for species data or
  difference of WA and LC scores for `"canoco"`.

- addFit:

  Add fit in working scale to the result when `type="response"` (this is
  impossible with `type="canoco"`).

- tidy:

  Return a data frame suitable for
  [ggplot2](https://CRAN.R-project.org/package=ggplot2) or
  [lattice](https://CRAN.R-project.org/package=lattice). Each statistic
  is in one long vector with added columns `site` and `species` or
  `axis` depending on `type`

.

- ...:

  Other arguments to functions (ignored).

## Details

The vegan algorithm for constrained ordination uses linear model (or
weighted linear model in
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md)) to find
the fitted values of dependent community data, and constrained
ordination is based on this fitted response (Legendre & Legendre 2012).
The [`hatvalues`](https://rdrr.io/r/stats/influence.measures.html) give
the leverage values of these constraints, and the leverage is
independent on the response data. Other influence statistics
([`rstandard`](https://rdrr.io/r/stats/influence.measures.html),
[`rstudent`](https://rdrr.io/r/stats/influence.measures.html),
[`cooks.distance`](https://rdrr.io/r/stats/influence.measures.html)) are
based on leverage, and on the raw residuals and residual standard
deviation ([`sigma`](https://rdrr.io/r/stats/sigma.html)). With
`type = "response"` the raw residuals are given by the unconstrained
component of the constrained ordination, and influence statistics are a
matrix with dimensions no. of observations times no. of species. For
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) the
statistics are the same as obtained from the
[`lm`](https://rdrr.io/r/stats/lm.html) model using Chi-square
standardized species data (see
[`decostand`](https://paulesantos.github.io/veganrs/reference/decostand.md))
as dependent variable, and row sums of community data as weights, and
for [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md) the
[`lm`](https://rdrr.io/r/stats/lm.html) model uses non-modified
community data and no weights.

The algorithm in the CANOCO software constraints the results during
iteration by performing a linear regression of weighted averages (WA)
scores on constraints and taking the fitted values of this regression as
linear combination (LC) scores (ter Braak 1984). The WA scores are
directly found from species scores, but LC scores are linear
combinations of constraints in the regression. With `type = "canoco"`
the raw residuals are the differences of WA and LC scores, and the
residual standard deviation
([`sigma`](https://rdrr.io/r/stats/sigma.html)) is taken to be the axis
sum of squared WA scores minus one. These quantities have no
relationship to residual component of ordination, but they rather show
the influence of each site on axes. The result is a matrix with
dimensions no. of observations times no. of constrained axes.

Function `influence` returns either a list of the matrices `hatvalues`,
`rstandard`, `rstudent` and `cooks.distance`, or a data frame where each
matrix is single variable, with new variables `site` and `species` or
`axis` (depending on `type`) identifying the original rows and columns
of matrices. `influence` can also add fitted values in working scale as
a variable. Such data can be used as input for
[ggplot2](https://CRAN.R-project.org/package=ggplot2) or
[lattice](https://CRAN.R-project.org/package=lattice).

Function [`vcov`](https://rdrr.io/r/stats/vcov.html) returns the matrix
of variances and covariances of regression coefficients. The diagonal
values of this matrix are the variances, and their square roots give the
standard errors of regression coefficients. The function is based on
[`SSD`](https://rdrr.io/r/stats/SSD.html) that extracts the sum of
squares and crossproducts of residuals. The residuals are defined
similarly as in influence measures and with each `type` they have
similar properties and limitations, and define the dimensions of the
result matrix.

## References

Legendre, P. and Legendre, L. (2012) *Numerical Ecology*. 3rd English
ed. Elsevier.

ter Braak, C.J.F. (1984–): CANOCO – a FORTRAN program for *cano*nical
*c*ommunity *o*rdination by \[partial\] \[detrended\] \[canonical\]
correspondence analysis, principal components analysis and redundancy
analysis. *TNO Inst. of Applied Computer Sci., Stat. Dept. Wageningen,
The Netherlands*.

## Author

Jari Oksanen

## Examples

``` r
if (FALSE) { # \dontrun{

data(varespec, varechem)
mod <- cca(varespec ~ Al + P + K, varechem)
## leverage
hatvalues(mod)
plot(hatvalues(mod), type = "h")
## ordination plot with leverages: points with high leverage have
## similar LC and WA scores
plot(mod, type = "n")
ordispider(mod)       # segment from LC to WA scores
points(mod, dis="si", cex=5*hatvalues(mod), pch=21, bg=2) # WA scores
text(mod, dis="bp", col=4)

## deviation and influence
head(rstandard(mod))
head(cooks.distance(mod))
tabasco(cooks.distance(mod), site.ind = order(hatvalues(mod)))
tabasco(cooks.distance(mod, type="canoco"), site.ind = order(hatvalues(mod)))

## Influence measures from lm
y <- decostand(varespec, "chi.square") # needed in cca
y1 <- with(y, Cladstel)         # take one species for lm
lmod1 <- lm(y1 ~ Al + P + K, varechem, weights = rowSums(varespec))
## numerically identical within 2e-15
all(abs(cooks.distance(lmod1) - cooks.distance(mod)[, "Cladstel"]) < 1e-8)

## t-values of regression coefficients based on type = "canoco"
## residuals
coef(mod)
tval <- coef(mod)/sqrt(diag(vcov(mod, type = "canoco")))
tval
## P-values
zapsmall(2 * pt(abs(tval), df.residual(mod), lower.tail=FALSE))
plot(mod, scaling = "sites", display = c("lc", "reg"))
title(main = "Linear Combination and Regression Scores")
} # }
```
