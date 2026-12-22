\name{reexports}
\alias{reexports}
\alias{tidy}
\alias{glance}
\alias{augment}
\title{Objects exported from other packages}
\description{
These objects are imported from \pkg{generics} and re-exported by
\pkg{veganrs} for tidyverse compatibility:
\describe{
  \item{\code{\link[generics]{tidy}}}{Summarize model components into a
    tibble (\code{vrs_cca}, \code{vrs_metaMDS}, \code{vrs_monoMDS},
    \code{vrs_decorana}, \code{vrs_anosim}, \code{vrs_mantel},
    \code{vrs_envfit}, \code{vrs_specpool}).}
  \item{\code{\link[generics]{glance}}}{Summarize model-level statistics in a
    single-row tibble (\code{vrs_cca}, \code{vrs_metaMDS}, \code{vrs_monoMDS},
    \code{vrs_decorana}, \code{vrs_anosim}, \code{vrs_mantel}).}
  \item{\code{\link[generics]{augment}}}{Add ordination scores to an existing
    data frame or tibble (\code{vrs_cca}, \code{vrs_metaMDS}).}
}
}
\keyword{internal}
