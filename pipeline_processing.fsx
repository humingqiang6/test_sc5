open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [| 1..12 |]
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Função para processar dados usando pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)                    // Dobra cada elemento
    |> List.filter (fun x -> x > 10)                // Filtra valores maiores que 10
    |> List.sort                                    // Ordena os valores
    |> List.map (fun x -> sprintf "%d" x)           // Converte para string
    |> String.concat "\n"                           // Junta com quebras de linha

// Função para salvar dados em arquivo com nome aleatório
let saveToRandomFile data extension =
    let fileName = generateRandomFileName extension
    File.WriteAllText(fileName, data)
    fileName

// Exemplo de uso
let sampleData = [1; 3; 5; 7; 9; 11; 13; 15; 17; 19]
let processedData = processData sampleData
let fileName = saveToRandomFile processedData ".txt"

printfn "Dados processados: %s" processedData
printfn "Arquivo salvo como: %s" fileName