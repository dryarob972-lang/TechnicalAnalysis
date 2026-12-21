# BDA400 Assignment 2 — Technical Analysis (Preliminary Stage)
# Student: Yarub Estiatia
# Illustrative ticker symbols; no investment recommendation intended.
# Run from the Assignment2 directory: source("technical_analysis.R")

required_packages <- c("quantmod", "TTR")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) {
  stop("Missing required packages: ", paste(missing_packages, collapse = ", "),
       ". Run install.packages(c('quantmod','TTR')) first.")
}

portfolio_file <- "portfolio.txt"
if (!file.exists(portfolio_file)) stop("portfolio.txt must be in the current working directory: ", getwd())
symbols <- unique(trimws(readLines(portfolio_file, warn = FALSE)))
symbols <- symbols[nzchar(symbols) & !startsWith(symbols, "#")]
if (length(symbols) == 0L) stop("portfolio.txt contains no stock symbols.")
if (any(!grepl("^[A-Za-z0-9.\\^-]+$", symbols))) stop("Invalid ticker symbol found in portfolio.txt")

output_dir <- "outputs"
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

# 'Mode' of numerical prices: with no exact repeats there is no unique mode.
statistical_mode <- function(x) {
  x <- x[is.finite(x)]
  if (length(x) == 0L) return(NA_real_)
  counts <- table(x)
  if (max(counts) < 2L) return(NA_real_)
  candidates <- as.numeric(names(counts)[counts == max(counts)])
  if (length(candidates) != 1L) return(NA_real_)
  candidates
}

calculate_statistics <- function(stock_df, symbol, ma_period = 20L) {
  stopifnot(is.data.frame(stock_df), all(c("Date", "Close") %in% names(stock_df)))
  close <- as.numeric(stock_df$Close)
  valid <- close[is.finite(close)]
  if (length(valid) == 0L) stop("No valid closing prices for ", symbol)
  ma_series <- TTR::SMA(close, n = ma_period)
  stock_df$SMA20 <- as.numeric(ma_series)
  # NA is appropriate if fewer than 20 observations are available.
  valid_ma <- stats::na.omit(stock_df$SMA20)
  last_ma <- if (length(valid_ma) > 0L) as.numeric(tail(valid_ma, 1L)) else NA_real_
  stats <- data.frame(
    Symbol = symbol, Observations = length(valid),
    Mean = mean(valid), Mode = statistical_mode(valid),
    Median = median(valid), SD = if (length(valid) > 1L) sd(valid) else NA_real_,
    MovingAverage20 = last_ma,
    stringsAsFactors = FALSE
  )
  list(data = stock_df, statistics = stats)
}

load_stock_data <- function(symbol, from = as.Date("2025-01-01"), to = Sys.Date()) {
  raw <- quantmod::getSymbols(symbol, src = "yahoo", from = from, to = to,
                              auto.assign = FALSE, warnings = FALSE)
  if (NROW(raw) == 0L) stop("Yahoo Finance returned no rows for ", symbol)
  # quantmod OHLCV xts values -> data frame (one per symbol)
  result <- data.frame(Date = as.Date(zoo::index(raw)),
                       Open = as.numeric(quantmod::Op(raw)),
                       High = as.numeric(quantmod::Hi(raw)),
                       Low = as.numeric(quantmod::Lo(raw)),
                       Close = as.numeric(quantmod::Cl(raw)),
                       Volume = as.numeric(quantmod::Vo(raw)),
                       stringsAsFactors = FALSE)
  result
}

show_stock_data <- function(stock_df, symbol, max_rows = 6L) {
  cat("\n====", symbol, "— first", min(nrow(stock_df), max_rows), "rows ====\n")
  print(utils::head(stock_df, max_rows), row.names = FALSE)
  cat("Last observations:\n")
  print(utils::tail(stock_df, min(3L, nrow(stock_df))), row.names = FALSE)
}

save_stock_chart <- function(stock_df, symbol) {
  file <- file.path(output_dir, paste0(symbol, "_close_sma20.png"))
  grDevices::png(file, width = 1100, height = 620)
  tryCatch({
    plot(stock_df$Date, stock_df$Close, type = "l", lwd = 2,
         main = paste(symbol, "Closing Price and 20-Day Moving Average"),
         xlab = "Trading Date", ylab = "Price (currency of listing)")
    lines(stock_df$Date, stock_df$SMA20, lwd = 2, lty = 2, col = "blue")
    legend("topleft", c("Daily Close", "20-Day SMA"), lty = c(1, 2),
           col = c("black", "blue"), lwd = 2, bty = "n")
  }, finally = grDevices::dev.off())
  file
}

if (!isTRUE(getOption("bda400.test_mode", FALSE))) {
all_data <- list()
all_statistics <- list()
errors <- character()
for (symbol in symbols) {
  cat("\nLoading", symbol, "...\n")
  tryCatch({
    df <- load_stock_data(symbol)
    calculated <- calculate_statistics(df, symbol)
    all_data[[symbol]] <- calculated$data
    all_statistics[[symbol]] <- calculated$statistics
    show_stock_data(calculated$data, symbol)
    utils::write.csv(calculated$data, file.path(output_dir, paste0(symbol, "_daily_data.csv")), row.names = FALSE)
    save_stock_chart(calculated$data, symbol)
    print(calculated$statistics, row.names = FALSE)
  }, error = function(e) {
    warning(symbol, ": ", conditionMessage(e), call. = FALSE)
    errors <<- c(errors, paste(symbol, conditionMessage(e), sep = ": "))
  })
}
if (length(all_statistics) > 0L) {
  summary_table <- do.call(rbind, all_statistics)
  utils::write.csv(summary_table, file.path(output_dir, "statistics_summary.csv"), row.names = FALSE)
  cat("\nSaved summary and per-symbol data/charts in outputs/.\n")
  print(summary_table, row.names = FALSE)
} else {
  warning("No successful downloads. Check network availability and ticker symbols.")
}
if (length(errors) > 0L) writeLines(errors, file.path(output_dir, "download_errors.txt"))

} # end normal execution, skipped by test_mode
