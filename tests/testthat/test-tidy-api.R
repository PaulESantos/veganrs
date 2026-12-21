test_that("vrs_dist and vrs_tidy_dist return valid tibbles", {
  data(dune)
  d <- vrs_dist(dune, method = "bray")
  tbl1 <- vrs_dist(dune, method = "bray", as_tibble = TRUE)
  tbl2 <- vrs_tidy_dist(d)

  expect_s3_class(tbl1, "tbl_df")
  expect_named(tbl1, c("item1", "item2", "distance"))
  expect_equal(nrow(tbl1), nrow(dune) * (nrow(dune) - 1L) / 2L)
  expect_equal(tbl1, tbl2)
  expect_error(vrs_tidy_dist(as.matrix(dune)), "inherit from class 'dist'")
})

test_that("vrs_diversity and vrs_specnumber match classic vegan functions", {
  data(dune)
  div_tbl <- dune |> vrs_diversity(index = "shannon")
  expect_s3_class(div_tbl, "tbl_df")
  expect_named(div_tbl, c("site", "index", "value"))
  expect_equal(div_tbl$value, unname(diversity(dune, index = "shannon")))

  rich_tbl <- dune |> vrs_specnumber()
  expect_s3_class(rich_tbl, "tbl_df")
  expect_named(rich_tbl, c("site", "richness"))
  expect_equal(rich_tbl$richness, unname(as.integer(specnumber(dune))))
})

test_that("vrs_scores and vrs_eigenvals return tidy tibbles", {
  data(dune, dune.env)
  mod <- rda(dune ~ Management + Moisture, data = dune.env)

  sc_sites <- vrs_scores(mod, display = "sites", choices = 1:2)
  expect_s3_class(sc_sites, "tbl_df")
  expect_equal(nrow(sc_sites), nrow(dune))
  expect_true(all(c("label", "display") %in% names(sc_sites)))

  ev <- vrs_eigenvals(mod)
  expect_s3_class(ev, "tbl_df")
  expect_named(ev, c("axis", "eigenvalue", "proportion", "cumulative"))
  expect_equal(tail(ev$cumulative, 1L), 1, tolerance = 1e-10)
})

test_that("tidy, glance, and augment S3 methods work on core objects", {
  data(dune, dune.env)
  mod_rda <- vrs_rda(dune ~ Management + Moisture, data = dune.env)

  gl_rda <- glance(mod_rda)
  expect_s3_class(gl_rda, "tbl_df")
  expect_equal(nrow(gl_rda), 1L)
  expect_true(all(c("tot_inertia", "constrained_inertia", "r_squared") %in% names(gl_rda)))

  td_rda <- tidy(mod_rda, display = "sites", choices = 1:2)
  expect_s3_class(td_rda, "tbl_df")
  expect_equal(nrow(td_rda), nrow(dune))

  aug_rda <- augment(mod_rda, data = dune.env, choices = 1:2)
  expect_s3_class(aug_rda, "tbl_df")
  expect_equal(nrow(aug_rda), nrow(dune.env))
  expect_error(augment(mod_rda, data = dune.env[1:5, ]), "same number of rows")

  set.seed(42)
  ef <- vrs_envfit(mod_rda ~ A1 + Management, data = dune.env, permutations = 49)
  td_ef <- tidy(ef)
  expect_s3_class(td_ef, "tbl_df")
  expect_named(td_ef, c("term", "type", "r2", "p.value"))

  d <- vrs_dist(dune, method = "bray")
  set.seed(42)
  an <- vrs_anosim(d, dune.env$Management, permutations = 49)
  expect_s3_class(tidy(an), "tbl_df")
  expect_s3_class(glance(an), "tbl_df")

  set.seed(42)
  mn <- vrs_mantel(d, dist(dune.env$A1), permutations = 49)
  expect_s3_class(tidy(mn), "tbl_df")
  expect_s3_class(glance(mn), "tbl_df")

  dca <- vrs_decorana(dune)
  expect_s3_class(glance(dca), "tbl_df")
  expect_s3_class(tidy(dca, display = "sites", choices = 1:2), "tbl_df")
})
