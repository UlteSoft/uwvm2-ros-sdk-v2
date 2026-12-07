sys.source("uwrosv2/platform/pal/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(3L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 0L), c(0L, 0L, 135L, 66L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 0L)))
}
check(wros_sample_frame)
