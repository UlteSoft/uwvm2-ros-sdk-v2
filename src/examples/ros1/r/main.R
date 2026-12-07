sys.source("uwrosv2/platform/ros1/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(45L, 1L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 0L), c(128L, 23L, 180L, 44L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 0L)))
}
check(wros_sample_frame)
