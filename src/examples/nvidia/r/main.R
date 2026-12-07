sys.source("uwrosv2/platform/nvidia/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 3L, 0L), c(120L, 86L, 52L, 18L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 3L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 4L, 0L), c(177L, 203L, 116L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 4L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 5L, 0L), c(5L, 0L, 0L, 0L, 1L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 5L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L, 0L, 0L, 18L, 52L, 86L, 120L, 0L, 116L, 203L, 177L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 5L))
