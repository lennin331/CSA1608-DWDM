# Load dataset
data("AirPassengers")

# Convert to numeric
x <- as.numeric(AirPassengers)

# Create histogram
hist(x,
     breaks = seq(100, 700, by = 150),
     xlim = c(100, 700),
     main = "AirPassengers Histogram",
     xlab = "Number of Passengers",
     ylab = "Frequency",
     col = "lightblue",
     border = "black")
