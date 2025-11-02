#' COVID state-level processed data (NYT)
#'
#' Daily cases and deaths by U.S. state, derived from the NYT COVID-19 dataset.
#'
#' @format A data frame with columns:
#' \describe{
#'   \item{date}{Date}
#'   \item{state}{U.S. state}
#'   \item{fips}{State FIPS code}
#'   \item{cases}{Cumulative cases}
#'   \item{deaths}{Cumulative deaths}
#'   \item{daily_cases}{Daily new cases (diff of cases)}
#'   \item{daily_deaths}{Daily new deaths (diff of deaths)}
#' }
#' @source \url{https://github.com/nytimes/covid-19-data}
"processed"
