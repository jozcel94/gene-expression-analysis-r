# Run with Rscript validate.R, optionally followed by an authorized CSV.
options(warn = 2)
run <- function(path = character()) {
  env <- new.env()
  env$commandArgs <- function(...) path
  invisible(capture.output(sys.source("analysis.R", envir = env)))
  env$results
}
check <- function(data) {
  file <- tempfile(fileext = ".csv")
  on.exit(unlink(file))
  write.csv(data, file, row.names = FALSE)
  run(file)
}
bad <- function(data) stopifnot(inherits(try(check(data), silent = TRUE), "try-error"))
a <- run()
stopifnot(identical(a, run()), nrow(a) == 30, a$adjusted_p[1] < .05)
toy <- data.frame(edad = 1:8, AQ_up = 1:8, AQ_down = 8:1)
b <- check(toy)
stopifnot(all(b$rank_biserial == c(1,-1)), all(abs(b$p - 2/70) < 1e-12))
ties <- check(data.frame(edad = c(1,2,3,3,4,5), AQ_t = c(1,2,2,3,4,5)))
stopifnot(ties$below == 1.5, ties$at_or_above == 3.5, ties$rank_biserial == .875)
bad(toy[1])
bad(toy[-1])
bad(transform(toy, edad = 1))
bad(transform(toy, AQ_up = NA_real_))
bad(transform(toy, AQ_up = Inf))
bad(transform(toy, AQ_up = "invalid"))
bad(transform(toy, AQ_up = 1))
bad(setNames(toy, c("edad","AQ_a","AQ_a")))
args <- commandArgs(trailingOnly = TRUE)
if (length(args)) {
  z <- run(args[1])
  ref <- read.csv("results.csv")
  z <- z[order(z$p), ]
  stopifnot(identical(z$variable, ref$variable))
  for (k in names(ref)[-1]) stopifnot(max(abs(z[[k]] - ref[[k]])) < 1e-10)
  message("All aggregate results reproduced")
}
message("Validation passed")
