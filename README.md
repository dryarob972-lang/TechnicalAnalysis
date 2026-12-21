# Technical Analysis Using R — Assignment 2 (Preliminary Stage)

**Course:** BDA400 — Data Science Tools and Techniques  
**Student:** Yarub Estiatia  
**Status:** Code prepared; local installation and live-data execution must be verified by the student.

## Repository organization

Keep all files for Assignment 2 inside `Assignment2/`. Further assignments in the three-stage project should be stored in their own directories under the `TechnicalAnalysis` repository.

## Files
- `portfolio.txt`: sample stock symbols (one per line); these are illustrative symbols, not investment recommendations.
- `technical_analysis.R`: configuration, data collection, statistical calculations, exported tables, and charts.
- `test_statistics.R`: local unit checks on synthetic prices, no network required.
- `Estiatia_Yarub_BDA400_A02_Report.docx`: setup/analysis report and screenshot checklist.
- `screenshots/`: add real screenshots from your own R and RStudio installation and program execution.
- `outputs/`: populated after the script has run successfully.

## Setup on your Windows computer
1. Install current R from <https://cran.r-project.org/> and RStudio Desktop from <https://posit.co/download/rstudio-desktop/>.
2. In RStudio, use `File > New Project > Existing Directory` (or open the script in the downloaded repository).
3. Run `install.packages(c("quantmod", "TTR"))` in the RStudio Console.
4. Set the working directory to `Assignment2` (the folder containing `portfolio.txt`).
5. Run `source("test_statistics.R")` to test calculations locally, then `source("technical_analysis.R")` to fetch current data and generate output.
6. Check `outputs/` for CSV files and PNG charts; capture real screenshots and complete the Word report before submission.

**Note:** Live Yahoo Finance requests require a network connection and may be rate-limited or unavailable. No live prices or output screenshots are claimed in this prepared submission package.

## AI assistance disclosure
ChatGPT helped prepare initial R code, documentation structure, and report template. The student must install, execute, inspect, and verify the code and outputs and replace all screenshot placeholders with actual evidence before submitting the final report.
