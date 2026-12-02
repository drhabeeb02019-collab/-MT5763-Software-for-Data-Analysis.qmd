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
