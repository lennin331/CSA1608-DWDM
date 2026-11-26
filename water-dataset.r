# Install and load MASS package
install.packages("MASS")
library(MASS)

# Load water dataset
data(water)

# Display dataset
print(water)

# Scatterplot
plot(water$hardness, water$mortality,
     main = "Hardness vs Mortality",
     xlab = "Water Hardness",
     ylab = "Mortality",
     col = "blue",
     pch = 19)

# Linear regression model
model <- lm(mortality ~ hardness, data = water)

# Display model summary
summary(model)

# Regression line
abline(model, col = "red", lwd = 2)

# Predict mortality when hardness = 88
new_data <- data.frame(hardness = 88)

prediction <- predict(model, new_data)

print("Predicted Mortality:")
print(prediction)
