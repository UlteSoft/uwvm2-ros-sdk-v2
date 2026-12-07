sys.source("uwrosv2/platform/ros2/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(254L, 255L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 1L, 0L), c(0L, 163L, 225L, 17L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 1L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 255L, 255L, 255L, 254L, 17L, 225L, 163L, 0L))
