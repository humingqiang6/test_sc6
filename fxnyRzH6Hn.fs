// F# program to process a list of numbers
open System

// Function to calculate sum of numbers
let sumNumbers numbers = 
    List.sum numbers

// Function to calculate average of numbers
let averageNumbers numbers =
    if List.isEmpty numbers then
        0.0
    else
        (List.sum numbers |> float) / (numbers |> List.length |> float)

// Function to find maximum number
let maxNumber numbers =
    match numbers with
    | [] -> None
    | _ -> Some (List.max numbers)

// Function to find minimum number
let minNumber numbers =
    match numbers with
    | [] -> None
    | _ -> Some (List.min numbers)

// Function to square each number
let squareNumbers numbers =
    List.map (fun x -> x * x) numbers

// Main function
let main() =
    // Sample list of numbers
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Original numbers: %A" numbers
    printfn "Sum: %d" (sumNumbers numbers)
    printfn "Average: %.2f" (averageNumbers numbers)
    
    match maxNumber numbers with
    | Some max -> printfn "Maximum: %d" max
    | None -> printfn "Maximum: None"
    
    match minNumber numbers with
    | Some min -> printfn "Minimum: %d" min
    | None -> printfn "Minimum: None"
    
    printfn "Squared numbers: %A" (squareNumbers numbers)

// Run the program
main()