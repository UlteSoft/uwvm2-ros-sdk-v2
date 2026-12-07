sys.source("uwrosv2/platform/boston_dynamics/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 3L), c(0L, 0L, 0L, 191L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 3L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 4L), c(0L, 0L, 160L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 4L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 5L), c(0L, 0L, 64L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 5L)))
}
check(wros_sample_frame)
