library(data.table)

dt <- fread("data/raw/gapminder.csv")

# Remove missing (just in case)
dt <- dt[!is.na(gdpPercap)]

# Create log income
dt[, log_gdp := log(gdpPercap)]

# Region grouping (proxy)
dt[, region := continent]

# Save cleaned data
fwrite(dt, "data/cleaned/gapminder_clean.csv")