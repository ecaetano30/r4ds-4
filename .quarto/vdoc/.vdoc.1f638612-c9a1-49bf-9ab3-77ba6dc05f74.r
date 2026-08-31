#
#
#
#
#
#
#
#
#| message: false
library(tidyverse)
library(arrow)
#
#
#
schema(open_dataset("data/daily_prices.parquet"))
#
#
#
open_dataset("data/daily_prices.parquet") |>
  slice_sample(n = 10) |>
  collect()
#
#
#
#
