fn max(a: i32, b: i32) i32 {
    if (a > b) return a;
    return b;
}

pub fn main() void {
    const a = 10;
    const b = 20;
    const resultado = max(a, b);
    std.debug.print("El máximo entre {} y {} es {}\n", .{ a, b, resultado });
}