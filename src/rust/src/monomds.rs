//! Non-metric, linear, and hybrid multidimensional scaling (`monoMDS`),
//! ported from Dr. Peter R. Minchin's `src/monoMDS.f` (v1.04).

use std::slice;

fn asort4(x: &mut [f64], i1: &mut [i32], i2: &mut [i32]) {
    let n = x.len();
    if n < 2 {
        return;
    }
    let fn_val = n as f64;
    let nloops = ((fn_val.ln() / 2.0_f64.ln()).round() as i32).max(1);
    let mut m: usize = 1_usize << (nloops - 1);

    for _ in 0..nloops {
        let fm = m as f64;
        let limit = if n > m { n - m } else { 1 };
        for i in 0..limit {
            if i + m < n && x[i] > x[i + m] {
                let xtemp = x[i + m];
                let i1temp = i1[i + m];
                let i2temp = i2[i + m];
                x[i + m] = x[i];
                i1[i + m] = i1[i];
                i2[i + m] = i2[i];
                if i < m {
                    x[i] = xtemp;
                    i1[i] = i1temp;
                    i2[i] = i2temp;
                } else {
                    let mut j: isize = i as isize - m as isize;
                    while j >= 0 {
                        let ju = j as usize;
                        if xtemp >= x[ju] {
                            break;
                        }
                        x[ju + m] = x[ju];
                        i1[ju + m] = i1[ju];
                        i2[ju + m] = i2[ju];
                        j -= m as isize;
                    }
                    let pos = (j + m as isize) as usize;
                    x[pos] = xtemp;
                    i1[pos] = i1temp;
                    i2[pos] = i2temp;
                }
            }
        }
        m = (fm / 2.0) as usize;
    }
}

fn nrmcon(x: &mut [f64], nobj: usize, ndim: usize) -> f64 {
    let fn_val = nobj as f64;
    let mut ssfact = 0.0_f64;
    for idim in 0..ndim {
        let col = &mut x[idim * nobj..(idim + 1) * nobj];
        let mut fmean = 0.0_f64;
        for &v in col.iter() {
            fmean += v;
        }
        fmean /= fn_val;
        for v in col.iter_mut() {
            *v -= fmean;
            ssfact += *v * *v;
        }
    }
    let scale = (fn_val / ssfact).sqrt();
    for v in x.iter_mut() {
        *v *= scale;
    }
    scale
}

fn clcdis(x: &[f64], nobj: usize, ndim: usize, dist: &mut [f64], iidx: &[i32], jidx: &[i32]) {
    dist.fill(0.0);
    for idim in 0..ndim {
        let col = &x[idim * nobj..(idim + 1) * nobj];
        for k in 0..dist.len() {
            let i = (iidx[k] - 1) as usize;
            let j = (jidx[k] - 1) as usize;
            let d = col[i] - col[j];
            dist[k] += d * d;
        }
    }
    for d in dist.iter_mut() {
        *d = d.sqrt();
    }
}

fn linreg(diss: &[f64], dist: &[f64], dhat: &mut [f64]) {
    let n = diss.len();
    let fn_val = n as f64;
    let mut avdist = 0.0;
    let mut avdiss = 0.0;
    for k in 0..n {
        avdist += dist[k];
        avdiss += diss[k];
    }
    avdist /= fn_val;
    avdiss /= fn_val;
    let mut ssdiss = 0.0;
    let mut sprod = 0.0;
    for k in 0..n {
        let dx = diss[k] - avdiss;
        ssdiss += dx * dx;
        sprod += (dist[k] - avdist) * dx;
    }
    let c2 = sprod / ssdiss;
    let c1 = avdist - c2 * avdiss;
    for k in 0..n {
        dhat[k] = c1 + c2 * diss[k];
    }
}

fn monreg(
    diss: &[f64],
    dist: &mut [f64],
    dhat: &mut [f64],
    iidx: &mut [i32],
    jidx: &mut [i32],
    iwork: &mut [i32],
    ities: i32,
) {
    let n = diss.len();
    if n == 0 {
        return;
    }
    let toler = f64::EPSILON.sqrt();

    // Initial partition handling primary/secondary ties
    let mut j = 0_usize;
    for i in 0..n {
        let dnext = if i + 1 < n { diss[i + 1] } else { diss[i] * 2.0 };
        if (dnext - diss[i]).abs() > toler {
            let ntie = (i + 1) - j;
            if ntie > 1 {
                if ities <= 1 {
                    asort4(&mut dist[j..=i], &mut iidx[j..=i], &mut jidx[j..=i]);
                    for k in j..=i {
                        dhat[k] = dist[k];
                        iwork[k] = 1;
                    }
                } else {
                    let sum = if ntie == 2 {
                        dist[j] + dist[i]
                    } else {
                        dist[j..=i].iter().copied().sum()
                    };
                    dhat[j] = sum;
                    dhat[i] = sum;
                    iwork[j] = ntie as i32;
                    iwork[i] = ntie as i32;
                }
            } else {
                iwork[i] = 1;
                dhat[i] = dist[i];
            }
            j = i + 1;
        }
    }

    // Pool Adjacent Violators (PAV) monotone regression (0-based)
    let mut icurr = 0_usize;
    while icurr < n {
        let mut iactiv = 1_i32;
        let mut nsatis = 0_i32;
        let mut dhatav = dhat[icurr] / (iwork[icurr] as f64);

        while nsatis < 2 {
            if iactiv == 0 {
                if icurr == 0 {
                    nsatis += 1;
                } else if dhatav > dhat[icurr - 1] / (iwork[icurr - 1] as f64) {
                    nsatis += 1;
                } else {
                    let icnew = icurr - iwork[icurr - 1] as usize;
                    let jcnew = icurr + iwork[icurr] as usize - 1;
                    let new_len = (jcnew - icnew + 1) as i32;
                    iwork[icnew] = new_len;
                    iwork[jcnew] = new_len;
                    let new_sum = dhat[icurr - 1] + dhat[icurr];
                    dhat[icnew] = new_sum;
                    dhat[jcnew] = new_sum;
                    icurr = icnew;
                    dhatav = dhat[icurr] / (iwork[icurr] as f64);
                    nsatis = 0;
                }
            } else {
                let inext = icurr + iwork[icurr] as usize;
                if inext >= n {
                    nsatis += 1;
                } else if dhatav < dhat[inext] / (iwork[inext] as f64) {
                    nsatis += 1;
                } else {
                    let new_len = iwork[icurr] + iwork[inext];
                    iwork[icurr] = new_len;
                    let jcurr = icurr + new_len as usize - 1;
                    iwork[jcurr] = new_len;
                    let new_sum = dhat[icurr] + dhat[inext];
                    dhat[icurr] = new_sum;
                    dhat[jcurr] = new_sum;
                    dhatav = dhat[icurr] / (iwork[icurr] as f64);
                    nsatis = 0;
                }
            }
            iactiv = 1 - iactiv;
        }
        icurr += iwork[icurr] as usize;
    }

    // Write block averages into all elements of dhat
    let mut icurr = 0_usize;
    while icurr < n {
        let len = iwork[icurr] as usize;
        if len > 2 {
            let avg = dhat[icurr] / (len as f64);
            for slot in &mut dhat[icurr..icurr + len] {
                *slot = avg;
            }
        } else if len == 2 {
            let avg = 0.5 * dhat[icurr];
            dhat[icurr] = avg;
            dhat[icurr + 1] = avg;
        }
        icurr += len;
    }
}

fn clcstr(dist: &[f64], dhat: &[f64], isform: i32) -> (f64, f64, f64, f64) {
    let n = dist.len();
    let mut snumer = 0.0;
    let mut sdenom = 0.0;
    let mut dmean = 0.0;
    if isform >= 2 {
        for &d in dist {
            dmean += d;
        }
        dmean /= n as f64;
        for i in 0..n {
            let diff = dist[i] - dhat[i];
            let dev = dist[i] - dmean;
            snumer += diff * diff;
            sdenom += dev * dev;
        }
    } else {
        for i in 0..n {
            let diff = dist[i] - dhat[i];
            snumer += diff * diff;
            sdenom += dist[i] * dist[i];
        }
    }
    let stress = (snumer / sdenom).sqrt();
    (snumer, sdenom, stress, dmean)
}

fn clcgrd(
    x: &[f64],
    grad: &mut [f64],
    nobj: usize,
    ndim: usize,
    dist: &[f64],
    dhat: &[f64],
    iidx: &[i32],
    jidx: &[i32],
    stress: f64,
    sfact: f64,
    tfact: f64,
    isform: i32,
    dmean: f64,
) {
    if stress <= 0.0 {
        return;
    }
    let sotsq = sfact / (tfact * tfact);
    let recipt = 1.0 / tfact;
    let n = dist.len();
    for idim in 0..ndim {
        let xcol = &x[idim * nobj..(idim + 1) * nobj];
        let gcol = &mut grad[idim * nobj..(idim + 1) * nobj];
        if isform <= 1 {
            for k in 0..n {
                let dk = dist[k];
                if dk > 0.0 {
                    let i = (iidx[k] - 1) as usize;
                    let j = (jidx[k] - 1) as usize;
                    let delta = (sotsq - recipt * (dk - dhat[k]) / dk) * (xcol[i] - xcol[j]);
                    gcol[i] += delta;
                    gcol[j] -= delta;
                }
            }
        } else {
            for k in 0..n {
                let dk = dist[k];
                if dk > 0.0 {
                    let i = (iidx[k] - 1) as usize;
                    let j = (jidx[k] - 1) as usize;
                    let delta = (sotsq * (dk - dmean) / dk - recipt * (dk - dhat[k]) / dk)
                        * (xcol[i] - xcol[j]);
                    gcol[i] += delta;
                    gcol[j] -= delta;
                }
            }
        }
    }
}

fn clcsfa(grad: &[f64], grlast: &[f64], nobj: usize, sfglst: f64) -> (f64, f64) {
    let fn_val = nobj as f64;
    let mut sfgr = 0.0;
    let mut cagrgl = 0.0;
    for (&g, &gl) in grad.iter().zip(grlast.iter()) {
        sfgr += g * g;
        cagrgl += g * gl;
    }
    sfgr = (sfgr / fn_val).sqrt();
    let factor = sfgr * sfglst * fn_val;
    if factor != 0.0 {
        cagrgl /= factor;
    }
    (sfgr, cagrgl)
}

fn clcstp(
    step: &mut f64,
    it: i32,
    sfgr: f64,
    stress: f64,
    cosav: f64,
    acosav: f64,
    sratio: f64,
    sratav: f64,
) {
    if it == 0 {
        *step = 25.0 * stress * sfgr;
    } else {
        let factr1 = 4.0_f64.powf(cosav);
        let factr2 = 1.6 / ((1.0 + sratav.min(1.0).powi(5)) * (1.0 + acosav - cosav.abs()));
        let factr3 = sratio.min(1.0).sqrt();
        *step *= factr1 * factr2 * factr3;
    }
}

/// C-ABI entry point matching Fortran `monomds_` called from `R/monoMDS.R`.
#[no_mangle]
pub unsafe extern "C" fn rs_monomds(
    nobj_p: *const i32,
    nfix_p: *const i32,
    ndim_p: *const i32,
    ndis_p: *const i32,
    ngrp_p: *const i32,
    diss_p: *mut f64,
    iidx_p: *mut i32,
    jidx_p: *mut i32,
    xinit_p: *const f64,
    istart_p: *const i32,
    isform_p: *const i32,
    ities_p: *const i32,
    iregn_p: *const i32,
    iscal_p: *const i32,
    maxits_p: *const i32,
    sratmx_p: *const f64,
    strmin_p: *const f64,
    sfgrmn_p: *const f64,
    dist_p: *mut f64,
    dhat_p: *mut f64,
    x_p: *mut f64,
    stress_p: *mut f64,
    strs_p: *mut f64,
    iters_p: *mut i32,
    icause_p: *mut i32,
) {
    let nobj = *nobj_p as usize;
    let nfix = (*nfix_p).max(0) as usize;
    let ndim = *ndim_p as usize;
    let ndis = *ndis_p as usize;
    let ngrp = *ngrp_p as usize;
    let isform = *isform_p;
    let ities = *ities_p;
    let iregn = *iregn_p;
    let iscal = *iscal_p;
    let maxits = *maxits_p;
    let sratmx = *sratmx_p;
    let strmin = *strmin_p;
    let sfgrmn = *sfgrmn_p;

    let diss = slice::from_raw_parts_mut(diss_p, ndis);
    let iidx = slice::from_raw_parts_mut(iidx_p, ndis);
    let jidx = slice::from_raw_parts_mut(jidx_p, ndis);
    let xinit = slice::from_raw_parts(xinit_p, nobj * ndim);
    let istart = slice::from_raw_parts(istart_p, ngrp);
    let dist = slice::from_raw_parts_mut(dist_p, ndis);
    let dhat = slice::from_raw_parts_mut(dhat_p, ndis);
    let x = slice::from_raw_parts_mut(x_p, nobj * ndim);
    let strs = slice::from_raw_parts_mut(strs_p, ngrp);

    let mut iwork = vec![0_i32; ndis];
    let mut grad = vec![(1.0 / (ndim as f64)).sqrt(); nobj * ndim];
    let mut grlast = vec![0.0_f64; nobj * ndim];

    let sqrtn = (ndis as f64).sqrt();
    let sratf1 = 0.5 * (1.0 + sratmx);
    let sratf2 = 1.0 - sratf1;
    let fngrp = ngrp as f64;
    let strinc = 1.1_f64;
    let mut stress = 1.0_f64;
    let mut cosav = 0.0_f64;
    let mut acosav = 0.0_f64;
    let mut sratav = 0.8_f64;
    let mut step = 0.0_f64;
    let mut sfgr = sqrtn;
    let mut ssfacb = 1.0_f64;

    // Pre-sort dissimilarities for monotone regressions
    for igrp in 0..ngrp {
        let i1 = (istart[igrp] - 1) as usize;
        let i2 = if igrp + 1 < ngrp {
            (istart[igrp + 1] - 1) as usize
        } else {
            ndis
        };
        if i2 > i1 && (iregn == 1 || (iregn == 3 && (igrp + 1) <= ngrp / 2)) {
            asort4(&mut diss[i1..i2], &mut iidx[i1..i2], &mut jidx[i1..i2]);
        }
    }

    x.copy_from_slice(xinit);

    let mut iters = 0_i32;
    let mut icause = 1_i32;

    for it in 0..=maxits {
        let mut nback = 0_i32;
        let sratio;
        let cagrgl;

        loop {
            let strlst = stress;
            stress = 0.0;

            let ssfact = if iscal > 0 { nrmcon(x, nobj, ndim) } else { 1.0 };

            grlast.copy_from_slice(&grad);
            for v in grlast.iter_mut() {
                *v *= ssfact;
            }
            let sfglst = sfgr * ssfact;
            grad.fill(0.0);

            clcdis(x, nobj, ndim, dist, iidx, jidx);

            for igrp in 0..ngrp {
                let i1 = (istart[igrp] - 1) as usize;
                let i2 = if igrp + 1 < ngrp {
                    (istart[igrp + 1] - 1) as usize
                } else {
                    ndis
                };
                if i2 > i1 {
                    if iregn == 1 || (iregn == 3 && (igrp + 1) <= ngrp / 2) {
                        monreg(
                            &diss[i1..i2],
                            &mut dist[i1..i2],
                            &mut dhat[i1..i2],
                            &mut iidx[i1..i2],
                            &mut jidx[i1..i2],
                            &mut iwork[i1..i2],
                            ities,
                        );
                    } else if iregn == 2 || (iregn == 3 && (igrp + 1) > ngrp / 2) {
                        linreg(&diss[i1..i2], &dist[i1..i2], &mut dhat[i1..i2]);
                    }
                    let (sfact, tfact, st, dmean) = clcstr(&dist[i1..i2], &dhat[i1..i2], isform);
                    strs[igrp] = st;
                    stress += sfact / tfact;
                    clcgrd(
                        x,
                        &mut grad,
                        nobj,
                        ndim,
                        &dist[i1..i2],
                        &dhat[i1..i2],
                        &iidx[i1..i2],
                        &jidx[i1..i2],
                        st,
                        sfact,
                        tfact,
                        isform,
                        dmean,
                    );
                }
            }

            stress = (stress / fngrp).sqrt();
            let sr = if it == 0 { 0.8 } else { stress / strlst };

            if nfix > 0 {
                for idim in 0..ndim {
                    for i in 0..nfix {
                        grad[idim * nobj + i] = 0.0;
                    }
                }
            }

            let (new_sfgr, new_cagrgl) = clcsfa(&grad, &grlast, nobj, sfglst);
            sfgr = new_sfgr;

            if (sr > strinc || new_cagrgl < -0.95) && nback < 3 {
                let stpnew = step * 0.1;
                nback += 1;
                ssfacb = if nback == 1 { 1.0 } else { ssfacb * ssfact };
                let factor = ssfacb * (step - stpnew) / sfglst;
                for k in 0..(nobj * ndim) {
                    x[k] -= factor * grlast[k];
                    grad[k] = grlast[k];
                }
                step = stpnew;
                sfgr = sfglst;
                stress = strlst;
                continue;
            }

            sratio = sr;
            cagrgl = new_cagrgl;
            break;
        }

        sratav = sratio.powf(0.33334) * sratav.powf(0.66666);
        cosav = cagrgl * 0.66666 + cosav * 0.33334;
        acosav = cagrgl.abs() * 0.66666 + acosav * 0.33334;

        clcstp(&mut step, it, sfgr, stress, cosav, acosav, sratio, sratav);

        iters = it;
        if stress < strmin {
            icause = 2;
            break;
        } else if (sratav - sratf1).abs() <= sratf2 && (sratio - sratf1).abs() <= sratf2 {
            icause = 3;
            break;
        } else if sfgr <= sfgrmn {
            icause = 4;
            break;
        } else if it == maxits {
            icause = 1;
            break;
        }

        let factor = step / sfgr;
        for k in 0..(nobj * ndim) {
            x[k] += factor * grad[k];
        }
    }

    *stress_p = stress;
    *iters_p = iters;
    *icause_p = icause;
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn asort4_and_monreg_sanity() {
        let mut x = [3.0, 1.0, 2.0];
        let mut i1 = [10, 20, 30];
        let mut i2 = [100, 200, 300];
        asort4(&mut x, &mut i1, &mut i2);
        assert_eq!(x, [1.0, 2.0, 3.0]);
        assert_eq!(i1, [20, 30, 10]);

        let diss = [1.0, 2.0, 3.0];
        let mut dist = [3.0, 1.0, 2.0];
        let mut dhat = [0.0; 3];
        let mut ii = [1, 1, 2];
        let mut jj = [2, 3, 3];
        let mut work = [0; 3];
        monreg(&diss, &mut dist, &mut dhat, &mut ii, &mut jj, &mut work, 1);
        assert!(dhat[0] <= dhat[1] + 1e-12 && dhat[1] <= dhat[2] + 1e-12);
    }
}
