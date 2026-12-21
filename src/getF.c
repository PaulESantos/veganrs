/* Thin C bridge delegating permutation pseudo-F, QR, SVD, and eigen helpers
 * to Rust (`src/rust/src/get_f.rs`). */

#include <R.h>
#include <Rinternals.h>
#include <string.h>

extern int rs_test_ev(const double *x, int nr, int nc, int kind, double *out);
extern void rs_transpose(const double *x, double *tx, int nr, int nc);
extern void rs_qr_xw(const double *qr, int rank, const double *qraux,
                     int *pivot, double *x_out, const double *w,
                     int nr, int nc, int discard);
extern int rs_do_qr(double *x, int nr, int nx, double *qraux, int *pivot);
extern int rs_get_f(const int *iperm, int nperm, const double *e, int nr, int nc,
                    double *qr, int qrank_in, double *qraux, int *pivot, int nx,
                    double *zqr, int zqrank_in, double *zqraux, int *zpivot, int nz,
                    const int *effects, int nterms, const double *w,
                    int first, int is_partial, int is_cca, int is_db,
                    double *rans);

SEXP test_ev(SEXP x, SEXP svd)
{
    int KIND = asInteger(svd);
    int nr = nrows(x), nc = ncols(x);
    SEXP ans = PROTECT(allocVector(REALSXP, 1));
    int rc = rs_test_ev(REAL(x), nr, nc, KIND, REAL(ans));
    if (rc != 0)
        error("error %d from LAPACK routine in Rust backend", rc);
    UNPROTECT(1);
    return ans;
}

SEXP test_trans(SEXP x)
{
    int nr = nrows(x), nc = ncols(x);
    SEXP tx = PROTECT(allocMatrix(REALSXP, nc, nr));
    rs_transpose(REAL(x), REAL(tx), nr, nc);
    UNPROTECT(1);
    return tx;
}

SEXP test_qrXw(SEXP QR, SEXP w, SEXP discard)
{
    QR = PROTECT(duplicate(QR));
    double *qr = REAL(VECTOR_ELT(QR, 0));
    int rank = asInteger(VECTOR_ELT(QR, 1));
    double *qraux = REAL(VECTOR_ELT(QR, 2));
    int *pivot = INTEGER(VECTOR_ELT(QR, 3));
    int nr = nrows(VECTOR_ELT(QR, 0));
    int nc = ncols(VECTOR_ELT(QR, 0));
    SEXP X = PROTECT(allocMatrix(REALSXP, nr, nc));
    rs_qr_xw(qr, rank, qraux, pivot, REAL(X), REAL(w), nr, nc, asInteger(discard));
    UNPROTECT(2);
    return X;
}

SEXP do_QR(SEXP x)
{
    int nr = nrows(x), nx = ncols(x);
    SEXP qraux = PROTECT(allocVector(REALSXP, nx));
    SEXP pivot = PROTECT(allocVector(INTSXP, nx));
    memset(INTEGER(pivot), 0, nx * sizeof(int));
    x = PROTECT(duplicate(x));

    int k = rs_do_qr(REAL(x), nr, nx, REAL(qraux), INTEGER(pivot));

    SEXP qr = PROTECT(allocVector(VECSXP, 4));
    SEXP labs = PROTECT(allocVector(STRSXP, 4));
    SET_STRING_ELT(labs, 0, mkChar("qr"));
    SET_STRING_ELT(labs, 1, mkChar("rank"));
    SET_STRING_ELT(labs, 2, mkChar("qraux"));
    SET_STRING_ELT(labs, 3, mkChar("pivot"));
    setAttrib(qr, R_NamesSymbol, labs);
    SEXP cl = PROTECT(allocVector(STRSXP, 1));
    SET_STRING_ELT(cl, 0, mkChar("qr"));
    classgets(qr, cl);
    UNPROTECT(2);
    SET_VECTOR_ELT(qr, 0, x);
    SET_VECTOR_ELT(qr, 1, ScalarInteger(k));
    SET_VECTOR_ELT(qr, 2, qraux);
    SET_VECTOR_ELT(qr, 3, pivot);
    UNPROTECT(4);
    return qr;
}

SEXP do_getF(SEXP perms, SEXP E, SEXP QR, SEXP QZ, SEXP effects,
             SEXP w, SEXP first, SEXP isPartial, SEXP isCCA, SEXP isDB)
{
    int nterms = length(effects),
        nperm = nrows(perms), nr = nrows(E), nc = ncols(E),
        FIRST = asInteger(first), PARTIAL = asInteger(isPartial),
        DISTBASED = asInteger(isDB), WEIGHTED = asInteger(isCCA);

    if (nterms == 0)
        error("model has no terms to test");
    if (ncols(perms) != nr)
        error("'permutations' matrix should have %d columns, but it has %d",
              nr, ncols(perms));

    SEXP ans = PROTECT(allocMatrix(REALSXP, nperm, nterms + 1));
    QR = PROTECT(duplicate(QR));
    QZ = PROTECT(duplicate(QZ));
    if (TYPEOF(effects) != INTSXP)
        effects = coerceVector(effects, INTSXP);
    PROTECT(effects);

    double *qr = REAL(VECTOR_ELT(QR, 0));
    int qrank = asInteger(VECTOR_ELT(QR, 1));
    double *qraux = REAL(VECTOR_ELT(QR, 2));
    int *pivot = INTEGER(VECTOR_ELT(QR, 3));
    int nx = ncols(VECTOR_ELT(QR, 0));

    double *Zqr = NULL, *Zqraux = NULL;
    int Zqrank = 0, nz = 0, *zpivot = NULL;
    if (PARTIAL) {
        Zqr = REAL(VECTOR_ELT(QZ, 0));
        Zqrank = asInteger(VECTOR_ELT(QZ, 1));
        Zqraux = REAL(VECTOR_ELT(QZ, 2));
        zpivot = INTEGER(VECTOR_ELT(QZ, 3));
        nz = ncols(VECTOR_ELT(QZ, 0));
    }

    if (TYPEOF(perms) != INTSXP)
        perms = coerceVector(perms, INTSXP);
    SEXP dperms = PROTECT(duplicate(perms));
    int *iperm = INTEGER(dperms);
    for (int i = 0; i < nperm * nr; i++)
        iperm[i]--;

    int rc = rs_get_f(iperm, nperm, REAL(E), nr, nc,
                      qr, qrank, qraux, pivot, nx,
                      Zqr, Zqrank, Zqraux, zpivot, nz,
                      INTEGER(effects), nterms,
                      WEIGHTED ? REAL(w) : NULL,
                      FIRST, PARTIAL, WEIGHTED, DISTBASED,
                      REAL(ans));
    if (rc != 0)
        error("error %d from LAPACK routine in Rust backend (do_getF)", rc);

    UNPROTECT(5);
    return ans;
}
