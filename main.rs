use std::fs;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Definindo um enum para representar diferentes tipos de dados
enum DataType {
    Text(String),
    Number(i32),
    Boolean(bool),
    Null,
}

// Função que processa o enum usando match e retorna uma string formatada
fn process_data(data: DataType) -> String {
    match data {
        DataType::Text(s) => format!("Texto: {}", s),
        DataType::Number(n) => format!("Número: {}", n),
        DataType::Boolean(b) => format!("Booleano: {}", b),
        DataType::Null => "Nulo".to_string(),
    }
}

fn main() {
    // Criando alguns exemplos de dados com o enum
    let examples = vec![
        DataType::Text("Olá, mundo!".to_string()),
        DataType::Number(42),
        DataType::Boolean(true),
        DataType::Null,
        DataType::Text("Rust é incrível!".to_string()),
        DataType::Number(-10),
        DataType::Boolean(false),
    ];

    // Processando cada dado e armazenando os resultados
    let mut results = Vec::new();
    for data in examples {
        let processed = process_data(data);
        results.push(processed);
    }

    // Gerando um nome de arquivo aleatório baseado no timestamp atual
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Tempo inválido");
    
    let filename = format!("resultado_{}.txt", now.as_secs());
    
    println!("Salvando resultados em: {}", filename);

    // Salvando os resultados em um arquivo
    let mut file = fs::File::create(&filename)
        .expect("Não foi possível criar o arquivo");

    writeln!(file, "Resultados do processamento de enum:\n").expect("Erro ao escrever no arquivo");

    for (i, result) in results.iter().enumerate() {
        writeln!(file, "{}. {}", i + 1, result).expect("Erro ao escrever linha no arquivo");
    }

    println!("Arquivo '{}' criado com sucesso!", filename);
}