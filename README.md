# Vue Filter Component

This project demonstrates a Vue component with a computed property that filters a list and saves the filtered results to a file with a random name.

## Files

- `vue-filter-component.js`: Contains the Vue component with filtering logic
- `demo.html`: A standalone HTML file that demonstrates the component in action

## Features

1. **Computed Property**: The `filteredItems` computed property filters a list based on category and minimum price
2. **Dynamic Filtering**: The filter criteria can be changed in real-time
3. **File Export**: The `saveFilteredDataToFile` function exports the filtered data to a JSON file with a randomly generated name

## How It Works

1. The component contains a list of items with properties like name, category, and price
2. The computed property `filteredItems` applies filters based on:
   - Selected category (fruit, vegetable, or all)
   - Minimum price threshold
3. When the "Save Filtered Data to File" button is clicked, the filtered results are saved to a JSON file with a randomly generated name

## Usage

To run the demo:
1. Open `demo.html` in a web browser
2. Adjust the filter criteria using the dropdown and input field
3. Click the "Save Filtered Data to File" button to download the filtered results as a JSON file

The component follows Vue 3 composition API patterns and uses reactive data binding to ensure the filtered list updates automatically when the filter criteria change.