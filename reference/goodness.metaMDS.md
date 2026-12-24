# Goodness of Fit and Shepard Plot for Nonmetric Multidimensional Scaling

Function `goodness` finds goodness of fit measure for points in
nonmetric multidimensional scaling, and function `stressplot` makes a
[`Shepard`](https://rdrr.io/pkg/MASS/man/isoMDS.html) diagram. The
functions can be applied for
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
and for
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
when the analytic engine is `monoMDS` or `isoMDS`.

## Usage

``` r
# S3 method for class 'monoMDS'
goodness(object, ...)
# S3 method for class 'isoMDS'
goodness(object, dis, ...)

stressplot(object, ...)
# S3 method for class 'monoMDS'
stressplot(object, pch, p.col = "blue", l.col = "red", lwd, ...) 
# S3 method for class 'isoMDS'
stressplot(object, dis, pch, p.col = "blue", l.col = "red", 
    lwd = 2, ...)
```

## Arguments

- object:

  A result object from
  [`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md),
  [`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  or [`isoMDS`](https://rdrr.io/pkg/MASS/man/isoMDS.html).

- dis:

  Dissimilarities. This should not be used with
  [`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  or
  [`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md),
  but must be used with when the dissimilarities cannot be reconstructed
  from the result object.

- pch:

  Plotting character for points. Default is dependent on the number of
  points.

- p.col, l.col:

  Point and line colours.

- lwd:

  Line width. For
  [`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  the default is `lwd = 1` if more than two lines are drawn, and
  `lwd = 2` otherwise.

- ...:

  Other parameters to functions, e.g. graphical parameters.

## Details

Function `goodness` finds a goodness of fit statistic for observations
(points). This is defined so that sum of squared values is equal to
squared stress. Large values indicate poor fit.

Function `stressplot` draws a Shepard diagram which is a plot of
ordination distances and monotone or linear fit line against original
dissimilarities. In addition, it displays two correlation-like
statistics on the goodness of fit in the graph. The nonmetric fit is
based on stress \\S\\ and defined as \\R^2 = 1-S^2\\. The “linear fit”
is the squared correlation between fitted values and ordination
distances. For
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md),
the “linear fit” and \\R^2\\ from “stress type 2” are equal.

The functions can be used with
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
when the `engine` is
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
or [`isoMDS`](https://rdrr.io/pkg/MASS/man/isoMDS.html), and for
independent
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md).
The original dissimilarities need not be given for
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
or
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
results, but they must given if the result object has no information to
reconstruct dissmilarities which may be the case with `isoMDS`. The
functions checks that dissimilarities are consistent with current
ordination, and refuses to analyse inconsistent dissimilarities.

## Value

Function `goodness` returns a vector of values. Function `stressplot`
returns invisibly an object with items for original dissimilarities,
ordination distances and fitted values.

## Author

Jari Oksanen.

## See also

[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md),
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md),
[`isoMDS`](https://rdrr.io/pkg/MASS/man/isoMDS.html),
[`Shepard`](https://rdrr.io/pkg/MASS/man/isoMDS.html). Similar diagrams
for eigenvector ordinations can be drawn with
[`stressplot.wcmdscale`](https://paulesantos.github.io/veganrs/reference/stressplot.wcmdscale.md),
[`stressplot.cca`](https://paulesantos.github.io/veganrs/reference/stressplot.wcmdscale.md).

## Examples

``` r
if (FALSE) { # \dontrun{
data(varespec)
mod <- metaMDS(varespec)
stressplot(mod)
gof <- goodness(mod)
gof
plot(mod, display = "sites", type = "n")
points(mod, display = "sites", cex = 2*gof/mean(gof))
} # }
```
