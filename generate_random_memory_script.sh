#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(openssl rand -hex 8).sh"

# Create the memory checking script with random name
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "-------------------------"
    free -h
    echo ""
    
    echo "Detailed Memory Information:"
    echo "----------------------------"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    echo ""
    
    echo "Top 5 Memory-Consuming Processes:"
    echo "---------------------------------"
    ps aux --sort=-%mem | head -6
}

# Call the function
check_memory_usage
EOF

echo "Memory checking script created: $random_filename"
echo "Make it executable with: chmod +x $random_filename"
echo "Run it with: ./$random_filename"