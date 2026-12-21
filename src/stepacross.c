/* Thin C bridge delegating stepacross, DFS connectivity, Dijkstra shortest
 * paths, and Prim MST to Rust (`src/rust/src/stepacross.rs`). */

#include <R.h>

#define EPS (1e-6)

extern int rs_stepacross(double *dist, int n, double toolong);
extern void rs_stepabyss(double *dist, int n, double toolong, int *val);
extern int rs_dykstrapath(double *dist, int n, double toolong, double *outval);
extern void rs_primtree(double *dist, double toolong, int n, double *val, int *dad);

void C_stepacross(double *dist, int *n, double *toolong, int *trace)
{
    if (*trace) {
        int i, ndist = (*n) * ((*n) - 1) / 2, nacount = 0;
        double limit = *toolong - EPS;
        for (i = 0; i < ndist; i++)
            if ((*toolong > 0 && dist[i] >= limit) || ISNA(dist[i]))
                nacount++;
        Rprintf("Too long or NA distances: %d out of %d (%.1f%%)\n",
                nacount, ndist, ndist > 0 ? 100.0 * nacount / ndist : 0.0);
    }
    if (rs_stepacross(dist, *n, *toolong))
        warning("Disconnected data: Result will contain NAs");
}

void stepabyss(double *dist, int *n, double *toolong, int *val)
{
    rs_stepabyss(dist, *n, *toolong, val);
}

void dykstrapath(double *dist, int *n, double *toolong, int *trace,
                 double *outval)
{
    if (*trace) {
        int i, ndist = (*n) * ((*n) - 1) / 2, nacount = 0;
        double limit = *toolong - EPS;
        for (i = 0; i < ndist; i++)
            if ((*toolong > 0 && dist[i] >= limit) || ISNA(dist[i]))
                nacount++;
        Rprintf("Too long or NA distances: %d out of %d (%.1f%%)\n",
                nacount, ndist, ndist > 0 ? 100.0 * nacount / ndist : 0.0);
        Rprintf("Stepping across %d dissimilarities...\n", ndist);
    }
    if (rs_dykstrapath(dist, *n, *toolong, outval))
        warning("Disconnected data: Result will contain NAs");
}

void primtree(double *dist, double *toolong, int *n, double *val, int *dad)
{
    rs_primtree(dist, *toolong, *n, val, dad);
}
