sys.source("uwrosv2/platform/nvidia-isaac-ros/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(2L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 1L, 1L), c(128L, 2L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 1L, 1L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 2L, 0L, 0L, 0L, 0L, 0L, 0L, 2L, 0L, 0L, 0L, 0L, 0L, 0L, 2L, 128L))
