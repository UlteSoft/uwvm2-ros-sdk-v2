sys.source("uwrosv2/platform/kinova/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(210L, 4L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 0L), c(150L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 7L, 0L), c(0L, 0L, 62L, 66L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 7L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 8L, 0L), c(0L, 0L, 41L, 66L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 8L, 0L)))
}
check(wros_sample_frame)
