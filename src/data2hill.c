/* Thin C bridge delegating CEP matrix conversion (`rs_data2hill`) and
 * DECORANA/RA ordination (`rs_decorana`) to Rust. Zero Fortran required. */

#include <R.h>
#include <Rinternals.h>

extern int rs_data2hill(const double *x, int *mi, int *n, int *nid,
                        int *ibegin, int *iend, int *idat, double *qidat);
extern int rs_decorana(const int *ibegin, const int *iend, const int *idat,
                       const double *qidat, int nr, int nc, int nid,
                       int ira, int iresc, double xshort, int imk,
                       const double *aidot, const double *adotj,
                       double *rxeig, double *ryeig, double *reig);

void data2hill(double *x, int *mi, int *n, int *nid, int *ibegin, int *iend,
               int *idat, double *qidat)
{
    if (rs_data2hill(x, mi, n, nid, ibegin, iend, idat, qidat) != 0)
        error("zero extent dimensions");
}

SEXP do_decorana(SEXP veg, SEXP ira, SEXP iresc, SEXP rshort, SEXP imk,
                 SEXP aidot, SEXP adotj)
{
    int NAXES = 4;
    int ra = asInteger(ira), resc = asInteger(iresc), mk = asInteger(imk);
    double xshort = asReal(rshort);
    int nr = nrows(veg), nc = ncols(veg), nid;
    int i;

    if (TYPEOF(veg) != REALSXP)
        veg = coerceVector(veg, REALSXP);
    PROTECT(veg);
    double *xveg = REAL(veg);

    for (i = 0, nid = 0; i < nr * nc; i++)
        if (xveg[i] > 0)
            nid++;

    int *ibegin = (int *) R_alloc(nr, sizeof(int));
    int *iend = (int *) R_alloc(nr, sizeof(int));
    int *idat = (int *) R_alloc(nid, sizeof(int));
    double *qidat = (double *) R_alloc(nid, sizeof(double));

    data2hill(xveg, &nr, &nc, &nid, ibegin, iend, idat, qidat);
    UNPROTECT(1);

    SEXP xeig = PROTECT(allocMatrix(REALSXP, nr, NAXES));
    SEXP yeig = PROTECT(allocMatrix(REALSXP, nc, NAXES));
    SEXP eig = PROTECT(allocVector(REALSXP, NAXES));

    int warn_mask = rs_decorana(ibegin, iend, idat, qidat, nr, nc, nid,
                                ra, resc, xshort, mk,
                                REAL(aidot), REAL(adotj),
                                REAL(xeig), REAL(yeig), REAL(eig));
    for (i = 0; i < NAXES; i++) {
        if (warn_mask & (1 << i))
            warning("residual bigger than tolerance on axis %d", i + 1);
    }

    SEXP result = PROTECT(allocVector(VECSXP, 9));
    SEXP names = PROTECT(allocVector(STRSXP, 9));
    SEXP class = PROTECT(allocVector(STRSXP, 1));
    SET_STRING_ELT(names, 0, mkChar("evals"));
    SET_STRING_ELT(names, 1, mkChar("rproj"));
    SET_STRING_ELT(names, 2, mkChar("cproj"));
    SET_STRING_ELT(names, 3, mkChar("adotj"));
    SET_STRING_ELT(names, 4, mkChar("aidot"));
    SET_STRING_ELT(names, 5, mkChar("ira"));
    SET_STRING_ELT(names, 6, mkChar("iresc"));
    SET_STRING_ELT(names, 7, mkChar("short"));
    SET_STRING_ELT(names, 8, mkChar("mk"));
    setAttrib(result, R_NamesSymbol, names);
    SET_STRING_ELT(class, 0, mkChar("decorana"));
    classgets(result, class);
    UNPROTECT(2);
    SET_VECTOR_ELT(result, 0, eig);
    SET_VECTOR_ELT(result, 1, xeig);
    SET_VECTOR_ELT(result, 2, yeig);
    SET_VECTOR_ELT(result, 3, adotj);
    SET_VECTOR_ELT(result, 4, aidot);
    SET_VECTOR_ELT(result, 5, ira);
    SET_VECTOR_ELT(result, 6, iresc);
    SET_VECTOR_ELT(result, 7, rshort);
    SET_VECTOR_ELT(result, 8, imk);

    UNPROTECT(4);
    return result;
}
