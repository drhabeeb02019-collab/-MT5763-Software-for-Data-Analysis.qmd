"C:/Users/Dell/Downloads/2.5_day.csv"



# Import earthquake dataset
earthquakes <- read.csv("data/2.5_day.csv")

# Display the first ten observations
head(earthquakes)


# Check the number of rows and columns
dim(earthquakes)

# Display column names
names(earthquakes)

# Examine the structure of the dataset
str(earthquakes)

# Display summary statistics
summary(earthquakes)


# Mean earthquake magnitude
mean(earthquakes$mag)

# Maximum earthquake magnitude
max(earthquakes$mag)

# Minimum earthquake magnitude
min(earthquakes$mag)

# Median earthquake magnitude
median(earthquakes$mag)

# Mean earthquake depth
mean(earthquakes$depth)

# Maximum earthquake depth
max(earthquakes$depth)

# Minimum earthquake depth
min(earthquakes$depth)



# Count missing values in each column
colSums(is.na(earthquakes))

# Calculate total missing values
sum(is.na(earthquakes))


# Create histogram of earthquake magnitude
hist(
  earthquakes$mag,
  main = "Distribution of Earthquake Magnitudes",
  xlab = "Earthquake Magnitude",
  ylab = "Frequency",
  col = "skyblue",
  border = "black"
)

install.packages("httr2")
install.packages("jsonlite")

library(httr2)
library(jsonlite)


# MT5763: USGS Earthquake Data Project

# Load required packages
library(httr2)
library(jsonlite)

# Define the USGS API address
feed_url <- paste0(
  "https://earthquake.usgs.gov/earthquakes/",
  "feed/v1.0/summary/2.5_day.geojson"
)

# Send request to USGS
response <- request(feed_url) |>
  req_perform()
install.packages("httr2")

library(httr2)

packageVersion("httr2")

exists("req_perform")



# Load the package
library(httr2)

# USGS earthquake API
feed_url <- "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/2.5_day.geojson"

# Send request
response <- request(feed_url) |>
  req_perform()

# Check connection
resp_status(response)
R.version.string
packageVersion("httr2")
"req_perform" %in% getNamespaceExports("httr2")
install.packages("rlang")
packageVersion("rlang")

install.packages("httr2", dependencies = TRUE)

library(rlang)
library(httr2)




feed_url <- "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/2.5_day.geojson"

response <- httr2::request(feed_url) |>
  httr2::req_perform()

httr2::resp_status(response)
[1] 200
R.version.string

packageVersion("rlang")

packageVersion("httr2")

"req_perform" %in% getNamespaceExports("httr2")
"req_perform" %in% getNamespaceExports("httr2")

"R version 4.x.x"

'1.3.0'

'1.x.x'

TRUE

library(jsonlite)
