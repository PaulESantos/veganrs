# Objects exported from other packages

These objects are imported from generics and re-exported by veganrs for
tidyverse compatibility:

- [`tidy`](https://generics.r-lib.org/reference/tidy.html):

  Summarize model components into a tibble (`vrs_cca`, `vrs_metaMDS`,
  `vrs_monoMDS`, `vrs_decorana`, `vrs_anosim`, `vrs_mantel`,
  `vrs_envfit`, `vrs_specpool`).

- [`glance`](https://generics.r-lib.org/reference/glance.html):

  Summarize model-level statistics in a single-row tibble (`vrs_cca`,
  `vrs_metaMDS`, `vrs_monoMDS`, `vrs_decorana`, `vrs_anosim`,
  `vrs_mantel`).

- [`augment`](https://generics.r-lib.org/reference/augment.html):

  Add ordination scores to an existing data frame or tibble (`vrs_cca`,
  `vrs_metaMDS`).
