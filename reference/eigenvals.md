# Extract Eigenvalues from an Ordination Object

Function extracts eigenvalues from an object that has them. Many
multivariate methods return such objects.

## Usage

``` r
eigenvals(x, ...)
# S3 method for class 'cca'
eigenvals(x, model = c("all", "unconstrained", "constrained"),
          constrained = NULL, ...)
# S3 method for class 'decorana'
eigenvals(x, kind = c("additive", "axiswise", "decorana"),
           ...)
# S3 method for class 'eigenvals'
summary(object, ...)
```

## Arguments

- x:

  An object from which to extract eigenvalues.

- object:

  An `eigenvals` result object.

- model:

  Which eigenvalues to return for objects that inherit from class
  `"cca"` only.

- constrained:

  Return only constrained eigenvalues. Deprecated as of vegan 2.5-0. Use
  `model` instead.

- kind:

  Kind of eigenvalues returned for
  [`decorana`](https://paulesantos.github.io/veganrs/reference/decorana.md).
  Only `"additive"` eigenvalues can be used for reporting importances of
  components in `summary`. `"axiswise"` gives the non-additive
  eigenvalues, and `"decorana"` the decorana values (see
  [`decorana`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  for details).

- ...:

  Other arguments to the functions (usually ignored)

## Details

This is a generic function that has methods for
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md),
[`pcnm`](https://paulesantos.github.io/veganrs/reference/pcnm.md),
[`prcomp`](https://rdrr.io/r/stats/prcomp.html),
[`princomp`](https://rdrr.io/r/stats/princomp.html), `dudi` (of ade4),
and `pca` and `pco` (of labdsv) result objects. The default method also
extracts eigenvalues if the result looks like being from
[`eigen`](https://rdrr.io/r/base/eigen.html) or
[`svd`](https://rdrr.io/r/base/svd.html). Functions
[`prcomp`](https://rdrr.io/r/stats/prcomp.html) and
[`princomp`](https://rdrr.io/r/stats/princomp.html) contain square roots
of eigenvalues that all called standard deviations, but `eigenvals`
function returns their squares. Function
[`svd`](https://rdrr.io/r/base/svd.html) contains singular values, but
function `eigenvals` returns their squares. For constrained ordination
methods [`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md) and
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
the function returns the both constrained and unconstrained eigenvalues
concatenated in one vector, but the partial component will be ignored.
However, with argument `constrained = TRUE` only constrained eigenvalues
are returned.

The `summary` of `eigenvals` result returns eigenvalues, proportion
explained and cumulative proportion explained. The result object can
have some negative eigenvalues
([`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md),
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`pcnm`](https://paulesantos.github.io/veganrs/reference/pcnm.md)) which
correspond to imaginary axes of Euclidean mapping of non-Euclidean
distances (Gower 1985). In these case real axes (corresponding to
positive eigenvalues) will "explain" proportion \>1 of total variation,
and negative eigenvalues bring the cumulative proportion to 1.
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
will only find the positive eigenvalues and only these are used in
finding proportions. For
[`decorana`](https://paulesantos.github.io/veganrs/reference/decorana.md)
the importances and cumulative proportions are only reported for
`kind = "additive"`, because other alternatives do not add up to total
inertia of the input data.

## Value

An object of class `"eigenvals"`, which is a vector of eigenvalues.

The `summary` method returns an object of class `"summary.eigenvals"`,
which is a matrix.

## Author

Jari Oksanen.

## References

Gower, J. C. (1985). Properties of Euclidean and non-Euclidean distance
matrices. *Linear Algebra and its Applications* 67, 81–97.

## See also

[`eigen`](https://rdrr.io/r/base/eigen.html),
[`svd`](https://rdrr.io/r/base/svd.html),
[`prcomp`](https://rdrr.io/r/stats/prcomp.html),
[`princomp`](https://rdrr.io/r/stats/princomp.html),
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`rda`](https://paulesantos.github.io/veganrs/reference/cca.md),
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md),
[`cca.object`](https://paulesantos.github.io/veganrs/reference/cca.object.md).

## Examples

``` r
if (FALSE) { # \dontrun{
data(varespec)
data(varechem)
mod <- cca(varespec ~ Al + P + K, varechem)
ev <- eigenvals(mod)
ev
summary(ev)

## choose which eignevalues to return
eigenvals(mod, model = "unconstrained")
} # }
```
