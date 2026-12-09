# nocov start

#' @title lstrrr
#'
#' @description Provides functional programming utilities for working with
#'   deeply nested R lists, including recursive mapping and walking, conditional
#'   modification, path-based accessors, and structure visualization.
#'
#' @section License:
#' MIT + file LICENSE
#'
#' @docType package
#' @name lstrrr-package
#' @aliases lstrrr
#' @keywords internal
#'
"_PACKAGE"


.onAttach <- function(libname, pkgname) {
  pkg_version <- utils::packageVersion(pkgname)

  msg <- cli::cli_fmt(cli::cli_alert_success(
    text = c("v" = "{.pkg {pkgname}} v{pkg_version} loaded")
  ))
  packageStartupMessage(msg)
  invisible()
}

.onLoad <- function(libname, pkgname) {
  invisible()
}

## usethis namespace: start
#' @import rlang
#' @useDynLib lstrrr, .registration = TRUE
## usethis namespace: end
NULL

# nocov end
