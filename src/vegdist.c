/* Thin C bridge delegating dissimilarity calculations (`vegdist`, `minterms`,
 * `chaoterms`) to Rust (`src/rust/src/vegdist.rs`). */

#include <R.h>
#include <Rinternals.h>

extern int rs_veg_distance(const double *x, int nr, int nc, double *d,
                           int diag, int method);
extern void rs_minterms(const double *x, int nr, int nc, double *terms);
extern void rs_chaoterms(const double *x, int nr, int nc,
                         double *u_out, double *v_out);

SEXP do_vegdist(SEXP x, SEXP method)
{
    SEXP dist;
    int nr = nrows(x), nc = ncols(x);
    int imethod = asInteger(method), diag = 0;
    R_xlen_t ndis = (R_xlen_t) nr * (nr - 1) / 2;

    PROTECT(dist = allocVector(REALSXP, ndis));
    if (TYPEOF(x) != REALSXP)
        x = coerceVector(x, REALSXP);
    PROTECT(x);

    if (rs_veg_distance(REAL(x), nr, nc, REAL(dist), diag, imethod) != 0)
        error("Unknown distance in the internal Rust function");

    UNPROTECT(2);
    return dist;
}

SEXP do_minterms(SEXP x)
{
    int nr = nrows(x), nc = ncols(x);

    SEXP terms = PROTECT(allocMatrix(REALSXP, nr, nr));
    if (TYPEOF(x) != REALSXP)
        x = coerceVector(x, REALSXP);
    PROTECT(x);

    rs_minterms(REAL(x), nr, nc, REAL(terms));

    SEXP rnames = getAttrib(x, R_DimNamesSymbol);
    if (!isNull(rnames) && !isNull(VECTOR_ELT(rnames, 0))) {
        SEXP dimnames = PROTECT(allocVector(VECSXP, 2));
        SET_VECTOR_ELT(dimnames, 0, duplicate(VECTOR_ELT(rnames, 0)));
        SET_VECTOR_ELT(dimnames, 1, duplicate(VECTOR_ELT(rnames, 0)));
        setAttrib(terms, R_DimNamesSymbol, dimnames);
        UNPROTECT(1);
    }

    UNPROTECT(2);
    return terms;
}

SEXP do_chaoterms(SEXP x)
{
    int nr = nrows(x), nc = ncols(x);
    R_xlen_t nterms = (R_xlen_t) nr * (nr - 1) / 2;

    if (TYPEOF(x) != REALSXP)
        x = coerceVector(x, REALSXP);
    PROTECT(x);

    SEXP U = PROTECT(allocVector(REALSXP, nterms));
    SEXP V = PROTECT(allocVector(REALSXP, nterms));

    rs_chaoterms(REAL(x), nr, nc, REAL(U), REAL(V));

    SEXP out = PROTECT(allocVector(VECSXP, 2));
    SEXP names = PROTECT(allocVector(STRSXP, 2));
    SET_STRING_ELT(names, 0, mkChar("U"));
    SET_STRING_ELT(names, 1, mkChar("V"));
    setAttrib(out, R_NamesSymbol, names);
    UNPROTECT(1);
    SET_VECTOR_ELT(out, 0, U);
    SET_VECTOR_ELT(out, 1, V);

    UNPROTECT(4);
    return out;
}
