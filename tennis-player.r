# Points scored by tennis players
points <- c(10, 12, 15, 18, 20, 22, 25, 28,
            30, 32, 35, 38, 40, 42, 45, 100)

# Create boxplot
boxplot(points,
        main = "Tennis Players' Scores",
        ylab = "Points Scored",
        col = "lightblue",
        border = "blue")

# Display summary
summary(points)

# Detect outliers
box <- boxplot.stats(points)

cat("Outliers:\n")
print(box$out)
