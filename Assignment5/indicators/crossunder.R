# Crossunder: follows the assignment pseudocode's True/False strings.
crossunder <- function(arr1, arr2) {
  if (length(arr1) != length(arr2)) stop("Both arrays should have the same length")
  if (!is.numeric(arr1) || !is.numeric(arr2) || any(!is.finite(arr1)) || any(!is.finite(arr2))) stop("Inputs must be finite numeric arrays")
  crossunder_signals <- rep("False", length(arr1))
  if (length(arr1) > 0L) crossunder_signals[1L] <- "None"
  if (length(arr1) >= 2L) {
    for (i in seq.int(2L, length(arr1))) {
      if (arr1[i] < arr2[i] && arr1[i - 1L] >= arr2[i - 1L]) crossunder_signals[i] <- "True"
    }
  }
  return(crossunder_signals)
}
