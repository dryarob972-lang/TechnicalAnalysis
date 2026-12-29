# Simple Moving Average (SMA) -- base R only
sma <- function(data, period) {
  if (!is.numeric(data) || any(!is.finite(data))) stop("data must be a finite numeric vector")
  if (length(period) != 1L || !is.numeric(period) || is.na(period) || period < 1 || period != floor(period)) stop("period must be a positive integer")
  n <- length(data)
  if (n < period) stop("Data length should be greater than or equal to the period")
  sma_values <- numeric(n - period + 1L)
  for (i in seq_len(length(sma_values))) {
    current_window <- data[i:(i + period - 1L)]
    sma_values[i] <- sum(current_window) / period
  }
  return(sma_values)
}
