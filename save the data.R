
# MT5763 - Earthquake Monitoring Project

# USGS live earthquake API
feed_url <- "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/2.5_day.geojson"

usgs_data <- fromJSON(feed_url)


print(usgs_data$metadata$title)


print(usgs_data$metadata$count)

earthquakes_live <- usgs_data$features

# first records
head(earthquakes_live)

#number of records
length(earthquakes_live)


#  earthquake records
features <- usgs_data$features


# earthquake records
features <- usgs_data$features

# Convert individual earthquake records into a data frame
earthquakes_live <- do.call(
  rbind,
  lapply(features, function(event) {
    
    # earthquake properties
    p <- event$properties
    
    # coordinates
    coords <- event$geometry$coordinates
    
    # Create one data frame row
    data.frame(
      id = event$id,
      magnitude = p$mag,
      place = p$place,
      time = as.POSIXct(
        p$time / 1000,
        origin = "1970-01-01",
        tz = "UTC"
      ),
      longitude = coords[[1]],
      latitude = coords[[2]],
      depth = coords[[3]],
      magnitude_type = p$magType,
      status = p$status
    )
  })
)

# number of earthquakes and columns
dim(earthquakes_live)

# Show the column names
names(earthquakes_live)

# Check the data types
str(earthquakes_live)

# Summary of earthquake magnitudes
summary(earthquakes_live$magnitude)

# Average earthquake magnitude
mean(earthquakes_live$magnitude, na.rm = TRUE)

# Strongest earthquake
max(earthquakes_live$magnitude, na.rm = TRUE)

# Lowest earthquake magnitude
min(earthquakes_live$magnitude, na.rm = TRUE)

# Average earthquake depth
mean(earthquakes_live$depth, na.rm = TRUE)

install.packages("leaflet")
install.packages("dplyr")

library(leaflet)
library(dplyr)

earthquake_map <- leaflet(earthquakes_live) %>%
  addTiles() %>%
  addCircleMarkers(
    lng = ~longitude,
    lat = ~latitude,
    radius = ~magnitude * 2,
    color = "red",
    stroke = FALSE,
    fillOpacity = 0.7,
    popup = ~paste(
      "Location:", place,
      "<br>Magnitude:", magnitude,
      "<br>Depth:", depth, "km",
      "<br>Time:", time
    )
  )

earthquake_map

library(leaflet)
library(dplyr)

earthquakes_live <- earthquakes_live %>%
  mutate(
    magnitude_colour = case_when(
      magnitude < 3 ~ "green",
      magnitude < 4 ~ "orange",
      TRUE ~ "red"
    )
  )

earthquake_map <- leaflet(earthquakes_live) %>%
  addTiles() %>%
  addCircleMarkers(
    lng = ~longitude,
    lat = ~latitude,
    radius = ~magnitude * 2,
    color = ~magnitude_colour,
    stroke = FALSE,
    fillOpacity = 0.7,
    popup = ~paste0(
      "<b>Location:</b> ", place,
      "<br><b>Magnitude:</b> ", magnitude,
      "<br><b>Depth:</b> ", depth, " km",
      "<br><b>Date and time:</b> ", time
    )
  ) %>%
  addLegend(
    position = "bottomright",
    colors = c("green", "orange", "red"),
    labels = c("Below 3", "3 to below 4", "4 or above"),
    title = "Earthquake magnitude"
  )

earthquake_map