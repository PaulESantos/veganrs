# Report veganrs backend and version information

Returns a single-row `tibble` identifying the package name, version,
active Rust acceleration backend, and retained Fortran routines.

## Usage

``` r
vrs_backend()
```

## Value

A single-row `tibble` with columns `package`, `version`,
`native_backend`, and `fortran_retained`.

## Examples

``` r
vrs_backend()
#> # A tibble: 1 × 4
#>   package version native_backend                   fortran_retained
#>   <chr>   <chr>   <chr>                            <chr>           
#> 1 veganrs 0.1.0   rust (C-ABI staticlib: vegan_rs) none (100% Rust)
```
