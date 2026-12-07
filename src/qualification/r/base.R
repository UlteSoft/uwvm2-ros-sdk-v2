## Exercise the installed evaluator, base library, BLAS and bundled dependencies.
matrix_result <- matrix(1:6, 2L) %*% matrix(1:6, 3L)
stopifnot(identical(as.vector(matrix_result), c(22, 28, 49, 64)))
stopifnot(identical(rowSums(matrix(1:40000, 2L)), c(400000000, 400020000)))

params <- paste0("arg", seq_len(80L))
callable <- function() sum(unlist(as.list(environment()), use.names = FALSE))
defaults <- as.list(seq_along(params))
names(defaults) <- params
formals(callable) <- defaults
stopifnot(identical(do.call(callable, list(arg80 = 100L)), 3260L))

words <- rep(c("na\u00efve", "\u6771\u4eac", "42"), 40L)
stopifnot(identical(grepl("^\\p{L}+$", words, perl = TRUE), rep(c(TRUE, TRUE, FALSE), 40L)))
stopifnot(identical(make.unique(rep("object", 100L))[100L], "object.99"))
bytes <- serialize(list(text = words, numbers = matrix_result, missing = NA_real_), NULL)
stopifnot(identical(unserialize(bytes)$numbers, matrix_result))
for (codec in c("gzip", "bzip2", "xz")) {
    stopifnot(identical(memDecompress(memCompress(bytes, codec), codec), bytes))
}

instant <- as.POSIXct(c("2024-03-10 06:59:59", "2024-03-10 07:00:00"), tz = "UTC")
stopifnot(identical(format(instant, "%H:%M:%S %z", tz = "America/New_York"),
                    c("01:59:59 -0500", "03:00:00 -0400")))
stopifnot(identical(tryCatch(stop("unwind marker"), error = conditionMessage), "unwind marker"))

message_text <- strrep("0123456789", 2000L)
out <- textConnection("captured", "w", local = TRUE)
sink(out)
cat(message_text, "\n", sep = "")
sink()
close(out)
stopifnot(identical(captured, message_text))
cat("GNU R base: numeric, argument matching, PCRE2, serialization, compression, timezone, EH and console OK\n")
