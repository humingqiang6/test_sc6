// Exemplo de tratamento de erros em Zig usando union enums
const std = @import("std");

// Definindo um enum de erro
const MyError = error{
    InvalidInput,
    FileNotFound,
    OutOfMemory,
};

// Definindo um union enum para resultado
const Result = union(enum) {
    value: i32,
    err: MyError,
};

// Função que pode retornar erro
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    
    return Result{ .value = a / b };
}

// Função que simula leitura de arquivo
fn readFile(path: []const u8) Result {
    if (std.mem.eql(u8, path, "nonexistent.txt")) {
        return Result{ .err = MyError.FileNotFound };
    }
    
    // Simulando leitura bem-sucedida com valor 42
    return Result{ .value = 42 };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Testando a função divide
    const result1 = divide(10, 2);
    switch (result1) {
        .value => |val| try stdout.print("10 / 2 = {}\n", .{val}),
        .err => |err| try stdout.print("Erro na divisão: {}\n", .{@errorName(err)}),
    }
    
    const result2 = divide(10, 0);
    switch (result2) {
        .value => |val| try stdout.print("10 / 0 = {}\n", .{val}),
        .err => |err| try stdout.print("Erro na divisão: {}\n", .{@errorName(err)}),
    }
    
    // Testando a função readFile
    const result3 = readFile("existent.txt");
    switch (result3) {
        .value => |val| try stdout.print("Conteúdo do arquivo: {}\n", .{val}),
        .err => |err| try stdout.print("Erro na leitura do arquivo: {}\n", .{@errorName(err)}),
    }
    
    const result4 = readFile("nonexistent.txt");
    switch (result4) {
        .value => |val| try stdout.print("Conteúdo do arquivo: {}\n", .{val}),
        .err => |err| try stdout.print("Erro na leitura do arquivo: {}\n", .{@errorName(err)}),
    }
}