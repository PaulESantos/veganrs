if (requireNamespace("tinytest", quietly = TRUE)) {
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
    on.exit(detach("veganrs_internal_test"), add = TRUE)
    tinytest::test_package("veganrs")
}
