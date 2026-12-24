# veganrs: Tidy & Rust-Accelerated Community Ecology

**veganrs** is a Rust-backed implementation of the original
[**vegan**](https://github.com/vegandevs/vegan) community ecology
package. All performance-critical C and Fortran numerical kernels from
classic `vegan` have been reimplemented in a zero-dependency Rust
`staticlib` (`src/rust/vegan_rs`) exposed through a stable C-ABI. All
exported functions and S3 classes use the `vrs_` prefix, so **veganrs**
can be attached alongside CRAN `vegan` with **zero function masking and
zero S3 method collisions**.

In addition to the Rust backend, **veganrs** provides a
tidyverse-friendly API:

1.  **Rust-accelerated native backend**: replaces classic `vegan`
    C/Fortran routines with a zero-dependency Rust static library
    (`src/rust/vegan_rs`) linked via C-ABI.
2.  **Tidyverse design principles**: pipe-friendly (`|>`) functions with
    the `vrs_` prefix returning type-stable `tibble` outputs in
    `snake_case`, plus
    [`generics::tidy()`](https://generics.r-lib.org/reference/tidy.html),
    [`generics::glance()`](https://generics.r-lib.org/reference/glance.html),
    and
    [`generics::augment()`](https://generics.r-lib.org/reference/augment.html)
    S3 methods.

## Native Backend Status

| Kernel | Original Source | Status |
|:---|:---|:---|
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

## Installing Rust

Because `veganrs` compiles its native backend from `src/rust`, you need
a working Rust toolchain (`rustc` and `cargo`) before installing the
package:

- **macOS / Linux**:

  ``` sh
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  ```

- **Windows**: download and run `rustup-init.exe` from
  <https://rustup.rs/>. (Rtools is also required to build R packages
  from source.)

After installation, restart your terminal (or R session) and verify both
tools are available on your `PATH`:

``` sh
rustc --version
cargo --version
```

## Installation

Install directly from GitHub
([`PaulESantos/veganrs`](https://github.com/PaulESantos/veganrs)):

``` r

# Using pak
pak::pak("PaulESantos/veganrs")

# Or using remotes
remotes::install_github("PaulESantos/veganrs")

# Or using devtools
devtools::install_github("PaulESantos/veganrs")
```

## Quick Start

``` r

library(veganrs)
#> Cargando paquete requerido: permute

# Confirm active native backend
vrs_backend()
#> # A tibble: 1 × 4
#>   package version native_backend                   fortran_retained
#>   <chr>   <chr>   <chr>                            <chr>           
#> 1 veganrs 0.1.0   rust (C-ABI staticlib: vegan_rs) none (100% Rust)

data(dune, package = "veganrs")
data(dune.env, package = "veganrs")

# Pipe-friendly diversity & richness (tibble output)
dune |>
  vrs_diversity(index = "shannon")
#> # A tibble: 20 × 3
#>    site  index   value
#>    <chr> <chr>   <dbl>
#>  1 1     shannon  1.44
#>  2 2     shannon  2.25
#>  3 3     shannon  2.19
#>  4 4     shannon  2.43
#>  5 5     shannon  2.54
#>  6 6     shannon  2.35
#>  7 7     shannon  2.47
#>  8 8     shannon  2.43
#>  9 9     shannon  2.49
#> 10 10    shannon  2.40
#> 11 11    shannon  2.11
#> 12 12    shannon  2.11
#> 13 13    shannon  2.10
#> 14 14    shannon  1.86
#> 15 15    shannon  1.98
#> 16 16    shannon  1.96
#> 17 17    shannon  1.88
#> 18 18    shannon  2.08
#> 19 19    shannon  2.13
#> 20 20    shannon  2.05

dune |>
  vrs_specnumber()
#> # A tibble: 20 × 2
#>    site  richness
#>    <chr>    <int>
#>  1 1            5
#>  2 2           10
#>  3 3           10
#>  4 4           13
#>  5 5           14
#>  6 6           11
#>  7 7           13
#>  8 8           12
#>  9 9           13
#> 10 10          12
#> 11 11           9
#> 12 12           9
#> 13 13          10
#> 14 14           7
#> 15 15           8
#> 16 16           8
#> 17 17           7
#> 18 18           9
#> 19 19           9
#> 20 20           8

# Rust-accelerated Bray-Curtis dissimilarities as a long tibble
dune |>
  vrs_dist(method = "bray", as_tibble = TRUE)
#> # A tibble: 190 × 3
#>    item1 item2 distance
#>    <chr> <chr>    <dbl>
#>  1 1     2        0.467
#>  2 1     3        0.448
#>  3 1     4        0.524
#>  4 1     5        0.639
#>  5 1     6        0.636
#>  6 1     7        0.552
#>  7 1     8        0.655
#>  8 1     9        0.6  
#>  9 1     10       0.574
#> 10 1     11       0.56 
#> # ℹ 180 more rows

# Constrained ordination with tidy(), glance(), and augment()
ord <- vrs_rda(dune ~ Management + Moisture, data = dune.env)
glance(ord)
#> # A tibble: 1 × 6
#>   tot_inertia constrained_inertia unconstrained_inertia partial_inertia
#>         <dbl>               <dbl>                 <dbl>           <dbl>
#> 1        84.1                46.4                  37.7               0
#> # ℹ 2 more variables: r_squared <dbl>, method <chr>
vrs_eigenvals(ord)
#> # A tibble: 19 × 4
#>    axis  eigenvalue proportion cumulative
#>    <chr>      <dbl>      <dbl>      <dbl>
#>  1 RDA1      21.6      0.257        0.257
#>  2 RDA2      14.1      0.167        0.424
#>  3 RDA3       4.12     0.0490       0.473
#>  4 RDA4       3.16     0.0376       0.511
#>  5 RDA5       2.37     0.0282       0.539
#>  6 RDA6       1.11     0.0132       0.552
#>  7 PC1        8.24     0.0980       0.650
#>  8 PC2        7.14     0.0849       0.735
#>  9 PC3        5.35     0.0637       0.798
#> 10 PC4        4.41     0.0524       0.851
#> 11 PC5        3.14     0.0374       0.888
#> 12 PC6        2.77     0.0329       0.921
#> 13 PC7        1.88     0.0223       0.943
#> 14 PC8        1.74     0.0207       0.964
#> 15 PC9        0.952    0.0113       0.975
#> 16 PC10       0.909    0.0108       0.986
#> 17 PC11       0.627    0.00745      0.994
#> 18 PC12       0.311    0.00369      0.997
#> 19 PC13       0.227    0.00270      1
augment(ord, data = dune.env, choices = 1:2)
#> # A tibble: 20 × 8
#>       A1 Moisture Management Use      Manure .label     RDA1   RDA2
#>    <dbl> <ord>    <fct>      <ord>    <ord>  <chr>     <dbl>  <dbl>
#>  1   2.8 1        SF         Haypastu 4      1       1.02     0.103
#>  2   3.5 1        BF         Haypastu 2      2       1.68     0.935
#>  3   4.3 2        SF         Haypastu 4      3       0.491    2.61 
#>  4   4.2 2        SF         Haypastu 4      4      -0.00604  2.22 
#>  5   6.3 1        HF         Hayfield 2      5       1.72    -0.203
#>  6   4.3 1        HF         Haypastu 2      6       2.20    -0.747
#>  7   2.8 1        HF         Pasture  3      7       1.97    -0.157
#>  8   4.2 5        HF         Pasture  3      8      -0.857    1.24 
#>  9   3.7 4        HF         Hayfield 1      9      -0.0589   1.80 
#> 10   3.3 2        BF         Hayfield 1      10      2.05    -0.607
#> 11   3.5 1        BF         Pasture  1      11      1.19    -1.32 
#> 12   5.8 4        SF         Haypastu 2      12     -1.31     1.91 
#> 13   6   5        SF         Haypastu 3      13     -0.988    2.40 
#> 14   9.3 5        NM         Pasture  0      14     -1.61    -1.31 
#> 15  11.5 5        NM         Haypastu 0      15     -1.88    -1.29 
#> 16   5.7 5        SF         Pasture  3      16     -2.83     0.409
#> 17   4   2        NM         Hayfield 0      17     -0.180   -1.89 
#> 18   4.6 1        NM         Hayfield 0      18      0.345   -2.04 
#> 19   3.7 5        NM         Hayfield 0      19     -0.594   -2.50 
#> 20   3.5 5        NM         Hayfield 0      20     -2.35    -1.57
```

## Articles & Benchmarks

- **Getting Started**: Tidy workflow with `vrs_*` helpers and `generics`
  methods (`vignettes/veganrs-tidy-workflow.Rmd`)
- **Advanced Ordination & PERMANOVA**: RDA, CCA, dbRDA, and restricted
  permutations with
  [`permute::how()`](https://gavinsimpson.github.io/permute/reference/how.html)
  inspired by
  [`gavinsimpson/esa-advanced-vegan`](https://github.com/gavinsimpson/esa-advanced-vegan)
  (`vignettes/veganrs-advanced-ordination.Rmd`)
- **Benchmark**: Expanded reproducible speed and numerical-equivalence
  suite comparing classic `vegan` (C/Fortran) and `veganrs` (Rust)
  across `vegdist`, graph traversal, rarefaction/diversity, permutation
  tests, `decorana`, and `monoMDS` (`vignettes/veganrs-benchmark.Rmd`)

## License & Attribution

Licensed under **GPL-2**. Derived from **vegan** by Jari Oksanen, Gavin
L. Simpson, and all original `vegan` contributors (see `DESCRIPTION`).
