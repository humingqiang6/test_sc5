open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let chars = [| 'a' .. 'z' |] |> Array.append [| '0' .. '9' |]
    let randomPart = System.Text.StringBuilder(8)
    for i in 0 .. 7 do
        let index = random.Next(chars.Length)
        ignore(randomPart.Append(chars.[index]))
    sprintf "processed_data_%s%s" (randomPart.ToString()) extension

// Função para processar dados usando pipeline
let processData (data: string list) =
    data
    |> List.map (fun s -> s.ToUpper())  // Converter para maiúsculas
    |> List.map (fun s -> s + "\n")     // Adicionar quebra de linha
    |> List.filter (fun s -> s.Length > 1) // Filtrar strings vazias
    |> List.toArray
    |> String.concat ""  // Juntar todas as strings

// Função principal para processar e salvar dados
let processAndSaveData (inputData: string list) =
    try
        let processedData = inputData |> processData
        let fileName = generateRandomFileName ".txt"
        File.WriteAllText(fileName, processedData)
        printfn "Dados processados e salvos em: %s" fileName
        fileName
    with
    | ex -> 
        printfn "Erro ao salvar arquivo: %s" ex.Message
        failwith ex.Message

// Exemplo de uso
[<EntryPoint>]
let main argv =
    let sampleData = ["hello"; "world"; "fsharp"; "pipeline"; "processing"]
    let savedFileName = processAndSaveData sampleData
    printfn "Processamento concluído. Arquivo salvo como: %s" savedFileName
    0