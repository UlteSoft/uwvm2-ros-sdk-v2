sys.source("uwrosv2/platform/robotis/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 4L, 0L), c(3L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 4L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 11L, 0L), c(151L, 255L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 11L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 12L, 0L), c(44L, 1L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 12L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 13L, 0L), c(0L, 0L, 68L, 65L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 13L, 0L)))
}
check(wros_sample_frame)
