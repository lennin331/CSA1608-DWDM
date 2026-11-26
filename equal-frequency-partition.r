# Dataset
data <- c(18,18,18,20,20,20,20,20,20,20,21,21,
          21,21,25,25,25,25,25,28,28,30,30,30)

# Sort dataset
data <- sort(data)

# Divide into 3 equal-frequency bins
bins <- split(data, rep(1:3, each = 8))

# Display bins
print(bins)

# Smoothing using bin means
bin_means <- lapply(bins, function(x) {
  rep(mean(x), length(x))
})

print(bin_means)

# Smoothing using bin boundaries
bin_boundaries <- lapply(bins, function(x) {
  low <- min(x)
  high <- max(x)

  sapply(x, function(v) {
    if (abs(v - low) <= abs(v - high)) low else high
  })
})

print(bin_boundaries)

# Histogram
hist(data,
     breaks = seq(min(data)-1, max(data)+1, by = 4),
     main = "Histogram of Equal Frequency Data",
     xlab = "Values",
     ylab = "Frequency",
     col = "skyblue",
     border = "black")
