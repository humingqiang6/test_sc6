const std = @import("std");

// Union enum para representar erros e valores de sucesso
const Result = union(enum) {
    success: u32,
    error: ErrorType,
};

// Enum para tipos específicos de erro
const ErrorType = union(enum) {
    division_by_zero: void,
    overflow: void,
    invalid_input: []const u8,
};

// Função que retorna uma union enum com tratamento de erros
fn safeDivide(a: u32, b: u32) Result {
    if (b == 0) {
        return Result{ .error = ErrorType{ .division_by_zero = {} } };
    }
    
    const result = @divTrunc(a, b);
    return Result{ .success = result };
}

// Função que valida entrada e retorna erro descritivo
fn validateNumber(n: i32) Result {
    if (n < 0) {
        return Result{ .error = ErrorType{ .invalid_input = "Número não pode ser negativo" } };
    }
    
    if (n > 1000) {
        return Result{ .error = ErrorType{ .overflow = {} } };
    }
    
    return Result{ .success = @intCast(n) };
}

// Função auxiliar para imprimir resultados
fn printResult(result: Result) void {
    switch (result) {
        .success => |value| {
            std.debug.print("Sucesso: {d}\n", .{value});
        },
        .error => |err| {
            switch (err) {
                .division_by_zero => {
                    std.debug.print("Erro: Divisão por zero!\n", .{});
                },
                .overflow => {
                    std.debug.print("Erro: Overflow detectado!\n", .{});
                },
                .invalid_input => |msg| {
                    std.debug.print("Erro: {s}\n", .{msg});
                },
            }
        },
    }
}

pub fn main() void {
    std.debug.print("=== Tratamento de Erros com Union Enums em Zig ===\n\n", .{});

    // Teste 1: Divisão válida
    std.debug.print("Teste 1 - Divisão válida (10 / 2):\n", .{});
    const result1 = safeDivide(10, 2);
    printResult(result1);
    std.debug.print("\n", .{});

    // Teste 2: Divisão por zero
    std.debug.print("Teste 2 - Divisão por zero (10 / 0):\n", .{});
    const result2 = safeDivide(10, 0);
    printResult(result2);
    std.debug.print("\n", .{});

    // Teste 3: Número válido
    std.debug.print("Teste 3 - Número válido (500):\n", .{});
    const result3 = validateNumber(500);
    printResult(result3);
    std.debug.print("\n", .{});

    // Teste 4: Número negativo
    std.debug.print("Teste 4 - Número negativo (-10):\n", .{});
    const result4 = validateNumber(-10);
    printResult(result4);
    std.debug.print("\n", .{});

    // Teste 5: Overflow
    std.debug.print("Teste 5 - Overflow (1500):\n", .{});
    const result5 = validateNumber(1500);
    printResult(result5);
}
