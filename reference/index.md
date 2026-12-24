# Package index

## Tidy API & Backend (vrs\_\*)

Pipe-friendly, tibble-returning helpers and zero-conflict `vrs_*` API
wrappers backed by the `vegan_rs` Rust static library.

- [`vrs_backend()`](https://paulesantos.github.io/veganrs/reference/vrs_backend.md)
  : Report veganrs backend and version information

- [`vrs_dist()`](https://paulesantos.github.io/veganrs/reference/vrs_dist.md)
  : Tidy community dissimilarity table (veganrs)

- [`vrs_tidy_dist()`](https://paulesantos.github.io/veganrs/reference/vrs_tidy_dist.md)
  : Convert a dist object into a long tibble (veganrs)

- [`vrs_diversity()`](https://paulesantos.github.io/veganrs/reference/vrs_diversity.md)
  : Tidy diversity metrics (veganrs)

- [`vrs_specnumber()`](https://paulesantos.github.io/veganrs/reference/vrs_specnumber.md)
  : Tidy species richness (veganrs)

- [`vrs_scores()`](https://paulesantos.github.io/veganrs/reference/vrs_scores.md)
  : Tidy ordination scores (veganrs)

- [`vrs_eigenvals()`](https://paulesantos.github.io/veganrs/reference/vrs_eigenvals.md)
  : Tidy eigenvalues table (veganrs)

- [`vrs_anova()`](https://paulesantos.github.io/veganrs/reference/vrs_api.md)
  :

  Prefixed zero-conflict API wrappers (`vrs_*`)

## Tidy Model Methods (generics)

`broom`-style
[`tidy()`](https://generics.r-lib.org/reference/tidy.html),
[`glance()`](https://generics.r-lib.org/reference/glance.html), and
[`augment()`](https://generics.r-lib.org/reference/augment.html) S3
methods for `vrs_*` ordination and hypothesis-testing objects.

- [`reexports`](https://paulesantos.github.io/veganrs/reference/reexports.md)
  [`tidy`](https://paulesantos.github.io/veganrs/reference/reexports.md)
  [`glance`](https://paulesantos.github.io/veganrs/reference/reexports.md)
  [`augment`](https://paulesantos.github.io/veganrs/reference/reexports.md)
  : Objects exported from other packages

## Dissimilarity & Graphs (Rust-accelerated)

Core dissimilarity and graph traversal routines backed by the `vegan_rs`
Rust static library.

- [`vegdist()`](https://paulesantos.github.io/veganrs/reference/vegdist.md)
  : Dissimilarity Indices for Community Ecologists
- [`avgdist()`](https://paulesantos.github.io/veganrs/reference/avgdist.md)
  : Averaged Subsampled Dissimilarity Matrices
- [`designdist()`](https://paulesantos.github.io/veganrs/reference/designdist.md)
  [`designdist2()`](https://paulesantos.github.io/veganrs/reference/designdist.md)
  [`chaodist()`](https://paulesantos.github.io/veganrs/reference/designdist.md)
  : Design your own Dissimilarities
- [`stepacross()`](https://paulesantos.github.io/veganrs/reference/stepacross.md)
  : Stepacross as Flexible Shortest Paths or Extended Dissimilarities
- [`distconnected()`](https://paulesantos.github.io/veganrs/reference/distconnected.md)
  [`no.shared()`](https://paulesantos.github.io/veganrs/reference/distconnected.md)
  : Connectedness of Dissimilarities
- [`spantree()`](https://paulesantos.github.io/veganrs/reference/spantree.md)
  [`as.hclust(`*`<spantree>`*`)`](https://paulesantos.github.io/veganrs/reference/spantree.md)
  [`cophenetic(`*`<spantree>`*`)`](https://paulesantos.github.io/veganrs/reference/spantree.md)
  [`spandepth()`](https://paulesantos.github.io/veganrs/reference/spantree.md)
  [`plot(`*`<spantree>`*`)`](https://paulesantos.github.io/veganrs/reference/spantree.md)
  [`lines(`*`<spantree>`*`)`](https://paulesantos.github.io/veganrs/reference/spantree.md)
  : Minimum Spanning Tree
- [`raupcrick()`](https://paulesantos.github.io/veganrs/reference/raupcrick.md)
  : Raup-Crick Dissimilarity with Unequal Sampling Densities of Species

## Ordination

Unconstrained and constrained ordination methods for community matrices.

- [`cca()`](https://paulesantos.github.io/veganrs/reference/cca.md)
  [`ca()`](https://paulesantos.github.io/veganrs/reference/cca.md)
  [`rda()`](https://paulesantos.github.io/veganrs/reference/cca.md)
  [`pca()`](https://paulesantos.github.io/veganrs/reference/cca.md) :
  \[Partial\] \[Constrained\] Correspondence Analysis and Redundancy
  Analysis
- [`dbrda()`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
  [`capscale()`](https://paulesantos.github.io/veganrs/reference/dbrda.md)
  [`pco()`](https://paulesantos.github.io/veganrs/reference/dbrda.md) :
  Principal Coordinates Analysis and \[Partial\] Distance-based
  Redundancy Analysis
- [`decorana()`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  [`plot(`*`<decorana>`*`)`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  [`text(`*`<decorana>`*`)`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  [`points(`*`<decorana>`*`)`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  [`scores(`*`<decorana>`*`)`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  [`downweight()`](https://paulesantos.github.io/veganrs/reference/decorana.md)
  : Detrended Correspondence Analysis and Basic Reciprocal Averaging
- [`metaMDS()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`plot(`*`<metaMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`points(`*`<metaMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`text(`*`<metaMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`scores(`*`<metaMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`metaMDSdist()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`metaMDSiter()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`initMDS()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`postMDS()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  [`metaMDSredist()`](https://paulesantos.github.io/veganrs/reference/metaMDS.md)
  : Nonmetric Multidimensional Scaling with Stable Solution from Random
  Starts, Axis Scaling and Species Scores
- [`monoMDS()`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  [`scores(`*`<monoMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  [`plot(`*`<monoMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  [`points(`*`<monoMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  [`text(`*`<monoMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/monoMDS.md)
  : Global and Local Non-metric Multidimensional Scaling and Linear and
  Hybrid Scaling
- [`envfit()`](https://paulesantos.github.io/veganrs/reference/envfit.md)
  [`plot(`*`<envfit>`*`)`](https://paulesantos.github.io/veganrs/reference/envfit.md)
  [`scores(`*`<envfit>`*`)`](https://paulesantos.github.io/veganrs/reference/envfit.md)
  [`` `names<-`( ``*`<envfit>`*`)`](https://paulesantos.github.io/veganrs/reference/envfit.md)
  [`vectorfit()`](https://paulesantos.github.io/veganrs/reference/envfit.md)
  [`factorfit()`](https://paulesantos.github.io/veganrs/reference/envfit.md)
  : Fits an Environmental Vector or Factor onto an Ordination
- [`varpart()`](https://paulesantos.github.io/veganrs/reference/varpart.md)
  [`summary(`*`<varpart>`*`)`](https://paulesantos.github.io/veganrs/reference/varpart.md)
  [`plot(`*`<varpart>`*`)`](https://paulesantos.github.io/veganrs/reference/varpart.md)
  [`plot(`*`<varpart234>`*`)`](https://paulesantos.github.io/veganrs/reference/varpart.md)
  [`showvarparts()`](https://paulesantos.github.io/veganrs/reference/varpart.md)
  : Partition the Variation of Community Matrix by 2, 3, or 4
  Explanatory Matrices
- [`scores()`](https://paulesantos.github.io/veganrs/reference/scores.md)
  : Get Species or Site Scores from an Ordination
- [`eigenvals()`](https://paulesantos.github.io/veganrs/reference/eigenvals.md)
  [`summary(`*`<eigenvals>`*`)`](https://paulesantos.github.io/veganrs/reference/eigenvals.md)
  : Extract Eigenvalues from an Ordination Object

## Hypothesis Testing & Permutations

Multivariate group tests and permutation-based inference.

- [`adonis2()`](https://paulesantos.github.io/veganrs/reference/adonis.md)
  : Permutational Multivariate Analysis of Variance Using Distance
  Matrices
- [`anosim()`](https://paulesantos.github.io/veganrs/reference/anosim.md)
  : Analysis of Similarities
- [`betadisper()`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`anova(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`scores(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`eigenvals(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`plot(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`boxplot(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`TukeyHSD(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`print(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  [`betadistances()`](https://paulesantos.github.io/veganrs/reference/betadisper.md)
  : Multivariate homogeneity of groups dispersions (variances)
- [`mantel()`](https://paulesantos.github.io/veganrs/reference/mantel.md)
  [`mantel.partial()`](https://paulesantos.github.io/veganrs/reference/mantel.md)
  [`summary(`*`<mantel>`*`)`](https://paulesantos.github.io/veganrs/reference/mantel.md)
  : Mantel and Partial Mantel Tests for Dissimilarity Matrices
- [`mantel.correlog()`](https://paulesantos.github.io/veganrs/reference/mantel.correlog.md)
  [`plot(`*`<mantel.correlog>`*`)`](https://paulesantos.github.io/veganrs/reference/mantel.correlog.md)
  : Mantel Correlogram
- [`mrpp()`](https://paulesantos.github.io/veganrs/reference/mrpp.md)
  [`meandist()`](https://paulesantos.github.io/veganrs/reference/mrpp.md)
  [`summary(`*`<mrpp>`*`)`](https://paulesantos.github.io/veganrs/reference/mrpp.md)
  [`summary(`*`<meandist>`*`)`](https://paulesantos.github.io/veganrs/reference/mrpp.md)
  [`plot(`*`<meandist>`*`)`](https://paulesantos.github.io/veganrs/reference/mrpp.md)
  : Multi Response Permutation Procedure and Mean Dissimilarity Matrix
- [`anova(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
  [`permutest()`](https://paulesantos.github.io/veganrs/reference/anova.cca.md)
  : Permutation Test for Constrained Correspondence Analysis, Redundancy
  Analysis and Constrained Analysis of Principal Coordinates
- [`procrustes()`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`summary(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`plot(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`points(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`text(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`lines(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`residuals(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`fitted(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`predict(`*`<procrustes>`*`)`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  [`protest()`](https://paulesantos.github.io/veganrs/reference/procrustes.md)
  : Procrustes Rotation of Two Configurations and PROTEST
- [`permustats()`](https://paulesantos.github.io/veganrs/reference/permustats.md)
  [`summary(`*`<permustats>`*`)`](https://paulesantos.github.io/veganrs/reference/permustats.md)
  [`density(`*`<permustats>`*`)`](https://paulesantos.github.io/veganrs/reference/permustats.md)
  [`qqnorm(`*`<permustats>`*`)`](https://paulesantos.github.io/veganrs/reference/permustats.md)
  [`boxplot(`*`<permustats>`*`)`](https://paulesantos.github.io/veganrs/reference/permustats.md)
  [`pairs(`*`<permustats>`*`)`](https://paulesantos.github.io/veganrs/reference/permustats.md)
  : Extract, Analyse and Display Permutation Results

## Diversity & Richness

Alpha, beta, and gamma diversity indices and species accumulation tools.

- [`diversity()`](https://paulesantos.github.io/veganrs/reference/diversity.md)
  [`simpson.unb()`](https://paulesantos.github.io/veganrs/reference/diversity.md)
  [`fisher.alpha()`](https://paulesantos.github.io/veganrs/reference/diversity.md)
  [`specnumber()`](https://paulesantos.github.io/veganrs/reference/diversity.md)
  : Ecological Diversity Indices
- [`rarefy()`](https://paulesantos.github.io/veganrs/reference/rarefy.md)
  [`rrarefy()`](https://paulesantos.github.io/veganrs/reference/rarefy.md)
  [`drarefy()`](https://paulesantos.github.io/veganrs/reference/rarefy.md)
  [`rarecurve()`](https://paulesantos.github.io/veganrs/reference/rarefy.md)
  [`rareslope()`](https://paulesantos.github.io/veganrs/reference/rarefy.md)
  : Rarefaction Species Richness
- [`specpool()`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  [`estimateR()`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  [`specpool2vect()`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  [`poolaccum()`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  [`estaccumR()`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  [`summary(`*`<poolaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  [`plot(`*`<poolaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specpool.md)
  : Extrapolated Species Richness in a Species Pool
- [`specaccum()`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`plot(`*`<specaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`boxplot(`*`<specaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`fitspecaccum()`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`plot(`*`<fitspecaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`predict(`*`<specaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`predict(`*`<fitspecaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  [`specslope()`](https://paulesantos.github.io/veganrs/reference/specaccum.md)
  : Species Accumulation Curves
- [`renyi()`](https://paulesantos.github.io/veganrs/reference/renyi.md)
  [`renyiaccum()`](https://paulesantos.github.io/veganrs/reference/renyi.md)
  [`plot(`*`<renyi>`*`)`](https://paulesantos.github.io/veganrs/reference/renyi.md)
  [`plot(`*`<renyiaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/renyi.md)
  [`lines(`*`<renyiaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/renyi.md)
  [`persp(`*`<renyiaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/renyi.md)
  : Renyi and Hill Diversities and Corresponding Accumulation Curves
- [`tsallis()`](https://paulesantos.github.io/veganrs/reference/tsallis.md)
  [`tsallisaccum()`](https://paulesantos.github.io/veganrs/reference/tsallis.md)
  [`persp(`*`<tsallisaccum>`*`)`](https://paulesantos.github.io/veganrs/reference/tsallis.md)
  : Tsallis Diversity and Corresponding Accumulation Curves
- [`fisherfit()`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`prestonfit()`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`prestondistr()`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`plot(`*`<prestonfit>`*`)`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`lines(`*`<prestonfit>`*`)`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`veiledspec()`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`as.fisher()`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`plot(`*`<fisher>`*`)`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`as.preston()`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`plot(`*`<preston>`*`)`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  [`lines(`*`<preston>`*`)`](https://paulesantos.github.io/veganrs/reference/fisherfit.md)
  : Fit Fisher's Logseries and Preston's Lognormal Model to Abundance
  Data
- [`betadiver()`](https://paulesantos.github.io/veganrs/reference/betadiver.md)
  [`plot(`*`<betadiver>`*`)`](https://paulesantos.github.io/veganrs/reference/betadiver.md)
  [`scores(`*`<betadiver>`*`)`](https://paulesantos.github.io/veganrs/reference/betadiver.md)
  : Indices of beta Diversity

## Standardization & Data

Transformations, standardizations, and built-in community datasets.

- [`decostand()`](https://paulesantos.github.io/veganrs/reference/decostand.md)
  [`wisconsin()`](https://paulesantos.github.io/veganrs/reference/decostand.md)
  [`decobackstand()`](https://paulesantos.github.io/veganrs/reference/decostand.md)
  : Standardization Methods for Community Ecology
- [`wascores()`](https://paulesantos.github.io/veganrs/reference/wascores.md)
  [`eigengrad()`](https://paulesantos.github.io/veganrs/reference/wascores.md)
  [`scores(`*`<wascores>`*`)`](https://paulesantos.github.io/veganrs/reference/wascores.md)
  : Weighted Averages Scores for Species
- [`dune`](https://paulesantos.github.io/veganrs/reference/dune.md)
  [`dune.env`](https://paulesantos.github.io/veganrs/reference/dune.md)
  : Vegetation and Environment in Dutch Dune Meadows.
- [`dune.taxon`](https://paulesantos.github.io/veganrs/reference/dune.taxon.md)
  [`dune.phylodis`](https://paulesantos.github.io/veganrs/reference/dune.taxon.md)
  : Taxonomic Classification and Phylogeny of Dune Meadow Species
- [`varechem`](https://paulesantos.github.io/veganrs/reference/varechem.md)
  [`varespec`](https://paulesantos.github.io/veganrs/reference/varechem.md)
  : Vegetation and environment in lichen pastures
- [`BCI`](https://paulesantos.github.io/veganrs/reference/BCI.md)
  [`BCI.env`](https://paulesantos.github.io/veganrs/reference/BCI.md) :
  Barro Colorado Island Tree Counts

## Additional Community Ecology Topics

Additional inherited `vegan` documentation topics (accessible in
`veganrs` via their `vrs_*` prefixed wrappers).

- [`add1(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/add1.cca.md)
  [`drop1(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/add1.cca.md)
  : Add or Drop Single Terms to a Constrained Ordination Model
- [`adipart()`](https://paulesantos.github.io/veganrs/reference/adipart.md)
  [`hiersimu()`](https://paulesantos.github.io/veganrs/reference/adipart.md)
  : Additive Diversity Partitioning and Hierarchical Null Model Testing
- [`beals()`](https://paulesantos.github.io/veganrs/reference/beals.md)
  [`swan()`](https://paulesantos.github.io/veganrs/reference/beals.md) :
  Beals Smoothing and Degree of Absence
- [`bgdispersal()`](https://paulesantos.github.io/veganrs/reference/bgdispersal.md)
  : Coefficients of Biogeographical Dispersal Direction
- [`bioenv()`](https://paulesantos.github.io/veganrs/reference/bioenv.md)
  [`bioenvdist()`](https://paulesantos.github.io/veganrs/reference/bioenv.md)
  : Best Subset of Environmental Variables with Maximum (Rank)
  Correlation with Community Dissimilarities
- [`biplot(`*`<rda>`*`)`](https://paulesantos.github.io/veganrs/reference/biplot.rda.md)
  : PCA biplot
- [`cascadeKM()`](https://paulesantos.github.io/veganrs/reference/cascadeKM.md)
  [`cIndexKM()`](https://paulesantos.github.io/veganrs/reference/cascadeKM.md)
  [`plot(`*`<cascadeKM>`*`)`](https://paulesantos.github.io/veganrs/reference/cascadeKM.md)
  : K-means partitioning using a range of values of K
- [`ordConstrained()`](https://paulesantos.github.io/veganrs/reference/cca.object.md)
  [`ordiYbar()`](https://paulesantos.github.io/veganrs/reference/cca.object.md)
  [`model.frame(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/cca.object.md)
  [`model.matrix(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/cca.object.md)
  [`weights(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/cca.object.md)
  : Result Object from Constrained Ordination
- [`CCorA()`](https://paulesantos.github.io/veganrs/reference/CCorA.md)
  [`biplot(`*`<CCorA>`*`)`](https://paulesantos.github.io/veganrs/reference/CCorA.md)
  : Canonical Correlation Analysis
- [`clamtest()`](https://paulesantos.github.io/veganrs/reference/clamtest.md)
  [`summary(`*`<clamtest>`*`)`](https://paulesantos.github.io/veganrs/reference/clamtest.md)
  [`plot(`*`<clamtest>`*`)`](https://paulesantos.github.io/veganrs/reference/clamtest.md)
  : Multinomial Species Classification Method (CLAM)
- [`commsim()`](https://paulesantos.github.io/veganrs/reference/commsim.md)
  [`make.commsim()`](https://paulesantos.github.io/veganrs/reference/commsim.md)
  [`print(`*`<commsim>`*`)`](https://paulesantos.github.io/veganrs/reference/commsim.md)
  : Create an Object for Null Model Algorithms
- [`contribdiv()`](https://paulesantos.github.io/veganrs/reference/contribdiv.md)
  [`plot(`*`<contribdiv>`*`)`](https://paulesantos.github.io/veganrs/reference/contribdiv.md)
  : Contribution Diversity Approach
- [`deviance(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md)
  [`extractAIC(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/deviance.cca.md)
  : Statistics Resembling Deviance and AIC for Constrained Ordination
- [`dispindmorisita()`](https://paulesantos.github.io/veganrs/reference/dispindmorisita.md)
  : Morisita index of intraspecific aggregation
- [`dispweight()`](https://paulesantos.github.io/veganrs/reference/dispweight.md)
  [`gdispweight()`](https://paulesantos.github.io/veganrs/reference/dispweight.md)
  [`summary(`*`<dispweight>`*`)`](https://paulesantos.github.io/veganrs/reference/dispweight.md)
  : Dispersion-based weighting of species counts
- [`eventstar()`](https://paulesantos.github.io/veganrs/reference/eventstar.md)
  : Scale Parameter at the Minimum of the Tsallis Evenness Profile
- [`goodness()`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md)
  [`inertcomp()`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md)
  [`spenvcor()`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md)
  [`intersetcor()`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md)
  [`vif.cca()`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md)
  [`alias(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/goodness.cca.md)
  : Diagnostic Tools for \[Constrained\] Ordination (CCA, RDA, DCA, CA,
  PCA)
- [`goodness(`*`<monoMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/goodness.metaMDS.md)
  [`goodness(`*`<isoMDS>`*`)`](https://paulesantos.github.io/veganrs/reference/goodness.metaMDS.md)
  [`stressplot()`](https://paulesantos.github.io/veganrs/reference/goodness.metaMDS.md)
  : Goodness of Fit and Shepard Plot for Nonmetric Multidimensional
  Scaling
- [`indpower()`](https://paulesantos.github.io/veganrs/reference/indpower.md)
  : Indicator Power of Species
- [`influence(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`hatvalues(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`rstandard(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`rstudent(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`cooks.distance(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`sigma(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`SSD(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`estVar(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`vcov(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`qr(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  [`df.residual(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/influence.cca.md)
  : Linear Model Diagnostics for Constrained Ordination
- [`isomap()`](https://paulesantos.github.io/veganrs/reference/isomap.md)
  [`isomapdist()`](https://paulesantos.github.io/veganrs/reference/isomap.md)
  [`summary(`*`<isomap>`*`)`](https://paulesantos.github.io/veganrs/reference/isomap.md)
  [`plot(`*`<isomap>`*`)`](https://paulesantos.github.io/veganrs/reference/isomap.md)
  : Isometric Feature Mapping Ordination
- [`kendall.global()`](https://paulesantos.github.io/veganrs/reference/kendall.global.md)
  [`kendall.post()`](https://paulesantos.github.io/veganrs/reference/kendall.global.md)
  : Kendall coefficient of concordance
- [`linestack()`](https://paulesantos.github.io/veganrs/reference/linestack.md)
  : Plots One-dimensional Diagrams without Overwriting Labels
- [`make.cepnames()`](https://paulesantos.github.io/veganrs/reference/make.cepnames.md)
  : Abbreviates a Two-Part Botanical or Zoological Latin Name into
  Character String
- [`MDSaddpoints()`](https://paulesantos.github.io/veganrs/reference/MDSaddpoints.md)
  [`dist2xy()`](https://paulesantos.github.io/veganrs/reference/MDSaddpoints.md)
  : Add New Points to NMDS ordination
- [`MDSrotate()`](https://paulesantos.github.io/veganrs/reference/MDSrotate.md)
  : Rotate First MDS Dimension Parallel to an External Variable
- [`mite`](https://paulesantos.github.io/veganrs/reference/mite.md)
  [`mite.env`](https://paulesantos.github.io/veganrs/reference/mite.md)
  [`mite.pcnm`](https://paulesantos.github.io/veganrs/reference/mite.md)
  [`mite.xy`](https://paulesantos.github.io/veganrs/reference/mite.md) :
  Oribatid Mite Data with Explanatory Variables
- [`MOStest()`](https://paulesantos.github.io/veganrs/reference/MOStest.md)
  [`plot(`*`<MOStest>`*`)`](https://paulesantos.github.io/veganrs/reference/MOStest.md)
  [`fieller.MOStest()`](https://paulesantos.github.io/veganrs/reference/MOStest.md)
  [`profile(`*`<MOStest>`*`)`](https://paulesantos.github.io/veganrs/reference/MOStest.md)
  [`confint(`*`<MOStest>`*`)`](https://paulesantos.github.io/veganrs/reference/MOStest.md)
  : Mitchell-Olds and Shaw Test for the Location of Quadratic Extreme
- [`mso()`](https://paulesantos.github.io/veganrs/reference/mso.md)
  [`msoplot()`](https://paulesantos.github.io/veganrs/reference/mso.md)
  : Functions for performing and displaying a spatial partitioning of
  cca or rda results
- [`multipart()`](https://paulesantos.github.io/veganrs/reference/multipart.md)
  : Multiplicative Diversity Partitioning
- [`nestedchecker()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`nestedn0()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`nesteddisc()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`nestedtemp()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`nestednodf()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`nestedbetasor()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`nestedbetajac()`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`plot(`*`<nestedtemp>`*`)`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  [`plot(`*`<nestednodf>`*`)`](https://paulesantos.github.io/veganrs/reference/nestedtemp.md)
  : Nestedness Indices for Communities of Islands or Patches
- [`nobs(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/nobs.cca.md)
  : Extract the Number of Observations from a vegan Fit.
- [`norwegianShelf`](https://paulesantos.github.io/veganrs/reference/norwegianShelf.md)
  : Norwegian Continental Shelf Macrofauna Data
- [`nullmodel()`](https://paulesantos.github.io/veganrs/reference/nullmodel.md)
  [`print(`*`<nullmodel>`*`)`](https://paulesantos.github.io/veganrs/reference/nullmodel.md)
  [`simulate(`*`<nullmodel>`*`)`](https://paulesantos.github.io/veganrs/reference/nullmodel.md)
  [`update(`*`<nullmodel>`*`)`](https://paulesantos.github.io/veganrs/reference/nullmodel.md)
  [`print(`*`<simmat>`*`)`](https://paulesantos.github.io/veganrs/reference/nullmodel.md)
  [`smbind()`](https://paulesantos.github.io/veganrs/reference/nullmodel.md)
  : Null Model and Simulation
- [`oecosimu()`](https://paulesantos.github.io/veganrs/reference/oecosimu.md)
  [`summary(`*`<oecosimu>`*`)`](https://paulesantos.github.io/veganrs/reference/oecosimu.md)
  [`as.ts(`*`<oecosimu>`*`)`](https://paulesantos.github.io/veganrs/reference/oecosimu.md)
  [`toCoda()`](https://paulesantos.github.io/veganrs/reference/oecosimu.md)
  : Evaluate Statistics with Null Models of Biological Communities
- [`optspace()`](https://paulesantos.github.io/veganrs/reference/optspace.md)
  : optspace: algorithm for matrix reconstruction from a partially
  revealed set
- [`ordiarrows()`](https://paulesantos.github.io/veganrs/reference/ordiarrows.md)
  [`ordisegments()`](https://paulesantos.github.io/veganrs/reference/ordiarrows.md)
  [`ordigrid()`](https://paulesantos.github.io/veganrs/reference/ordiarrows.md)
  : Add Arrows and Line Segments to Ordination Diagrams
- [`ordiArrowTextXY()`](https://paulesantos.github.io/veganrs/reference/ordiArrowTextXY.md)
  [`ordiArrowMul()`](https://paulesantos.github.io/veganrs/reference/ordiArrowTextXY.md)
  : Support Functions for Drawing Vectors
- [`ordihull()`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`ordiellipse()`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`ordibar()`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`ordispider()`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`ordicluster()`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`summary(`*`<ordihull>`*`)`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`summary(`*`<ordiellipse>`*`)`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`ordiareatest()`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  [`summary(`*`<ordiareatest>`*`)`](https://paulesantos.github.io/veganrs/reference/ordihull.md)
  : Display Groups or Factor Levels in Ordination Diagrams
- [`ordilabel()`](https://paulesantos.github.io/veganrs/reference/ordilabel.md)
  : Add Text on Non-transparent Label to an Ordination Plot.
- [`ordiplot()`](https://paulesantos.github.io/veganrs/reference/ordiplot.md)
  [`points(`*`<ordiplot>`*`)`](https://paulesantos.github.io/veganrs/reference/ordiplot.md)
  [`text(`*`<ordiplot>`*`)`](https://paulesantos.github.io/veganrs/reference/ordiplot.md)
  [`identify(`*`<ordiplot>`*`)`](https://paulesantos.github.io/veganrs/reference/ordiplot.md)
  : Alternative plot and identify Functions for Ordination
- [`ordipointlabel()`](https://paulesantos.github.io/veganrs/reference/ordipointlabel.md)
  [`plot(`*`<ordipointlabel>`*`)`](https://paulesantos.github.io/veganrs/reference/ordipointlabel.md)
  : Ordination Plots with Points and Optimized Locations for Text
- [`ordistep()`](https://paulesantos.github.io/veganrs/reference/ordistep.md)
  [`ordiR2step()`](https://paulesantos.github.io/veganrs/reference/ordistep.md)
  : Choose a Model by Permutation Tests in Constrained Ordination
- [`ordisurf()`](https://paulesantos.github.io/veganrs/reference/ordisurf.md)
  [`calibrate(`*`<ordisurf>`*`)`](https://paulesantos.github.io/veganrs/reference/ordisurf.md)
  [`plot(`*`<ordisurf>`*`)`](https://paulesantos.github.io/veganrs/reference/ordisurf.md)
  : Fit and Plot Smooth Surfaces of Variables on Ordination.
- [`orditorp()`](https://paulesantos.github.io/veganrs/reference/orditorp.md)
  : Add Text or Points to Ordination Plots
- [`pcnm()`](https://paulesantos.github.io/veganrs/reference/pcnm.md) :
  Principal Coordinates of Neighbourhood Matrix
- [`permatfull()`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`permatswap()`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`print(`*`<permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`summary(`*`<permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`print(`*`<summary.permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`plot(`*`<permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`lines(`*`<permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`as.ts(`*`<permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  [`toCoda(`*`<permat>`*`)`](https://paulesantos.github.io/veganrs/reference/permatfull.md)
  : Matrix Permutation Algorithms for Presence-Absence and Count Data
- [`permutations`](https://paulesantos.github.io/veganrs/reference/permutations.md)
  : Permutation tests in Vegan
- [`permutest(`*`<betadisper>`*`)`](https://paulesantos.github.io/veganrs/reference/permutest.betadisper.md)
  : Permutation test of multivariate homogeneity of groups dispersions
  (variances)
- [`plot(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  [`text(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  [`points(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  [`scores(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  [`scores(`*`<rda>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  [`summary(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  [`labels(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/plot.cca.md)
  : Plot or Extract Results of Constrained Correspondence Analysis or
  Redundancy Analysis
- [`prc()`](https://paulesantos.github.io/veganrs/reference/prc.md)
  [`summary(`*`<prc>`*`)`](https://paulesantos.github.io/veganrs/reference/prc.md)
  [`plot(`*`<prc>`*`)`](https://paulesantos.github.io/veganrs/reference/prc.md)
  : Principal Response Curves for Treatments with Repeated Observations
- [`fitted(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`fitted(`*`<capscale>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`residuals(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`predict(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`predict(`*`<rda>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`predict(`*`<dbrda>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`predict(`*`<decorana>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`calibrate()`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  [`coef(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/predict.cca.md)
  : Prediction Tools for \[Constrained\] Ordination (CCA, RDA, DCA, CA,
  PCA)
- [`pyrifos`](https://paulesantos.github.io/veganrs/reference/pyrifos.md)
  : Response of Aquatic Invertebrates to Insecticide Treatment
- [`radfit()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`rad.null()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`rad.preempt()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`rad.lognormal()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`rad.zipf()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`rad.zipfbrot()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`predict(`*`<radline>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`plot(`*`<radfit>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`plot(`*`<radfit.frame>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`plot(`*`<radline>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`radlattice()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`lines(`*`<radfit>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`points(`*`<radfit>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`as.rad()`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  [`plot(`*`<rad>`*`)`](https://paulesantos.github.io/veganrs/reference/radfit.md)
  : Rank – Abundance or Dominance / Diversity Models
- [`rankindex()`](https://paulesantos.github.io/veganrs/reference/rankindex.md)
  : Compares Dissimilarity Indices for Gradient Detection
- [`read.cep()`](https://paulesantos.github.io/veganrs/reference/read.cep.md)
  : Reads a CEP (Canoco) data file
- [`reorder(`*`<hclust>`*`)`](https://paulesantos.github.io/veganrs/reference/reorder.hclust.md)
  [`rev(`*`<hclust>`*`)`](https://paulesantos.github.io/veganrs/reference/reorder.hclust.md)
  [`scores(`*`<hclust>`*`)`](https://paulesantos.github.io/veganrs/reference/reorder.hclust.md)
  [`cutreeord()`](https://paulesantos.github.io/veganrs/reference/reorder.hclust.md)
  : Reorder a Hierarchical Clustering Tree
- [`RsquareAdj()`](https://paulesantos.github.io/veganrs/reference/RsquareAdj.md)
  : Adjusted R-square
- [`screeplot(`*`<cca>`*`)`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md)
  [`screeplot(`*`<decorana>`*`)`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md)
  [`screeplot(`*`<prcomp>`*`)`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md)
  [`screeplot(`*`<princomp>`*`)`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md)
  [`bstick()`](https://paulesantos.github.io/veganrs/reference/screeplot.cca.md)
  : Screeplots for Ordination Results and Broken Stick Distributions
- [`simper()`](https://paulesantos.github.io/veganrs/reference/simper.md)
  [`summary(`*`<simper>`*`)`](https://paulesantos.github.io/veganrs/reference/simper.md)
  : Similarity Percentages
- [`simulate(`*`<rda>`*`)`](https://paulesantos.github.io/veganrs/reference/simulate.rda.md)
  : Simulate Responses with Gaussian Error or Permuted Residuals for
  Constrained Ordination
- [`sipoo`](https://paulesantos.github.io/veganrs/reference/sipoo.md)
  [`sipoo.map`](https://paulesantos.github.io/veganrs/reference/sipoo.md)
  : Birds in the Archipelago of Sipoo (Sibbo and Borgå)
- [`sppscores()`](https://paulesantos.github.io/veganrs/reference/sppscores.md)
  [`` `sppscores<-`() ``](https://paulesantos.github.io/veganrs/reference/sppscores.md)
  : Add or Replace Species Scores in Distance-Based Ordination
- [`SSarrhenius()`](https://paulesantos.github.io/veganrs/reference/SSarrhenius.md)
  [`SSgleason()`](https://paulesantos.github.io/veganrs/reference/SSarrhenius.md)
  [`SSgitay()`](https://paulesantos.github.io/veganrs/reference/SSarrhenius.md)
  [`SSlomolino()`](https://paulesantos.github.io/veganrs/reference/SSarrhenius.md)
  : Self-Starting nls Species-Area Models
- [`stressplot(`*`<wcmdscale>`*`)`](https://paulesantos.github.io/veganrs/reference/stressplot.wcmdscale.md)
  : Display Ordination Distances Against Observed Distances in
  Eigenvector Ordinations
- [`taxondive()`](https://paulesantos.github.io/veganrs/reference/taxondive.md)
  [`taxa2dist()`](https://paulesantos.github.io/veganrs/reference/taxondive.md)
  : Indices of Taxonomic Diversity and Distinctness
- [`tolerance()`](https://paulesantos.github.io/veganrs/reference/tolerance.md)
  : Species tolerances and sample heterogeneities.
- [`treedive()`](https://paulesantos.github.io/veganrs/reference/treedive.md)
  [`treeheight()`](https://paulesantos.github.io/veganrs/reference/treedive.md)
  [`treedist()`](https://paulesantos.github.io/veganrs/reference/treedive.md)
  : Functional Diversity and Community Distances from Species Trees
- [`vegan-deprecated`](https://paulesantos.github.io/veganrs/reference/vegan-deprecated.md)
  : Deprecated Functions in vegan package
- [`ordiParseFormula()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`ordiTerminfo()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`ordiNAexclude()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`ordiNApredict()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`ordiArgAbsorber()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`centroids.cca()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`getPermuteMatrix()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`howHead()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`pasteCall()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`veganCovEllipse()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`veganMahatrans()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`hierParseFormula()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`GowerDblcen()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`addLingoes()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  [`addCailliez()`](https://paulesantos.github.io/veganrs/reference/vegan-internal.md)
  : Internal vegan functions
- [`veganrs-package`](https://paulesantos.github.io/veganrs/reference/vegan-package.md)
  [`veganrs`](https://paulesantos.github.io/veganrs/reference/vegan-package.md)
  [`vegan`](https://paulesantos.github.io/veganrs/reference/vegan-package.md)
  : Community Ecology Package: Ordination, Diversity and Dissimilarities
- [`vegemite()`](https://paulesantos.github.io/veganrs/reference/vegemite.md)
  [`tabasco()`](https://paulesantos.github.io/veganrs/reference/vegemite.md)
  [`coverscale()`](https://paulesantos.github.io/veganrs/reference/vegemite.md)
  : Display Compact Ordered Community Tables
- [`wcmdscale()`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md)
  [`plot(`*`<wcmdscale>`*`)`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md)
  [`scores(`*`<wcmdscale>`*`)`](https://paulesantos.github.io/veganrs/reference/wcmdscale.md)
  : Weighted Classical (Metric) Multidimensional Scaling
