# Exponential Moving Average (EMA) -- base R only
ema <- function(data, period) {
  if (!is.numeric(data) || any(!is.finite(data)) || length(data) == 0L) stop("data must be a nonempty finite numeric vector")
  if (length(period) != 1L || !is.numeric(period) || is.na(period) || period < 1 || period != floor(period)) stop("period must be a positive integer")
  multiplier <- 2 / (period + 1)
  ema_values <- numeric(length(data))
  for (i in seq_along(data)) {
    if (i == 1L) ema_values[i] <- data[i]
    else ema_values[i] <- (data[i] - ema_values[i - 1L]) * multiplier + ema_values[i - 1L]
  }
  return(ema_values)
}
