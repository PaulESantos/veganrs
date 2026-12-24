# Extract the Number of Observations from a vegan Fit.

Extract the number of ‘observations’ from a vegan model fit.

## Usage

``` r
# S3 method for class 'cca'
nobs(object, ...)
```

## Arguments

- object:

  A fitted model object.

- ...:

  Further arguments to be passed to methods.

## Details

Function `nobs` is generic in R, and vegan provides methods for objects
from
[`betadisper`](https://paulesantos.github.io/veganrs/reference/betadisper.md),
[`cca`](https://paulesantos.github.io/veganrs/reference/cca.md) and
other related methods,
[`CCorA`](https://paulesantos.github.io/veganrs/reference/CCorA.md),
[`decorana`](https://paulesantos.github.io/veganrs/reference/decorana.md),
[`isomap`](https://paulesantos.github.io/veganrs/reference/isomap.md),
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md),
[`pcnm`](https://paulesantos.github.io/veganrs/reference/pcnm.md),
[`procrustes`](https://paulesantos.github.io/veganrs/reference/procrustes.md),
[`radfit`](https://paulesantos.github.io/veganrs/reference/radfit.md),
[`varpart`](https://paulesantos.github.io/veganrs/reference/varpart.md)
and
[`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md).

## Value

A single number, normally an integer, giving the number of observations.

## Author

Jari Oksanen
