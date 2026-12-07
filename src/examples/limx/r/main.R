sys.source("uwrosv2/platform/limx/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 4L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 228L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 4L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 0L, 0L), c(12L, 2L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 0L, 0L)))
}
check(wros_sample_frame)
