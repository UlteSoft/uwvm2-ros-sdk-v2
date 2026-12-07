sys.source("uwrosv2/platform/fourier/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 2L, 0L, 0L), c(6L, 0L, 0L, 0L, 1L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 2L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 2L, 2L, 1L), c(0L, 0L, 0L, 0L, 0L, 0L, 192L, 191L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 2L, 2L, 1L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 2L, 3L, 1L), c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 2L, 3L, 1L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 2L, 7L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 208L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 2L, 7L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 2L, 8L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 232L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 2L, 8L, 0L)))
}
check(wros_sample_frame)
