# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(123)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(filename, width = 800, height = 600)  # Create PNG device
plot(x, y, 
     main = "Scatter Plot Example", 
     xlab = "X Variable", 
     ylab = "Y Variable",
     pch = 19,  # Solid circles
     col = rgb(0.2, 0.4, 0.8, 0.6),  # Semi-transparent blue points
     cex = 1.2)  # Point size

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the PNG device to save the file
dev.off()

cat("Scatter plot saved as:", filename, "\n")