# Generate the test closures with upstream R's compiler, then run the same RDS
# in a separately built R executable. Both stages check the observable result.
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 2L, args[1L] %in% c("write", "run"))
if (args[1L] == "write") {
    scope <- new.env(parent = baseenv())
    evalq({
        loop_control <- function(op, frame) eval(op, frame)
        nested_loops <- function() {
            visits <- integer()
            for (i in 1L:6L) {
                if (i == 2L) loop_control(quote(next), environment())
                if (i == 5L) loop_control(quote(break), environment())
                j <- 0L
                while (j < 5L) {
                    j <- j + 1L
                    if (j == 2L) loop_control(quote(next), environment())
                    if (j == 4L) loop_control(quote(break), environment())
                    visits <- c(visits, i * 10L + j)
                }
            }
            visits
        }
        force_argument <- function(value, log) {
            on.exit(log$events <- c(log$events, 2L))
            value
        }
        return_from_promise <- function(log) {
            on.exit(log$events <- c(log$events, 3L))
            force_argument({ log$events <- 1L; return(73L) }, log)
            stop("nonlocal return continued")
        }
        raise <- function(log) {
            on.exit(log$events <- c(log$events, 5L))
            stop("inner condition")
        }
    }, scope)
    for (name in ls(scope)) {
        scope[[name]] <- compiler::cmpfun(scope[[name]], options = list(optimize = 2L))
        stopifnot(identical(typeof(.Internal(bodyCode(scope[[name]]))), "bytecode"))
    }
    # The compiler removes simple loop contexts. Confirm this fixture actually
    # exercised the bytecodes that own dynamically targeted break and next.
    ops <- compiler::disassemble(scope$nested_loops)[[2L]]
    start <- which(vapply(ops, identical, logical(1), as.name("STARTLOOPCNTXT.OP")))
    stopifnot(length(start) == 2L)
    saveRDS(scope, args[2L], compress = FALSE, version = 3L)
}
scope <- readRDS(args[2L])
for (name in ls(scope)) {
    code <- .Internal(bodyCode(scope[[name]]))
    stopifnot(identical(typeof(code), "bytecode"),
              identical(.Internal(disassemble(code))[[2L]][[1L]], .Internal(bcVersion())))
}
for (iteration in seq_len(32L)) {
    log <- new.env(parent = emptyenv())
    stopifnot(identical(scope$nested_loops(), c(11L, 13L, 31L, 33L, 41L, 43L)),
              identical(scope$return_from_promise(log), 73L),
              identical(log$events, 1L:3L))
    reason <- tryCatch(scope$raise(log), error = function(e) conditionMessage(e))
    stopifnot(identical(reason, "inner condition"), identical(log$events, c(1L:3L, 5L)))
}
cat("R bytecode contexts passed: nested for/while, break/next, promise return and on.exit\n")
