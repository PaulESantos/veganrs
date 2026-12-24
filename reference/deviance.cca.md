# Statistics Resembling Deviance and AIC for Constrained Ordination

The functions extract statistics that resemble deviance and AIC from the
result of constrained correspondence analysis
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) or
redundancy analysis
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md). These
functions are rarely needed directly, but they are called by
[`step`](https://rdrr.io/r/stats/step.html) in automatic model building.
Actually,
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) and
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md) do not
have [`AIC`](https://rdrr.io/r/stats/AIC.html) and these functions are
certainly wrong.

## Usage

``` r
# S3 method for class 'cca'
deviance(object, ...)

# S3 method for class 'cca'
extractAIC(fit, scale = 0, k = 2, ...)
```

## Arguments

- object:

  the result of a constrained ordination
  ([`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) or
  [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md)).

- fit:

  fitted model from constrained ordination.

- scale:

  optional numeric specifying the scale parameter of the model, see
  `scale` in [`step`](https://rdrr.io/r/stats/step.html).

- k:

  numeric specifying the "weight" of the *equivalent degrees of freedom*
  (=:`edf`) part in the AIC formula.

- ...:

  further arguments.

## Details

The functions find statistics that resemble
[`deviance`](https://rdrr.io/r/stats/deviance.html) and
[`AIC`](https://rdrr.io/r/stats/AIC.html) in constrained ordination.
Actually, constrained ordination methods do not have a log-Likelihood,
which means that they cannot have AIC and deviance. Therefore you should
not use these functions, and if you use them, you should not trust them.
If you use these functions, it remains as your responsibility to check
the adequacy of the result.

The deviance of
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) is equal
to the Chi-square of the residual data matrix after fitting the
constraints. The deviance of
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md) is
defined as the residual sum of squares. The deviance function of `rda`
is also used for distance-based RDA
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md).
Function `extractAIC` mimics `extractAIC.lm` in translating deviance to
AIC.

There is little need to call these functions directly. However, they are
called implicitly in [`step`](https://rdrr.io/r/stats/step.html)
function used in automatic selection of constraining variables. You
should check the resulting model with some other criteria, because the
statistics used here are unfounded. In particular, the penalty `k` is
not properly defined, and the default `k = 2` is not justified
theoretically. If you have only continuous covariates, the `step`
function will base the model building on magnitude of eigenvalues, and
the value of `k` only influences the stopping point (but the variables
with the highest eigenvalues are not necessarily the most significant in
permutation tests in
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)).
If you also have multi-class factors, the value of `k` will have a
capricious effect in model building. The
[`step`](https://rdrr.io/r/stats/step.html) function will pass arguments
to
[`add1.cca`](https://paulesantos.github.io/veganrs/reference/add1.cca.md)
and
[`drop1.cca`](https://paulesantos.github.io/veganrs/reference/add1.cca.md),
and setting `test = "permutation"` will provide permutation tests of
each deletion and addition which can help in judging the validity of the
model building.

## Value

The `deviance` functions return “deviance”, and `extractAIC` returns
effective degrees of freedom and “AIC”.

## References

Godínez-Domínguez, E. & Freire, J. (2003) Information-theoretic approach
for selection of spatial and temporal models of community organization.
*Marine Ecology Progress Series* **253**, 17–24.

## Author

Jari Oksanen

## Note

These functions are unfounded and untested and they should not be used
directly or implicitly. Moreover, usual caveats in using
[`step`](https://rdrr.io/r/stats/step.html) are very valid.

## See also

[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md),
[`step`](https://rdrr.io/r/stats/step.html),
[`extractAIC`](https://rdrr.io/r/stats/extractAIC.html),
[`add1.cca`](https://paulesantos.github.io/veganrs/reference/add1.cca.md),
[`drop1.cca`](https://paulesantos.github.io/veganrs/reference/add1.cca.md).

## Examples

``` r
if (FALSE) { # \dontrun{
# The deviance of correspondence analysis equals Chi-square
data(dune)
data(dune.env)
chisq.test(dune)
deviance(cca(dune))
# Stepwise selection (forward from an empty model "dune ~ 1")
ord <- cca(dune ~ ., dune.env)
step(cca(dune ~ 1, dune.env), scope = formula(ord))
} # }
```
