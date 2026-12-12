# Base R. Default to simulated expression values. Pass a local CSV to analyze it.
args <- commandArgs(trailingOnly = TRUE)
if (length(args)) {
  d <- read.csv(args[1], check.names = FALSE)
  message("Local input. Review any results before sharing.")
} else {
  set.seed(94)
  d <- data.frame(edad = sample(35:85, 65, replace = TRUE))
  for (i in 1:30) d[[sprintf("AQ_demo%02d", i)]] <- rlnorm(65)
  d$AQ_demo01 <- d$AQ_demo01 * ifelse(d$edad >= median(d$edad), 4, 1)
  message("Synthetic demo with one planted shift")
}
genes <- grep("^AQ_", names(d), value = TRUE)
stopifnot(length(genes) > 0, !anyDuplicated(names(d)), is.numeric(d$edad),
          all(is.finite(d$edad)))
older <- d$edad >= median(d$edad)
stopifnot(sum(older) >= 2, sum(!older) >= 2)
compare <- function(g) {
  x <- d[[g]]
  stopifnot(is.numeric(x), all(is.finite(x)), length(unique(x)) > 1)
  fit <- wilcox.test(x[older], x[!older], exact = !anyDuplicated(x))
  data.frame(variable = g, below = median(x[!older]), at_or_above = median(x[older]),
             rank_biserial = 2 * unname(fit$statistic) / (sum(older)*sum(!older)) - 1,
             p = fit$p.value)
}
results <- do.call(rbind, lapply(genes, compare))
results$adjusted_p <- p.adjust(results$p, method = "BH")
print(table(older))
print(results[order(results$p), ], row.names = FALSE)
