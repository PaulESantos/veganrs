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
    tibble (\code{cca}, \code{metaMDS}, \code{monoMDS}, \code{decorana},
    \code{anosim}, \code{mantel}, \code{envfit}, \code{specpool}).}
  \item{\code{\link[generics]{glance}}}{Summarize model-level statistics in a
    single-row tibble (\code{cca}, \code{metaMDS}, \code{monoMDS},
    \code{decorana}, \code{anosim}, \code{mantel}).}
  \item{\code{\link[generics]{augment}}}{Add ordination scores to an existing
    data frame or tibble (\code{cca}, \code{metaMDS}).}
}
}
\keyword{internal}
