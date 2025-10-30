# Exemplo Vue - Propriedade Computada com Filtro e Exportação

Este exemplo demonstra como criar uma propriedade computada em Vue para filtrar uma lista e salvar em um arquivo com nome aleatório.

## Arquivos

- `vue-filter-example.js`: Componente Vue com a propriedade computada e função de exportação
- `vue-filter-example.html`: Página HTML com exemplo funcional
- `test-vue-functionality.js`: Script para testar a lógica da funcionalidade

## Funcionalidades

1. **Propriedade Computada `itensFiltrados`**: Filtra a lista de itens com base na categoria selecionada
2. **Filtro Dinâmico**: Permite filtrar os itens em tempo real
3. **Exportação**: Salva a lista filtrada em um arquivo JSON com nome aleatório
4. **Nome Aleatório**: Gera um nome único para cada arquivo exportado

## Como Funciona

A propriedade computada `itensFiltrados` monitora a variável `filtroCategoria` e automaticamente atualiza a lista filtrada sempre que o filtro muda. A função `salvarListaFiltrada` converte os itens filtrados para o formato JSON e gera um arquivo com nome aleatório para download.

## Testando

Para testar o exemplo funcional:

1. Abra o arquivo `vue-filter-example.html` em um navegador
2. Use o campo de texto para filtrar os itens por categoria
3. Clique no botão "Salvar Lista Filtrada em Arquivo" para exportar os dados

Ou execute o script de teste:

```bash
node test-vue-functionality.js
```

## Código Principal

```javascript
// Propriedade computada que filtra a lista de itens com base na categoria
itensFiltrados() {
  if (!this.filtroCategoria) {
    return this.itens
  }
  return this.itens.filter(item => 
    item.categoria.toLowerCase().includes(this.filtroCategoria.toLowerCase())
  )
}
```

```javascript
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
}
```