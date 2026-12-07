# Installs every package the dashboard needs (all available on CRAN).
# Run once from the project folder:  Rscript install.R

packages <- c(
  "shiny", "shinyWidgets", "shinyquiz",
  "ggplot2", "dplyr", "tidyr", "tibble", "forcats", "lubridate",
  "wordcloud", "fmsb", "RColorBrewer", "viridis", "scales"
)

missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]

if (length(missing) > 0) {
  install.packages(missing, repos = "https://cloud.r-project.org")
} else {
  message("All packages are already installed.")
}
