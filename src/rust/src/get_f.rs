//! Permutation F-statistic evaluation and QR/SVD/eigen helpers,
//! ported from `src/getF.c`.
//!
//! Calls R's already-linked BLAS/LAPACK/LINPACK routines directly via C-ABI so
//! results match `vegan` bit-for-bit with zero external crate dependencies.

use std::slice;

#[cfg(not(test))]
use crate::goffactor::rs_wcentre;

#[cfg(not(test))]
const FIT: i32 = 1;
#[cfg(not(test))]
const RESID: i32 = 10;
#[cfg(not(test))]
const QY: i32 = 10000;

#[cfg(not(test))]
extern "C" {
    fn ddot_(n: *const i32, dx: *const f64, incx: *const i32, dy: *const f64, incy: *const i32) -> f64;

    fn dgesdd_(
        jobz: *const u8,
        m: *const i32,
        n: *const i32,
        a: *mut f64,
        lda: *const i32,
        s: *mut f64,
        u: *mut f64,
        ldu: *const i32,
        vt: *mut f64,
        ldvt: *const i32,
        work: *mut f64,
        lwork: *const i32,
        iwork: *mut i32,
        info: *mut i32,
        jobz_len: usize,
    );

    fn dsyevr_(
        jobz: *const u8,
        range: *const u8,
        uplo: *const u8,
        n: *const i32,
        a: *mut f64,
        lda: *const i32,
        vl: *const f64,
        vu: *const f64,
        il: *const i32,
        iu: *const i32,
        abstol: *const f64,
        m: *mut i32,
        w: *mut f64,
        z: *mut f64,
        ldz: *const i32,
        isuppz: *mut i32,
        work: *mut f64,
        lwork: *const i32,
        iwork: *mut i32,
        liwork: *const i32,
        info: *mut i32,
        jobz_len: usize,
        range_len: usize,
        uplo_len: usize,
    );

    fn dqrsl_(
        x: *const f64,
        ldx: *const i32,
        n: *const i32,
        k: *const i32,
        qraux: *const f64,
        y: *const f64,
        qy: *mut f64,
        qty: *mut f64,
        b: *mut f64,
        rsd: *mut f64,
        xb: *mut f64,
        job: *const i32,
        info: *mut i32,
    );

    fn dqrdc_(
        x: *mut f64,
        ldx: *const i32,
        n: *const i32,
        p: *const i32,
        qraux: *mut f64,
        jpvt: *mut i32,
        work: *mut f64,
        job: *const i32,
    );

    fn dqrdc2_(
        x: *mut f64,
        ldx: *const i32,
        n: *const i32,
        p: *const i32,
        tol: *const f64,
        k: *mut i32,
        qraux: *mut f64,
        jpvt: *mut i32,
        work: *mut f64,
    );
}

#[inline(always)]
fn transpose(x: &[f64], tx: &mut [f64], nr: usize, nc: usize) {
    let mut ij = 0_usize;
    for i in 0..nr {
        for j in 0..nc {
            tx[ij] = x[j * nr + i];
            ij += 1;
        }
    }
}

#[inline(always)]
fn get_ev(x: &[f64], nr: usize, nc: usize, is_db: bool) -> f64 {
    if is_db {
        let mut sumev = 0.0;
        for i in 0..nr {
            sumev += x[i * nr + i];
        }
        sumev
    } else {
        #[cfg(not(test))]
        unsafe {
            let n = (nr * nc) as i32;
            let one = 1_i32;
            ddot_(&n, x.as_ptr(), &one, x.as_ptr(), &one)
        }
        #[cfg(test)]
        {
            let _ = (nr, nc);
            x.iter().map(|&v| v * v).sum()
        }
    }
}

#[cfg(not(test))]
fn svd_first(x: &[f64], nr: i32, nc: i32) -> Result<f64, i32> {
    let jobz = b'N';
    let minrc = nr.min(nc) as usize;
    let mut xwork = x.to_vec();
    let mut sigma = vec![0.0_f64; minrc];
    let mut iwork = vec![0_i32; 8 * minrc];
    let mut dummy = 0.0_f64;
    let mut query = 0.0_f64;
    let mut info = 0_i32;
    let lwork_q = -1_i32;

    unsafe {
        dgesdd_(
            &jobz,
            &nr,
            &nc,
            xwork.as_mut_ptr(),
            &nr,
            sigma.as_mut_ptr(),
            &mut dummy,
            &nr,
            &mut dummy,
            &nc,
            &mut query,
            &lwork_q,
            iwork.as_mut_ptr(),
            &mut info,
            1,
        );
    }
    if info != 0 {
        return Err(info);
    }
    let lwork = query as i32;
    let mut work = vec![0.0_f64; lwork.max(1) as usize];
    unsafe {
        dgesdd_(
            &jobz,
            &nr,
            &nc,
            xwork.as_mut_ptr(),
            &nr,
            sigma.as_mut_ptr(),
            &mut dummy,
            &nr,
            &mut dummy,
            &nc,
            work.as_mut_ptr(),
            &lwork,
            iwork.as_mut_ptr(),
            &mut info,
            1,
        );
    }
    if info != 0 {
        return Err(info);
    }
    Ok(sigma[0])
}

#[cfg(not(test))]
fn eigen_first(x: &[f64], nr: i32) -> Result<f64, i32> {
    let jobz = b'N';
    let range = b'I';
    let uplo = b'L';
    let vl = 0.0_f64;
    let vu = 0.0_f64;
    let abstol = 0.0_f64;
    let il = nr;
    let iu = nr;
    let mut naxes = 1_i32;
    let mut eval = vec![0.0_f64; nr as usize];
    let mut isuppz = vec![0_i32; 2 * nr as usize];
    let mut dummy = 0.0_f64;
    let mut rx = x.to_vec();
    let mut tmp = 0.0_f64;
    let mut itmp = 0_i32;
    let mut lwork = -1_i32;
    let mut liwork = -1_i32;
    let mut info = 0_i32;

    unsafe {
        dsyevr_(
            &jobz,
            &range,
            &uplo,
            &nr,
            rx.as_mut_ptr(),
            &nr,
            &vl,
            &vu,
            &il,
            &iu,
            &abstol,
            &mut naxes,
            eval.as_mut_ptr(),
            &mut dummy,
            &nr,
            isuppz.as_mut_ptr(),
            &mut tmp,
            &lwork,
            &mut itmp,
            &liwork,
            &mut info,
            1,
            1,
            1,
        );
    }
    if info != 0 {
        return Err(info);
    }
    lwork = tmp as i32;
    liwork = itmp;
    let mut work = vec![0.0_f64; lwork.max(1) as usize];
    let mut iwork = vec![0_i32; liwork.max(1) as usize];

    unsafe {
        dsyevr_(
            &jobz,
            &range,
            &uplo,
            &nr,
            rx.as_mut_ptr(),
            &nr,
            &vl,
            &vu,
            &il,
            &iu,
            &abstol,
            &mut naxes,
            eval.as_mut_ptr(),
            &mut dummy,
            &nr,
            isuppz.as_mut_ptr(),
            work.as_mut_ptr(),
            &lwork,
            iwork.as_mut_ptr(),
            &liwork,
            &mut info,
            1,
            1,
            1,
        );
    }
    if info != 0 {
        return Err(info);
    }
    Ok(eval[0])
}

#[cfg(not(test))]
fn qr_xw(
    qr: &[f64],
    rank: i32,
    qraux: &[f64],
    pivot: &mut [i32],
    x_out: &mut [f64],
    w: &[f64],
    nr: usize,
    nc: usize,
    discard: i32,
) {
    let mut xwork = vec![0.0_f64; nr * nc];
    for j in 0..nc {
        let lim = nr.min(j + 1);
        for i in 0..lim {
            let ij = i + nr * j;
            xwork[ij] = qr[ij];
        }
    }
    for p in pivot.iter_mut() {
        *p = *p - 1 - discard;
    }
    let mut dummy = 0.0_f64;
    let mut info = 0_i32;
    let nr_i = nr as i32;
    let qrkind = QY;
    for j in 0..nc {
        if pivot[j] >= 0 {
            let pj = pivot[j] as usize;
            unsafe {
                dqrsl_(
                    qr.as_ptr(),
                    &nr_i,
                    &nr_i,
                    &rank,
                    qraux.as_ptr(),
                    xwork[j * nr..].as_ptr(),
                    x_out[pj * nr..].as_mut_ptr(),
                    &mut dummy,
                    &mut dummy,
                    &mut dummy,
                    &mut dummy,
                    &qrkind,
                    &mut info,
                );
            }
        }
    }
    for i in 0..nr {
        let wsqrt = w[i].sqrt();
        for j in 0..nc {
            x_out[i + nr * j] /= wsqrt;
        }
    }
}

/// Computes the first singular value (`kind != 0`) or largest eigenvalue (`kind == 0`).
#[cfg(not(test))]
#[no_mangle]
pub unsafe extern "C" fn rs_test_ev(x: *const f64, nr: i32, nc: i32, kind: i32, out: *mut f64) -> i32 {
    let len = (nr as usize) * (nc as usize);
    let x = slice::from_raw_parts(x, len);
    let res = if kind != 0 {
        svd_first(x, nr, nc)
    } else {
        eigen_first(x, nr)
    };
    match res {
        Ok(v) => {
            *out = v;
            0
        }
        Err(info) => info,
    }
}

/// Matrix transpose (`nr x nc` -> `nc x nr`, column-major).
#[no_mangle]
pub unsafe extern "C" fn rs_transpose(x: *const f64, tx: *mut f64, nr: i32, nc: i32) {
    let nr = nr as usize;
    let nc = nc as usize;
    transpose(slice::from_raw_parts(x, nr * nc), slice::from_raw_parts_mut(tx, nr * nc), nr, nc);
}

/// Reconstructs unweighted `X` from a weighted QR decomposition.
#[cfg(not(test))]
#[no_mangle]
pub unsafe extern "C" fn rs_qr_xw(
    qr: *const f64,
    rank: i32,
    qraux: *const f64,
    pivot: *mut i32,
    x_out: *mut f64,
    w: *const f64,
    nr: i32,
    nc: i32,
    discard: i32,
) {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let qr = slice::from_raw_parts(qr, nr_u * nc_u);
    let qraux = slice::from_raw_parts(qraux, nc_u);
    let pivot = slice::from_raw_parts_mut(pivot, nc_u);
    let x_out = slice::from_raw_parts_mut(x_out, nr_u * nc_u);
    let w = slice::from_raw_parts(w, nr_u);
    x_out.fill(0.0);
    qr_xw(qr, rank, qraux, pivot, x_out, w, nr_u, nc_u, discard);
}

/// Performs LINPACK QR decomposition via `dqrdc_` and returns the estimated rank.
#[cfg(not(test))]
#[no_mangle]
pub unsafe extern "C" fn rs_do_qr(
    x: *mut f64,
    nr: i32,
    nx: i32,
    qraux: *mut f64,
    pivot: *mut i32,
) -> i32 {
    let tol = 1e-7_f64;
    let job = 1_i32;
    let nx_u = nx as usize;
    let nr_u = nr as usize;
    let mut work = vec![0.0_f64; nx_u];
    dqrdc_(x, &nr, &nr, &nx, qraux, pivot, work.as_mut_ptr(), &job);
    let xs = slice::from_raw_parts(x, nr_u * nx_u);
    let x0 = xs[0];
    let mut k = 1_i32;
    while (k as usize) < nx_u {
        let ku = k as usize;
        if xs[nr_u * ku + ku].abs() < (tol * x0).abs() {
            break;
        }
        k += 1;
    }
    k
}

/// Core permutation pseudo-F loop ported from `do_getF` in `src/getF.c`.
/// Returns `0` on success or a non-zero LAPACK `info` code on failure.
#[cfg(not(test))]
#[no_mangle]
pub unsafe extern "C" fn rs_get_f(
    iperm: *const i32,
    nperm: i32,
    e: *const f64,
    nr: i32,
    nc: i32,
    qr: *mut f64,
    qrank_in: i32,
    qraux: *mut f64,
    pivot: *mut i32,
    nx: i32,
    zqr: *mut f64,
    zqrank_in: i32,
    zqraux: *mut f64,
    zpivot: *mut i32,
    nz: i32,
    effects: *const i32,
    nterms: i32,
    w: *const f64,
    first: i32,
    is_partial: i32,
    is_cca: i32,
    is_db: i32,
    rans: *mut f64,
) -> i32 {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let nx_u = nx as usize;
    let nz_u = nz.max(0) as usize;
    let nperm_u = nperm as usize;
    let nterms_u = nterms as usize;
    let is_first = first != 0;
    let partial = is_partial != 0;
    let weighted = is_cca != 0;
    let dist_based = is_db != 0;

    let iperm = slice::from_raw_parts(iperm, nperm_u * nr_u);
    let e = slice::from_raw_parts(e, nr_u * nc_u);
    let qr = slice::from_raw_parts_mut(qr, nr_u * nx_u);
    let qraux = slice::from_raw_parts_mut(qraux, nx_u);
    let pivot = slice::from_raw_parts_mut(pivot, nx_u);
    let effects = slice::from_raw_parts(effects, nterms_u);
    let w = if weighted {
        slice::from_raw_parts(w, nr_u)
    } else {
        &[]
    };
    let rans = slice::from_raw_parts_mut(rans, nperm_u * (nterms_u + 1));
    rans.fill(0.0);

    let mut qrank = qrank_in;
    let mut zqrank = zqrank_in;
    let mut r_y = vec![0.0_f64; nr_u * nc_u];
    let mut fitted = vec![0.0_f64; nr_u * nc_u];
    let mut resid = vec![0.0_f64; nr_u * nc_u];
    let mut qty = vec![0.0_f64; nr_u];
    let mut dummy = 0.0_f64;
    let mut info = 0_i32;
    let qrtol = 1e-7_f64;
    let w1 = vec![1.0_f64; nr_u];

    let mut z_orig = if partial {
        vec![0.0_f64; nr_u * nz_u]
    } else {
        Vec::new()
    };
    let mut z_perm = if partial {
        vec![0.0_f64; nr_u * nz_u]
    } else {
        Vec::new()
    };
    let mut zqr_work = if partial {
        vec![0.0_f64; 2 * nz_u]
    } else {
        Vec::new()
    };
    if partial {
        let zqr_s = slice::from_raw_parts(zqr, nr_u * nz_u);
        let zqraux_s = slice::from_raw_parts(zqraux, nz_u);
        let zpivot_s = slice::from_raw_parts_mut(zpivot, nz_u);
        qr_xw(zqr_s, zqrank, zqraux_s, zpivot_s, &mut z_orig, &w1, nr_u, nz_u, 0);
    }

    let mut w_perm = vec![0.0_f64; nr_u];
    let mut x_orig = vec![0.0_f64; nr_u * nx_u];
    if weighted {
        qr_xw(qr, qrank, qraux, pivot, &mut x_orig, w, nr_u, nx_u, nz);
    } else {
        qr_xw(qr, qrank, qraux, pivot, &mut x_orig, &w1, nr_u, nx_u, nz);
    }
    let mut qr_work = vec![0.0_f64; 2 * nx_u];
    let mut trans_y = if dist_based {
        vec![0.0_f64; nr_u * nr_u]
    } else {
        Vec::new()
    };

    for k in 0..nperm_u {
        // Permute response Y (and Z / weights if applicable)
        for i in 0..nr_u {
            let ki = iperm[k + nperm_u * i] as usize;
            if dist_based {
                for j in 0..nc_u {
                    let kj = iperm[k + nperm_u * j] as usize;
                    r_y[i + nr_u * j] = e[ki + nr_u * kj];
                }
            } else {
                for j in 0..nc_u {
                    r_y[i + nr_u * j] = e[ki + nr_u * j];
                }
            }
            if partial {
                for j in 0..nz_u {
                    z_perm[i + nr_u * j] = z_orig[ki + nr_u * j];
                }
            }
            if weighted {
                w_perm[i] = w[ki];
            }
        }

        // Partial model: residualize Y against Z
        if partial {
            let zqr_s = slice::from_raw_parts_mut(zqr, nr_u * nz_u);
            let zpivot_s = slice::from_raw_parts_mut(zpivot, nz_u);
            zqr_s.copy_from_slice(&z_perm);
            for (i, p) in zpivot_s.iter_mut().enumerate() {
                *p = (i + 1) as i32;
            }
            dqrdc2_(
                zqr_s.as_mut_ptr(),
                &nr,
                &nr,
                &nz,
                &qrtol,
                &mut zqrank,
                zqraux,
                zpivot_s.as_mut_ptr(),
                zqr_work.as_mut_ptr(),
            );
            let qrkind = RESID;
            for i in 0..nc_u {
                let col_ptr = r_y[i * nr_u..].as_mut_ptr();
                dqrsl_(
                    zqr_s.as_ptr(),
                    &nr,
                    &nr,
                    &zqrank,
                    zqraux,
                    col_ptr,
                    &mut dummy,
                    qty.as_mut_ptr(),
                    &mut dummy,
                    col_ptr,
                    &mut dummy,
                    &qrkind,
                    &mut info,
                );
            }
            if dist_based {
                transpose(&r_y, &mut trans_y, nr_u, nr_u);
                for i in 0..nc_u {
                    let src_ptr = trans_y[i * nr_u..].as_ptr();
                    let dst_ptr = r_y[i * nr_u..].as_mut_ptr();
                    dqrsl_(
                        zqr_s.as_ptr(),
                        &nr,
                        &nr,
                        &zqrank,
                        zqraux,
                        src_ptr,
                        &mut dummy,
                        qty.as_mut_ptr(),
                        &mut dummy,
                        dst_ptr,
                        &mut dummy,
                        &qrkind,
                        &mut info,
                    );
                }
            }
        }

        // Constrained component: re-weight / residualize X and re-run QR
        if partial || weighted {
            qr.copy_from_slice(&x_orig);
            if weighted {
                rs_wcentre(x_orig.as_ptr(), qr.as_mut_ptr(), w_perm.as_ptr(), nr, nx);
            }
            if partial {
                let qrkind = RESID;
                for i in 0..nx_u {
                    let col_ptr = qr[i * nr_u..].as_mut_ptr();
                    dqrsl_(
                        zqr,
                        &nr,
                        &nr,
                        &zqrank,
                        zqraux,
                        col_ptr,
                        &mut dummy,
                        qty.as_mut_ptr(),
                        &mut dummy,
                        col_ptr,
                        &mut dummy,
                        &qrkind,
                        &mut info,
                    );
                }
            }
            for (i, p) in pivot.iter_mut().enumerate() {
                *p = (i + 1) as i32;
            }
            dqrdc2_(
                qr.as_mut_ptr(),
                &nr,
                &nr,
                &nx,
                &qrtol,
                &mut qrank,
                qraux.as_mut_ptr(),
                pivot.as_mut_ptr(),
                qr_work.as_mut_ptr(),
            );
        }

        // Sequential term effects before full-rank model
        let mut ev0 = 0.0_f64;
        if nterms_u > 1 {
            let qrkind = FIT;
            for p in 0..(nterms_u - 1) {
                let rank_p = effects[p];
                for i in 0..nc_u {
                    dqrsl_(
                        qr.as_ptr(),
                        &nr,
                        &nr,
                        &rank_p,
                        qraux.as_ptr(),
                        r_y[i * nr_u..].as_ptr(),
                        &mut dummy,
                        qty.as_mut_ptr(),
                        &mut dummy,
                        &mut dummy,
                        fitted[i * nr_u..].as_mut_ptr(),
                        &qrkind,
                        &mut info,
                    );
                }
                let ev = get_ev(&fitted, nr_u, nc_u, dist_based);
                rans[k + p * nperm_u] = ev - ev0;
                ev0 = ev;
            }
        }

        // Full-rank model fit (and residuals if partial or first axis)
        let qrkind = if partial || is_first { FIT + RESID } else { FIT };
        for i in 0..nc_u {
            dqrsl_(
                qr.as_ptr(),
                &nr,
                &nr,
                &qrank,
                qraux.as_ptr(),
                r_y[i * nr_u..].as_ptr(),
                &mut dummy,
                qty.as_mut_ptr(),
                &mut dummy,
                resid[i * nr_u..].as_mut_ptr(),
                fitted[i * nr_u..].as_mut_ptr(),
                &qrkind,
                &mut info,
            );
        }

        if is_first {
            let ev1 = if dist_based {
                transpose(&fitted, &mut trans_y, nr_u, nr_u);
                let fit_kind = FIT;
                for i in 0..nc_u {
                    dqrsl_(
                        qr.as_ptr(),
                        &nr,
                        &nr,
                        &qrank,
                        qraux.as_ptr(),
                        trans_y[i * nr_u..].as_ptr(),
                        &mut dummy,
                        qty.as_mut_ptr(),
                        &mut dummy,
                        &mut dummy,
                        fitted[i * nr_u..].as_mut_ptr(),
                        &fit_kind,
                        &mut info,
                    );
                }
                match eigen_first(&fitted, nr) {
                    Ok(v) => v,
                    Err(e) => return e,
                }
            } else {
                match svd_first(&fitted, nr, nc) {
                    Ok(s) => s * s,
                    Err(e) => return e,
                }
            };
            rans[k] = ev1;
        } else {
            rans[k + (nterms_u - 1) * nperm_u] = get_ev(&fitted, nr_u, nc_u, dist_based) - ev0;
        }

        if partial || is_first {
            rans[k + nterms_u * nperm_u] = get_ev(&resid, nr_u, nc_u, dist_based);
        }
    }

    0
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn transpose_and_ev_sanity() {
        let x = [1.0, 2.0, 3.0, 4.0, 5.0, 6.0]; // 2x3 col-major
        let mut tx = [0.0; 6];
        unsafe {
            rs_transpose(x.as_ptr(), tx.as_mut_ptr(), 2, 3);
        }
        assert_eq!(tx, [1.0, 3.0, 5.0, 2.0, 4.0, 6.0]);
        assert!((get_ev(&x, 2, 3, false) - 91.0).abs() < 1e-12);
    }
}
