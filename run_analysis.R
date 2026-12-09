
bikes_raw <- read.csv("C:/R Scripts/STAT1560/Data/sample_bike.csv")

bikes <- bikes_raw %>% select(-X) %>% mutate(start_station = as.character(start_station),
         end_station   = as.character(end_station),
         start_time    = ymd_hms(start_time, tz = "UTC"),
         end_time      = ymd_hms(end_time, tz = "UTC"))

fleet_size <- 1000
num_days <- 100

start_date <- as.POSIXct("2026-01-01")
end_date <- start_date + days(num_days)

sorted <- sort_inventory(bikes)

rates <- estimate_arrival_rates(bikes, mdy_hm("02/16/2022 00:00"), mdy_hm("02/21/2022 00:00"))

simulated_arrivals <- simulate_arrivals(rates, start_date, end_date)

distribution_even <- dist_bikes(simulated_arrivals, fleet_size, TRUE)
distribution_prop <- dist_bikes(simulated_arrivals, fleet_size, FALSE)

outcomes_even <- est_bike_outcomes(simulated_arrivals, distribution_even)
outcomes_prop <- est_bike_outcomes(simulated_arrivals, distribution_prop)

even <- outcomes_even$total_fail
prop <- outcomes_prop$total_fail

combined <- bind_rows("Evenly Distributed" = even, "Proportionally Distributed" = prop, 
  .id = "source")

ggplot(combined, aes(x = fail_prop, fill = source)) + geom_density(alpha = 0.5) + theme_minimal()
