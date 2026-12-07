sys.source("uwrosv2/platform/nvidia-groot/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 1L), c(0L, 0L, 0L, 62L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 1L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 0L), c(0L, 0L, 64L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 2L, 1L), c(0L, 0L, 128L, 190L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 2L, 1L)))
}
check(wros_sample_frame)
