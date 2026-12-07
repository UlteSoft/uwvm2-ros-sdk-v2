sys.source("uwrosv2/platform/doosan/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(2L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 0L), c(3L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 0L), c(249L, 255L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 0L)))
}
check(wros_sample_frame)
