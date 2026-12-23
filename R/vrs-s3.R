### Auto-generated zero-collision S3 methods registered on `vrs_*` classes.
### Prevents any S3 method table overwrite when `vegan` and `veganrs` are
### both attached in the same R session.

`add1.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `add1.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`AIC.vrs_fitspecaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `AIC.fitspecaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`AIC.vrs_radfit` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `AIC.radfit`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`AIC.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `AIC.radfit.frame`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`alias.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `alias.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`anova.vrs_betadisper` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `anova.betadisper`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`anova.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `anova.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`anova.vrs_prc` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `anova.prc`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`as.hclust.vrs_spantree` <- function(x, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `as.hclust.spantree`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`as.ts.vrs_oecosimu` <- function(x, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `as.ts.oecosimu`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`as.ts.vrs_permat` <- function(x, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `as.ts.permat`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`biplot.vrs_cca` <- function(x, ...) {
    res <- `biplot.cca`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`biplot.vrs_CCorA` <- function(x, ...) {
    res <- `biplot.CCorA`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`biplot.vrs_rda` <- function(x, ...) {
    res <- `biplot.rda`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`boxplot.vrs_betadisper` <- function(x, ...) {
    res <- `boxplot.betadisper`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`boxplot.vrs_permustats` <- function(x, ...) {
    res <- `boxplot.permustats`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`boxplot.vrs_specaccum` <- function(x, ...) {
    res <- `boxplot.specaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`coef.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `coef.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`coef.vrs_radfit` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `coef.radfit`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`coef.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `coef.radfit.frame`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`coef.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `coef.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`confint.vrs_MOStest` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `confint.MOStest`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`cooks.distance.vrs_cca` <- function(model, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(model); cl[[1L]] <- `cooks.distance.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`cophenetic.vrs_spantree` <- function(x) {
    .vrs_wrap(`cophenetic.spantree`(.vrs_unwrap(x)))
}

`densityplot.vrs_permustats` <- function(x, data, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `densityplot.permustats`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`deviance.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `deviance.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`deviance.vrs_fitspecaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `deviance.fitspecaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`deviance.vrs_radfit` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `deviance.radfit`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`deviance.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `deviance.radfit.frame`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`deviance.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `deviance.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`df.residual.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `df.residual.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`drop1.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `drop1.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`estVar.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `estVar.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`extractAIC.vrs_cca` <- function(fit, scale, k = 2, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(fit); cl[[1L]] <- `extractAIC.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`fitted.vrs_capscale` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.capscale`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`fitted.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`fitted.vrs_dbrda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.dbrda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`fitted.vrs_procrustes` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.procrustes`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`fitted.vrs_radfit` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.radfit`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`fitted.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.radfit.frame`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`fitted.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `fitted.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`hatvalues.vrs_cca` <- function(model, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(model); cl[[1L]] <- `hatvalues.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`hatvalues.vrs_rda` <- function(model, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(model); cl[[1L]] <- `hatvalues.rda`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`identify.vrs_ordiplot` <- function(x, ...) {
    res <- `identify.ordiplot`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`influence.vrs_cca` <- function(model, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(model); cl[[1L]] <- `influence.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`labels.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `labels.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`labels.vrs_envfit` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `labels.envfit`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`labels.vrs_ordipointlabel` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `labels.ordipointlabel`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`lines.vrs_fitspecaccum` <- function(x, ...) {
    res <- `lines.fitspecaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_permat` <- function(x, ...) {
    res <- `lines.permat`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_preston` <- function(x, ...) {
    res <- `lines.preston`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_prestonfit` <- function(x, ...) {
    res <- `lines.prestonfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_procrustes` <- function(x, ...) {
    res <- `lines.procrustes`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_radfit` <- function(x, ...) {
    res <- `lines.radfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_radline` <- function(x, ...) {
    res <- `lines.radline`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_renyiaccum` <- function(x, ...) {
    res <- `lines.renyiaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_spantree` <- function(x, ...) {
    res <- `lines.spantree`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`lines.vrs_specaccum` <- function(x, ...) {
    res <- `lines.specaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`model.frame.vrs_cca` <- function(formula, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(formula); cl[[1L]] <- `model.frame.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`model.matrix.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `model.matrix.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`model.matrix.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `model.matrix.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_anova.cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.anova.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_betadisper` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.betadisper`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_CCorA` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.CCorA`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_decorana` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.decorana`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_fitspecaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.fitspecaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_isomap` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.isomap`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_metaMDS` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.metaMDS`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_pcnm` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.pcnm`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_procrustes` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.procrustes`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_rad` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.rad`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_varpart` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.varpart`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`nobs.vrs_wcmdscale` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `nobs.wcmdscale`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`pairs.vrs_permustats` <- function(x, ...) {
    res <- `pairs.permustats`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`persp.vrs_renyiaccum` <- function(x, ...) {
    res <- `persp.renyiaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`persp.vrs_tsallisaccum` <- function(x, ...) {
    res <- `persp.tsallisaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_anosim` <- function(x, ...) {
    res <- `plot.anosim`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_betadisper` <- function(x, ...) {
    res <- `plot.betadisper`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_betadiver` <- function(x, ...) {
    res <- `plot.betadiver`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_cascadeKM` <- function(x, ...) {
    res <- `plot.cascadeKM`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_cca` <- function(x, ...) {
    res <- `plot.cca`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_clamtest` <- function(x, ...) {
    res <- `plot.clamtest`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_contribdiv` <- function(x, ...) {
    res <- `plot.contribdiv`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_decorana` <- function(x, ...) {
    res <- `plot.decorana`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_envfit` <- function(x, ...) {
    res <- `plot.envfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_fisher` <- function(x, ...) {
    res <- `plot.fisher`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_fisherfit` <- function(x, ...) {
    res <- `plot.fisherfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_fitspecaccum` <- function(x, ...) {
    res <- `plot.fitspecaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_isomap` <- function(x, ...) {
    res <- `plot.isomap`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_mantel.correlog` <- function(x, ...) {
    res <- `plot.mantel.correlog`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_meandist` <- function(x, ...) {
    res <- `plot.meandist`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_metaMDS` <- function(x, ...) {
    res <- `plot.metaMDS`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_monoMDS` <- function(x, ...) {
    res <- `plot.monoMDS`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_MOStest` <- function(x, ...) {
    res <- `plot.MOStest`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_nestednodf` <- function(x, ...) {
    res <- `plot.nestednodf`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_nestedtemp` <- function(x, ...) {
    res <- `plot.nestedtemp`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_ordipointlabel` <- function(x, ...) {
    res <- `plot.ordipointlabel`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_ordisurf` <- function(x, ...) {
    res <- `plot.ordisurf`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_permat` <- function(x, ...) {
    res <- `plot.permat`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_poolaccum` <- function(x, ...) {
    res <- `plot.poolaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_prc` <- function(x, ...) {
    res <- `plot.prc`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_preston` <- function(x, ...) {
    res <- `plot.preston`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_prestonfit` <- function(x, ...) {
    res <- `plot.prestonfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_procrustes` <- function(x, ...) {
    res <- `plot.procrustes`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_rad` <- function(x, ...) {
    res <- `plot.rad`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_rad.frame` <- function(x, ...) {
    res <- `plot.rad.frame`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_radfit` <- function(x, ...) {
    res <- `plot.radfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_radfit.frame` <- function(x, ...) {
    res <- `plot.radfit.frame`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_radline` <- function(x, ...) {
    res <- `plot.radline`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_rda` <- function(x, ...) {
    res <- `plot.rda`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_renyi` <- function(x, ...) {
    res <- `plot.renyi`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_renyiaccum` <- function(x, ...) {
    res <- `plot.renyiaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_spantree` <- function(x, ...) {
    res <- `plot.spantree`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_specaccum` <- function(x, ...) {
    res <- `plot.specaccum`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_taxondive` <- function(x, ...) {
    res <- `plot.taxondive`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_varpart` <- function(x, ...) {
    res <- `plot.varpart`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_varpart234` <- function(x, ...) {
    res <- `plot.varpart234`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`plot.vrs_wcmdscale` <- function(x, ...) {
    res <- `plot.wcmdscale`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_cca` <- function(x, ...) {
    res <- `points.cca`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_decorana` <- function(x, ...) {
    res <- `points.decorana`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_metaMDS` <- function(x, ...) {
    res <- `points.metaMDS`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_monoMDS` <- function(x, ...) {
    res <- `points.monoMDS`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_ordiplot` <- function(x, ...) {
    res <- `points.ordiplot`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_procrustes` <- function(x, ...) {
    res <- `points.procrustes`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_radfit` <- function(x, ...) {
    res <- `points.radfit`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`points.vrs_radline` <- function(x, ...) {
    res <- `points.radline`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`predict.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_dbrda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.dbrda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_decorana` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.decorana`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_fitspecaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.fitspecaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_procrustes` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.procrustes`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_radfit` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.radfit`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.radfit.frame`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_radline` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.radline`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`predict.vrs_specaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `predict.specaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`print.vrs_anosim` <- function(x, ...) {
    `print.anosim`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_betadisper` <- function(x, ...) {
    `print.betadisper`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_bioenv` <- function(x, ...) {
    `print.bioenv`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_cca` <- function(x, ...) {
    `print.cca`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_CCorA` <- function(x, ...) {
    `print.CCorA`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_commsim` <- function(x, ...) {
    `print.commsim`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_decorana` <- function(x, ...) {
    `print.decorana`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_eigenvals` <- function(x, ...) {
    `print.eigenvals`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_envfit` <- function(x, ...) {
    `print.envfit`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_factorfit` <- function(x, ...) {
    `print.factorfit`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_fisherfit` <- function(x, ...) {
    `print.fisherfit`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_isomap` <- function(x, ...) {
    `print.isomap`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_mantel` <- function(x, ...) {
    `print.mantel`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_mantel.correlog` <- function(x, ...) {
    `print.mantel.correlog`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_metaMDS` <- function(x, ...) {
    `print.metaMDS`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_monoMDS` <- function(x, ...) {
    `print.monoMDS`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_MOStest` <- function(x, ...) {
    `print.MOStest`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_mrpp` <- function(x, ...) {
    `print.mrpp`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_mso` <- function(x, ...) {
    `print.mso`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_nestedchecker` <- function(x, ...) {
    `print.nestedchecker`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_nesteddisc` <- function(x, ...) {
    `print.nesteddisc`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_nestedn0` <- function(x, ...) {
    `print.nestedn0`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_nestednodf` <- function(x, ...) {
    `print.nestednodf`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_nestedtemp` <- function(x, ...) {
    `print.nestedtemp`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_nullmodel` <- function(x, ...) {
    `print.nullmodel`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_oecosimu` <- function(x, ...) {
    `print.oecosimu`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_ordiareatest` <- function(x, ...) {
    `print.ordiareatest`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_permat` <- function(x, ...) {
    `print.permat`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_permustats` <- function(x, ...) {
    `print.permustats`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_permutest.betadisper` <- function(x, ...) {
    `print.permutest.betadisper`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_permutest.cca` <- function(x, ...) {
    `print.permutest.cca`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_poolaccum` <- function(x, ...) {
    `print.poolaccum`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_prestonfit` <- function(x, ...) {
    `print.prestonfit`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_procrustes` <- function(x, ...) {
    `print.procrustes`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_protest` <- function(x, ...) {
    `print.protest`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_rad` <- function(x, ...) {
    `print.rad`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_radfit` <- function(x, ...) {
    `print.radfit`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_radfit.frame` <- function(x, ...) {
    `print.radfit.frame`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_radline` <- function(x, ...) {
    `print.radline`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_rda` <- function(x, ...) {
    `print.rda`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_simmat` <- function(x, ...) {
    `print.simmat`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_simper` <- function(x, ...) {
    `print.simper`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_specaccum` <- function(x, ...) {
    `print.specaccum`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.bioenv` <- function(x, ...) {
    `print.summary.bioenv`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.cca` <- function(x, ...) {
    `print.summary.cca`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.clamtest` <- function(x, ...) {
    `print.summary.clamtest`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.dispweight` <- function(x, ...) {
    `print.summary.dispweight`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.eigenvals` <- function(x, ...) {
    `print.summary.eigenvals`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.isomap` <- function(x, ...) {
    `print.summary.isomap`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.meandist` <- function(x, ...) {
    `print.summary.meandist`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.permat` <- function(x, ...) {
    `print.summary.permat`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.permustats` <- function(x, ...) {
    `print.summary.permustats`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.prc` <- function(x, ...) {
    `print.summary.prc`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.procrustes` <- function(x, ...) {
    `print.summary.procrustes`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.simper` <- function(x, ...) {
    `print.summary.simper`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.taxondive` <- function(x, ...) {
    `print.summary.taxondive`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_summary.varpart` <- function(x, ...) {
    `print.summary.varpart`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_taxondive` <- function(x, ...) {
    `print.taxondive`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_tolerance.cca` <- function(x, ...) {
    `print.tolerance.cca`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_varpart` <- function(x, ...) {
    `print.varpart`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_varpart234` <- function(x, ...) {
    `print.varpart234`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_vectorfit` <- function(x, ...) {
    `print.vectorfit`(.vrs_unwrap(x), ...)
    invisible(x)
}

`print.vrs_wcmdscale` <- function(x, ...) {
    `print.wcmdscale`(.vrs_unwrap(x), ...)
    invisible(x)
}

`profile.vrs_MOStest` <- function(fitted, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(fitted); cl[[1L]] <- `profile.MOStest`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`qqmath.vrs_permustats` <- function(x, data, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `qqmath.permustats`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`qr.vrs_cca` <- function(x, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `qr.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`residuals.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `residuals.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`residuals.vrs_procrustes` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `residuals.procrustes`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`rstandard.vrs_cca` <- function(model, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(model); cl[[1L]] <- `rstandard.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`rstudent.vrs_cca` <- function(model, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(model); cl[[1L]] <- `rstudent.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`screeplot.vrs_cca` <- function(x, ...) {
    res <- `screeplot.cca`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`screeplot.vrs_decorana` <- function(x, ...) {
    res <- `screeplot.decorana`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`sigma.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `sigma.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`simulate.vrs_capscale` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `simulate.capscale`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`simulate.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `simulate.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`simulate.vrs_dbrda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `simulate.dbrda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`simulate.vrs_nullmodel` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `simulate.nullmodel`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`simulate.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `simulate.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`str.vrs_nullmodel` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `str.nullmodel`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_anosim` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.anosim`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_bioenv` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.bioenv`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_clamtest` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.clamtest`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_decorana` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.decorana`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_dispweight` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.dispweight`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_eigenvals` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.eigenvals`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_isomap` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.isomap`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_mantel` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.mantel`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_meandist` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.meandist`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_mrpp` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.mrpp`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_oecosimu` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.oecosimu`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_ordiareatest` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.ordiareatest`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_ordiellipse` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.ordiellipse`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_ordihull` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.ordihull`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_permat` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.permat`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_permustats` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.permustats`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_poolaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.poolaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_prc` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.prc`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_procrustes` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.procrustes`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.radfit.frame`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_simper` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.simper`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_specaccum` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.specaccum`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_taxondive` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.taxondive`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`summary.vrs_varpart` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `summary.varpart`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`text.vrs_cca` <- function(x, ...) {
    res <- `text.cca`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`text.vrs_decorana` <- function(x, ...) {
    res <- `text.decorana`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`text.vrs_metaMDS` <- function(x, ...) {
    res <- `text.metaMDS`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`text.vrs_monoMDS` <- function(x, ...) {
    res <- `text.monoMDS`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`text.vrs_ordiplot` <- function(x, ...) {
    res <- `text.ordiplot`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`text.vrs_procrustes` <- function(x, ...) {
    res <- `text.procrustes`(.vrs_unwrap(x), ...)
    invisible(.vrs_wrap(res))
}

`TukeyHSD.vrs_betadisper` <- function(x, which, ordered = FALSE, conf.level = 0.95, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `TukeyHSD.betadisper`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`update.vrs_nullmodel` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `update.nullmodel`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`vcov.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `vcov.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`weights.vrs_cca` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `weights.cca`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`weights.vrs_decorana` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `weights.decorana`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}

`weights.vrs_rda` <- function(object, ...) {
    cl <- match.call()
    cl[[2L]] <- .vrs_unwrap(object)
    cl[[1L]] <- `weights.rda`
    res <- eval(cl, envir = parent.frame())
    .vrs_wrap(res)
}


# ---- Additional base/stats external S3 methods isolated on vrs_* classes ----

`c.vrs_permustats` <- function(...) {
    args <- lapply(list(...), .vrs_unwrap)
    .vrs_wrap(do.call(`c.permustats`, args))
}

`density.vrs_permustats` <- function(x, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(x); cl[[1L]] <- `density.permustats`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`logLik.vrs_fitspecaccum` <- function(object, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(object); cl[[1L]] <- `logLik.fitspecaccum`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`logLik.vrs_radfit` <- function(object, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(object); cl[[1L]] <- `logLik.radfit`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`logLik.vrs_radfit.frame` <- function(object, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(object); cl[[1L]] <- `logLik.radfit.frame`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}

`names<-.vrs_envfit` <- function(x, value) {
    .vrs_wrap(`names<-.envfit`(.vrs_unwrap(x), value))
}

`qqnorm.vrs_permustats` <- function(y, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(y); cl[[1L]] <- `qqnorm.permustats`
    invisible(.vrs_wrap(eval(cl, envir = parent.frame())))
}

`SSD.vrs_cca` <- function(object, ...) {
    cl <- match.call(); cl[[2L]] <- .vrs_unwrap(object); cl[[1L]] <- `SSD.cca`
    .vrs_wrap(eval(cl, envir = parent.frame()))
}
