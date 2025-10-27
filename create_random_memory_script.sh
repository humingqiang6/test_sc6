#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N | cut -c1-10).sh"

# Create the memory check script with random name
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""
echo "Memory Usage Percentage:"
echo "========================"
echo "$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}') of total memory is used"
EOF

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created: $random_name"