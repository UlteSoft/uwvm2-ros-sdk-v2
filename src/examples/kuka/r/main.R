sys.source("uwrosv2/platform/kuka/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 1L, 0L), c(2L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 2L, 0L), c(1L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 4L, 0L), c(0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 4L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 7L, 0L), c(3L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 7L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 2L, 1L, 0L, 0L, 0L, 0L, 3L, 0L))
