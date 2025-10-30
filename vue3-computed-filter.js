/**
 * Exemplo de propriedade computada em Vue 3 Composition API para filtrar uma lista
 * e salvar em um arquivo com nome aleatório
 */

import { ref, computed } from 'vue';

// Função que representa o componente Vue 3
export function useFilteredList() {
  // Dados reativos
  const searchTerm = ref('');
  const items = ref([
    { id: 1, name: 'Maçã', category: 'fruta' },
    { id: 2, name: 'Carro', category: 'veículo' },
    { id: 3, name: 'Banana', category: 'fruta' },
    { id: 4, name: 'Bicicleta', category: 'veículo' },
    { id: 5, name: 'Laranja', category: 'fruta' },
    { id: 6, name: 'Casa', category: 'imóvel' }
  ]);

  // Propriedade computada para filtrar a lista
  const filteredItems = computed(() => {
    if (!searchTerm.value) {
      return items.value;
    }
    
    return items.value.filter(item => 
      item.name.toLowerCase().includes(searchTerm.value.toLowerCase())
    );
  });

  // Método para salvar a lista filtrada em um arquivo com nome aleatório
  const saveFilteredItemsToFile = () => {
    // Gera um nome de arquivo aleatório
    const randomFileName = `filtered-list-${Math.random().toString(36).substring(2, 10)}.json`;
    
    // Converte a lista filtrada para JSON
    const jsonData = JSON.stringify(filteredItems.value, null, 2);
    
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
    
    console.log(`Lista filtrada salva em: ${randomFileName}`);
    return randomFileName;
  };

  // Retornar os dados e funções para uso no componente
  return {
    searchTerm,
    items,
    filteredItems,
    saveFilteredItemsToFile
  };
}

// Exemplo de uso em um componente Vue 3
/*
export default {
  setup() {
    const { searchTerm, filteredItems, saveFilteredItemsToFile } = useFilteredList();
    
    return {
      searchTerm,
      filteredItems,
      saveFilteredItemsToFile
    };
  }
}
*/

// Demonstração de uso fora do componente Vue
console.log('Exemplo de uso da propriedade computada em Vue 3:');

// Criar instância
const { searchTerm, filteredItems, saveFilteredItemsToFile } = useFilteredList();

console.log('Lista original:', filteredItems.value);

// Atualizar o termo de busca
searchTerm.value = 'fruta';
console.log('Lista filtrada com "fruta":', filteredItems.value);

// Limpar filtro
searchTerm.value = '';
console.log('Lista filtrada após limpar filtro:', filteredItems.value);

// Para salvar em arquivo (funciona no navegador):
// saveFilteredItemsToFile();