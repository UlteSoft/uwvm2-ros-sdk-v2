wros_obs_layout <- list(c(8L, 1L, 0L), c(4L, 1L, 2L), c(8L, -1L, 0L), c(8L, -1L, 0L), c(8L, 3L, 0L), c(8L, 3L, 0L), c(8L, 4L, 0L), c(8L, 1L, 0L), c(8L, 1L, 0L), c(8L, 3L, 0L), c(8L, 3L, 0L))
wros_lcm_magic <- c(74L, 190L, 197L, 47L, 23L, 237L, 209L, 31L)
wros_u32 <- function(b, o, big) {
  if (big) b[o]*16777216 + b[o+1L]*65536 + b[o+2L]*256 + b[o+3L]
  else b[o] + b[o+1L]*256 + b[o+2L]*65536 + b[o+3L]*16777216
}
wros_valid_utf8 <- function(d, start1, slen, forbid_nul) {
  i <- 0L
  while (i < slen) {
    c <- as.integer(d[start1 + i])
    if (is.na(c) || c < 0L || c > 255L) return(FALSE)
    if (c < 128L) {
      if (forbid_nul && c == 0L) return(FALSE)
      i <- i + 1L
    } else if (c >= 194L && c <= 223L) {
      if (i + 2L > slen || bitwAnd(as.integer(d[start1 + i + 1L]), 192L) != 128L) return(FALSE)
      i <- i + 2L
    } else if (c >= 224L && c <= 239L) {
      if (i + 3L > slen) return(FALSE)
      b1 <- as.integer(d[start1 + i + 1L])
      if (bitwAnd(b1, 192L) != 128L || bitwAnd(as.integer(d[start1 + i + 2L]), 192L) != 128L) return(FALSE)
      if ((c == 224L && b1 < 160L) || (c == 237L && b1 >= 160L)) return(FALSE)
      i <- i + 3L
    } else if (c >= 240L && c <= 244L) {
      if (i + 4L > slen) return(FALSE)
      b1 <- as.integer(d[start1 + i + 1L])
      if (bitwAnd(b1, 192L) != 128L || bitwAnd(as.integer(d[start1 + i + 2L]), 192L) != 128L || bitwAnd(as.integer(d[start1 + i + 3L]), 192L) != 128L) return(FALSE)
      if ((c == 240L && b1 < 144L) || (c == 244L && b1 > 143L)) return(FALSE)
      i <- i + 4L
    } else return(FALSE)
  }
  TRUE
}
wros_project_bytes <- function(data, n, fmt, wanted, index, loc = NULL) {
  if (index < 0L || n < 0L || n > length(data)) return(NULL)
  cdr <- (fmt == 1L) || (fmt == 3L && n != 32L)
  big <- (fmt == 2L); prefix <- 0L; tail <- 0L
  if (cdr) {
    if (n < 4L || data[1L] != 0L || data[2L] > 1L || data[3L] != 0L || data[4L] > 3L) return(NULL)
    big <- (data[2L] == 0L); prefix <- 4L; tail <- data[4L]
  } else if (fmt == 2L) {
    if (n < 8L || !identical(as.integer(data[1:8]), wros_lcm_magic)) return(NULL)
    prefix <- 8L
  }
  blen <- n - prefix; off <- 0L; saved <- 0L; found <- NULL
  for (j in seq_along(wros_obs_layout)) {
    f <- wros_obs_layout[[j]]; fw <- f[1L]; fr <- f[2L]; fk <- f[3L]; count <- 0L
    if (!(fw %in% c(0L, 1L, 2L, 4L, 8L))) return(NULL)
    if (fr > 0L) count <- fr
    else if (fr == 0L) {
      pad <- if (cdr) (4L - (off %% 4L)) %% 4L else 0L
      if (pad + 4L > blen - off) return(NULL)
      off <- off + pad; cval <- wros_u32(data, prefix + off + 1L, big); off <- off + 4L
      if (cval > 2147483647) return(NULL); count <- as.integer(cval)
    } else if (fr == -1L) count <- saved
    else {
      if (fw == 0L || fr < -32767L) return(NULL)
      stride <- (-1L - fr) * fw
      if (stride <= 0L || (blen - off) %% stride != 0L) return(NULL)
      count <- (blen - off) %/% fw
    }
    if (fw == 0L) {
      if (count > 0L) for (s in seq_len(count)) {
        pad <- if (cdr) (4L - (off %% 4L)) %% 4L else 0L
        if (pad + 4L > blen - off) return(NULL)
        off <- off + pad; sl <- wros_u32(data, prefix + off + 1L, big); off <- off + 4L
        if (sl > (blen - off)) return(NULL); slen <- as.integer(sl)
        if (cdr) {
          if (slen == 0L || data[prefix + off + slen] != 0L || !wros_valid_utf8(data, prefix + off + 1L, slen - 1L, TRUE)) return(NULL)
        } else if (!wros_valid_utf8(data, prefix + off + 1L, slen, FALSE)) return(NULL)
        off <- off + slen
      }
      next
    }
    if (count == 0L) next
    pad <- if (cdr) (fw - (off %% fw)) %% fw else 0L
    if (pad > blen - off || count > (blen - off - pad) %/% fw) return(NULL)
    off <- off + pad; base <- prefix + off; off <- off + count * fw
    if (fk == 2L) { if (fw != 4L) return(NULL); sc <- wros_u32(data, base + 1L, big); if (sc > 2147483647) return(NULL); saved <- as.integer(sc) }
    else if (fk == 1L) { if (any(data[(base + 1L):(base + count * fw)] > 1L)) return(NULL) }
    if ((j - 1L) == wanted && index < count) {
      idxs <- (base + index * fw + 1L):(base + (index + 1L) * fw)
      if (!is.null(loc)) { loc$off <- idxs[1L]; loc$big <- big }
      if (big) idxs <- rev(idxs)
      found <- as.integer(data[idxs])
    }
  }
  left <- blen - off; exp_tail <- (4L - (off %% 4L)) %% 4L
  if (is.null(found) || left != tail || (tail != 0L && tail != exp_tail)) return(NULL)
  found
}
wros_sample_frame <- c(74L, 190L, 197L, 47L, 23L, 237L, 209L, 31L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 6L, 0L, 0L, 0L, 2L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 191L, 192L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 224L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 208L, 0L, 0L, 0L, 0L, 0L, 0L, 63L, 232L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L)
