/**
 * Exemplo de propriedade computada em Vue para filtrar uma lista
 * e salvar em um arquivo com nome aleatório
 */

// Simulação de um componente Vue com propriedade computada
class VueComponent {
  constructor() {
    this.data = {
      searchTerm: '',
      items: [
        { id: 1, name: 'Maçã', category: 'fruta' },
        { id: 2, name: 'Carro', category: 'veículo' },
        { id: 3, name: 'Banana', category: 'fruta' },
        { id: 4, name: 'Bicicleta', category: 'veículo' },
        { id: 5, name: 'Laranja', category: 'fruta' },
        { id: 6, name: 'Casa', category: 'imóvel' }
      ]
    };
  }

  // Propriedade computada para filtrar a lista
  get filteredItems() {
    if (!this.data.searchTerm) {
      return this.data.items;
    }
    
    return this.data.items.filter(item => 
      item.name.toLowerCase().includes(this.data.searchTerm.toLowerCase())
    );
  }

  // Método para salvar a lista filtrada em um arquivo com nome aleatório
  saveFilteredItemsToFile() {
    // Gera um nome de arquivo aleatório
    const randomFileName = `filtered-list-${Math.random().toString(36).substring(2, 10)}.json`;
    
    // Converte a lista filtrada para JSON
    const jsonData = JSON.stringify(this.filteredItems, null, 2);
    
    // Em um ambiente real com Vue no navegador, usaria:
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
  }

  // Método para atualizar o termo de busca
  setSearchTerm(term) {
    this.data.searchTerm = term;
  }
}

// Exemplo de uso
const component = new VueComponent();

console.log('Lista original:', component.data.items);
console.log('Lista filtrada (sem filtro):', component.filteredItems);

component.setSearchTerm('fruta');
console.log('Lista filtrada com "fruta":', component.filteredItems);

component.setSearchTerm('');
console.log('Lista filtrada após limpar filtro:', component.filteredItems);

// Para salvar em arquivo (funciona no navegador):
// component.saveFilteredItemsToFile();

// Exportar para uso em ambiente Vue
if (typeof module !== 'undefined' && module.exports) {
  module.exports = VueComponent;
}