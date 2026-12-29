# Relative Strength Index (RSI), Wilder smoothing -- base R only
rsi <- function(data, period) {
  if (!is.numeric(data) || any(!is.finite(data))) stop("data must be a finite numeric vector")
  if (length(period) != 1L || !is.numeric(period) || is.na(period) || period < 1 || period != floor(period)) stop("period must be a positive integer")
  if (length(data) <= period) stop("RSI needs more than period price observations")
  diff_values <- diff(data)
  gains <- pmax(diff_values, 0)
  losses <- pmax(-diff_values, 0)
  avg_gain <- sum(gains[seq_len(period)]) / period
  avg_loss <- sum(losses[seq_len(period)]) / period
  rsi_values <- rep(NA_real_, length(data))
  # Initial RSI after the first 'period' price differences.
  if (avg_loss == 0) rsi_values[period + 1L] <- if (avg_gain == 0) 50 else 100
  else rsi_values[period + 1L] <- 100 - 100 / (1 + avg_gain / avg_loss)
  if ((period + 1L) < length(data)) {
    for (i in seq.int(period + 2L, length(data))) {
      avg_gain <- (avg_gain * (period - 1L) + gains[i - 1L]) / period
      avg_loss <- (avg_loss * (period - 1L) + losses[i - 1L]) / period
      if (avg_loss == 0) rsi_values[i] <- if (avg_gain == 0) 50 else 100
      else rsi_values[i] <- 100 - 100 / (1 + avg_gain / avg_loss)
    }
  }
  return(rsi_values)
}
