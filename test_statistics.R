# Offline verification with synthetic values (does not fetch online stock data).
options(bda400.test_mode = TRUE)

source("technical_analysis.R", local = TRUE)
example <- data.frame(Date = as.Date("2025-01-01") + 0:29, Close = 1:30)
result <- calculate_statistics(example, "TEST", 20L)
stopifnot(result$statistics$Observations == 30L)
stopifnot(isTRUE(all.equal(result$statistics$Mean, 15.5)))
stopifnot(is.na(result$statistics$Mode))
stopifnot(isTRUE(all.equal(result$statistics$Median, 15.5)))
stopifnot(isTRUE(all.equal(result$statistics$SD, stats::sd(1:30))))
stopifnot(isTRUE(all.equal(result$statistics$MovingAverage20, mean(11:30))))
stopifnot(isTRUE(all.equal(statistical_mode(c(1, 2, 2, 3)), 2)))
cat("PASS: mean, median, SD, unique mode, no-mode, and SMA20 verified on synthetic data.\n")

options(bda400.test_mode = NULL)
