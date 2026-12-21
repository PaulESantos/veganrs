//! Rust numerical kernels for the `vegan` R package.
//!
//! Exposed via a stable C-ABI (`staticlib`) consumed by thin R C-bridge
//! wrappers in `src/`. Uses zero external crate dependencies so the crate
//! builds offline with standard `rustc`/`cargo` toolchains.

pub mod data2hill;
pub mod decorana;
pub mod get_f;
pub mod goffactor;
pub mod monomds;
pub mod nestedness;
pub mod pnpoly;
pub mod stepacross;
pub mod vegdist;

// R runtime symbols linked from the host R process when loaded as a shared library.
// For standalone unit testing without R, a fallback implementation is provided under
// `#[cfg(test)]`.
#[cfg(not(test))]
extern "C" {
    /// R's `NA_REAL` constant (IEEE NaN payload used by R for missing doubles).
    pub static R_NaReal: f64;
    /// R's `+Inf` constant.
    pub static R_PosInf: f64;
    /// R's hypergeometric CDF `phyper(x, NR, NB, n, lower_tail, log_p)`.
    pub fn Rf_phyper(x: f64, nr: f64, nb: f64, n: f64, lower_tail: i32, log_p: i32) -> f64;
    /// Cooperative interrupt check inside long-running loops.
    pub fn R_CheckUserInterrupt();
}

#[inline(always)]
pub(crate) fn na_real() -> f64 {
    #[cfg(not(test))]
    unsafe {
        R_NaReal
    }
    #[cfg(test)]
    {
        f64::NAN
    }
}

#[inline(always)]
pub(crate) fn pos_inf() -> f64 {
    #[cfg(not(test))]
    unsafe {
        R_PosInf
    }
    #[cfg(test)]
    {
        f64::INFINITY
    }
}

#[inline(always)]
pub(crate) fn is_na_or_nan(x: f64) -> bool {
    x.is_nan()
}

#[inline(always)]
pub(crate) fn is_r_na(x: f64) -> bool {
    // R's ISNA checks specifically for the R_NaReal bit pattern (0x7ff00000000007a2),
    // while ISNAN matches any NaN. In standalone tests, fall back to is_nan().
    #[cfg(not(test))]
    {
        x.is_nan() && x.to_bits() == na_real().to_bits()
    }
    #[cfg(test)]
    {
        x.is_nan()
    }
}

#[inline(always)]
pub(crate) fn check_user_interrupt() {
    #[cfg(not(test))]
    unsafe {
        R_CheckUserInterrupt();
    }
}

#[inline(always)]
pub(crate) fn phyper_cdf(x: f64, nr: f64, nb: f64, n: f64) -> f64 {
    #[cfg(not(test))]
    unsafe {
        Rf_phyper(x, nr, nb, n, 1, 0)
    }
    #[cfg(test)]
    {
        let _ = (x, nr, nb, n);
        0.5
    }
}

/// Condensed upper-triangle index for column-major/row-major packed `dist` vectors,
/// matching the C macro `IND(N, a, b)` in `stepacross.c` (requires `a < b`).
#[inline(always)]
pub(crate) fn dist_idx(n: usize, a: usize, b: usize) -> usize {
    let (lo, hi) = if a < b { (a, b) } else { (b, a) };
    n * lo - lo * (lo + 1) / 2 + hi - lo - 1
}
