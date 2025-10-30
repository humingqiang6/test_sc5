import { ref, computed } from 'vue';

// Vue component with computed property to filter a list
export default {
  setup() {
    // Sample list data
    const items = ref([
      { id: 1, name: 'Apple', category: 'fruit', price: 1.20 },
      { id: 2, name: 'Carrot', category: 'vegetable', price: 0.80 },
      { id: 3, name: 'Banana', category: 'fruit', price: 0.90 },
      { id: 4, name: 'Broccoli', category: 'vegetable', price: 1.50 },
      { id: 5, name: 'Orange', category: 'fruit', price: 1.10 },
      { id: 6, name: 'Spinach', category: 'vegetable', price: 2.00 }
    ]);

    // Filter criteria
    const filterCategory = ref('fruit');
    const minPrice = ref(0);

    // Computed property to filter the list
    const filteredItems = computed(() => {
      return items.value.filter(item => {
        const categoryMatch = filterCategory.value ? item.category === filterCategory.value : true;
        const priceMatch = item.price >= minPrice.value;
        return categoryMatch && priceMatch;
      });
    });

    // Function to generate a random filename
    const generateRandomFilename = (extension = 'json') => {
      const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
      return `filtered-data-${randomString}.${extension}`;
    };

    // Function to save filtered data to a file
    const saveFilteredDataToFile = () => {
      const filename = generateRandomFilename('json');
      const data = JSON.stringify(filteredItems.value, null, 2);
      
      // Create a blob and download it
      const blob = new Blob([data], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = filename;
      
      // Append to document, click, and remove
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
      
      // Clean up the URL object
      URL.revokeObjectURL(url);
      
      console.log(`Data saved to file: ${filename}`);
      return filename;
    };

    return {
      items,
      filterCategory,
      minPrice,
      filteredItems,
      saveFilteredDataToFile
    };
  }
};