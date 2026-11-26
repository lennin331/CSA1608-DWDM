# Load dataset
data(mtcars)

# Plot mpg
plot(mtcars$mpg,
     type = "l",
     col = "blue",
     lwd = 2,
     ylim = range(mtcars$mpg, mtcars$qsec),
     main = "MPG and QSEC Line Chart",
     xlab = "Cars",
     ylab = "Values")

# Add qsec line
lines(mtcars$qsec,
      col = "red",
      lwd = 2)

# Add legend
legend("topright",
       legend = c("MPG", "QSEC"),
       col = c("blue", "red"),
       lty = 1)
