# Week-11-Lab


required packages:
magrittr
lubridate
tidyverse
testthat


data location:
C:/R Scripts/STAT1560/Data/sample_bike.csv


#' Sort Inventory
#' 
#' @description Calculates inventory at each trip timepoint given bikesharing dataset with columns 
#' start_station, end_station, start_time, and end_time
#' @param data tidy dataframe with columns start_station, end_station, start_time, and end_time
#' @return df with sorted inventory at each trip timepoint


#' Estimate hourly request rates from bike-share trip data
#'
#' @param data A cleaned data frame (see Step 0) with columns
#'   `start_station` and `end_station` (character) and `start_time` and
#'   `end_time` (POSIXct, "UTC"). A start station of "R" adds a bike to the
#'   end station; an end station of "R" removes a bike from the start
#'   station. Rows before the window are used only to set the starting
#'   inventory.
#' @param window_start,window_end Dates such as "2022-02-16" giving the
#'   observation window [window_start, window_end), a whole number of days.
#' @return A tibble with one row per observed origin-destination pair and
#'   hour 0-23: `origin`, `destination`, `hour`, `observed_rate`
#'   (departures per day in that hour), `availability` (fraction of that
#'   hour's observation time with at least one bike at the origin), and
#'   `rate` = observed_rate / availability (NA when availability is 0).
#' @examples
#' # after cleaning the data as in Step 0:
#' estimate_arrival_rates(bikes, "2022-02-16", "2022-02-22")


#' Simulate bike-share requests from hourly rates using thinning
#'
#' @param rates A data frame with columns `origin`, `destination`, `hour`
#'   (0-23), and `rate` (requests per hour), such as the output of
#'   estimate_arrival_rates(). NA rates and missing hours count as 0.
#' @param start_time,end_time Date-times such as "2022-03-01" or
#'   "2022-03-01 08:30:00" giving the window [start_time, end_time).
#' @return A tibble with columns `origin`, `destination`, and
#'   `arrival_time`, sorted by time (zero rows if there are no arrivals).
#' @examples
#' toy <- tibble(origin = "A", destination = "B", hour = 0:23, rate = 2)
#' simulate_arrivals(toy, "2022-03-01", "2022-03-02")


#' Distribute bikes
#' 
#' @description given data, fleet size, and preferred distribution, recommend 
#' starting counts for each station based on a given fleet size
#' 
#' @param data df containing columns origin, destination, and arrival_time
#' @param fleet_size integer larger than 0
#' @param dist_even boolean where TRUE represents even distribution across stations
#' and FALSE represents proportional distribution
#' @return df with one row per unique station and recommended inventory count


#' Estimate Outcomes
#' 
#' @description Estimates failed bike requests given data and starting inventory
#' @param data df with columns origin (must be col1), destination(must be col2), 
#' and arrival_time
#' @param inv_count df with columns station and count
#' @return A list of four dataframes: 
#' 1. `outcomes`- contains inventory counts at each station for each trip
#' 2. `end_inv`- contains final inventory counts for each unique station
#' 3. `total_fail` - contains count of trips and failed outcomes
#' 4. `st_fail` - contains count of trips and failed outcomes per 

