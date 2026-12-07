sys.source("uwrosv2/platform/nvidia-isaac-sim/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(5L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 1L, 0L), c(160L, 172L, 185L, 3L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 1L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 0L, 5L, 3L, 185L, 172L, 160L))
