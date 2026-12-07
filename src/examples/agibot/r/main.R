sys.source("uwrosv2/platform/agibot/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 1L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 2L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 208L, 191L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 2L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 3L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 252L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 3L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 4L, 0L), c(1L, 1L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 4L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 224L, 0L, 0L, 0L, 0L, 0L, 0L, 191L, 208L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 252L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 1L))
