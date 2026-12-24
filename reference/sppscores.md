# Add or Replace Species Scores in Distance-Based Ordination

Distance-based ordination
([`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md),
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md),
[`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md))
has no information on species, but some methods may add species scores
if community data were available. However, the species scores may be
missing (and they always are in
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) and
[`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md)),
or they may not have a close relation to used dissimilarity index. This
function will add the species scores or replace the existing species
scores in distance-based methods.

## Usage

``` r
sppscores(object)
sppscores(object) <- value
```

## Arguments

- object:

  Ordination result from
  [`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
  [`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
  [`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md),
  [`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md),
  [`pco`](https://paulesantos.github.io/veganrs/reference/dbrda.md) or
  [`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md).

- value:

  Community data to find the species scores.

## Details

Distances have no information on species (columns, variables), and hence
distance-based ordination has no information on species scores. However,
the species scores can be added as supplementary information after the
analysis to help the interpretation of results. Some ordination methods
([`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md))
can supplement the species scores during the analysis if community data
were available in the analysis.

In
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
the species scores are found by projecting the community data to site
ordination (linear combination scores), and the scores are accurate if
the analysis used Euclidean distances. If the dissimilarity index can be
expressed as Euclidean distances of transformed data (for instance,
Chord and Hellinger Distances), the species scores based on transformed
data will be accurate, but the function still finds the dissimilarities
with untransformed data. Usually community dissimilarities differ in two
significant ways from Euclidean distances: They are bound to maximum 1,
and they use absolute differences instead of squared differences. In
such cases, it may be better to use species scores that are transformed
so that their Euclidean distances have a good linear relation to used
dissimilarities. It is often useful to standardize data so that each row
has unit total, and perform squareroot transformation to damp down the
effect of squared differences (see Examples).

Functions
[`dbrda`](https://paulesantos.github.io/veganrs/reference/dbrda.md) and
[`wcmdscale`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md)
never find the species scores, but they mathematically similar to
[`capscale`](https://paulesantos.github.io/veganrs/reference/dbrda.md),
and similar rules should be followed when supplementing the species
scores.

Functions for species scores in
[`metaMDS`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
and
[`monoMDS`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
use weighted averages
([`wascores`](https://paulesantos.github.io/veganrs/reference/wascores.md))
to find the species scores. These have better relationship with most
dissimilarities than the projection scores used in metric ordination,
but similar transformation of the community data should be used both in
dissimilarities and in species scores.

## Value

Replacement function adds the species scores or replaces the old scores
in the ordination object. Accessor function `sppscores` is not
implemented (yet).

## Author

Jari Oksanen

## See also

Function
[`envfit`](https://paulesantos.github.io/veganrs/reference/envfit.md)
finds similar scores, but based on correlations. The species scores for
non-metric ordination use
[`wascores`](https://paulesantos.github.io/veganrs/reference/wascores.md)
which can also used directly on any ordination result.

## Examples

``` r
if (FALSE) { # \dontrun{
data(BCI, BCI.env)
mod <- dbrda(vegdist(BCI) ~ Habitat, BCI.env)
## add species scores
sppscores(mod) <- BCI
## Euclidean distances of BCI differ from used dissimilarity
plot(vegdist(BCI), dist(BCI))
## more linear relationship
plot(vegdist(BCI), dist(decostand(BCI, "hellinger")))
## better species scores
sppscores(mod) <- decostand(BCI, "hellinger")
} # }
```
