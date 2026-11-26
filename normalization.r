# Given values
v <- 80000
min_val <- 50000
max_val <- 100000

# Min-max normalization
normalized <- (v - min_val) / (max_val - min_val)

print(normalized)

# Dataset
data <- c(200, 300, 400, 600, 1000)

# (a) Min-max normalization (0 to 1)
min_max <- (data - min(data)) / (max(data) - min(data))

print("Min-Max Normalization:")
print(min_max)

# (b) Z-score normalization
z_score <- (data - mean(data)) / sd(data)

print("Z-Score Normalization:")
print(z_score)
