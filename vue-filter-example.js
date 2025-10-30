// Exemplo de componente Vue com propriedade computada para filtrar uma lista
// e salvar em um arquivo com nome aleatório

import { ref, computed } from 'vue'

export default {
  setup() {
    // Lista de dados de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta', price: 2.50 },
      { id: 2, name: 'Carro', category: 'veículo', price: 30000 },
      { id: 3, name: 'Banana', category: 'fruta', price: 1.80 },
      { id: 4, name: 'Casa', category: 'imóvel', price: 250000 },
      { id: 5, name: 'Laranja', category: 'fruta', price: 2.00 },
      { id: 6, name: 'Moto', category: 'veículo', price: 8000 }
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