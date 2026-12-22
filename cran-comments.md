## R CMD check results

Local check run with `devtools::check(manual = TRUE, cran = TRUE)` on
Windows 11 x64 (R version 4.6.2):

0 errors | 0 warnings | 0 notes

Status: OK

## Package design notes

- **Rust backend (offline, zero dependencies)**: `veganrs` reimplements the
  performance-critical C and Fortran kernels of `vegan` 2.8-0 in a
  zero-dependency Rust `staticlib` (`src/rust/vegan_rs`) exposed through a
  stable C-ABI. No crates are downloaded at build time.
- **SystemRequirements**: `Cargo (rustc), GNU make`.
- **Zero-conflict public API (`vrs_*`)**: All exported functions and returned
  non-base S3 classes use the `vrs_` prefix so `veganrs` can be loaded
  alongside CRAN `vegan` with zero function masking and zero S3 method table
  collisions.
- **Inherited documentation**: Classic `vegan` help pages retain their
  original `\examples{}` wrapped in `\dontrun{}` for reference, while all
  `vrs_*` manual pages (`vrs_backend`, `vrs_dist`, `vrs_tidy_dist`,
  `vrs_diversity`, `vrs_specnumber`, `vrs_scores`, `vrs_eigenvals`) have
  runnable examples.
- **Attribution**: Derived from `vegan` (GPL-2) by Jari Oksanen, Gavin L.
  Simpson, and all original `vegan` contributors (see `DESCRIPTION`).
