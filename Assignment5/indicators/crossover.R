# Crossover: follows the assignment pseudocode's Up/Down/None output.
crossover <- function(arr1, arr2) {
  if (length(arr1) != length(arr2)) stop("Both arrays should have the same length")
  if (!is.numeric(arr1) || !is.numeric(arr2) || any(!is.finite(arr1)) || any(!is.finite(arr2))) stop("Inputs must be finite numeric arrays")
  crossover_signals <- rep("None", length(arr1))
  if (length(arr1) >= 2L) {
    for (i in seq.int(2L, length(arr1))) {
      if (arr1[i] > arr2[i] && arr1[i - 1L] <= arr2[i - 1L]) crossover_signals[i] <- "Up"
      else if (arr1[i] < arr2[i] && arr1[i - 1L] >= arr2[i - 1L]) crossover_signals[i] <- "Down"
    }
  }
  return(crossover_signals)
}
