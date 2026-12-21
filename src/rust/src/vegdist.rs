//! Community ecology dissimilarity indices, ported from `src/vegdist.c`.
//!
//! All 24 indices match `vegan::vegdist()` exactly, including `NA`/`NaN` and
//! `Inf` semantics. Direct match dispatch replaces C function-pointer calls
//! so LLVM can inline and auto-vectorize inner loops.

use std::f64::consts::LN_2;
use std::slice;

use crate::{check_user_interrupt, is_na_or_nan, na_real, phyper_cdf, pos_inf};

// Method codes MUST match `src/vegdist.c` and `R/vegdist.R`.
const MANHATTAN: i32 = 1;
const EUCLIDEAN: i32 = 2;
const CANBERRA: i32 = 3;
const BRAY: i32 = 4;
const KULCZYNSKI: i32 = 5;
const GOWER: i32 = 6;
const MORISITA: i32 = 7;
const HORN: i32 = 8;
const MOUNTFORD: i32 = 9;
const JACCARD: i32 = 10;
const RAUP: i32 = 11;
const MILLAR: i32 = 12;
const CHAO: i32 = 13;
const GOWERDZ: i32 = 14;
const CAO: i32 = 15;
const MAHALANOBIS: i32 = 16;
const CLARK: i32 = 17;
const CHISQUARE: i32 = 18;
const CHORD: i32 = 19;
const HELLINGER: i32 = 20;
const AITCHISON: i32 = 21;
const RAITCHISON: i32 = 22;
const MATCHING: i32 = 50;
const NOSHARED: i32 = 99;

#[inline(always)]
fn veg_manhattan(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            dist += (a - b).abs();
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 { na_real() } else { dist }
}

#[inline(always)]
fn veg_gower(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            dist += (a - b).abs();
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        na_real()
    } else {
        dist / (count as f64)
    }
}

#[inline(always)]
fn veg_gower_dz(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) && (a > 0.0 || b > 0.0) {
            dist += (a - b).abs();
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        na_real()
    } else {
        dist / (count as f64)
    }
}

#[inline(always)]
fn veg_euclidean(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            let dev = a - b;
            dist += dev * dev;
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 { na_real() } else { dist.sqrt() }
}

#[inline(always)]
fn veg_chord(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut cp = 0.0;
    let mut ss1 = 0.0;
    let mut ss2 = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            count += 1;
            cp += a * b;
            ss1 += a * a;
            ss2 += b * b;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 || ss1 * ss2 <= 0.0 {
        return na_real();
    }
    let dist = 2.0 * (1.0 - cp / (ss1 * ss2).sqrt());
    dist.max(0.0).sqrt()
}

#[inline(always)]
fn veg_hellinger(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut cp = 0.0;
    let mut ss1 = 0.0;
    let mut ss2 = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            count += 1;
            cp += (a * b).sqrt();
            ss1 += a;
            ss2 += b;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 || ss1 * ss2 <= 0.0 {
        return na_real();
    }
    let dist = 2.0 * (1.0 - cp / (ss1 * ss2).sqrt());
    dist.max(0.0).sqrt()
}

#[inline(always)]
fn veg_canberra(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) && (a != 0.0 || b != 0.0) {
            count += 1;
            let denom = a.abs() + b.abs();
            if denom > 0.0 {
                dist += (a - b).abs() / denom;
            } else {
                dist += pos_inf();
            }
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        na_real()
    } else {
        dist / (count as f64)
    }
}

#[inline(always)]
fn veg_clark(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) && (a != 0.0 || b != 0.0) {
            count += 1;
            let denom = a + b;
            if denom > 0.0 {
                let t1 = (a - b) / denom;
                dist += t1 * t1;
            } else {
                dist += pos_inf();
            }
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        na_real()
    } else {
        (dist / (count as f64)).sqrt()
    }
}

#[inline(always)]
fn veg_bray(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut total = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            dist += (a - b).abs();
            total += a + b;
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 { na_real() } else { dist / total }
}

#[inline(always)]
fn veg_jaccard(x: &[f64], nr: usize, nc: usize, i1: usize, i2: usize) -> f64 {
    let bray = veg_bray(x, nr, nc, i1, i2);
    2.0 * bray / (1.0 + bray)
}

#[inline(always)]
fn veg_kulczynski(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut sim = 0.0;
    let mut t1 = 0.0;
    let mut t2 = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            sim += if a < b { a } else { b };
            t1 += a;
            t2 += b;
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    let dist = 1.0 - sim / t1 / 2.0 - sim / t2 / 2.0;
    if dist < 0.0 { 0.0 } else { dist }
}

#[inline(always)]
fn veg_morisita(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut sim = 0.0;
    let mut t1 = 0.0;
    let mut t2 = 0.0;
    let mut tlam1 = 0.0;
    let mut tlam2 = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            sim += a * b;
            t1 += a;
            t2 += b;
            tlam1 += a * (a - 1.0);
            tlam2 += b * (b - 1.0);
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    let dist = if sim <= 0.0 {
        1.0
    } else {
        1.0 - 2.0 * sim / (tlam1 / t1 / (t1 - 1.0) + tlam2 / t2 / (t2 - 1.0)) / t1 / t2
    };
    if dist < 0.0 { 0.0 } else { dist }
}

#[inline(always)]
fn veg_horn(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut sim = 0.0;
    let mut t1 = 0.0;
    let mut t2 = 0.0;
    let mut sq1 = 0.0;
    let mut sq2 = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            sim += a * b;
            t1 += a;
            t2 += b;
            sq1 += a * a;
            sq2 += b * b;
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    let dist = 1.0 - 2.0 * sim / (sq1 / t1 / t1 + sq2 / t2 / t2) / t1 / t2;
    if dist < 0.0 { 0.0 } else { dist }
}

#[inline(always)]
fn mount_fun(theta: f64, j: f64, a: f64, b: f64) -> f64 {
    (theta * a).exp() + (theta * b).exp() - (theta * (a + b - j)).exp() - 1.0
}

#[inline(always)]
fn mount_der(theta: f64, j: f64, a: f64, b: f64) -> f64 {
    a * (theta * a).exp() + b * (theta * b).exp() - (a + b - j) * (theta * (a + b - j)).exp()
}

#[inline(always)]
fn veg_mountford(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    const MAXIT: usize = 20;
    const EPS: f64 = 1e-12;
    const TOL: f64 = 1e-5;

    let mut sim = 0_i32;
    let mut t1 = 0_i32;
    let mut t2 = 0_i32;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            if a > 0.0 && b > 0.0 {
                sim += 1;
            }
            if a > 0.0 {
                t1 += 1;
            }
            if b > 0.0 {
                t2 += 1;
            }
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    let dist = if t1 == 0 || t2 == 0 {
        na_real()
    } else if sim == 0 {
        0.0
    } else if sim == t1 || sim == t2 {
        LN_2
    } else {
        let jj = sim as f64;
        let aa = t1 as f64;
        let bb = t2 as f64;
        let mut d = 2.0 * jj / (2.0 * aa * bb - (aa + bb) * jj);
        for _ in 0..MAXIT {
            let oldist = d;
            d -= mount_fun(d, jj, aa, bb) / mount_der(d, jj, aa, bb);
            let diff = (oldist - d).abs();
            if diff / oldist < TOL || diff < EPS {
                break;
            }
        }
        d
    };
    LN_2 - dist
}

#[inline(always)]
fn veg_raup(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut sim = 0_i32;
    let mut t1 = 0_i32;
    let mut t2 = 0_i32;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            if a > 0.0 && b > 0.0 {
                sim += 1;
            }
            if a > 0.0 {
                t1 += 1;
            }
            if b > 0.0 {
                t2 += 1;
            }
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    let jj = (sim - 1) as f64;
    let aa = t1.min(t2) as f64;
    let bb = t1.max(t2) as f64;
    1.0 - phyper_cdf(jj, aa, (count as f64) - aa, bb)
}

#[inline(always)]
fn veg_millar(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            let nk = a + b;
            if nk != 0.0 {
                let lognk = nk.ln();
                let t1 = if a > 0.0 { a * (a.ln() - lognk) } else { 0.0 };
                let t2 = if b > 0.0 { b * (b.ln() - lognk) } else { 0.0 };
                dist += (t1 + t2 + nk * LN_2) / nk;
                count += 1;
            }
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    if dist < 0.0 { 0.0 } else { dist }
}

#[inline(always)]
fn chao_terms(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> (f64, f64) {
    let mut ionce = 0.0;
    let mut itwice = 0.0;
    let mut jonce = 0.0;
    let mut jtwice = 0.0;
    let mut itot = 0.0;
    let mut jtot = 0.0;
    let mut ishare = 0.0;
    let mut jshare = 0.0;
    let mut ishar1 = 0.0;
    let mut jshar1 = 0.0;
    let mut count = 0_usize;

    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            count += 1;
            itot += a;
            jtot += b;
            if a > 0.0 && b > 0.0 {
                ishare += a;
                jshare += b;
                if (b - 1.0).abs() < 0.01 {
                    ishar1 += a;
                    jonce += 1.0;
                } else if (b - 2.0).abs() < 0.01 {
                    jtwice += 1.0;
                }
                if (a - 1.0).abs() < 0.01 {
                    jshar1 += b;
                    ionce += 1.0;
                } else if (a - 2.0).abs() < 0.01 {
                    itwice += 1.0;
                }
            }
        }
        i1 += nr;
        i2 += nr;
    }

    if count == 0 {
        let na = na_real();
        return (na, na);
    }

    let mut u = ishare / itot;
    if ishar1 > 0.0 {
        if jonce < 1.0 {
            jonce = 1.0;
        }
        if jtwice < 1.0 {
            jtwice = 1.0;
        }
        u += (jtot - 1.0) / jtot * jonce / jtwice / 2.0 * ishar1 / itot;
    }
    if u > 1.0 {
        u = 1.0;
    }

    let mut v = jshare / jtot;
    if jshar1 > 0.0 {
        if ionce < 1.0 {
            ionce = 1.0;
        }
        if itwice < 1.0 {
            itwice = 1.0;
        }
        v += (itot - 1.0) / itot * ionce / itwice / 2.0 * jshar1 / jtot;
    }
    if v > 1.0 {
        v = 1.0;
    }

    (u, v)
}

#[inline(always)]
fn veg_chaojaccard(x: &[f64], nr: usize, nc: usize, i1: usize, i2: usize) -> f64 {
    let (u, v) = chao_terms(x, nr, nc, i1, i2);
    let dist = if u <= 0.0 || v <= 0.0 {
        1.0
    } else {
        1.0 - (u * v) / (u + v - u * v)
    };
    if dist < 0.0 { 0.0 } else { dist }
}

#[inline(always)]
fn veg_cao(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 0.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) && !(a == 0.0 && b == 0.0) {
            let x1 = if a < 0.1 { 0.1 } else { a };
            let x2 = if b < 0.1 { 0.1 } else { b };
            let t1 = x1 + x2;
            let t2 = x1 * x2.ln() + x2 * x1.ln();
            dist += t1.ln() - LN_2 - t2 / t1;
            count += 1;
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        return na_real();
    }
    if dist < 0.0 {
        dist = 0.0;
    }
    dist / (count as f64)
}

#[inline(always)]
fn veg_noshared(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut dist = 1.0;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            count += 1;
            if a > 0.0 && b > 0.0 {
                dist = 0.0;
                break;
            }
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 { na_real() } else { dist }
}

#[inline(always)]
fn veg_matching(x: &[f64], nr: usize, nc: usize, mut i1: usize, mut i2: usize) -> f64 {
    let mut matches = 0_usize;
    let mut count = 0_usize;
    for _ in 0..nc {
        let a = x[i1];
        let b = x[i2];
        if !is_na_or_nan(a) && !is_na_or_nan(b) {
            count += 1;
            if a == b {
                matches += 1;
            }
        }
        i1 += nr;
        i2 += nr;
    }
    if count == 0 {
        na_real()
    } else {
        1.0 - (matches as f64) / (count as f64)
    }
}

/// Minimum number of sites before spawning worker threads automatically.
const PAR_MIN_NR: usize = 200;
/// Minimum number of pairwise distances before spawning worker threads.
const PAR_MIN_NDIST: usize = 20_000;

#[inline]
fn resolve_threads(nr: usize, ndist: usize) -> usize {
    if let Ok(val) = std::env::var("VEGANRS_THREADS") {
        if let Ok(n) = val.trim().parse::<usize>() {
            if n >= 1 {
                return n.min(ndist.max(1));
            }
        }
    }
    if nr < PAR_MIN_NR || ndist < PAR_MIN_NDIST {
        return 1;
    }
    let avail = std::thread::available_parallelism()
        .map(|n| n.get())
        .unwrap_or(1);
    avail.min((ndist / 4096).max(1))
}

/// Converts a linear condensed lower-triangle offset back to `(j, i)` indices.
#[inline]
fn pair_from_offset(mut offset: usize, nr: usize, dc: usize) -> (usize, usize) {
    let mut j = 0_usize;
    while j < nr {
        let col_len = nr.saturating_sub(j + dc);
        if offset < col_len {
            return (j, j + dc + offset);
        }
        offset -= col_len;
        j += 1;
    }
    (nr, nr)
}

/// Computes the lower triangle of the pairwise dissimilarity matrix for column-major
/// matrix `x` (`nr x nc`). Automatically uses `std::thread::scope` for large matrices
/// (override with `VEGANRS_THREADS`). Returns `0` on success or `-1` on unknown `method`.
#[no_mangle]
pub unsafe extern "C" fn rs_veg_distance(
    x: *const f64,
    nr: i32,
    nc: i32,
    d: *mut f64,
    diag: i32,
    method: i32,
) -> i32 {
    if nr <= 0 || nc < 0 || x.is_null() || d.is_null() {
        return 0;
    }
    let nr = nr as usize;
    let nc = nc as usize;
    let dc = if diag != 0 { 0_usize } else { 1_usize };
    let ndist = if dc == 0 {
        nr * (nr + 1) / 2
    } else {
        nr * (nr - 1) / 2
    };
    let x = slice::from_raw_parts(x, nr * nc);
    let d = slice::from_raw_parts_mut(d, ndist);
    let n_threads = resolve_threads(nr, ndist);

    macro_rules! run_kernel_seq {
        ($fn_name:ident) => {{
            let mut ij = 0_usize;
            for j in 0..nr {
                if j % 200 == 199 {
                    check_user_interrupt();
                }
                for i in (j + dc)..nr {
                    d[ij] = $fn_name(x, nr, nc, i, j);
                    ij += 1;
                }
            }
        }};
    }

    macro_rules! run_kernel_par {
        ($fn_name:ident) => {{
            if n_threads <= 1 || ndist == 0 {
                run_kernel_seq!($fn_name);
            } else {
                let chunk_size = (ndist + n_threads - 1) / n_threads;
                std::thread::scope(|s| {
                    for (t, chunk) in d.chunks_mut(chunk_size).enumerate() {
                        let start = t * chunk_size;
                        s.spawn(move || {
                            let (mut j, mut i) = pair_from_offset(start, nr, dc);
                            for slot in chunk.iter_mut() {
                                *slot = $fn_name(x, nr, nc, i, j);
                                i += 1;
                                if i == nr {
                                    j += 1;
                                    i = j + dc;
                                }
                            }
                        });
                    }
                });
            }
        }};
    }

    match method {
        MANHATTAN => run_kernel_par!(veg_manhattan),
        EUCLIDEAN | MAHALANOBIS | CHISQUARE | AITCHISON | RAITCHISON => run_kernel_par!(veg_euclidean),
        CHORD => run_kernel_par!(veg_chord),
        HELLINGER => run_kernel_par!(veg_hellinger),
        CANBERRA => run_kernel_par!(veg_canberra),
        BRAY => run_kernel_par!(veg_bray),
        JACCARD => run_kernel_par!(veg_jaccard),
        KULCZYNSKI => run_kernel_par!(veg_kulczynski),
        GOWER => run_kernel_par!(veg_gower),
        MORISITA => run_kernel_par!(veg_morisita),
        HORN => run_kernel_par!(veg_horn),
        MOUNTFORD => run_kernel_par!(veg_mountford),
        // Raup-Crick calls R's single-threaded Rf_phyper().
        RAUP => run_kernel_seq!(veg_raup),
        MILLAR => run_kernel_par!(veg_millar),
        CHAO => run_kernel_par!(veg_chaojaccard),
        GOWERDZ => run_kernel_par!(veg_gower_dz),
        CAO => run_kernel_par!(veg_cao),
        CLARK => run_kernel_par!(veg_clark),
        MATCHING => run_kernel_par!(veg_matching),
        NOSHARED => run_kernel_par!(veg_noshared),
        _ => return -1,
    }

    0
}

/// Computes pairwise sums of minima into the lower triangle and diagonal of `terms` (`nr x nr`).
#[no_mangle]
pub unsafe extern "C" fn rs_minterms(x: *const f64, nr: i32, nc: i32, terms: *mut f64) {
    if nr <= 0 || nc < 0 || x.is_null() || terms.is_null() {
        return;
    }
    let nr = nr as usize;
    let nc = nc as usize;
    let x = slice::from_raw_parts(x, nr * nc);
    let terms = slice::from_raw_parts_mut(terms, nr * nr);
    terms.fill(0.0);

    for i in 0..nr {
        for j in i..nr {
            let mut sum = 0.0;
            for k in 0..nc {
                let t1 = x[i + nr * k];
                let t2 = x[j + nr * k];
                sum += if t1 < t2 { t1 } else { t2 };
            }
            terms[j + nr * i] = sum;
        }
    }
}

/// Extracts Chao `U` and `V` vectors for `chaodist`.
#[no_mangle]
pub unsafe extern "C" fn rs_chaoterms(
    x: *const f64,
    nr: i32,
    nc: i32,
    u_out: *mut f64,
    v_out: *mut f64,
) {
    if nr <= 1 || nc < 0 || x.is_null() || u_out.is_null() || v_out.is_null() {
        return;
    }
    let nr = nr as usize;
    let nc = nc as usize;
    let ndist = nr * (nr - 1) / 2;
    let x = slice::from_raw_parts(x, nr * nc);
    let u_out = slice::from_raw_parts_mut(u_out, ndist);
    let v_out = slice::from_raw_parts_mut(v_out, ndist);

    let mut ij = 0_usize;
    for j in 0..nr {
        for i in (j + 1)..nr {
            let (u, v) = chao_terms(x, nr, nc, i, j);
            u_out[ij] = u;
            v_out[ij] = v;
            ij += 1;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn bray_jaccard_euclidean_sanity() {
        // 3 sites x 2 species (column-major):
        // row 0: [1, 2]
        // row 1: [3, 4]
        // row 2: [0, 0]
        let x = [1.0, 3.0, 0.0, 2.0, 4.0, 0.0];
        let mut d = [0.0; 3];

        assert_eq!(unsafe { rs_veg_distance(x.as_ptr(), 3, 2, d.as_mut_ptr(), 0, BRAY) }, 0);
        // d(0,1) = (|1-3|+|2-4|) / (1+3+2+4) = 4/10 = 0.4
        assert!((d[0] - 0.4).abs() < 1e-12);
        // d(0,2) = 1.0, d(1,2) = 1.0
        assert!((d[1] - 1.0).abs() < 1e-12);
        assert!((d[2] - 1.0).abs() < 1e-12);

        assert_eq!(unsafe { rs_veg_distance(x.as_ptr(), 3, 2, d.as_mut_ptr(), 0, JACCARD) }, 0);
        assert!((d[0] - (2.0 * 0.4 / 1.4)).abs() < 1e-12);

        assert_eq!(unsafe { rs_veg_distance(x.as_ptr(), 3, 2, d.as_mut_ptr(), 0, EUCLIDEAN) }, 0);
        assert!((d[0] - 8.0_f64.sqrt()).abs() < 1e-12);
    }

    #[test]
    fn minterms_and_unknown_method() {
        let x = [1.0, 3.0, 2.0, 1.0]; // 2x2 col-major: r0=[1,2], r1=[3,1]
        let mut terms = [0.0; 4];
        unsafe { rs_minterms(x.as_ptr(), 2, 2, terms.as_mut_ptr()) };
        assert!((terms[0] - 3.0).abs() < 1e-12); // diag r0 = 1+2
        assert!((terms[1] - 2.0).abs() < 1e-12); // min(r0, r1) = 1+1
        assert!((terms[3] - 4.0).abs() < 1e-12); // diag r1 = 3+1

        let mut d = [0.0; 1];
        assert_eq!(unsafe { rs_veg_distance(x.as_ptr(), 2, 2, d.as_mut_ptr(), 0, 999) }, -1);
    }

    #[test]
    fn parallel_matches_sequential_exactly() {
        let nr = 64_usize;
        let nc = 32_usize;
        let x: Vec<f64> = (0..(nr * nc)).map(|k| ((k * 17 + 3) % 11) as f64).collect();
        let ndist = nr * (nr - 1) / 2;
        let mut d_seq = vec![0.0_f64; ndist];
        let mut d_par = vec![0.0_f64; ndist];

        std::env::set_var("VEGANRS_THREADS", "1");
        assert_eq!(
            unsafe { rs_veg_distance(x.as_ptr(), nr as i32, nc as i32, d_seq.as_mut_ptr(), 0, BRAY) },
            0
        );
        std::env::set_var("VEGANRS_THREADS", "4");
        assert_eq!(
            unsafe { rs_veg_distance(x.as_ptr(), nr as i32, nc as i32, d_par.as_mut_ptr(), 0, BRAY) },
            0
        );
        std::env::remove_var("VEGANRS_THREADS");

        for (a, b) in d_seq.iter().zip(d_par.iter()) {
            assert_eq!(a.to_bits(), b.to_bits());
        }
    }
}
