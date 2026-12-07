sys.source("uwrosv2/platform/trossen/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 0L, 1L, 1L), c(41L, 0L, 0L, 0L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 0L, 1L, 1L)))
}
check(wros_sample_frame)
