// Función Zig que devuelve el máximo de dos números
fn max(a: i32, b: i32) -> i32 {
    return if (a > b) a else b;
}

// Ejemplo de uso
pub fn main() void {
    const x: i32 = 10;
    const y: i32 = 20;
    const result = max(x, y);
    // Imprimir el resultado (aunque Zig requiere std para imprimir)
    _ = result;
}