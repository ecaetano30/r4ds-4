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
open_dataset("data/daily_prices.parquet") |>
  collect() |>
  filter(date_raw >= "2025-01-01") |>
  group_by(coin_id) |>
  summarize(avg_market_cap = mean(market_cap_usd, na.rm = TRUE)) |>
  arrange(desc(avg_market_cap))
#
#
#
open_dataset("data/daily_prices.parquet") |>
  collect() |>
  write_dataset("data/prices_by_coin", partitioning = "coin_id")
#
#
#
prices <- open_dataset("data/daily_prices.parquet") |>
  collect()

metadata <- open_dataset("data/coin_metadata.parquet") |>
  collect()

metadata
#
#
#
#
