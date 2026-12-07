sys.source("uwrosv2/platform/ubtech/observation.R", envir = environment())
check <- function(d) {
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 14L, 0L), c(0L, 0L, 64L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 14L, 0L)))
  stopifnot(identical(wros_project_bytes(d, length(d), 1L, 8L, 0L), c(0L, 0L, 0L, 0L, 0L, 0L, 192L, 63L)))
  stopifnot(is.null(wros_project_bytes(d, length(d) - 1L, 1L, 8L, 0L)))
}
check(wros_sample_frame)
check(c(0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 192L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L, 0L, 0L, 63L, 64L, 0L, 0L, 0L, 0L, 0L, 6L, 102L, 114L, 97L, 109L, 101L, 0L))
