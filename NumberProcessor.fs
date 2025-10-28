open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average numbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let evenCount = List.filter (fun x -> x % 2 = 0) numbers |> List.length
    
    (sum, average, max, min, squared, evenCount)

[<EntryPoint>]
let main argv =
    // Sample list of numbers
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Original numbers: %A" numbers
    
    let (sum, average, max, min, squared, evenCount) = processNumbers numbers
    
    printfn "Sum: %d" sum
    printfn "Average: %.2f" average
    printfn "Max: %d" max
    printfn "Min: %d" min
    printfn "Squared values: %A" squared
    printfn "Count of even numbers: %d" evenCount
    
    0