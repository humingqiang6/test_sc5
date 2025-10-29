open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let evenCount = List.filter (fun x -> x % 2 = 0) numbers |> List.length
    
    (sum, average, max, min, squared, evenCount)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared, evenCount) = processNumbers numbers

// Format the results
let results = 
    sprintf "Original list: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared: %A\nEven count: %d" 
        numbers sum average max min squared evenCount

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Save results to the file
File.WriteAllText(randomFileName, results)

printfn "Results saved to %s" randomFileName
printfn "%s" results