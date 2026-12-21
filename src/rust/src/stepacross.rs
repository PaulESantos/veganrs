//! Extended dissimilarities, connectivity DFS, Dijkstra shortest paths, and
//! Prim's minimum spanning tree, ported from `src/stepacross.c`.

use std::slice;

use crate::{dist_idx, is_r_na, na_real};

const EPS: f64 = 1e-6;
const UNSEEN: f64 = 1e8;

/// De'ath (1999) stepacross extended dissimilarities.
/// Returns `1` if disconnected NAs remain, `0` otherwise.
/// Note: trace logging is handled by the C wrapper for R's `Rprintf`.
#[no_mangle]
pub unsafe extern "C" fn rs_stepacross(dist: *mut f64, n: i32, toolong: f64) -> i32 {
    if n <= 1 || dist.is_null() {
        return 0;
    }
    let n = n as usize;
    let ndist = n * (n - 1) / 2;
    let dist = slice::from_raw_parts_mut(dist, ndist);
    let na = na_real();

    if toolong > 0.0 {
        let limit = toolong - EPS;
        for d in dist.iter_mut() {
            if *d >= limit {
                *d = na;
            }
        }
    }

    let mut nacount = dist.iter().filter(|&&d| is_r_na(d)).count();
    let mut newdist = Vec::with_capacity(nacount);
    let mut newind = Vec::with_capacity(nacount);
    let mut disconnected = 0_i32;

    while nacount > 0 {
        let oldcount = nacount;
        newdist.clear();
        newind.clear();

        let mut ind = 0_usize;
        for i in 0..n {
            for j in (i + 1)..n {
                if is_r_na(dist[ind]) {
                    let mut stepdis = f64::MAX;
                    for k in 0..n {
                        if k == i || k == j {
                            continue;
                        }
                        let dki = dist[dist_idx(n, i, k)];
                        if is_r_na(dki) {
                            continue;
                        }
                        let dkj = dist[dist_idx(n, j, k)];
                        if is_r_na(dkj) {
                            continue;
                        }
                        let steptry = dki + dkj;
                        if steptry < stepdis {
                            stepdis = steptry;
                        }
                    }
                    if stepdis < f64::MAX {
                        newdist.push(stepdis);
                        newind.push(ind);
                        nacount -= 1;
                    }
                }
                ind += 1;
            }
        }

        if oldcount == nacount {
            disconnected = 1;
            break;
        }
        for (&idx, &val) in newind.iter().zip(newdist.iter()) {
            dist[idx] = val;
        }
    }

    disconnected
}

fn visitabyss_iter(start: usize, id: i32, val: &mut [i32], n: usize, dist: &[f64]) {
    // Iterative DFS avoids stack overflow on very large connected graphs.
    let mut stack = vec![start];
    val[start] = id;
    while let Some(k) = stack.pop() {
        for t in 0..n {
            if k == t || val[t] != 0 {
                continue;
            }
            if !is_r_na(dist[dist_idx(n, k, t)]) {
                val[t] = id;
                stack.push(t);
            }
        }
    }
}

/// Depth-first search for connected components of a dissimilarity matrix.
#[no_mangle]
pub unsafe extern "C" fn rs_stepabyss(dist: *mut f64, n: i32, toolong: f64, val: *mut i32) {
    if n <= 0 || dist.is_null() || val.is_null() {
        return;
    }
    let n = n as usize;
    let ndist = n * (n - 1) / 2;
    let dist = slice::from_raw_parts_mut(dist, ndist);
    let val = slice::from_raw_parts_mut(val, n);
    let na = na_real();

    if toolong > 0.0 {
        let limit = toolong - EPS;
        for d in dist.iter_mut() {
            if *d >= limit {
                *d = na;
            }
        }
    }

    val.fill(0);
    let mut id = 0_i32;
    for k in 0..n {
        if val[k] == 0 {
            id += 1;
            visitabyss_iter(k, id, val, n, dist);
        }
    }
}

/// Dijkstra shortest paths for dense dissimilarity graphs.
/// Returns the number of disconnected pairs (for R's warning message).
#[no_mangle]
pub unsafe extern "C" fn rs_dykstrapath(
    dist: *mut f64,
    n: i32,
    toolong: f64,
    outval: *mut f64,
) -> i32 {
    if n <= 1 || dist.is_null() || outval.is_null() {
        return 0;
    }
    let n = n as usize;
    let ndist = n * (n - 1) / 2;
    let dist = slice::from_raw_parts_mut(dist, ndist);
    let outval = slice::from_raw_parts_mut(outval, ndist);
    let na = na_real();

    if toolong > 0.0 {
        let limit = toolong - EPS;
        for d in dist.iter_mut() {
            if *d >= limit {
                *d = na;
            }
        }
    }

    let mut val = vec![0.0_f64; n + 1];

    for i in 0..n {
        val.fill(-UNSEEN);
        val[n] = -(UNSEEN + 1.0);

        let mut k = i;
        let mut min = 0_usize;
        while k != n {
            val[k] = -val[k];
            if val[k] == UNSEEN {
                val[k] = 0.0;
            }
            for t in 0..n {
                if val[t] < 0.0 {
                    let d = dist[dist_idx(n, k, t)];
                    let priority = val[k] + d;
                    if !is_r_na(priority) && (val[t] < -priority) {
                        val[t] = -priority;
                    }
                    if val[t] > val[min] {
                        min = t;
                    }
                }
            }
            k = min;
            min = n;
        }

        if i + 1 < n {
            let base = dist_idx(n, i, i + 1);
            for t in (i + 1)..n {
                outval[base + t - i - 1] = val[t];
            }
        }
    }

    let mut nacount = 0_i32;
    for i in 0..ndist {
        if is_r_na(dist[i]) && outval[i] == 0.0 {
            outval[i] = na;
            nacount += 1;
        }
    }
    nacount
}

/// Prim's minimum spanning tree (or forest if disconnected).
/// `val` and `dad` must have length `n + 1`.
#[no_mangle]
pub unsafe extern "C" fn rs_primtree(
    dist: *mut f64,
    toolong: f64,
    n: i32,
    val: *mut f64,
    dad: *mut i32,
) {
    if n <= 0 || dist.is_null() || val.is_null() || dad.is_null() {
        return;
    }
    let n = n as usize;
    let ndist = n * (n - 1) / 2;
    let dist = slice::from_raw_parts_mut(dist, ndist);
    let val = slice::from_raw_parts_mut(val, n + 1);
    let dad = slice::from_raw_parts_mut(dad, n + 1);
    let na = na_real();

    if toolong > 0.0 {
        let limit = toolong - EPS;
        for d in dist.iter_mut() {
            if *d >= limit {
                *d = na;
            }
        }
    }

    dad.fill(i32::MIN); // matches R's NA_INTEGER
    val.fill(-UNSEEN);
    val[n] = -(UNSEEN + 1.0);

    let mut k = 0_usize;
    let mut min = 0_usize;
    while k != n {
        val[k] = -val[k];
        if val[k] == UNSEEN {
            val[k] = 0.0;
        }
        for t in 0..n {
            if val[t] < 0.0 {
                if t == k {
                    continue;
                }
                let priority = dist[dist_idx(n, k, t)];
                if !is_r_na(priority) && (val[t] < -priority) {
                    val[t] = -priority;
                    dad[t] = k as i32;
                }
                if val[t] > val[min] {
                    min = t;
                }
            }
        }
        k = min;
        min = n;
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn stepacross_and_dijkstra_triangle() {
        // 3 nodes: d(0,1)=1, d(0,2)=NA (too long), d(1,2)=2
        let mut d1 = [1.0, 10.0, 2.0];
        let disc = unsafe { rs_stepacross(d1.as_mut_ptr(), 3, 5.0) };
        assert_eq!(disc, 0);
        assert!((d1[1] - 3.0).abs() < 1e-12);

        let mut d2 = [1.0, 10.0, 2.0];
        let mut out = [0.0; 3];
        let n_disc = unsafe { rs_dykstrapath(d2.as_mut_ptr(), 3, 5.0, out.as_mut_ptr()) };
        assert_eq!(n_disc, 0);
        assert!((out[1] - 3.0).abs() < 1e-12);
    }

    #[test]
    fn stepabyss_two_components() {
        // 3 nodes: (0,1) connected, 2 isolated
        let mut d = [1.0, 10.0, 10.0];
        let mut comp = [0_i32; 3];
        unsafe { rs_stepabyss(d.as_mut_ptr(), 3, 5.0, comp.as_mut_ptr()) };
        assert_eq!(comp[0], comp[1]);
        assert_ne!(comp[0], comp[2]);
    }
}
