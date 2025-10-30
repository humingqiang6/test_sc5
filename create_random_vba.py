import random
import string
import shutil

# Generate a random filename with .vba extension
random_name = 'macro_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.vba'

# Copy the macro content to the new randomly named file
shutil.copy('/workspace/format_excel_macro.vba', f'/workspace/{random_name}')

print(f"VBA macro saved to: {random_name}")