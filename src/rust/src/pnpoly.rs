//! Point-in-polygon test (`pnpoly`), ported from `src/pnpoly.c`.
//! Based on Wm. Randolph Franklin's ray-casting algorithm.

use std::slice;

/// Evaluates whether each query point `(x[k], y[k])` lies inside the polygon
/// `(xp[0..npol], yp[0..npol])`. Writes `1` (inside) or `0` (outside) into `c[k]`.
#[no_mangle]
pub unsafe extern "C" fn rs_pnpoly(
    npol: i32,
    xp: *const f64,
    yp: *const f64,
    np: i32,
    x: *const f64,
    y: *const f64,
    c: *mut i32,
) {
    if npol <= 0 || np <= 0 || xp.is_null() || yp.is_null() || x.is_null() || y.is_null() || c.is_null() {
        return;
    }

    let npol = npol as usize;
    let np = np as usize;
    let xp = slice::from_raw_parts(xp, npol);
    let yp = slice::from_raw_parts(yp, npol);
    let x = slice::from_raw_parts(x, np);
    let y = slice::from_raw_parts(y, np);
    let c = slice::from_raw_parts_mut(c, np);

    for k in 0..np {
        let px = x[k];
        let py = y[k];
        let mut inside = false;
        let mut j = npol - 1;
        for i in 0..npol {
            let yi = yp[i];
            let yj = yp[j];
            if ((yi <= py && py < yj) || (yj <= py && py < yi))
                && (px < (xp[j] - xp[i]) * (py - yi) / (yj - yi) + xp[i])
            {
                inside = !inside;
            }
            j = i;
        }
        c[k] = i32::from(inside);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn unit_square_classification() {
        let xp = [0.0, 1.0, 1.0, 0.0];
        let yp = [0.0, 0.0, 1.0, 1.0];
        let x = [0.5, 1.5, -0.1, 0.25];
        let y = [0.5, 0.5, 0.5, 0.75];
        let mut c = [0_i32; 4];

        unsafe {
            rs_pnpoly(4, xp.as_ptr(), yp.as_ptr(), 4, x.as_ptr(), y.as_ptr(), c.as_mut_ptr());
        }
        assert_eq!(c, [1, 0, 0, 1]);
    }
}
