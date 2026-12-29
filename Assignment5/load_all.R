# Run this from the project root in RStudio: source("load_all.R")
for (f in c("sma", "ema", "macd", "stdev", "linreg", "rsi", "stoch_rsi", "crossover", "crossunder")) {
  source(file.path("indicators", paste0(f, ".R")), local = FALSE)
}
cat("Loaded all nine technical indicator functions.\n")
