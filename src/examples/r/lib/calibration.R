weighted_reading <- function(bytes) {
    as.double(crossprod(as.double(bytes), seq_along(bytes)))
}
