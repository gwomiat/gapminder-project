library(data.table)
library(fixest)

dt <- fread("data/cleaned/gapminder_clean.csv")

# Simple development regression
model <- feols(lifeExp ~ log_gdp + year | country, data = dt)

saveRDS(model, "outputs/model.rds")