open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
    let sum = List.sum numbers
    let max = List.max numbers
    let min = List.min numbers
    
    (evenNumbers, oddNumbers, sum, max, min)

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> String
    sprintf "%s%s" fileName extension

// Sample list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]

// Process the numbers
let evenNums, oddNums, totalSum, maxVal, minVal = processNumbers numbers

// Format the results
let results = 
    sprintf "Original numbers: %A\nEven numbers: %A\nOdd numbers: %A\nSum: %d\nMax: %d\nMin: %d" 
            numbers evenNums oddNums totalSum maxVal minVal

// Generate a random filename and save the results
let fileName = generateRandomFileName ".txt"
File.WriteAllText(fileName, results)

printfn "Processing complete!"
printfn "Original numbers: %A" numbers
printfn "Even numbers: %A" evenNums
printfn "Odd numbers: %A" oddNums
printfn "Sum: %d" totalSum
printfn "Max: %d" maxVal
printfn "Results saved to: %s" fileName