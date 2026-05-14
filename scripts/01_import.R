# install.packages(c(
#   "data.table",
#   "gapminder",
#   "fixest",
#   "ggplot2"
# ))

library(data.table)
library(gapminder)

dt <- as.data.table(gapminder)

fwrite(dt, "data/raw/gapminder.csv")