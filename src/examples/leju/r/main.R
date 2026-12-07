sys.source("uwrosv2/platform/leju/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 0L), c(110L, 190L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 0L), c(204L, 247L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 5L, 0L), c(65L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 5L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 8L, 1L), c(253L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 8L, 1L)))
}
check(wros_sample_frame)
