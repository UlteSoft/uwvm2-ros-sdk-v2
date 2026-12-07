sys.source("uwrosv2/platform/yaskawa/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(3L, 4L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 2L, 0L), c(254L, 255L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 3L, 0L), c(255L, 255L, 255L, 255L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 3L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 4L, 0L), c(232L, 3L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 4L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 4L, 3L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L, 0L, 0L, 255L, 255L, 255L, 254L, 255L, 255L, 255L, 255L, 0L, 0L, 3L, 232L))
