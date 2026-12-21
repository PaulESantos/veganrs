# veganrs: Tidy & Rust-Accelerated Community Ecology

**veganrs** modernizes the classic [**vegan**](https://github.com/vegandevs/vegan)
package by combining two core upgrades while remaining backward-compatible and
coexisting cleanly alongside CRAN `vegan`:

1. **Tidyverse design principles**: pipe-friendly (`|>`) functions with the
   `vrs_` prefix returning type-stable `tibble` outputs in `snake_case`, plus
   `generics::tidy()`, `generics::glance()`, and `generics::augment()` S3
   methods.
2. **Rust-accelerated native backend**: performance-critical C kernels are
   ported to a zero-dependency Rust `staticlib` (`src/rust/vegan_rs`) exposed
   through a stable C-ABI.

## Native Backend Status (Phase 1)

| Kernel | Original Source | Status |
| :--- | :--- | :--- |
| Dissimilarity indices (`vegdist`, `minterms`, `chaoterms`) | `src/vegdist.c` | **Rust** (`src/rust/src/vegdist.rs`) |
| Factor goodness-of-fit & weighted centering | `src/goffactor.c` | **Rust** (`src/rust/src/goffactor.rs`) |
| Point-in-polygon (`pnpoly`) | `src/pnpoly.c` | **Rust** (`src/rust/src/pnpoly.rs`) |
| CEP sparse conversion (`data2hill`) | `src/data2hill.c` | **Rust** (`src/rust/src/data2hill.rs`) |
| Graph traversal (`stepacross`, `stepabyss`, Dijkstra, Prim) | `src/stepacross.c` | **Rust** (`src/rust/src/stepacross.rs`) |
| Permutation F-statistics, QR, SVD & eigen | `src/getF.c` | **Rust** (`src/rust/src/get_f.rs`) |
| Null models / nestedness & rarefaction | `src/nestedness.c` | **Rust** (`src/rust/src/nestedness.rs`) |
| `decorana` & `monoMDS` | `src/decorana.f`, `src/monoMDS.f` | **Rust** (`decorana.rs`, `monomds.rs`) |

## Requirements

- **R** `>= 4.1.0`
- **Rust toolchain** (`rustc` and `cargo`) for compiling `src/rust`
- **GNU make** (and Rtools on Windows)

## Installation

From a local clone:

```r
# Using base R
system("R CMD INSTALL .")

# Or using devtools / pak
devtools::install()
```

## Quick Start

```r
library(veganrs)

# Confirm active native backend
vrs_backend()

data(dune, package = "veganrs")
data(dune.env, package = "veganrs")

# Pipe-friendly diversity & richness (tibble output)
dune |>
  vrs_diversity(index = "shannon")

dune |>
  vrs_specnumber()

# Rust-accelerated Bray-Curtis dissimilarities as a long tibble
dune |>
  vrs_dist(method = "bray", as_tibble = TRUE)

# Constrained ordination with tidy(), glance(), and augment()
ord <- rda(dune ~ Management + Moisture, data = dune.env)
glance(ord)
vrs_eigenvals(ord)
augment(ord, data = dune.env, choices = 1:2)
```

## Articles & Benchmarks

- **Getting Started**: Tidy workflow with `vrs_*` helpers and `generics` methods
  (`vignettes/veganrs-tidy-workflow.Rmd`)
- **Advanced Ordination & PERMANOVA**: RDA, CCA, dbRDA, and restricted
  permutations with `permute::how()` inspired by
  [`gavinsimpson/esa-advanced-vegan`](https://github.com/gavinsimpson/esa-advanced-vegan)
  (`vignettes/veganrs-advanced-ordination.Rmd`)
- **Benchmark**: Reproducible speed and numerical-equivalence comparison between
  classic `vegan` (C) and `veganrs` (Rust) (`vignettes/veganrs-benchmark.Rmd`)

## Building the Website Locally

```r
pkgdown::build_site()
```

## License & Attribution

Licensed under **GPL-2**. Derived from **vegan** by Jari Oksanen, Gavin L.
Simpson, and all original `vegan` contributors (see `DESCRIPTION`).
