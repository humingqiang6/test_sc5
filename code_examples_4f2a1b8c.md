# Exemplos de Código com Sintaxe Destacada

Este arquivo contém exemplos de blocos de código com sintaxe destacada em Markdown.

## Exemplo em Python

```python
def hello_world():
    """
    Função simples que imprime uma saudação
    """
    print("Olá, mundo!")
    return "Saudação completa"

# Chamada da função
mensagem = hello_world()
print(mensagem)
```

## Exemplo em JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

// Exemplo de uso
console.log(`Fatorial de 5 é: ${factorial(5)}`);
```

## Exemplo em C++

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numeros = {1, 2, 3, 4, 5};
    
    std::cout << "Números no vetor:" << std::endl;
    for (const auto& num : numeros) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    return 0;
}
```

## Exemplo em HTML com CSS

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo de HTML e CSS</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        h1 {
            color: #333;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Exemplo de HTML e CSS</h1>
        <p>Este é um exemplo de como HTML e CSS podem ser usados juntos.</p>
    </div>
</body>
</html>
```

## Exemplo em SQL

```sql
-- Consulta para obter os 10 produtos mais caros
SELECT 
    p.nome AS produto,
    p.preco,
    c.nome AS categoria
FROM produtos p
INNER JOIN categorias c ON p.categoria_id = c.id
ORDER BY p.preco DESC
LIMIT 10;
```