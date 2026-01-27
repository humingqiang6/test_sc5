// Script para manipulação do DOM

// Função para alterar o texto de um elemento pelo ID
function alterarTextoElemento(idElemento, novoTexto) {
    const elemento = document.getElementById(idElemento);
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto do elemento "${idElemento}" alterado para: "${novoTexto}"`);
    } else {
        console.error(`Elemento com ID "${idElemento}" não encontrado.`);
    }
}

// Função para alterar o texto de elementos por classe
function alterarTextoPorClasse(classe, novoTexto) {
    const elementos = document.getElementsByClassName(classe);
    for (let i = 0; i < elementos.length; i++) {
        elementos[i].textContent = novoTexto;
    }
    console.log(`Texto de ${elementos.length} elementos com classe "${classe}" alterado para: "${novoTexto}"`);
}

// Exemplo de uso quando o documento estiver carregado
document.addEventListener('DOMContentLoaded', function() {
    // Altera o texto de um elemento com ID "meu-elemento"
    alterarTextoElemento('meu-elemento', 'Texto alterado via JavaScript!');
    
    // Altera o texto de elementos com classe "minha-classe"
    alterarTextoPorClasse('minha-classe', 'Novo texto para todos os elementos desta classe');
});

// Exportando funções para possíveis usos futuros
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { alterarTextoElemento, alterarTextoPorClasse };
}