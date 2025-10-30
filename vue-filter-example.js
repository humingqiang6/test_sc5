// Exemplo de componente Vue com propriedade computada para filtrar uma lista
// e função para salvar em arquivo com nome aleatório

export default {
  data() {
    return {
      itens: [
        { id: 1, nome: 'Maçã', categoria: 'fruta', preco: 2.50 },
        { id: 2, nome: 'Banana', categoria: 'fruta', preco: 1.80 },
        { id: 3, nome: 'Cenoura', categoria: 'legume', preco: 3.20 },
        { id: 4, nome: 'Alcatra', categoria: 'carne', preco: 25.00 },
        { id: 5, nome: 'Alface', categoria: 'verdura', preco: 1.50 },
        { id: 6, nome: 'Laranja', categoria: 'fruta', preco: 3.00 },
        { id: 7, nome: 'Peito de Frango', categoria: 'carne', preco: 12.00 }
      ],
      filtroCategoria: 'fruta' // Filtro atual
    }
  },
  computed: {
    // Propriedade computada que filtra a lista de itens com base na categoria
    itensFiltrados() {
      if (!this.filtroCategoria) {
        return this.itens
      }
      return this.itens.filter(item => 
        item.categoria.toLowerCase().includes(this.filtroCategoria.toLowerCase())
      )
    }
  },
  methods: {
    // Função para salvar a lista filtrada em um arquivo com nome aleatório
    salvarListaFiltrada() {
      // Gera um nome de arquivo aleatório
      const nomeArquivo = `lista-filtrada-${this.gerarNomeAleatorio()}.json`
      
      // Converte a lista filtrada para JSON
      const dados = JSON.stringify(this.itensFiltrados, null, 2)
      
      // Cria um blob com os dados
      const blob = new Blob([dados], { type: 'application/json' })
      
      // Cria um link temporário para download
      const link = document.createElement('a')
      link.href = URL.createObjectURL(blob)
      link.download = nomeArquivo
      
      // Aciona o download
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
    },
    
    // Função auxiliar para gerar nome aleatório
    gerarNomeAleatorio() {
      const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
      let resultado = ''
      for (let i = 0; i < 8; i++) {
        resultado += caracteres.charAt(Math.floor(Math.random() * caracteres.length))
      }
      return resultado
    }
  }
}