# Stochastic RSI; source indicators/rsi.R and indicators/sma.R first.
stoch_rsi <- function(data, period, k_period, d_period) {
  if (!exists("rsi", mode = "function") || !exists("sma", mode = "function")) stop("Source indicators/rsi.R and indicators/sma.R first")
  rsi_values <- rsi(data, period)
  valid_rsi <- rsi_values[!is.na(rsi_values)]
  if (length(valid_rsi) == 0L) stop("No RSI values available")
  min_rsi <- min(valid_rsi)
  max_rsi <- max(valid_rsi)
  # Assignment pseudocode uses the global minimum and maximum of the RSI series.
  if (max_rsi == min_rsi) k_values <- rep(0, length(valid_rsi))
  else k_values <- (valid_rsi - min_rsi) / (max_rsi - min_rsi)
  k_line <- sma(k_values, k_period)
  d_line <- sma(k_line, d_period)
  result <- list(k_line = k_line, d_line = d_line)
  return(result)
}
