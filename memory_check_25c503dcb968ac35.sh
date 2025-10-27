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
