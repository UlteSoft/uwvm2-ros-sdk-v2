sys.source("uwrosv2/platform/elephant/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(1L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 0L), c(255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 0L), c(2L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 0L)))
}
check(wros_sample_frame)
