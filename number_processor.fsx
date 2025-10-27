open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10
    |> List.sort  // Sort in ascending order

// Example list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Generate a random filename
let random = Random()
let fileName = sprintf "processed_numbers_%d.txt" (random.Next(10000, 99999))

// Convert the processed numbers to a string for saving
let content = 
    processedNumbers 
    |> List.map string 
    |> String.concat ", "

// Write the processed numbers to the file
File.WriteAllText(fileName, content)

printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" fileName