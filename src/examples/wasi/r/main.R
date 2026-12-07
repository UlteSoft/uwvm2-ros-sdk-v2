sys.source("uwrosv2/platform/wasi/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(4L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 0L), c(1L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 4L, 0L), c(66L, 0L, 0L, 0L, 0L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 4L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 5L, 0L), c(1L, 0L, 0L, 0L, 1L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 5L, 0L)))
}
check(wros_sample_frame)
