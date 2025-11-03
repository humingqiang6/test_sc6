// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Definir una función que puede devolver un valor o nada
let dividir x y =
    if y <> 0 then
        Some (x / y)
    else
        None

// Usar pattern matching con Option
let mostrarResultado resultado =
    match resultado with
    | Some valor -> printfn "El resultado es: %d" valor
    | None -> printfn "No se pudo realizar la operación"

// Ejemplo de uso
let resultado1 = dividir 10 2
let resultado2 = dividir 10 0

mostrarResultado resultado1  // Imprime: El resultado es: 5
mostrarResultado resultado2  // Imprime: No se pudo realizar la operación

// Trabajar con listas de opciones
let listaOpciones = [Some 1; None; Some 3; Some 4; None; Some 6]

// Filtrar valores Some y obtener sus valores
let soloValores = 
    listaOpciones
    |> List.choose id  // choose elimina los None y extrae los valores de Some

printfn "Lista original: %A" listaOpciones
printfn "Solo valores: %A" soloValores

// Definir un tipo de registro con campos opcionales
type Persona = {
    Nombre: string
    Apellido: string
    Email: string option
}

// Crear instancias
let persona1 = { Nombre = "Juan"; Apellido = "Pérez"; Email = Some "juan@example.com" }
let persona2 = { Nombre = "Ana"; Apellido = "Gómez"; Email = None }

// Función para mostrar email si existe
let mostrarEmail persona =
    match persona.Email with
    | Some email -> printfn "Email de %s: %s" persona.Nombre email
    | None -> printfn "%s no proporcionó un email" persona.Nombre

mostrarEmail persona1  // Imprime: Email de Juan: juan@example.com
mostrarEmail persona2  // Imprime: Ana no proporcionó un email