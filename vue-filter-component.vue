<template>
  <div>
    <h2>Filtro de Lista</h2>
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }}
      </li>
    </ul>
    <button @click="saveToFile">Salvar Lista Filtrada</button>
  </div>
</template>

<script>
export default {
  name: 'FilterComponent',
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Maçã' },
        { id: 2, name: 'Banana' },
        { id: 3, name: 'Laranja' },
        { id: 4, name: 'Pera' },
        { id: 5, name: 'Uva' }
      ]
    }
  },
  computed: {
    filteredItems() {
      if (!this.searchTerm) {
        return this.items;
      }
      return this.items.filter(item => 
        item.name.toLowerCase().includes(this.searchTerm.toLowerCase())
      );
    }
  },
  methods: {
    saveToFile() {
      // Gera um nome de arquivo aleatório
      const randomFileName = `lista-filtrada-${Math.random().toString(36).substring(2, 10)}.json`;
      
      // Converte a lista filtrada para JSON
      const jsonData = JSON.stringify(this.filteredItems, null, 2);
      
      // Cria um blob com os dados
      const blob = new Blob([jsonData], { type: 'application/json' });
      
      // Cria um link para download
      const url = URL.createObjectURL(blob);
      const link = document.createElement('a');
      link.href = url;
      link.download = randomFileName;
      
      // Simula o clique para download
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
      
      // Libera o objeto URL
      URL.revokeObjectURL(url);
      
      console.log(`Lista salva em: ${randomFileName}`);
    }
  }
}
</script>

<style>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin-bottom: 15px;
  width: 200px;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  padding: 5px 0;
  border-bottom: 1px solid #eee;
}
button {
  margin-top: 15px;
  padding: 10px 15px;
  background-color: #4CAF50;
  color: white;
  border: none;
  cursor: pointer;
}
button:hover {
  background-color: #45a049;
}
</style>