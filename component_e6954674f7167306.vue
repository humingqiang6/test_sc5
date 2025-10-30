<template>
  <div>
    <h1>Component Data</h1>
    <div v-if="loading">Loading...</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">{{ item.name }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyComponent',
  data() {
    return {
      data: [],
      loading: true
    }
  },
  async created() {
    try {
      // Simulate API call to load data
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      this.data = await response.json();
    } catch (error) {
      console.error('Error loading data:', error);
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b883;
}
</style>