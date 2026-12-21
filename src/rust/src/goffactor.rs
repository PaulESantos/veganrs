//! Goodness-of-fit for factors and weighted matrix centering,
//! ported from `src/goffactor.c`.

use std::slice;

/// Sum of weighted variances within factor levels across all ordination columns.
/// Assumes `f` contains 0-based factor indices in `0..nlev`.
#[no_mangle]
pub unsafe extern "C" fn rs_goffactor(
    ord: *const f64,
    f: *const i32,
    w: *const f64,
    nrow: i32,
    ndim: i32,
    nlev: i32,
    sw: *mut f64,
    swx: *mut f64,
    swxx: *mut f64,
    var: *mut f64,
) {
    if nrow <= 0 || ndim <= 0 || nlev <= 0 {
        if !var.is_null() {
            *var = 0.0;
        }
        return;
    }

    let nrow = nrow as usize;
    let ndim = ndim as usize;
    let nlev = nlev as usize;

    let ord = slice::from_raw_parts(ord, nrow * ndim);
    let f = slice::from_raw_parts(f, nrow);
    let w = slice::from_raw_parts(w, nrow);
    let sw = slice::from_raw_parts_mut(sw, nlev);
    let swx = slice::from_raw_parts_mut(swx, nlev);
    let swxx = slice::from_raw_parts_mut(swxx, nlev);

    sw.fill(0.0);
    for j in 0..nrow {
        let lvl = f[j] as usize;
        if lvl < nlev {
            sw[lvl] += w[j];
        }
    }

    let mut total_var = 0.0_f64;
    for k in 0..ndim {
        swx.fill(0.0);
        swxx.fill(0.0);
        let col = &ord[k * nrow..(k + 1) * nrow];
        for j in 0..nrow {
            let lvl = f[j] as usize;
            if lvl < nlev {
                let wx = w[j] * col[j];
                swx[lvl] += wx;
                swxx[lvl] += wx * col[j];
            }
        }
        for j in 0..nlev {
            if sw[j] > 0.0 {
                total_var += swxx[j] - (swx[j] * swx[j]) / sw[j];
            }
        }
    }

    *var = total_var;
}

/// Weighted centering of column-major matrix `x` (`nr x nc`) into `retx`.
#[no_mangle]
pub unsafe extern "C" fn rs_wcentre(
    x: *const f64,
    retx: *mut f64,
    w: *const f64,
    nr: i32,
    nc: i32,
) {
    if nr <= 0 || nc <= 0 {
        return;
    }

    let nr = nr as usize;
    let nc = nc as usize;
    let x = slice::from_raw_parts(x, nr * nc);
    let retx = slice::from_raw_parts_mut(retx, nr * nc);
    let w = slice::from_raw_parts(w, nr);

    let sw: f64 = w.iter().copied().sum();
    // Precompute sqrt(w[i]) once instead of nc times.
    let sqrt_w: Vec<f64> = w.iter().map(|&wi| wi.sqrt()).collect();

    for j in 0..nc {
        let col_in = &x[j * nr..(j + 1) * nr];
        let col_out = &mut retx[j * nr..(j + 1) * nr];
        let mut swx = 0.0_f64;
        for i in 0..nr {
            swx += w[i] * col_in[i];
        }
        let mean = swx / sw;
        for i in 0..nr {
            col_out[i] = (col_in[i] - mean) * sqrt_w[i];
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn goffactor_and_wcentre_basic() {
        let ord = [1.0, 2.0, 4.0, 5.0];
        let f = [0_i32, 0, 1, 1];
        let w = [1.0, 1.0, 1.0, 1.0];
        let mut sw = [0.0; 2];
        let mut swx = [0.0; 2];
        let mut swxx = [0.0; 2];
        let mut var = 0.0;

        unsafe {
            rs_goffactor(
                ord.as_ptr(),
                f.as_ptr(),
                w.as_ptr(),
                4,
                1,
                2,
                sw.as_mut_ptr(),
                swx.as_mut_ptr(),
                swxx.as_mut_ptr(),
                &mut var,
            );
        }
        assert!((var - 1.0).abs() < 1e-12);

        let mut out = [0.0; 4];
        unsafe {
            rs_wcentre(ord.as_ptr(), out.as_mut_ptr(), w.as_ptr(), 4, 1);
        }
        let mean_out: f64 = out.iter().sum::<f64>() / 4.0;
        assert!(mean_out.abs() < 1e-12);
    }
}
