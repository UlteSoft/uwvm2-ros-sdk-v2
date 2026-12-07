sys.source("uwrosv2/platform/universal_robots/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 0L, 0L), c(3L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 0L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 3L))
