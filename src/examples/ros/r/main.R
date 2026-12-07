sys.source("uwrosv2/platform/ros/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 3L, 0L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 3L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 3L, 1L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 191L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 3L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 3L, 2L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 3L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 3L, 3L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 3L, 3L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 63L, 224L, 0L, 0L, 0L, 0L, 0L, 0L, 191L, 224L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 224L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 224L, 0L, 0L, 0L, 0L, 0L, 0L))
