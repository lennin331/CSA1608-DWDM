# Create dataset
data <- data.frame(
  A = c(18, 2, 20),
  B = c(22, 28, 10),
  C = c(20, 40, 40)
)

# 1. Sample covariance between B and C
cov(data$B, data$C)

# 2. Covariance matrix
cov(data)

# 3. Sample correlation between B and C
cor(data$B, data$C)

# 4. Correlation matrix
cor(data)

# Chi-square test to check relationship between age and preference
table_data <- matrix(c(18,22,20,
                       2,28,40,
                       20,10,40),
                     nrow = 3, byrow = TRUE)

chisq.test(table_data)
