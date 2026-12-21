//! Matrix conversion to Mark Hill's condensed CEP format (DECORANA/TWINSPAN),
//! ported from `src/data2hill.c`.

use std::slice;

/// Converts a column-major matrix `x` (`mi x n`) into CSR-like condensed arrays
/// (`ibegin`, `iend`, `idat`, `qidat`) with 1-based indices for Fortran `decorana.f`.
/// Returns `0` on success, `-1` if dimensions are non-positive.
#[no_mangle]
pub unsafe extern "C" fn rs_data2hill(
    x: *const f64,
    mi: *mut i32,
    n: *mut i32,
    nid: *mut i32,
    ibegin: *mut i32,
    iend: *mut i32,
    idat: *mut i32,
    qidat: *mut f64,
) -> i32 {
    if mi.is_null() || n.is_null() || nid.is_null() {
        return -1;
    }
    let nr = *mi;
    let nc = *n;
    if nr <= 0 || nc <= 0 {
        return -1;
    }

    let nr_u = nr as usize;
    let nc_u = nc as usize;
    let x = slice::from_raw_parts(x, nr_u * nc_u);
    let ibegin = slice::from_raw_parts_mut(ibegin, nr_u);
    let iend = slice::from_raw_parts_mut(iend, nr_u);
    let cap = (*nid).max(0) as usize;
    let idat = slice::from_raw_parts_mut(idat, cap);
    let qidat = slice::from_raw_parts_mut(qidat, cap);

    let mut now = 0_usize;
    for i in 0..nr_u {
        for j in 0..nc_u {
            let val = x[i + nr_u * j];
            if val > 0.0 {
                if now < cap {
                    idat[now] = (j + 1) as i32;
                    qidat[now] = val;
                }
                now += 1;
            }
        }
        iend[i] = now as i32;
    }

    ibegin[0] = 1;
    for i in 1..nr_u {
        ibegin[i] = iend[i - 1] + 1;
    }

    *mi = nr;
    *n = nc;
    *nid = now as i32;
    0
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn converts_sparse_matrix_to_cep_format() {
        // 2x3 column-major:
        // row 0: [1, 0, 3]
        // row 1: [0, 2, 0]
        let x = [1.0, 0.0, 0.0, 2.0, 3.0, 0.0];
        let mut mi = 2_i32;
        let mut n = 3_i32;
        let mut nid = 3_i32;
        let mut ibegin = [0_i32; 2];
        let mut iend = [0_i32; 2];
        let mut idat = [0_i32; 3];
        let mut qidat = [0.0_f64; 3];

        let rc = unsafe {
            rs_data2hill(
                x.as_ptr(),
                &mut mi,
                &mut n,
                &mut nid,
                ibegin.as_mut_ptr(),
                iend.as_mut_ptr(),
                idat.as_mut_ptr(),
                qidat.as_mut_ptr(),
            )
        };
        assert_eq!(rc, 0);
        assert_eq!(nid, 3);
        assert_eq!(ibegin, [1, 3]);
        assert_eq!(iend, [2, 3]);
        assert_eq!(idat, [1, 3, 2]);
        assert_eq!(qidat, [1.0, 3.0, 2.0]);
    }
}
