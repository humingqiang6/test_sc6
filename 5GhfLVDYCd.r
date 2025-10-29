# Create sample data for bar chart
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(30, 45, 25, 60, 35)

# Create a bar chart
print("Creating bar chart...")

# Basic bar plot
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales (in thousands)",
        col = "steelblue",
        border = "black")

# Add value labels on top of each bar
text(x = seq(0.7, by = 1.2, length.out = length(values)), 
     y = values + 2, 
     labels = values, 
     pos = 3,
     cex = 0.8)

# Optional: Save the plot as a PNG file
png(filename = "barchart_output.png", width = 800, height = 600)
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales (in thousands)",
        col = "steelblue",
        border = "black")
text(x = seq(0.7, by = 1.2, length.out = length(values)), 
     y = values + 2, 
     labels = values, 
     pos = 3,
     cex = 0.8)
dev.off()

print("Bar chart saved as barchart_output.png")