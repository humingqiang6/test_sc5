# R script to create a scatter plot and save with a random filename

# Generate random data
set.seed(42)  # For reproducible results
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # Linear relationship with some noise

# Create a scatter plot
plot(x, y, 
     main = "Scatter Plot Example", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # Solid circles
     col = "blue")

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot with the random filename
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot Example", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19, 
     col = "blue")
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")