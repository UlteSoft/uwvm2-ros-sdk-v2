sys.source("uwrosv2/platform/unitree/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 3L, 0L), c(85L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 3L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 4L, 0L), c(30L, 251L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 4L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 5L, 0L), c(42L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 5L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 8L, 1L), c(140L, 15L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 8L, 1L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 0L, 85L, 255L, 255L, 251L, 30L, 0L, 42L, 0L, 0L, 0L, 0L, 0L, 0L, 15L, 140L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L))
