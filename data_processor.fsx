open System
open System.IO

// Function that processes data using pipeline operators
let processAndSaveData (data: int list) =
    data
    |> List.map (fun x -> x * 2)                    // Double each value
    |> List.filter (fun x -> x > 10)               // Keep only values greater than 10
    |> List.sort                                     // Sort the values
    |> List.rev                                      // Reverse the order
    |> List.take 5                                   // Take only first 5 elements
    |> fun (processedData: int list) -> 
        let randomFileName = Path.GetRandomFileName() + ".txt"
        let content = processedData |> List.map string |> String.concat "\n"
        File.WriteAllText(randomFileName, content)
        printfn "Data saved to file: %s" randomFileName
        processedData

// Example usage
let sampleData = [1; 3; 5; 7; 9; 11; 13; 15; 17; 19]
let result = processAndSaveData sampleData

printfn "Original data: %A" sampleData
printfn "Processed data: %A" result

// Function with more complex pipeline for text processing
let processTextData (text: string) =
    text
    |> fun s -> s.Split(' ')
    |> Array.filter (fun word -> word.Length > 3)
    |> Array.map (fun word -> word.ToLower())
    |> Array.distinct
    |> Array.sort
    |> fun (words: string array) -> 
        let randomFileName = Path.GetRandomFileName() + ".txt"
        let content = String.concat "\n" words
        File.WriteAllText(randomFileName, content)
        printfn "Text data saved to file: %s" randomFileName
        words

// Example usage for text processing
let sampleText = "The quick brown fox jumps over the lazy dog and other simple words"
let textResult = processTextData sampleText

printfn "Processed text data: %A" textResult