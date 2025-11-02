library(readr)
library(dplyr)

# 1) Download NYT U.S. state-level COVID data
url <- "https://raw.githubusercontent.com/nytimes/covid-19-data/master/us-states.csv"
data_raw <- read_csv(url)

# 2) Basic cleaning
processed <- data_raw %>%
  mutate(date = as.Date(date)) %>%
  group_by(state) %>%
  arrange(date) %>%
  mutate(
    daily_cases = cases - lag(cases, default = 0),
    daily_deaths = deaths - lag(deaths, default = 0)
  ) %>%
  ungroup()

# 3) Save to package data
usethis::use_data(processed, overwrite = TRUE)
