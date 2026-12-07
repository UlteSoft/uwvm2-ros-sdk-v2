sys.source("uwrosv2/platform/hello_robot/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(0L, 0L, 0L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 0L), c(0L, 0L, 24L, 65L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 3L, 0L), c(136L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 3L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 8L, 0L), c(1L, 2L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 8L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 10L, 0L), c(120L, 86L, 52L, 18L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 10L, 0L)))
}
check(wros_sample_frame)
