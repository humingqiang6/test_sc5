#!/bin/bash

# Generate a random filename with .sh extension
random_name="memory_check_$(openssl rand -hex 6).sh"

# Content of the memory checking script
memory_script_content="#!/bin/bash

# Script to check system memory usage
echo \"Memory Usage Information:\"
echo \"=========================\"
free -h
echo \"\"
echo \"Detailed Memory Information:\"
echo \"============================\"
cat /proc/meminfo | grep -E \"MemTotal|MemFree|MemAvailable|Buffers|Cached\"
echo \"\"
echo \"Memory Usage Percentage:\"
echo \"========================\"
echo \"\$(free | grep Mem | awk '{printf(\"\%.2f%%\", \$3/\$2 * 100.0)}') of total memory is used\"
"

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_name"

# Make the script executable
chmod +x "$random_name"

echo "Memory checking script created: $random_name"