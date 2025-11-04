#!/bin/bash

# Generate a random filename
random_filename=$(mktemp --suffix=.sh)

# Execute the memory check script and save output to the randomly named file
echo "#!/bin/bash" > "$random_filename"
echo "# Memory usage output saved at: $(date)" >> "$random_filename"
echo "" >> "$random_filename"
bash /workspace/memory_check_script.sh >> "$random_filename"

# Make the random file executable
chmod +x "$random_filename"

echo "Memory usage information saved to: $random_filename"