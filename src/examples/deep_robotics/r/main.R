sys.source("uwrosv2/platform/deep_robotics/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(0L, 0L, 128L, 62L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 2L, 0L), c(0L, 0L, 64L, 191L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 5L, 0L), c(0L, 0L, 192L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 5L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 8L, 0L), c(0L, 0L, 24L, 65L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 8L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 62L, 128L, 0L, 0L, 0L, 0L, 0L, 0L, 191L, 64L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 192L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 65L, 24L, 0L, 0L))
