# Technical Analysis Using R — Assignment 2 (Preliminary Stage)

**Course:** BDA400 — Data Science Tools and Techniques
**Student:** Yarub Estiatia
**Project:** TechnicalAnalysis
**Status:** R and RStudio installed; analysis executed; statistical tests passed; reports and outputs uploaded.

## Project overview
This project uses R to perform a preliminary technical analysis of three stocks: AAPL, MSFT, and GOOGL. It retrieves historical market data, calculates descriptive statistics, and creates a 20-day simple moving average (SMA20).

## Completed work
- Installed R 4.6.2 and RStudio Desktop on Windows.
- Installed and loaded the quantmod and TTR packages.
- Created and opened the TechnicalAnalysis RStudio project.
- Prepared portfolio.txt with AAPL, MSFT, and GOOGL.
- Executed technical_analysis.R and generated stock-data tables, summary statistics, and charts.
- Ran test_statistics.R successfully; the Console displayed PASS for statistical checks using synthetic data.
- Uploaded source files, outputs, screenshots, and updated Word and PDF reports to GitHub.

## Repository contents
- technical_analysis.R — technical analysis script.
- test_statistics.R — statistical verification script using synthetic data.
- portfolio.txt — stock symbols.
- outputs/ — stock data CSV files, statistics_summary.csv, and SMA20 PNG charts.
- screenshots/ — screenshots documenting successful statistical testing.
- Estiatia_Yarub_BDA400_A02_Report_Updated.docx — updated Word report.
- Estiatia_Yarub_BDA400_A02_Report_Updated.pdf — updated PDF report.

## How to run
1. Install R, RStudio, quantmod, and TTR.
2. Open the TechnicalAnalysis project or set the working directory to the folder containing the R scripts and portfolio.txt.
3. Run source("test_statistics.R") to check calculations.
4. Run source("technical_analysis.R") to retrieve market data and produce outputs.
5. Review the generated files in outputs/.

## Verification
The RStudio Console displayed the result: PASS: mean, median, SD, unique mode, no-mode, and SMA20 verified on synthetic data. The analysis also displayed observations and summary statistics for AAPL, MSFT, and GOOGL. Market data and results are historical and may differ when scripts are rerun.

## AI assistance disclosure
ChatGPT assisted with preparing the initial code, documentation structure, report drafting, and revision. The project was executed in RStudio, with statistical checks and output files reviewed during the assignment workflow.
