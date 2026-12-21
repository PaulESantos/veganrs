/* Thin C bridge delegating null-model simulation and random rarefaction
 * kernels to Rust (`src/rust/src/nestedness.rs`). */

#include <R.h>
#include <Rinternals.h>
#include <string.h>

extern int rs_do_swap(const int *x, int *out, int nr, int nc, int nsim,
                      int thin, int method_code);
extern void rs_do_curveball(const int *x, int *out, int nr, int nc, int nsim,
                            int thin);
extern void rs_do_abuswap(const double *x, double *out, int nr, int nc,
                          int nsim, int thin, int direct);
extern int rs_do_qswap(int *x, int nr, int nc, int nsim, int arg4,
                       int method_code);
extern void rs_do_boostedqswap(int *x, int nr, int nc, int nsim);
extern void rs_do_greedyqswap(int *x, int nr, int nc, int nsim, int thin,
                              int fill);
extern void rs_do_rcfill(int nmat, const int *rs, int nrow, const int *cs,
                         int ncol, int *out);
extern void rs_do_backtrack(int nmat, const int *rs, int nr, const int *cs,
                            int nc, int *out);
extern void rs_do_rrarefy(const int *row, int n, int size, int *out);

SEXP do_swap(SEXP x, SEXP nsim, SEXP thin, SEXP method)
{
    int nr = nrows(x), nc = ncols(x), ny = asInteger(nsim),
        ithin = asInteger(thin);
    const char *cmethod = CHAR(STRING_ELT(method, 0));
    int code = 0;
    if (strcmp("trialswap", cmethod) == 0)
        code = 1;
    else if (strcmp("swap", cmethod) == 0)
        code = 2;
    else if (strcmp("swapcount", cmethod) == 0)
        code = 3;
    else
        error("unknown sequential null model \"%s\"", cmethod);

    SEXP out = PROTECT(alloc3DArray(INTSXP, nr, nc, ny));
    if (TYPEOF(x) != INTSXP)
        x = coerceVector(x, INTSXP);
    PROTECT(x);

    rs_do_swap(INTEGER_RO(x), INTEGER(out), nr, nc, ny, ithin, code);
    UNPROTECT(2);
    return out;
}

SEXP do_curveball(SEXP x, SEXP nsim, SEXP thin)
{
    int nr = nrows(x), nc = ncols(x), ny = asInteger(nsim),
        ithin = asInteger(thin);
    SEXP out = PROTECT(alloc3DArray(INTSXP, nr, nc, ny));
    if (TYPEOF(x) != INTSXP)
        x = coerceVector(x, INTSXP);
    PROTECT(x);

    rs_do_curveball(INTEGER_RO(x), INTEGER(out), nr, nc, ny, ithin);
    UNPROTECT(2);
    return out;
}

SEXP do_abuswap(SEXP x, SEXP nsim, SEXP thin, SEXP direct)
{
    int nr = nrows(x), nc = ncols(x), ny = asInteger(nsim),
        ithin = asInteger(thin), idirect = asInteger(direct);
    SEXP out = PROTECT(alloc3DArray(REALSXP, nr, nc, ny));
    if (TYPEOF(x) != REALSXP)
        x = coerceVector(x, REALSXP);
    PROTECT(x);

    rs_do_abuswap(REAL_RO(x), REAL(out), nr, nc, ny, ithin, idirect);
    UNPROTECT(2);
    return out;
}

SEXP do_qswap(SEXP x, SEXP nsim, SEXP arg4, SEXP method)
{
    int nr = nrows(x), nc = ncols(x), ny = asInteger(nsim),
        iarg4 = asInteger(arg4);
    const char *cmethod = CHAR(STRING_ELT(method, 0));
    int code = 0;
    if (strcmp("quasiswap", cmethod) == 0)
        code = 1;
    else if (strcmp("rswapcount", cmethod) == 0)
        code = 2;
    else
        error("unknown null model \"%s\"", cmethod);

    if (TYPEOF(x) != INTSXP)
        x = coerceVector(x, INTSXP);
    PROTECT(x);

    rs_do_qswap(INTEGER(x), nr, nc, ny, iarg4, code);
    UNPROTECT(1);
    return x;
}

SEXP do_boostedqswap(SEXP x, SEXP nsim)
{
    int nr = nrows(x), nc = ncols(x), nmat = asInteger(nsim);
    if (TYPEOF(x) != INTSXP)
        x = coerceVector(x, INTSXP);
    PROTECT(x);
    rs_do_boostedqswap(INTEGER(x), nr, nc, nmat);
    UNPROTECT(1);
    return x;
}

SEXP do_greedyqswap(SEXP x, SEXP nsim, SEXP thin, SEXP fill)
{
    int nr = nrows(x), nc = ncols(x), nmat = asInteger(nsim),
        ithin = asInteger(thin), ifill = asInteger(fill);
    if (TYPEOF(x) != INTSXP)
        x = coerceVector(x, INTSXP);
    PROTECT(x);
    rs_do_greedyqswap(INTEGER(x), nr, nc, nmat, ithin, ifill);
    UNPROTECT(1);
    return x;
}

SEXP do_rcfill(SEXP n, SEXP rs, SEXP cs)
{
    int nrow = length(rs), ncol = length(cs), nmat = asInteger(n);
    if (TYPEOF(rs) != INTSXP)
        rs = coerceVector(rs, INTSXP);
    PROTECT(rs);
    if (TYPEOF(cs) != INTSXP)
        cs = coerceVector(cs, INTSXP);
    PROTECT(cs);
    SEXP out = PROTECT(alloc3DArray(INTSXP, nrow, ncol, nmat));
    rs_do_rcfill(nmat, INTEGER(rs), nrow, INTEGER(cs), ncol, INTEGER(out));
    UNPROTECT(3);
    return out;
}

SEXP do_backtrack(SEXP n, SEXP rs, SEXP cs)
{
    int nr = length(rs), nc = length(cs), nmat = asInteger(n);
    if (TYPEOF(rs) != INTSXP)
        rs = coerceVector(rs, INTSXP);
    PROTECT(rs);
    if (TYPEOF(cs) != INTSXP)
        cs = coerceVector(cs, INTSXP);
    PROTECT(cs);
    SEXP out = PROTECT(alloc3DArray(INTSXP, nr, nc, nmat));
    rs_do_backtrack(nmat, INTEGER(rs), nr, INTEGER(cs), nc, INTEGER(out));
    UNPROTECT(3);
    return out;
}

SEXP do_rrarefy(SEXP row, SEXP size)
{
    int n = length(row), sample = asInteger(size);
    if (TYPEOF(row) != INTSXP)
        row = coerceVector(row, INTSXP);
    PROTECT(row);
    SEXP out = PROTECT(allocVector(INTSXP, n));
    rs_do_rrarefy(INTEGER(row), n, sample, INTEGER(out));
    UNPROTECT(2);
    return out;
}
