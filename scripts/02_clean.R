library(data.table)

dt <- fread("data/raw/gapminder.csv", na.strings = c("", "NA", "N/A", "null"))

num_cols <- intersect(c("year", "lifeExp", "pop", "gdpPercap"), names(dt))
for (col in num_cols) {
  dt[, (col) := suppressWarnings(as.numeric(get(col)))]
}

# log(gdpPercap) needs finite values > 0; regression needs lifeExp, year, country
dt <- dt[
  !is.na(country) &
    nzchar(trimws(as.character(country))) &
    is.finite(year) &
    is.finite(lifeExp) &
    is.finite(gdpPercap) &
    gdpPercap > 0
]

dt[, log_gdp := log(gdpPercap)]

dt[, region := continent]

fwrite(dt, "data/cleaned/gapminder_clean.csv")
