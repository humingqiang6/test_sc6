#!/bin/bash

# Generate a random name for the output script file
random_name=$(mktemp --suffix=.sh)
random_filename=$(basename "$random_name")

# Remove the temporary file as we just need the name
rm "$random_name"

echo "Generating memory usage check script with random name: $random_filename"

# Create the memory usage check script with the random name
cat > "/workspace/$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="

# Display memory usage in a human-readable format
free -h

echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
# More detailed memory information
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"

echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
# Calculate and display memory usage percentage
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem) * 100}")
echo "Memory Usage: $mem_percentage%"

echo ""
echo "Top 5 processes using the most memory:"
echo "--------------------------------------"
# Show top 5 processes by memory usage
ps aux --sort=-%mem | head -6
EOF

# Make the generated script executable
chmod +x "/workspace/$random_filename"

echo "Script created successfully at /workspace/$random_filename"