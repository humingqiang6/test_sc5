<template>
  <div class="filter-component">
    <h2>Filtrar e Salvar Lista</h2>
    
    <div class="controls">
      <input 
        v-model="filter" 
        type="text" 
        placeholder="Filtrar por nome ou categoria..." 
        class="filter-input"
      />
      <button @click="saveFilteredData" class="save-button">
        Salvar Dados Filtrados
      </button>
    </div>
    
    <div class="results">
      <h3>Resultados filtrados ({{ filteredItems.length }} itens):</h3>
      <ul class="items-list">
        <li v-for="item in filteredItems" :key="item.id" class="item">
          <span class="item-name">{{ item.name }}</span>
          <span class="item-category">{{ item.category }}</span>
          <span class="item-price">R$ {{ item.price.toLocaleString('pt-BR', { minimumFractionDigits: 2 }) }}</span>
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'FilteredListComponent',
  setup() {
    // Lista de dados de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
      { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
      { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
      { id: 4, name: 'Casa', category: 'imóvel', price: 250000 },
      { id: 5, name: 'Laranja', category: 'fruta', price: 2.00 },
      { id: 6, name: 'Moto', category: 'veículo', price: 8000 },
      { id: 7, name: 'Pera', category: 'fruta', price: 3.00 },
      { id: 8, name: 'Apartamento', category: 'imóvel', price: 350000 }
    ])
    
    // Filtro atual
    const filter = ref('')
    
    // Propriedade computada para filtrar a lista
    const filteredItems = computed(() => {
      if (!filter.value) {
        return items.value
      }
      
      return items.value.filter(item => 
        item.name.toLowerCase().includes(filter.value.toLowerCase()) ||
        item.category.toLowerCase().includes(filter.value.toLowerCase())
      )
    })
    
    // Função para gerar nome de arquivo aleatório
    const generateRandomFileName = (extension = 'json') => {
      const timestamp = Date.now()
      const randomNum = Math.floor(Math.random() * 10000)
      return `filtered-data-${timestamp}-${randomNum}.${extension}`
    }
    
    // Função para salvar os dados filtrados em um arquivo
    const saveFilteredData = () => {
      const dataToSave = JSON.stringify(filteredItems.value, null, 2)
      const fileName = generateRandomFileName('json')
      
      // Criar um blob com os dados
      const blob = new Blob([dataToSave], { type: 'application/json' })
      
      // Criar um link temporário para download
      const url = URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = fileName
      document.body.appendChild(link)
      link.click()
      
      // Limpar o objeto URL e remover o link
      URL.revokeObjectURL(url)
      document.body.removeChild(link)
    }
    
    return {
      items,
      filter,
      filteredItems,
      saveFilteredData
    }
  }
}
</script>

<style scoped>
.filter-component {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.controls {
  margin-bottom: 20px;
}

.filter-input {
  width: 70%;
  padding: 10px;
  font-size: 16px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

.save-button {
  width: 25%;
  padding: 10px;
  margin-left: 10px;
  font-size: 16px;
  background-color: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.save-button:hover {
  background-color: #45a049;
}

.results h3 {
  margin-top: 0;
  color: #333;
}

.items-list {
  list-style-type: none;
  padding: 0;
}

.item {
  display: flex;
  justify-content: space-between;
  padding: 10px;
  margin-bottom: 5px;
  background-color: #f9f9f9;
  border: 1px solid #eee;
  border-radius: 4px;
}

.item-name {
  flex: 2;
  font-weight: bold;
}

.item-category {
  flex: 1;
  color: #666;
}

.item-price {
  flex: 1;
  text-align: right;
  color: #2c3e50;
}
</style>