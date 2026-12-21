/* Thin C bridge delegating point-in-polygon computation to Rust (`rs_pnpoly`). */

extern void rs_pnpoly(int npol, const double *xp, const double *yp,
                      int np, const double *x, const double *y, int *c);

void pnpoly(int *npol, double *xp, double *yp, int *np, double *x, double *y,
            int *c)
{
    rs_pnpoly(*npol, xp, yp, *np, x, y, c);
}
