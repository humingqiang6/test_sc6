#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(openssl rand -hex 8).sh"

# Copy the content of our memory check script to the randomly named file
cat > "/workspace/$random_filename" << 'EOF'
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

# Make the randomly named file executable
chmod +x "/workspace/$random_filename"

echo "Memory check script saved to: /workspace/$random_filename"