sys.source("uwrosv2/platform/booster/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 1L), c(0L, 0L, 128L, 62L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 1L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 1L, 1L), c(0L, 0L, 192L, 191L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 1L, 1L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 2L, 1L), c(0L, 0L, 28L, 65L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 2L, 1L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 62L, 128L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 191L, 192L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 65L, 28L, 0L, 0L, 0L, 0L, 0L, 0L))
