// F# program for processing a list of numbers
open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; -5; -3; 15; 20; 25]

// Function to filter positive numbers
let positiveNumbers = List.filter (fun x -> x > 0) numbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = 
    if List.isEmpty numbers then 0.0
    else (float (List.sum numbers)) / (float (List.length numbers))

// Function to find maximum and minimum
let maxNumber = List.max numbers
let minNumber = List.min numbers

// Function to calculate even and odd numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Positive numbers: %A" positiveNumbers
printfn "Squared numbers: %A" squaredNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" maxNumber
printfn "Minimum: %d" minNumber
printfn "Even numbers: %A" evenNumbers
printfn "Odd numbers: %A" oddNumbers

// Additional processing: Calculate standard deviation
let stdDev = 
    let mean = average
    let variance = numbers |> List.map (fun x -> (float x - mean) ** 2.0) |> List.average
    sqrt variance

printfn "Standard deviation: %.2f" stdDev

// Save results to a text representation
let results = sprintf "Number Processing Results:\nOriginal numbers: %A\nPositive numbers: %A\nSquared numbers: %A\nSum: %d\nAverage: %.2f\nMaximum: %d\nMinimum: %d\nEven numbers: %A\nOdd numbers: %A\nStandard deviation: %.2f\n" numbers positiveNumbers squaredNumbers sum average maxNumber minNumber evenNumbers oddNumbers stdDev

// Write results to a file
let fileName = sprintf "number_results_%s.txt" (Guid.NewGuid().ToString("N").Substring(0, 8))
System.IO.File.WriteAllText(fileName, results)
printfn "Results saved to: %s" fileName