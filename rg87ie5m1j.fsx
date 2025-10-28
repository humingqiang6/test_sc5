// F# program to process a list of numbers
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

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared, evenCount) = processNumbers numbers

// Display results
printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Squared numbers: %A" squared
printfn "Count of even numbers: %d" evenCount

// Additional processing: filter out numbers greater than 5
let filteredNumbers = List.filter (fun x -> x > 5) numbers
printfn "Numbers greater than 5: %A" filteredNumbers