
bikes_raw <- read.csv("C:/R Scripts/STAT1560/Data/sample_bike.csv")

bikes <- bikes_raw %>% select(-X) %>% mutate(start_station = as.character(start_station),
         end_station   = as.character(end_station),
         start_time    = ymd_hms(start_time, tz = "UTC"),
         end_time      = ymd_hms(end_time, tz = "UTC"))
