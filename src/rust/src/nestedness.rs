//! Null-model simulation and random rarefaction kernels,
//! ported from `src/nestedness.c`.
//!
//! Calls R's RNG (`GetRNGstate`, `PutRNGstate`, `R_unif_index`) directly via
//! C-ABI so `set.seed()` in R reproduces `vegan` results bit-for-bit.

use std::slice;

use crate::check_user_interrupt;

const BACKSTEP: usize = 4;
const SORTLIMIT: usize = 100;

#[cfg(not(test))]
extern "C" {
    fn GetRNGstate();
    fn PutRNGstate();
    fn R_unif_index(dn: f64) -> f64;
}

#[inline(always)]
fn get_rng_state() {
    #[cfg(not(test))]
    unsafe {
        GetRNGstate();
    }
}

#[inline(always)]
fn put_rng_state() {
    #[cfg(not(test))]
    unsafe {
        PutRNGstate();
    }
}

#[inline(always)]
fn irand(imax: usize) -> usize {
    #[cfg(not(test))]
    unsafe {
        R_unif_index((imax as f64) + 1.0) as usize
    }
    #[cfg(test)]
    {
        imax % (imax + 1)
    }
}

#[inline(always)]
fn i2rand(max_idx: usize) -> (usize, usize) {
    let r0 = irand(max_idx);
    let mut r1 = irand(max_idx);
    while r1 == r0 {
        r1 = irand(max_idx);
    }
    (r0, r1)
}

#[inline(always)]
fn indx(i: usize, j: usize, nr: usize) -> usize {
    i + nr * j
}

#[inline(always)]
fn get2x2(len: usize, nr: usize) -> [usize; 4] {
    let a = irand(len);
    let i0 = a % nr;
    let j0 = a / nr;
    let mut d;
    let mut i;
    let mut j;
    loop {
        d = irand(len);
        i = d % nr;
        j = d / nr;
        if i != i0 && j != j0 {
            break;
        }
    }
    let c = i + j0 * nr;
    let b = i0 + j * nr;
    [a, c, b, d]
}

fn quasiswap(m: &mut [i32], nr: usize, nc: usize, thin: i32) {
    let nr1 = nr - 1;
    let nc1 = nc - 1;
    let n = nr * nc;
    let n1 = n - 1;

    let mut mtot: i64 = 0;
    let mut ss: i64 = 0;
    for &v in m.iter() {
        let vi = v as i64;
        mtot += vi;
        ss += vi * vi;
    }

    let mut intcheck = 0_usize;
    while ss > mtot {
        for _ in 0..thin {
            let a = irand(n1);
            let r0 = a % nr;
            let c0 = a / nr;
            let mut r1 = irand(nr1);
            while r1 == r0 {
                r1 = irand(nr1);
            }
            let c = indx(r1, c0, nr);
            if m[c] == 0 && m[a] == 0 {
                continue;
            }
            let mut c1 = irand(nc1);
            while c1 == c0 {
                c1 = irand(nc1);
            }
            let b = indx(r0, c1, nr);
            let d = indx(r1, c1, nr);
            if m[d] > 0 && m[a] > 0 && m[a] + m[d] - m[b] - m[c] >= 2 {
                ss -= 2 * (m[a] as i64 + m[d] as i64 - m[b] as i64 - m[c] as i64 - 2);
                m[a] -= 1;
                m[d] -= 1;
                m[b] += 1;
                m[c] += 1;
            } else if m[c] > 0 && m[b] > 0 && m[b] + m[c] - m[a] - m[d] >= 2 {
                ss -= 2 * (m[b] as i64 + m[c] as i64 - m[a] as i64 - m[d] as i64 - 2);
                m[a] += 1;
                m[d] += 1;
                m[b] -= 1;
                m[c] -= 1;
            }
        }
        if intcheck % 10000 == 9999 {
            check_user_interrupt();
        }
        intcheck += 1;
    }
}

fn trialswap(m: &mut [i32], nr: usize, nc: usize, thin: i32) {
    let n1 = nr * nc - 1;
    let nr1 = nr - 1;
    let nc1 = nc - 1;
    for _ in 0..thin {
        let a = irand(n1);
        let r0 = a % nr;
        let c0 = a / nr;
        let mut r1 = irand(nr1);
        while r1 == r0 {
            r1 = irand(nr1);
        }
        let c = indx(r1, c0, nr);
        if m[a] == m[c] {
            continue;
        }
        let mut c1 = irand(nc1);
        while c1 == c0 {
            c1 = irand(nc1);
        }
        let b = indx(r0, c1, nr);
        let d = indx(r1, c1, nr);
        match m[b] | (m[c] << 1) | (m[d] << 2) {
            3 => {
                m[a] = 1;
                m[b] = 0;
                m[c] = 0;
                m[d] = 1;
            }
            4 => {
                m[a] = 0;
                m[b] = 1;
                m[c] = 1;
                m[d] = 0;
            }
            _ => {}
        }
    }
}

fn swap(m: &mut [i32], nr: usize, nc: usize, thin: i32) {
    let nr1 = nr - 1;
    let nc1 = nc - 1;
    let n1 = nr * nc - 1;
    let mut intcheck = 0_usize;
    for _ in 0..thin {
        loop {
            if intcheck % 10000 == 9999 {
                check_user_interrupt();
            }
            intcheck += 1;
            let a = irand(n1);
            let r0 = a % nr;
            let c0 = a / nr;
            let mut r1 = irand(nr1);
            while r1 == r0 {
                r1 = irand(nr1);
            }
            let c = indx(r1, c0, nr);
            if m[a] == m[c] {
                continue;
            }
            let mut c1 = irand(nc1);
            while c1 == c0 {
                c1 = irand(nc1);
            }
            let b = indx(r0, c1, nr);
            let d = indx(r1, c1, nr);
            if m[d] == 1 && m[a] == 1 && m[b] == 0 {
                m[a] = 0;
                m[d] = 0;
                m[b] = 1;
                m[c] = 1;
                break;
            }
            if m[b] == 1 && m[c] == 1 && m[d] == 0 {
                m[a] = 1;
                m[d] = 1;
                m[b] = 0;
                m[c] = 0;
                break;
            }
        }
    }
}

fn curveball(m: &mut [i32], nr: usize, nc: usize, thin: i32, uniq: &mut [usize]) {
    for _ in 0..thin {
        let (r0, r1) = i2rand(nr - 1);
        let mut ind = 0_usize;
        let mut nsp1 = 0_usize;
        let mut nsp2 = 0_usize;
        for j in 0..nc {
            let jind = j * nr;
            let v0 = m[r0 + jind];
            let v1 = m[r1 + jind];
            if v0 > 0 && v1 == 0 {
                uniq[ind] = j;
                ind += 1;
                nsp1 += 1;
            }
            if v1 > 0 && v0 == 0 {
                uniq[ind] = j;
                ind += 1;
                nsp2 += 1;
            }
        }
        if nsp1 > 0 && nsp2 > 0 {
            let mut j = ind - 1;
            while j >= nsp1 {
                let itmp = irand(j);
                uniq.swap(j, itmp);
                if j == 0 {
                    break;
                }
                j -= 1;
            }
            for &col in &uniq[..nsp1] {
                m[indx(r0, col, nr)] = 1;
                m[indx(r1, col, nr)] = 0;
            }
            for &col in &uniq[nsp1..ind] {
                m[indx(r0, col, nr)] = 0;
                m[indx(r1, col, nr)] = 1;
            }
        }
    }
}

fn boostedqswap(m: &mut [i32], nr: usize, nc: usize, work: &mut [usize]) {
    let mut tot: i64 = 0;
    let mut ss: i64 = 0;
    for &v in m.iter() {
        let vi = v as i64;
        tot += vi;
        ss += vi * vi;
    }

    let mut intcheck = 0_usize;
    while ss > tot {
        let (r0, r1) = i2rand(nr - 1);
        let mut isp1: isize = -1;
        let mut isp2: isize = -1;
        for j in 0..nc {
            let k = j * nr;
            if m[r0 + k] == m[r1 + k] {
                continue;
            }
            if m[r0 + k] > m[r1 + k] {
                isp1 += 1;
                work[isp1 as usize] = j;
            } else {
                isp2 += 1;
                work[isp2 as usize + nc] = j;
            }
        }
        if isp1 >= 0 && isp2 >= 0 {
            let mut isp = isp1.min(isp2) as usize;
            isp = irand(isp);
            let isp1_u = isp1 as usize;
            let isp2_u = isp2 as usize;
            if isp1_u > isp {
                for j in (isp + 1..=isp1_u).rev() {
                    let k = irand(j);
                    work[k] = work[j];
                }
            }
            if isp2_u > isp {
                for j in (isp + 1..=isp2_u).rev() {
                    let k = irand(j);
                    work[k + nc] = work[j + nc];
                }
            }
            for j in 0..=isp {
                let k = work[j] * nr;
                ss -= 2 * (m[r0 + k] as i64 - m[r1 + k] as i64) - 2;
                m[r0 + k] -= 1;
                m[r1 + k] += 1;
            }
            for j in 0..=isp {
                let k = work[j + nc] * nr;
                ss -= 2 * (m[r1 + k] as i64 - m[r0 + k] as i64) - 2;
                m[r0 + k] += 1;
                m[r1 + k] -= 1;
            }
        }
        if intcheck % 10000 == 9999 {
            check_user_interrupt();
        }
        intcheck += 1;
    }
}

fn greedyqswap(m: &mut [i32], nr: usize, nc: usize, thin: i32, big: &mut Vec<usize>) {
    let nr1 = nr - 1;
    let nc1 = nc - 1;
    let n = nr * nc;
    big.clear();
    for (i, &v) in m.iter().enumerate() {
        if v > 1 {
            big.push(i);
        }
    }

    let mut intcheck = 0_usize;
    while !big.is_empty() {
        for i in 0..thin {
            let mut pick = 0_usize;
            let a = if i == 0 {
                if big.is_empty() {
                    break;
                }
                pick = irand(big.len() - 1);
                big[pick]
            } else {
                irand(n - 1)
            };
            let r0 = a % nr;
            let c0 = a / nr;
            let mut r1 = irand(nr1);
            while r1 == r0 {
                r1 = irand(nr1);
            }
            let c = indx(r1, c0, nr);
            if m[a] == 0 && m[c] == 0 {
                continue;
            }
            let mut c1 = irand(nc1);
            while c1 == c0 {
                c1 = irand(nc1);
            }
            let b = indx(r0, c1, nr);
            let d = indx(r1, c1, nr);
            if m[d] > 0 && m[a] > 0 && m[a] + m[d] - m[b] - m[c] >= 2 {
                m[a] -= 1;
                m[d] -= 1;
                m[b] += 1;
                m[c] += 1;
                if m[a] == 1 {
                    if i == 0 {
                        big.swap_remove(pick);
                    } else if let Some(pos) = big.iter().position(|&v| v == a) {
                        big.swap_remove(pos);
                    }
                }
                if m[d] == 1 {
                    if let Some(pos) = big.iter().position(|&v| v == d) {
                        big.swap_remove(pos);
                    }
                }
                if m[b] == 2 {
                    big.push(b);
                }
                if m[c] == 2 {
                    big.push(c);
                }
            } else if m[c] > 0 && m[b] > 0 && m[b] + m[c] - m[a] - m[d] >= 2 {
                m[a] += 1;
                m[d] += 1;
                m[b] -= 1;
                m[c] -= 1;
                if m[b] == 1 {
                    if let Some(pos) = big.iter().position(|&v| v == b) {
                        big.swap_remove(pos);
                    }
                }
                if m[c] == 1 {
                    if let Some(pos) = big.iter().position(|&v| v == c) {
                        big.swap_remove(pos);
                    }
                }
                if m[a] == 2 {
                    big.push(a);
                }
                if m[d] == 2 {
                    big.push(d);
                }
            }
        }
        if intcheck % 10000 == 9999 {
            check_user_interrupt();
        }
        intcheck += 1;
    }
}

#[inline(always)]
fn is_diag(sm: &[i32; 4]) -> (i32, i32) {
    let sx = sm.iter().filter(|&&v| v > 0).count();
    let mut retval = 0;
    let mut change = 0;
    match sx {
        2 => {
            if sm[1] > 0 && sm[2] > 0 {
                retval = sm[1].min(sm[2]);
                if sm[1] != sm[2] {
                    change = 1;
                }
            } else if sm[0] > 0 && sm[3] > 0 {
                retval = if sm[0] < sm[3] { -sm[0] } else { -sm[3] };
                if sm[0] != sm[3] {
                    change = 1;
                }
            }
        }
        3 => {
            if sm[0] == 0 || sm[3] == 0 {
                retval = sm[1].min(sm[2]);
                if sm[1] == sm[2] {
                    change = -1;
                }
            } else {
                retval = if sm[0] < sm[3] { -sm[0] } else { -sm[3] };
                if sm[0] == sm[3] {
                    change = -1;
                }
            }
        }
        4 => {
            retval = sm[1].min(sm[2]);
            change = if sm[1] == sm[2] { -2 } else { -1 };
        }
        _ => {}
    }
    (retval, change)
}

#[inline(always)]
fn is_diag_fill(sm: &[i32; 4]) -> i32 {
    let sx = sm.iter().filter(|&&v| v > 0).count();
    match sx {
        2 => {
            if sm[0] == sm[3] && sm[1] == sm[2] {
                if sm[1] > 0 {
                    sm[1].min(sm[2])
                } else if sm[0] < sm[3] {
                    -sm[0]
                } else {
                    -sm[3]
                }
            } else {
                0
            }
        }
        3 => {
            if sm[0] != sm[3] && sm[1] != sm[2] {
                if sm[0] == 0 || sm[3] == 0 {
                    sm[1].min(sm[2])
                } else if sm[0] < sm[3] {
                    -sm[0]
                } else {
                    -sm[3]
                }
            } else {
                0
            }
        }
        _ => 0,
    }
}

fn swapcount(m: &mut [i32], nr: usize, nc: usize, thin: i32) {
    const PM: [i32; 4] = [1, -1, -1, 1];
    let n1 = nr * nc - 1;
    let mut changed = 0_i32;
    let mut intcheck = 0_usize;
    while changed < thin {
        let ij = get2x2(n1, nr);
        let sm = [m[ij[0]], m[ij[1]], m[ij[2]], m[ij[3]]];
        let ev = is_diag_fill(&sm);
        if ev != 0 {
            for k in 0..4 {
                m[ij[k]] += PM[k] * ev;
            }
            changed += 1;
        }
        if intcheck % 10000 == 9999 {
            check_user_interrupt();
        }
        intcheck += 1;
    }
}

fn rswapcount(m: &mut [i32], nr: usize, nc: usize, mfill: i32) {
    const PM: [i32; 4] = [1, -1, -1, 1];
    let n = nr * nc;
    let mut cfill = m.iter().filter(|&&v| v > 0).count() as i32;
    let mut intcheck = 0_usize;
    while cfill != mfill {
        let ij = get2x2(n - 1, nr);
        let sm = [m[ij[0]], m[ij[1]], m[ij[2]], m[ij[3]]];
        let (ev, change) = is_diag(&sm);
        if ev != 0 {
            if change == 0 {
                for k in 0..4 {
                    m[ij[k]] += PM[k] * ev;
                }
            } else if (change < 0 && mfill < cfill) || (change > 0 && mfill > cfill) {
                for k in 0..4 {
                    m[ij[k]] += PM[k] * ev;
                }
                cfill += change;
            }
        }
        if intcheck % 10000 == 9999 {
            check_user_interrupt();
        }
        intcheck += 1;
    }
}

#[inline(always)]
fn is_diag_simple(sm: &[f64; 4]) -> bool {
    let sx = sm.iter().filter(|&&v| v > 0.0).count();
    match sx {
        2 => (sm[1] > 0.0 && sm[2] > 0.0) || (sm[0] > 0.0 && sm[3] > 0.0),
        4 => true,
        _ => false,
    }
}

fn abuswap(m: &mut [f64], nr: usize, nc: usize, thin: i32, direct: i32) {
    let n1 = nr * nc - 1;
    let mut changed = 0_i32;
    let mut intcheck = 0_usize;
    while changed < thin {
        let ij = get2x2(n1, nr);
        let sm = [m[ij[0]], m[ij[1]], m[ij[2]], m[ij[3]]];
        if is_diag_simple(&sm) {
            if direct == 0 {
                m[ij[0]] = sm[1];
                m[ij[1]] = sm[0];
                m[ij[2]] = sm[3];
                m[ij[3]] = sm[2];
            } else {
                m[ij[0]] = sm[2];
                m[ij[1]] = sm[3];
                m[ij[2]] = sm[0];
                m[ij[3]] = sm[1];
            }
            changed += 1;
        }
        if intcheck % 10000 == 9999 {
            check_user_interrupt();
        }
        intcheck += 1;
    }
}

fn backtrack(
    out: &mut [i32],
    rowsum: &[i32],
    colsum: &[i32],
    fill: i32,
    nr: usize,
    nc: usize,
    rfill: &mut [i32],
    cfill: &mut [i32],
    ind: &mut [usize],
) {
    let n = nr * nc;
    let mut izero: isize = n as isize - 1;
    let mut ielig: isize = n as isize - 1;
    let mut npick: i32 = 0;
    let mut oldpick: i32 = 0;
    let mut ndrop: usize = 1;
    let mut dropouts = [0_usize; BACKSTEP];
    let mut idrop: isize = -1;

    for (i, slot) in ind.iter_mut().enumerate() {
        *slot = i;
    }
    rfill.fill(0);
    cfill.fill(0);

    for (ir, &rs) in rowsum.iter().enumerate() {
        if rs <= 0 {
            let mut i = ielig;
            while i >= 0 {
                if ind[i as usize] % nr == ir {
                    ind.swap(i as usize, ielig as usize);
                    ielig -= 1;
                }
                i -= 1;
            }
        }
    }
    for (ic, &cs) in colsum.iter().enumerate() {
        if cs <= 0 {
            let mut i = ielig;
            while i >= 0 {
                if ind[i as usize] / nr == ic {
                    ind.swap(i as usize, ielig as usize);
                    ielig -= 1;
                }
                i -= 1;
            }
        }
    }

    while npick < fill {
        while ielig >= 0 {
            let i = irand(ielig as usize);
            let ir = ind[i] % nr;
            let ic = ind[i] / nr;
            npick += 1;
            ind.swap(i, ielig as usize);
            if ielig < izero {
                ind.swap(ielig as usize, izero as usize);
            }
            ielig -= 1;
            izero -= 1;
            rfill[ir] += 1;
            if rfill[ir] == rowsum[ir] {
                let mut k = ielig;
                while k >= 0 {
                    if ind[k as usize] % nr == ir {
                        ind.swap(k as usize, ielig as usize);
                        ielig -= 1;
                    }
                    k -= 1;
                }
            }
            cfill[ic] += 1;
            if cfill[ic] == colsum[ic] {
                let mut k = ielig;
                while k >= 0 {
                    if ind[k as usize] / nr == ic {
                        ind.swap(k as usize, ielig as usize);
                        ielig -= 1;
                    }
                    k -= 1;
                }
            }
        }

        check_user_interrupt();
        if npick == fill {
            break;
        }

        if npick < oldpick {
            let lastpick = izero + ndrop as isize - oldpick as isize + npick as isize;
            let mut i = izero + 1;
            while i <= lastpick {
                let iu = i as usize;
                let cur_len = (idrop + 1).max(0) as usize;
                if let Some(k) = dropouts[..cur_len].iter().position(|&v| v == ind[iu]) {
                    dropouts[k] = dropouts[idrop as usize];
                    idrop -= 1;
                } else {
                    rfill[ind[iu] % nr] -= 1;
                    cfill[ind[iu] / nr] -= 1;
                    npick -= 1;
                    izero += 1;
                    if (izero as usize) < iu {
                        ind.swap(iu, izero as usize);
                    }
                }
                i += 1;
            }
            let mut i_scan: isize = -1;
            while idrop >= 0 {
                i_scan += 1;
                let iu = i_scan as usize;
                let cur_len = (idrop + 1) as usize;
                if let Some(k) = dropouts[..cur_len].iter().position(|&v| v == ind[iu]) {
                    rfill[ind[iu] % nr] += 1;
                    cfill[ind[iu] / nr] += 1;
                    ind.swap(iu, izero as usize);
                    izero -= 1;
                    npick += 1;
                    dropouts[k] = dropouts[idrop as usize];
                    idrop -= 1;
                }
            }
        }

        if oldpick < npick {
            ndrop = 1;
            oldpick = npick;
        } else if ndrop < BACKSTEP && ndrop < npick as usize {
            ndrop += 1;
        }

        idrop = -1;
        for _ in 0..ndrop {
            let i = irand(npick as usize - 1) + (izero + 1) as usize;
            idrop += 1;
            dropouts[idrop as usize] = ind[i];
            rfill[ind[i] % nr] -= 1;
            cfill[ind[i] / nr] -= 1;
            npick -= 1;
            ielig += 1;
            izero += 1;
            ind.swap(i, izero as usize);
            ind.swap(izero as usize, ielig as usize);
        }

        let mut i = izero;
        while i > ielig {
            let iu = i as usize;
            let ir = ind[iu] % nr;
            let ic = ind[iu] / nr;
            if rfill[ir] < rowsum[ir] && cfill[ic] < colsum[ic] {
                ielig += 1;
                ind.swap(iu, ielig as usize);
            }
            i -= 1;
        }
    }

    out.fill(0);
    for &idx in &ind[(izero + 1) as usize..n] {
        out[idx] = 1;
    }
}

// ---- C-ABI entry points ----

/// Sequential swap methods: `method_code`: 1 = trialswap, 2 = swap, 3 = swapcount.
#[no_mangle]
pub unsafe extern "C" fn rs_do_swap(
    x: *const i32,
    out: *mut i32,
    nr: i32,
    nc: i32,
    nsim: i32,
    thin: i32,
    method_code: i32,
) -> i32 {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let ny = nsim as usize;
    let n = nr_u * nc_u;
    let mut ix = if n > 0 {
        slice::from_raw_parts(x, n).to_vec()
    } else {
        Vec::new()
    };
    let out_s = slice::from_raw_parts_mut(out, n * ny);

    get_rng_state();
    for i in 0..ny {
        match method_code {
            1 => trialswap(&mut ix, nr_u, nc_u, thin),
            2 => swap(&mut ix, nr_u, nc_u, thin),
            3 => swapcount(&mut ix, nr_u, nc_u, thin),
            _ => {
                put_rng_state();
                return -1;
            }
        }
        out_s[i * n..(i + 1) * n].copy_from_slice(&ix);
    }
    put_rng_state();
    0
}

#[no_mangle]
pub unsafe extern "C" fn rs_do_curveball(
    x: *const i32,
    out: *mut i32,
    nr: i32,
    nc: i32,
    nsim: i32,
    thin: i32,
) {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let ny = nsim as usize;
    let n = nr_u * nc_u;
    let mut ix = if n > 0 {
        slice::from_raw_parts(x, n).to_vec()
    } else {
        Vec::new()
    };
    let mut work = vec![0_usize; 2 * nc_u];
    let out_s = slice::from_raw_parts_mut(out, n * ny);

    get_rng_state();
    for i in 0..ny {
        curveball(&mut ix, nr_u, nc_u, thin, &mut work);
        out_s[i * n..(i + 1) * n].copy_from_slice(&ix);
    }
    put_rng_state();
}

#[no_mangle]
pub unsafe extern "C" fn rs_do_abuswap(
    x: *const f64,
    out: *mut f64,
    nr: i32,
    nc: i32,
    nsim: i32,
    thin: i32,
    direct: i32,
) {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let ny = nsim as usize;
    let n = nr_u * nc_u;
    let mut rx = if n > 0 {
        slice::from_raw_parts(x, n).to_vec()
    } else {
        Vec::new()
    };
    let out_s = slice::from_raw_parts_mut(out, n * ny);

    get_rng_state();
    for i in 0..ny {
        abuswap(&mut rx, nr_u, nc_u, thin, direct);
        out_s[i * n..(i + 1) * n].copy_from_slice(&rx);
    }
    put_rng_state();
}

/// Non-sequential qswap methods: `method_code`: 1 = quasiswap, 2 = rswapcount.
#[no_mangle]
pub unsafe extern "C" fn rs_do_qswap(
    x: *mut i32,
    nr: i32,
    nc: i32,
    nsim: i32,
    arg4: i32,
    method_code: i32,
) -> i32 {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let ny = nsim as usize;
    let n = nr_u * nc_u;
    let ix = slice::from_raw_parts_mut(x, n * ny);

    get_rng_state();
    for i in 0..ny {
        let mat = &mut ix[i * n..(i + 1) * n];
        match method_code {
            1 => quasiswap(mat, nr_u, nc_u, arg4),
            2 => rswapcount(mat, nr_u, nc_u, arg4),
            _ => {
                put_rng_state();
                return -1;
            }
        }
    }
    put_rng_state();
    0
}

#[no_mangle]
pub unsafe extern "C" fn rs_do_boostedqswap(x: *mut i32, nr: i32, nc: i32, nsim: i32) {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let ny = nsim as usize;
    let n = nr_u * nc_u;
    let ix = slice::from_raw_parts_mut(x, n * ny);
    let mut work = vec![0_usize; 2 * nc_u];

    get_rng_state();
    for i in 0..ny {
        boostedqswap(&mut ix[i * n..(i + 1) * n], nr_u, nc_u, &mut work);
    }
    put_rng_state();
}

#[no_mangle]
pub unsafe extern "C" fn rs_do_greedyqswap(
    x: *mut i32,
    nr: i32,
    nc: i32,
    nsim: i32,
    thin: i32,
    fill: i32,
) {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let ny = nsim as usize;
    let n = nr_u * nc_u;
    let ix = slice::from_raw_parts_mut(x, n * ny);
    let mut big = Vec::with_capacity((fill.max(0) / 2) as usize);

    get_rng_state();
    for i in 0..ny {
        greedyqswap(&mut ix[i * n..(i + 1) * n], nr_u, nc_u, thin, &mut big);
    }
    put_rng_state();
}

#[no_mangle]
pub unsafe extern "C" fn rs_do_rcfill(
    nmat: i32,
    rs: *const i32,
    nrow: i32,
    cs: *const i32,
    ncol: i32,
    out: *mut i32,
) {
    let nr = nrow as usize;
    let nc = ncol as usize;
    let nm = nmat as usize;
    let rowsum = slice::from_raw_parts(rs, nr);
    let colsum = slice::from_raw_parts(cs, nc);
    let x = slice::from_raw_parts_mut(out, nm * nr * nc);
    x.fill(0);

    let mut rfill = vec![0_i32; nr];
    let mut cfill = vec![0_i32; nc];
    let mut rind = vec![0_usize; nr];
    let mut cind = vec![0_usize; nc];

    get_rng_state();
    for k in 0..nm {
        let offset = k * nr * nc;
        let mut rlen: isize = -1;
        for i in 0..nr {
            if rowsum[i] > 0 {
                rlen += 1;
                rind[rlen as usize] = i;
            }
            rfill[i] = 0;
        }
        let mut clen: isize = -1;
        for j in 0..nc {
            if colsum[j] > 0 {
                clen += 1;
                cind[clen as usize] = j;
            }
            cfill[j] = 0;
        }
        while rlen >= 0 && clen >= 0 {
            let i = irand(rlen as usize);
            let j = irand(clen as usize);
            let ri = rind[i];
            let cj = cind[j];
            x[offset + ri + nr * cj] += 1;
            rfill[ri] += 1;
            if rfill[ri] >= rowsum[ri] {
                rind[i] = rind[rlen as usize];
                rlen -= 1;
            }
            cfill[cj] += 1;
            if cfill[cj] >= colsum[cj] {
                cind[j] = cind[clen as usize];
                clen -= 1;
            }
        }
    }
    put_rng_state();
}

#[no_mangle]
pub unsafe extern "C" fn rs_do_backtrack(
    nmat: i32,
    rs: *const i32,
    nr: i32,
    cs: *const i32,
    nc: i32,
    out: *mut i32,
) {
    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let nm = nmat as usize;
    let n = nr_u * nc_u;
    let rowsum = slice::from_raw_parts(rs, nr_u);
    let colsum = slice::from_raw_parts(cs, nc_u);
    let fill: i32 = rowsum.iter().copied().sum();
    let iout = slice::from_raw_parts_mut(out, nm * n);

    let mut ind = vec![0_usize; n];
    let mut rfill = vec![0_i32; nr_u];
    let mut cfill = vec![0_i32; nc_u];
    let mut x = vec![0_i32; n];

    get_rng_state();
    for i in 0..nm {
        backtrack(&mut x, rowsum, colsum, fill, nr_u, nc_u, &mut rfill, &mut cfill, &mut ind);
        iout[i * n..(i + 1) * n].copy_from_slice(&x);
    }
    put_rng_state();
}

/// Random rarefaction of a single integer abundance row.
/// Writes the rarefied counts into `out` (length `n`).
#[no_mangle]
pub unsafe extern "C" fn rs_do_rrarefy(row: *const i32, n: i32, size: i32, out: *mut i32) {
    let n_u = n as usize;
    let irow = slice::from_raw_parts(row, n_u);
    let rarefied = slice::from_raw_parts_mut(out, n_u);

    let mut spec = Vec::with_capacity(n_u);
    let mut count = Vec::with_capacity(n_u);
    let mut tot: i64 = 0;
    for (i, &v) in irow.iter().enumerate() {
        if v > 0 {
            spec.push(i);
            count.push(v);
            tot += v as i64;
        }
    }

    if tot <= size as i64 {
        rarefied.copy_from_slice(irow);
        return;
    }

    if spec.len() > SORTLIMIT {
        let mut order: Vec<usize> = (0..spec.len()).collect();
        order.sort_by(|&a, &b| count[b].cmp(&count[a]));
        let new_spec: Vec<usize> = order.iter().map(|&k| spec[k]).collect();
        let new_count: Vec<i32> = order.iter().map(|&k| count[k]).collect();
        spec = new_spec;
        count = new_count;
    }

    rarefied.fill(0);
    get_rng_state();
    for _ in 0..size {
        let take = irand((tot - 1) as usize) as i64;
        let mut accum: i64 = 0;
        for j in 0..spec.len() {
            accum += count[j] as i64;
            if take < accum {
                rarefied[spec[j]] += 1;
                count[j] -= 1;
                tot -= 1;
                break;
            }
        }
    }
    put_rng_state();
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn diag_helpers_sanity() {
        assert_eq!(is_diag(&[1, 0, 0, 1]), (-1, 0));
        assert_eq!(is_diag(&[0, 2, 2, 0]), (2, 0));
        assert_eq!(is_diag_fill(&[0, 1, 1, 0]), 1);
        assert!(is_diag_simple(&[1.0, 0.0, 0.0, 1.0]));
        assert!(!is_diag_simple(&[1.0, 1.0, 1.0, 0.0]));
    }
}
