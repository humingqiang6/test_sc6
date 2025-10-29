# Create sample data
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# Create bar chart
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")

# Add value labels on top of bars
text(x = seq(0.7, by = 1.2, length.out = length(values)), 
     y = values + 2, 
     labels = values, 
     pos = 3)

# Save the plot to a file
png("bar_chart.png", width = 800, height = 600)
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")
text(x = seq(0.7, by = 1.2, length.out = length(values)), 
     y = values + 2, 
     labels = values, 
     pos = 3)
dev.off()