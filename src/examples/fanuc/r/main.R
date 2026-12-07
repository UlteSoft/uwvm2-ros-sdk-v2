sys.source("uwrosv2/platform/fanuc/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(0L, 0L, 32L, 192L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 2L, 0L), c(0L, 0L, 4L, 65L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 5L, 0L), c(0L, 0L, 0L, 190L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 5L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 6L, 0L), c(2L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 6L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 192L, 32L, 0L, 0L, 0L, 0L, 0L, 0L, 65L, 4L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 190L, 0L, 0L, 0L, 0L, 0L, 0L, 2L))
