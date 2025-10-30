// Script para testar a funcionalidade da propriedade computada em Vue
// Este script simula a lógica da propriedade computada para filtrar uma lista

// Dados de exemplo
const itens = [
  { id: 1, nome: 'Maçã', categoria: 'fruta', preco: 2.50 },
  { id: 2, nome: 'Banana', categoria: 'fruta', preco: 1.80 },
  { id: 3, nome: 'Cenoura', categoria: 'legume', preco: 3.20 },
  { id: 4, nome: 'Alcatra', categoria: 'carne', preco: 25.00 },
  { id: 5, nome: 'Alface', categoria: 'verdura', preco: 1.50 },
  { id: 6, nome: 'Laranja', categoria: 'fruta', preco: 3.00 },
  { id: 7, nome: 'Peito de Frango', categoria: 'carne', preco: 12.00 }
];

// Simulação da propriedade computada para filtrar itens
function itensFiltrados(categoria) {
  if (!categoria) {
    return itens;
  }
  return itens.filter(item => 
    item.categoria.toLowerCase().includes(categoria.toLowerCase())
  );
}

// Função para gerar nome aleatório
function gerarNomeAleatorio() {
  const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  let resultado = '';
  for (let i = 0; i < 8; i++) {
    resultado += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
  }
  return resultado;
}

// Função para simular o salvamento em arquivo
function salvarListaFiltrada(categoria) {
  const listaFiltrada = itensFiltrados(categoria);
  const nomeArquivo = `lista-filtrada-${gerarNomeAleatorio()}.json`;
  
  console.log(`Filtrando por categoria: "${categoria}"`);
  console.log(`Itens filtrados: ${listaFiltrada.length}`);
  console.log(`Conteúdo:`, listaFiltrada);
  console.log(`Nome do arquivo gerado: ${nomeArquivo}`);
  
  return {
    itens: listaFiltrada,
    nomeArquivo: nomeArquivo
  };
}

// Testes
console.log("=== Teste da Propriedade Computada em Vue ===\n");

console.log("1. Filtrando por 'fruta':");
salvarListaFiltrada('fruta');
console.log();

console.log("2. Filtrando por 'carne':");
salvarListaFiltrada('carne');
console.log();

console.log("3. Filtrando por 'verdura':");
salvarListaFiltrada('verdura');
console.log();

console.log("4. Filtrando sem categoria (todos os itens):");
salvarListaFiltrada('');
console.log();

console.log("5. Filtrando por categoria inexistente 'peixe':");
salvarListaFiltrada('peixe');