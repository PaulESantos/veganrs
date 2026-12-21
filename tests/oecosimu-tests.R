### oecosimu-tests: unit tests for vegan functions

### This file contains basic unit tests for simulating null
### models. Currently we just test the marginal properties of null
### models using example(commsim, run.dontrun = TRUE).

### We had more extensive tests that also displayed heads of simulated
### matrices (not only the marginal sums), but these were unstable
### when R was compiled as ./configure --disable-long-double because
### some tests used R functions stats::rmultinom() which used long
### doubles and gave different results when long double was not
### available.

### We also had specific permatfull/permatswap tests, but these only
### tested the simple cases and were nothing but an alternative
### interface to commsim nullmodels tested here.

### <-- oecosimu/permat specifics -->

###<--- BEGIN TESTS --->
suppressPackageStartupMessages(require(veganrs))
attach(asNamespace("veganrs"), name = "veganrs_internal_test", warn.conflicts = FALSE)
local({
    ns <- asNamespace("veganrs")
    s3 <- getNamespaceInfo(ns, "S3methods")
    for (i in seq_len(nrow(s3))) {
        gen <- s3[i, 1L]; cls <- s3[i, 2L]
        if (startsWith(cls, "vrs_") && !(gen %in% c("tidy", "glance", "augment"))) {
            orig_cls <- substring(cls, 5L)
            fn_name <- paste0(gen, ".", orig_cls)
            if (exists(fn_name, envir = ns, inherits = FALSE)) {
                registerS3method(gen, orig_cls, get(fn_name, envir = ns, inherits = FALSE), envir = ns)
            }
        }
    }
})
set.seed(4711)
example(commsim, run.dontrun = TRUE)

### clean
rm(list = ls())

## end permatfull/swap

## The following vegan functions depend on *oecosimu*: adipart
## hiersimu multipart raupcrick. The following functions directly
## depend on *commsimulator*: permatfull1 permatswap1.  All these have
## derived and/or method functions. These should not be broken.

## Do not break raupcrick:
set.seed(4711)
data(sipoo)
as.numeric(raupcrick(sipoo, nsimul = 99))
rm(list = ls())
## end raupcrick
