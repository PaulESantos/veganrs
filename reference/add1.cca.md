# Add or Drop Single Terms to a Constrained Ordination Model

Compute all single terms that can be added to or dropped from a
constrained ordination model.

## Usage

``` r
# S3 method for class 'cca'
add1(object, scope,
    test = c("none", "permutation", "parametric"),
    permutations = how(nperm=199), ...)
# S3 method for class 'cca'
drop1(object, scope,
    test = c("none", "permutation", "parametric"),
    permutations = how(nperm=199), ...)
```

## Arguments

- object:

  A constrained ordination object from
  [`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
  [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
  [`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) or
  [`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md).

- scope:

  A formula giving the terms to be considered for adding or dropping;
  see [`add1`](https://rdrr.io/r/stats/add1.html) for details.

- test:

  Should a `"permutation"` or `"parametric"` test be added using
  [`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md).
  Parametric \\F\\-tests can only be used with
  [`rda`](https://paulesantos.github.io/veganrs/reference/cca.md)
  models.

- permutations:

  a list of control values for the permutations as returned by the
  function
  [`how`](https://gavinsimpson.github.io/permute/reference/how.html), or
  the number of permutations required, or a permutation matrix where
  each row gives the permuted indices.

- ...:

  Other arguments passed to
  [`add1.default`](https://rdrr.io/r/stats/add1.html),
  [`drop1.default`](https://rdrr.io/r/stats/add1.html), and
  [`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md).

## Details

With argument `test = "none"` the functions will only call
[`add1.default`](https://rdrr.io/r/stats/add1.html) or
[`drop1.default`](https://rdrr.io/r/stats/add1.html). With other choice
the functions will add test results from
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md),
either a permutation test or a parameteric \\F\\-test (only with
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md) models).
Function `drop1.cca` will call
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
with argument `by = "margin"`. Function `add1.cca` will implement a test
for single term additions that is not directly available in
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md).

Functions are used implicitly in
[`step`](https://rdrr.io/r/stats/step.html),
[`ordiR2step`](https://paulesantos.github.io/veganrs/reference/ordistep.md)
and
[`ordistep`](https://paulesantos.github.io/veganrs/reference/ordistep.md).
The
[`deviance.cca`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md)
and
[`deviance.rda`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md)
used in [`step`](https://rdrr.io/r/stats/step.html) have no firm basis,
and setting argument `test = "permutation"` may help in getting useful
insight into validity of model building. Function
[`ordistep`](https://paulesantos.github.io/veganrs/reference/ordistep.md)
calls alternately `drop1.cca` and `add1.cca` with argument
`test = "permutation"` and selects variables by their permutation
\\P\\-values. Meticulous use of `add1.cca` and `drop1.cca` will allow
more judicious model building.

The default number of `permutations` is set to a low value, because
permutation tests can take a long time. It should be sufficient to give
a impression on the significances of the terms, but higher values of
`permutations` should be used if \\P\\ values really are important.

## Value

Returns a similar object as [`add1`](https://rdrr.io/r/stats/add1.html)
and [`drop1`](https://rdrr.io/r/stats/add1.html).

## Author

Jari Oksanen

## See also

[`add1`](https://rdrr.io/r/stats/add1.html),
[`drop1`](https://rdrr.io/r/stats/add1.html) and
[`anova.cca`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
for basic methods. Functions
[`deviance.cca`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md)
and
[`extractAIC.cca`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md)
are used to produce the other arguments than test results in the output.
`add1` and `drop1` are the basic functions in automatic model building
with [`step`](https://rdrr.io/r/stats/step.html),
[`ordistep`](https://paulesantos.github.io/veganrs/reference/ordistep.md)
and
[`ordiR2step`](https://paulesantos.github.io/veganrs/reference/ordistep.md).

## Examples

``` r
if (FALSE) { # \dontrun{
data(dune, dune.env)

## Automatic model building based on AIC but with permutation tests
step(cca(dune ~  1, dune.env), formula(cca(dune ~ ., dune.env)),
  test="permutation")
## vegan ordistep does the same, but based on P-values
ordistep(cca(dune ~  1, dune.env), cca(dune ~ ., dune.env))

## Manual model building using parametric F test
## define the maximal model for scope
mbig <- rda(dune ~  ., dune.env)
## define an empty model to start with
m0 <- rda(dune ~ 1, dune.env)
## manual selection and updating
add1(m0, scope=formula(mbig), test="parametric")
m0 <- update(m0, . ~ . + Management)
add1(m0, scope=formula(mbig), test="parametric")
m0 <- update(m0, . ~ . + Moisture)
## included variables still significant?
drop1(m0, test="parametric")
add1(m0, scope=formula(mbig), test="parametric")
} # }
```
