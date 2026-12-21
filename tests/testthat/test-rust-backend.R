test_that("vrs_backend reports pure Rust backend", {
  info <- vrs_backend()
  expect_s3_class(info, "tbl_df")
  expect_equal(nrow(info), 1L)
  expect_equal(info$package, "veganrs")
  expect_match(info$native_backend, "rust", ignore.case = TRUE)
  expect_match(info$fortran_retained, "none", ignore.case = TRUE)
})

test_that("Rust vegdist handles standard indices cleanly", {
  data(dune)
  methods <- c("bray", "jaccard", "euclidean", "hellinger", "canberra", "gower", "morisita", "horn")
  for (mtd in methods) {
    d <- vrs_dist(dune, method = mtd)
    expect_s3_class(d, "dist")
    expect_equal(attr(d, "Size"), nrow(dune))
    expect_true(all(is.finite(as.numeric(d))))
  }
  d_raup <- vrs_dist(decostand(dune, "pa"), method = "raup")
  expect_s3_class(d_raup, "dist")
  expect_true(all(is.finite(as.numeric(d_raup))))
})

test_that("parallel std::thread::scope matches sequential vegdist exactly", {
  set.seed(123)
  nr <- 220L
  nc <- 40L
  m <- matrix(rpois(nr * nc, lambda = 2.5), nrow = nr, ncol = nc)
  m[runif(length(m)) < 0.5] <- 0

  old_env <- Sys.getenv("VEGANRS_THREADS", unset = NA_character_)
  on.exit({
    if (is.na(old_env)) Sys.unsetenv("VEGANRS_THREADS")
    else Sys.setenv(VEGANRS_THREADS = old_env)
  }, add = TRUE)

  Sys.setenv(VEGANRS_THREADS = "1")
  d_seq <- vrs_dist(m, method = "bray")

  Sys.setenv(VEGANRS_THREADS = "4")
  d_par <- vrs_dist(m, method = "bray")

  expect_identical(as.numeric(d_seq), as.numeric(d_par))
})

test_that("Rust stepacross, distconnected, and spantree work", {
  data(dune)
  d <- vrs_dist(dune, method = "bray")
  sa <- suppressWarnings(stepacross(d, path = "shortest", toolong = 0.8, trace = FALSE))
  expect_s3_class(sa, "dist")
  expect_equal(attr(sa, "Size"), nrow(dune))

  dc <- distconnected(d, toolong = 0.8, trace = FALSE)
  expect_length(dc, nrow(dune))

  st <- spantree(d)
  expect_s3_class(st, "spantree")
  expect_length(st$dist, nrow(dune) - 1L)
})

test_that("Rust decorana and monoMDS/metaMDS produce valid ordinations", {
  data(dune)
  dca <- decorana(dune)
  expect_s3_class(dca, "decorana")
  expect_length(dca$evals, 4L)
  expect_true(all(is.finite(dca$evals)))

  set.seed(42)
  nmds <- metaMDS(dune, k = 2, trace = 0, trymax = 5)
  expect_s3_class(nmds, "metaMDS")
  expect_true(is.finite(nmds$stress))
  expect_equal(dim(nmds$points), c(nrow(dune), 2L))
})

test_that("Rust rrarefy preserves row sums and respects set.seed", {
  data(BCI)
  sub <- BCI[1:5, ]
  set.seed(99)
  r1 <- rrarefy(sub, sample = 100)
  set.seed(99)
  r2 <- rrarefy(sub, sample = 100)
  expect_identical(r1, r2)
  expect_equal(unname(rowSums(r1)), rep(100, 5))
})

test_that("Rust get_f supports permutest and adonis2", {
  data(dune, dune.env)
  mod <- rda(dune ~ Management + Moisture, data = dune.env)
  set.seed(7)
  pt <- permutest(mod, permutations = 49)
  expect_s3_class(pt, "permutest.cca")
  expect_length(pt$F.perm, 49L)

  set.seed(7)
  ado <- adonis2(dune ~ Management + Moisture, data = dune.env, permutations = 49)
  expect_s3_class(ado, "anova.cca")
  expect_true(all(is.finite(ado$SumOfSqs)))
})
