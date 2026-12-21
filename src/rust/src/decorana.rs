//! Detrended Correspondence Analysis (DCA) and Reciprocal Averaging (RA),
//! ported from Mark O. Hill's `src/decorana.f` (including the 1997 Minchin
//! order-independence fix and 2026 tolerance update).

const TOL: f64 = 1.5e-8;
const ZEROEIG: f64 = 1e-7;
const NAXES: usize = 4;
const MKPAD: usize = 4;

fn xmaxmi(x: &[f64]) -> (f64, f64) {
    let mut axmax = -1.0e10_f64;
    let mut axmin = 1.0e10_f64;
    for &ax in x {
        if ax > axmax {
            axmax = ax;
        }
        if ax < axmin {
            axmin = ax;
        }
    }
    (axmax, axmin)
}

fn xymult(x: &[f64], y: &mut [f64], ibegin: &[i32], iend: &[i32], idat: &[i32], qidat: &[f64]) {
    y.fill(0.0);
    for (i, &ax) in x.iter().enumerate() {
        let id1 = (ibegin[i] - 1) as usize;
        let id2 = iend[i] as usize;
        for id in id1..id2 {
            let j = (idat[id] - 1) as usize;
            y[j] += ax * qidat[id];
        }
    }
}

fn yxmult(y: &[f64], x: &mut [f64], ibegin: &[i32], iend: &[i32], idat: &[i32], qidat: &[f64]) {
    for (i, xi) in x.iter_mut().enumerate() {
        let id1 = (ibegin[i] - 1) as usize;
        let id2 = iend[i] as usize;
        let mut ax = 0.0_f64;
        for id in id1..id2 {
            let j = (idat[id] - 1) as usize;
            ax += y[j] * qidat[id];
        }
        *xi = ax;
    }
}

fn cutup(x: &[f64], ix: &mut [i32], mk: usize) {
    let mmk = (mk - 4) as f64;
    let maxk = (mk - 2) as i32;
    let (axmax, axmin) = xmaxmi(x);
    let axbit = (axmax - axmin) / mmk;
    for (dst, &xi) in ix.iter_mut().zip(x.iter()) {
        let mut iax = ((xi - axmin) / axbit) as i32 + 3;
        if iax < 3 {
            iax = 3;
        }
        if iax > maxk {
            iax = maxk;
        }
        *dst = iax;
    }
}

fn detrnd(x: &mut [f64], aidot: &[f64], ix: &[i32], mk: usize) {
    let mut z = [0.0_f64; 50];
    let mut zn = [0.0_f64; 50];
    let mut zbar = [0.0_f64; 50];

    for k in 0..mk {
        z[k] = 0.0;
        zn[k] = 0.0;
    }
    for i in 0..x.len() {
        let k = (ix[i] - 1) as usize;
        z[k] += x[i] * aidot[i];
        zn[k] += aidot[i];
    }
    let mmk1 = mk - 1;
    for k in 1..mmk1 {
        zbar[k] = (z[k - 1] + z[k] + z[k + 1]) / (zn[k - 1] + zn[k] + zn[k + 1] + 1.0e-12);
    }
    let mmk2 = mmk1 - 1;
    for k in 2..mmk2 {
        z[k] = (zbar[k - 1] + zbar[k] + zbar[k + 1]) / 3.0;
    }
    for i in 0..x.len() {
        let k = (ix[i] - 1) as usize;
        x[i] -= z[k];
    }
}

fn trans(
    y: &[f64],
    yy: &mut [f64],
    x: &mut [f64],
    neig: usize,
    ira: i32,
    aidot: &[f64],
    xeig_all: &[f64],
    ix_all: &[i32],
    mi: usize,
    mk: usize,
    ibegin: &[i32],
    iend: &[i32],
    idat: &[i32],
    qidat: &[f64],
) {
    yxmult(y, x, ibegin, iend, idat, qidat);
    for i in 0..mi {
        x[i] /= aidot[i];
    }

    if neig > 0 {
        if ira == 1 {
            let xeig1 = &xeig_all[0..mi];
            let mut a1 = 0.0;
            for i in 0..mi {
                a1 += aidot[i] * x[i] * xeig1[i];
            }
            for i in 0..mi {
                x[i] -= a1 * xeig1[i];
            }
            if neig > 1 {
                let xeig2 = &xeig_all[mi..2 * mi];
                let mut a2 = 0.0;
                for i in 0..mi {
                    a2 += aidot[i] * x[i] * xeig2[i];
                }
                for i in 0..mi {
                    x[i] -= a2 * xeig2[i];
                }
                if neig > 2 {
                    let xeig3 = &xeig_all[2 * mi..3 * mi];
                    let mut a3 = 0.0;
                    for i in 0..mi {
                        a3 += aidot[i] * x[i] * xeig3[i];
                    }
                    for i in 0..mi {
                        x[i] -= a3 * xeig3[i];
                    }
                }
            }
        } else {
            let ix1 = &ix_all[0..mi];
            detrnd(x, aidot, ix1, mk);
            if neig > 1 {
                let ix2 = &ix_all[mi..2 * mi];
                detrnd(x, aidot, ix2, mk);
                if neig > 2 {
                    let ix3 = &ix_all[2 * mi..3 * mi];
                    detrnd(x, aidot, ix3, mk);
                    detrnd(x, aidot, ix2, mk);
                }
                detrnd(x, aidot, ix1, mk);
            }
        }
    }

    xymult(x, yy, ibegin, iend, idat, qidat);
}

fn smooth(z: &mut [f64], mk: usize) {
    // Matches the exact behaviour of decorana.f (1,2,1 smoothing until no blanks
    // remain, then 3 more iterations).
    let mut istop = 1_i32;
    for _ in 0..50 {
        let mut az2 = z[0];
        let mut az3 = z[1];
        if az3 == 0.0 {
            istop = 0;
        }
        z[0] = 0.75 * az2 + 0.25 * az3;
        for k3 in 2..mk {
            let az1 = az2;
            az2 = az3;
            az3 = z[k3];
            if az3 <= 0.0 {
                istop = 0;
            }
            z[k3 - 1] = 0.5 * (az2 + 0.5 * (az1 + az3));
        }
        z[mk - 1] = 0.25 * az2 + 0.75 * az3;
        istop += 1;
        if istop == 4 {
            break;
        }
    }
}

fn segmnt(
    x: &mut [f64],
    y: &mut [f64],
    zn: &mut [f64],
    zv: &mut [f64],
    mi: usize,
    mk: usize,
    aidot: &[f64],
    ibegin: &[i32],
    iend: &[i32],
    idat: &[i32],
    qidat: &[f64],
) {
    for k in 0..mk {
        zn[k] = -1.0e-20;
        zv[k] = -1.0e-20;
    }
    let (axmax, axmin) = xmaxmi(x);
    let axbit = (axmax - axmin) / (mk as f64);
    for xi in x.iter_mut() {
        *xi -= axmin;
    }
    for yj in y.iter_mut() {
        *yj -= axmin;
    }
    for i in 0..mi {
        let mut sqcorr = 0.0;
        let mut sumsq = 2.0e-20;
        let id1 = (ibegin[i] - 1) as usize;
        let id2 = iend[i] as usize;
        let ax = x[i];
        for id in id1..id2 {
            let j = (idat[id] - 1) as usize;
            let aij = qidat[id];
            sqcorr += aij * aij;
            let diff = ax - y[j];
            sumsq += aij * diff * diff;
        }
        sqcorr /= aidot[i] * aidot[i];
        if sqcorr > 0.9999 {
            sqcorr = 0.9999;
        }
        sumsq /= aidot[i];
        let mut k = (ax / axbit) as i32 + 1;
        if k > mk as i32 {
            k = mk as i32;
        }
        if k < 1 {
            k = 1;
        }
        let ku = (k - 1) as usize;
        zv[ku] += sumsq;
        zn[ku] += 1.0 - sqcorr;
    }
}

fn strtch(
    x: &mut [f64],
    y: &mut [f64],
    short: f64,
    mi: usize,
    aidot: &[f64],
    ibegin: &[i32],
    iend: &[i32],
    idat: &[i32],
    qidat: &[f64],
) {
    let mut zn = [0.0_f64; 50];
    let mut zv = [0.0_f64; 50];
    for icount in 1..=2 {
        let mk = 20_usize;
        segmnt(x, y, &mut zn, &mut zv, mi, mk, aidot, ibegin, iend, idat, qidat);
        smooth(&mut zv, mk);
        smooth(&mut zn, mk);
        let mut zvsum = 0.0;
        for k in 0..mk {
            zvsum += zv[k] / zn[k];
        }
        let sd = (zvsum / (mk as f64)).sqrt();
        let mut along = 0.0_f64;
        for xi in x.iter_mut() {
            let ax = *xi / sd;
            *xi = ax;
            if along < ax {
                along = ax;
            }
        }
        for yj in y.iter_mut() {
            *yj /= sd;
        }
        if along < short || icount == 2 {
            return;
        }
        let mut mk2 = (along * 5.0) as i32 + 1;
        if mk2 < 10 {
            mk2 = 10;
        }
        if mk2 > 45 {
            mk2 = 45;
        }
        let mk2_u = mk2 as usize;
        segmnt(x, y, &mut zn, &mut zv, mi, mk2_u, aidot, ibegin, iend, idat, qidat);
        smooth(&mut zv, mk2_u);
        smooth(&mut zn, mk2_u);
        let mut zvsum2 = 0.0;
        for k in 0..mk2_u {
            let azv = 1.0 / (0.2 / along + zv[k] / zn[k]).sqrt();
            zvsum2 += azv;
            zv[k] = azv;
        }
        for k in 0..mk2_u {
            zv[k] = zv[k] * along / zvsum2;
        }
        let mut az = 0.0;
        zn[0] = 0.0;
        for k in 0..mk2_u {
            az += zv[k];
            zn[k + 1] = az;
        }
        let axbit = along / (mk2_u as f64);
        for yj in y.iter_mut() {
            let mut iay = (*yj / axbit) as i32 + 1;
            if iay < 1 {
                iay = 1;
            }
            if iay > mk2 {
                iay = mk2;
            }
            let ia = (iay - 1) as usize;
            *yj = zn[ia] + zv[ia] * (*yj / axbit - (iay - 1) as f64);
        }
        yxmult(y, x, ibegin, iend, idat, qidat);
        for i in 0..mi {
            x[i] /= aidot[i];
        }
    }
}

/// Returns `true` if residual exceeded `TOL` on this axis (for R warning).
fn eigy(
    neig: usize,
    ira: i32,
    iresc: i32,
    short: f64,
    mi: usize,
    mk: usize,
    n: usize,
    ibegin: &[i32],
    iend: &[i32],
    idat: &[i32],
    qidat: &[f64],
    xeig_all: &mut [f64],
    yeig_all: &mut [f64],
    ix_all: &[i32],
    aidot: &[f64],
    adotj: &[f64],
    eig_out: &mut f64,
) -> bool {
    let mut y = vec![0.0_f64; n];
    let mut y_tmp = vec![0.0_f64; n];
    let mut y2 = vec![0.0_f64; n];
    let mut y3 = vec![0.0_f64; n];
    let mut y4 = vec![0.0_f64; n];
    let mut y5 = vec![0.0_f64; n];
    let mut x = vec![0.0_f64; mi];

    let mut tot = 0.0;
    for j in 0..n {
        tot += adotj[j];
        y[j] = (j + 1) as f64;
    }
    y[0] = 1.1;

    trans(&y, &mut y_tmp, &mut x, neig, ira, aidot, xeig_all, ix_all, mi, mk, ibegin, iend, idat, qidat);
    y.copy_from_slice(&y_tmp);

    let mut icount = 0_i32;
    let a11_final;
    let a12_final;

    loop {
        let mut a = 0.0;
        for j in 0..n {
            a += y[j] * adotj[j];
        }
        a /= tot;
        let mut ex = 0.0;
        for j in 0..n {
            let ay = y[j] - a;
            ex += ay * ay * adotj[j];
            y[j] = ay;
        }
        ex = ex.sqrt();
        for j in 0..n {
            y[j] /= ex;
        }

        trans(&y, &mut y2, &mut x, neig, ira, aidot, xeig_all, ix_all, mi, mk, ibegin, iend, idat, qidat);
        let mut a = 0.0;
        let mut a11 = 0.0;
        let mut a12 = 0.0;
        let mut a22 = 0.0;
        let mut a23 = 0.0;
        let mut a33 = 0.0;
        let mut a34 = 0.0;
        let mut a44 = 0.0;

        for j in 0..n {
            let ay = y2[j];
            y2[j] = ay / adotj[j];
            a += ay;
            a11 += ay * y[j];
        }
        a /= tot;
        for j in 0..n {
            let ay = y2[j] - (a + a11 * y[j]);
            a12 += ay * ay * adotj[j];
            y2[j] = ay;
        }
        a12 = a12.sqrt();
        for j in 0..n {
            y2[j] /= a12;
        }

        if a12 < TOL || icount > 999 {
            a11_final = a11;
            a12_final = a12;
            break;
        }
        icount += 1;

        trans(&y2, &mut y3, &mut x, neig, ira, aidot, xeig_all, ix_all, mi, mk, ibegin, iend, idat, qidat);
        let mut a = 0.0;
        let mut b13 = 0.0;
        for j in 0..n {
            let ay = y3[j];
            y3[j] = ay / adotj[j];
            a += ay;
            a22 += ay * y2[j];
            b13 += ay * y[j];
        }
        a /= tot;
        for j in 0..n {
            let ay = y3[j] - (a + a22 * y2[j] + b13 * y[j]);
            a23 += ay * ay * adotj[j];
            y3[j] = ay;
        }
        a23 = a23.sqrt();
        let mut skip_to_160 = false;
        if a23 <= TOL {
            a23 = 0.0;
            skip_to_160 = true;
        }

        if !skip_to_160 {
            for j in 0..n {
                y3[j] /= a23;
            }
            trans(&y3, &mut y4, &mut x, neig, ira, aidot, xeig_all, ix_all, mi, mk, ibegin, iend, idat, qidat);
            let mut a = 0.0;
            let mut b14 = 0.0;
            let mut b24 = 0.0;
            for j in 0..n {
                let ay = y4[j];
                y4[j] = ay / adotj[j];
                a += ay;
                a33 += ay * y3[j];
                b14 += ay * y[j];
                b24 += ay * y2[j];
            }
            a /= tot;
            for j in 0..n {
                let ay = y4[j] - (a + a33 * y3[j] + b14 * y[j] + b24 * y2[j]);
                a34 += ay * ay * adotj[j];
                y4[j] = ay;
            }
            a34 = a34.sqrt();
            if a34 <= TOL {
                a34 = 0.0;
            } else {
                for j in 0..n {
                    y4[j] /= a34;
                }
                trans(&y4, &mut y5, &mut x, neig, ira, aidot, xeig_all, ix_all, mi, mk, ibegin, iend, idat, qidat);
                for j in 0..n {
                    a44 += y4[j] * y5[j];
                }
            }
        }

        let mut ax1 = 1.0_f64;
        let mut ax2 = 0.1_f64;
        let mut ax3 = 0.01_f64;
        let mut ax4 = 0.001_f64;
        for itimes in 1..=100 {
            let axx1 = a11 * ax1 + a12 * ax2;
            let axx2 = a12 * ax1 + a22 * ax2 + a23 * ax3;
            let axx3 = a23 * ax2 + a33 * ax3 + a34 * ax4;
            let axx4 = a34 * ax3 + a44 * ax4;
            ax1 = a11 * axx1 + a12 * axx2;
            ax2 = a12 * axx1 + a22 * axx2 + a23 * axx3;
            ax3 = a23 * axx2 + a33 * axx3 + a34 * axx4;
            ax4 = a34 * axx3 + a44 * axx4;
            let ex = (ax1 * ax1 + ax2 * ax2 + ax3 * ax3 + ax4 * ax4).sqrt();
            ax1 /= ex;
            ax2 /= ex;
            ax3 /= ex;
            ax4 /= ex;
            if itimes % 5 == 0 {
                let exx = ex.sqrt();
                let resi = ((ax1 - axx1 / exx).powi(2)
                    + (ax2 - axx2 / exx).powi(2)
                    + (ax3 - axx3 / exx).powi(2)
                    + (ax4 - axx4 / exx).powi(2))
                .sqrt();
                if resi < TOL * 0.05 {
                    break;
                }
            }
        }

        for j in 0..n {
            y[j] = ax1 * y[j] + ax2 * y2[j] + ax3 * y3[j] + ax4 * y4[j];
        }
    }

    let warn = a12_final > TOL;
    let (aymax, aymin) = xmaxmi(&y);
    let sign = if -aymin > aymax { -1.0 } else { 1.0 };
    for yj in y.iter_mut() {
        *yj *= sign;
    }
    yxmult(&y, &mut x, ibegin, iend, idat, qidat);
    for i in 0..mi {
        x[i] /= aidot[i];
    }

    if iresc != 0 && a11_final <= 0.999 {
        for _ in 0..iresc {
            strtch(&mut x, &mut y, short, mi, aidot, ibegin, iend, idat, qidat);
        }
        xeig_all[neig * mi..(neig + 1) * mi].copy_from_slice(&x);
        yeig_all[neig * n..(neig + 1) * n].copy_from_slice(&y);
        *eig_out = a11_final;
        return warn;
    }

    let mut axlong = 0.0;
    for i in 0..mi {
        axlong += aidot[i] * x[i] * x[i];
    }
    axlong = axlong.sqrt();
    for xi in x.iter_mut() {
        *xi /= axlong;
    }
    for yj in y.iter_mut() {
        *yj /= axlong;
    }

    let mut sumsq = 0.0;
    for i in 0..mi {
        let id1 = (ibegin[i] - 1) as usize;
        let id2 = iend[i] as usize;
        let ax = x[i];
        for id in id1..id2 {
            let j = (idat[id] - 1) as usize;
            let diff = ax - y[j];
            sumsq += qidat[id] * diff * diff;
        }
    }
    let mut sd = (sumsq / tot).sqrt();
    if a11_final > 0.999 {
        sd = aymax / axlong;
        let sd1 = -aymin / axlong;
        if sd1 > sd {
            sd = sd1;
        }
    }
    for yj in y.iter_mut() {
        *yj /= sd;
    }

    xeig_all[neig * mi..(neig + 1) * mi].copy_from_slice(&x);
    yeig_all[neig * n..(neig + 1) * n].copy_from_slice(&y);
    *eig_out = a11_final;
    warn
}

/// Complete `decorana` driver called from `src/data2hill.c`.
/// Returns a bitmask of axes (bits 0..3) where residual exceeded tolerance.
#[no_mangle]
pub unsafe extern "C" fn rs_decorana(
    ibegin: *const i32,
    iend: *const i32,
    idat: *const i32,
    qidat: *const f64,
    nr: i32,
    nc: i32,
    nid: i32,
    ira: i32,
    iresc: i32,
    xshort: f64,
    imk: i32,
    aidot: *const f64,
    adotj: *const f64,
    rxeig: *mut f64,
    ryeig: *mut f64,
    reig: *mut f64,
) -> i32 {
    let mi = nr as usize;
    let n = nc as usize;
    let nid_u = nid as usize;
    let mk = (imk + MKPAD as i32) as usize;

    let ibegin = std::slice::from_raw_parts(ibegin, mi);
    let iend = std::slice::from_raw_parts(iend, mi);
    let idat = std::slice::from_raw_parts(idat, nid_u);
    let qidat = std::slice::from_raw_parts(qidat, nid_u);
    let aidot = std::slice::from_raw_parts(aidot, mi);
    let adotj = std::slice::from_raw_parts(adotj, n);
    let xeig = std::slice::from_raw_parts_mut(rxeig, mi * NAXES);
    let yeig = std::slice::from_raw_parts_mut(ryeig, n * NAXES);
    let eig = std::slice::from_raw_parts_mut(reig, NAXES);

    let mut ix = vec![0_i32; 3 * mi];
    let mut warn_mask = 0_i32;

    for i in 0..NAXES {
        let mut ev = 0.0_f64;
        let warned = eigy(
            i, ira, iresc, xshort, mi, mk, n, ibegin, iend, idat, qidat, xeig, yeig, &ix, aidot,
            adotj, &mut ev,
        );
        if warned {
            warn_mask |= 1 << i;
        }
        eig[i] = ev;
        if ev.is_nan() || ev < ZEROEIG {
            xeig[i * mi..(i + 1) * mi].fill(0.0);
            yeig[i * n..(i + 1) * n].fill(0.0);
            eig[i] = 0.0;
        }
        if ira == 0 && i != NAXES - 1 {
            cutup(&xeig[i * mi..(i + 1) * mi], &mut ix[i * mi..(i + 1) * mi], mk);
        }
    }

    for i in 0..NAXES {
        let mut x_tmp = vec![0.0_f64; mi];
        yxmult(&yeig[i * n..(i + 1) * n], &mut x_tmp, ibegin, iend, idat, qidat);
        for j in 0..mi {
            xeig[i * mi + j] = x_tmp[j] / aidot[j];
        }
    }

    warn_mask
}
