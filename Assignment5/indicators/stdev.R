# Population standard deviation (denominator n) -- base R only
stdev <- function(data) {
  if (!is.numeric(data) || length(data) == 0L || any(!is.finite(data))) stop("data must be a nonempty finite numeric vector")
  mean_value <- sum(data) / length(data)
  diff_values <- data - mean_value
  squared_diff <- diff_values * diff_values
  variance <- sum(squared_diff) / length(squared_diff)
  standard_deviation <- sqrt(variance)
  return(standard_deviation)
}
