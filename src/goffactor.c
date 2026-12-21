/* Thin C bridge delegating factor goodness-of-fit and weighted centering
 * to Rust (`rs_goffactor`, `rs_wcentre`). */

#include <R.h>
#include <Rinternals.h>

extern void rs_goffactor(const double *ord, const int *f, const double *w,
                         int nrow, int ndim, int nlev,
                         double *sw, double *swx, double *swxx, double *var);
extern void rs_wcentre(const double *x, double *retx, const double *w,
                       int nr, int nc);

void wcentre(double *x, double *retx, double *w, int *nr, int *nc)
{
    rs_wcentre(x, retx, w, *nr, *nc);
}

SEXP do_wcentre(SEXP x, SEXP w)
{
    int nr = nrows(x), nc = ncols(x);
    if (length(w) != nr)
        error("weights 'w' and data do not match");
    if (TYPEOF(x) != REALSXP)
        x = coerceVector(x, REALSXP);
    PROTECT(x);
    if (TYPEOF(w) != REALSXP)
        w = coerceVector(w, REALSXP);
    PROTECT(w);
    SEXP retx = PROTECT(allocMatrix(REALSXP, nr, nc));
    rs_wcentre(REAL(x), REAL(retx), REAL(w), nr, nc);
    SEXP dnames = getAttrib(x, R_DimNamesSymbol);
    if (!isNull(dnames)) {
        SEXP dimnames = PROTECT(allocVector(VECSXP, 2));
        SET_VECTOR_ELT(dimnames, 0, duplicate(VECTOR_ELT(dnames, 0)));
        SET_VECTOR_ELT(dimnames, 1, duplicate(VECTOR_ELT(dnames, 1)));
        setAttrib(retx, R_DimNamesSymbol, dimnames);
        UNPROTECT(1);
    }
    UNPROTECT(3);
    return retx;
}

SEXP do_goffactor(SEXP x, SEXP factor, SEXP nlevels, SEXP w)
{
    int i, nr = nrows(x), nc = ncols(x), nl = asInteger(nlevels);
    if (length(factor) != nr)
        error("dimensions of data and factor do not match");
    if (length(w) != nr)
        error("dimensions of data and weights (w) do not match");
    SEXP var = PROTECT(allocVector(REALSXP, 1));
    if (TYPEOF(factor) != INTSXP)
        factor = coerceVector(factor, INTSXP);
    PROTECT(factor);
    SEXP fac1 = PROTECT(duplicate(factor));
    if (TYPEOF(x) != REALSXP)
        x = coerceVector(x, REALSXP);
    PROTECT(x);
    if (TYPEOF(w) != REALSXP)
        w = coerceVector(w, REALSXP);
    PROTECT(w);
    /* goffactor assumes 0-based factor levels */
    for (i = 0; i < nr; i++)
        INTEGER(fac1)[i]--;
    double *work1 = (double *) R_alloc(nl, sizeof(double));
    double *work2 = (double *) R_alloc(nl, sizeof(double));
    double *work3 = (double *) R_alloc(nl, sizeof(double));
    rs_goffactor(REAL(x), INTEGER(fac1), REAL(w), nr, nc, nl,
                 work1, work2, work3, REAL(var));
    UNPROTECT(5);
    return var;
}
