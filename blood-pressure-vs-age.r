# Read dataset
data <- read.csv("diabetes.csv")

# Display dataset
head(data)

# Scatterplot
plot(data$Age, data$BloodPressure,
     main = "Blood Pressure vs Age",
     xlab = "Age",
     ylab = "Blood Pressure",
     col = "blue",
     pch = 19)

# Bar chart
# Calculate average blood pressure by age
avg_bp <- aggregate(BloodPressure ~ Age,
                    data = data,
                    FUN = mean)

barplot(avg_bp$BloodPressure,
        names.arg = avg_bp$Age,
        main = "Average Blood Pressure by Age",
        xlab = "Age",
        ylab = "Average Blood Pressure",
        col = "skyblue",
        las = 2)

# Correlation
cor(data$Age, data$BloodPressure,
    use = "complete.obs")
