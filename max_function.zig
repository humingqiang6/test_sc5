// Función que devuelve el máximo de dos números
pub fn max(a: anytype, b: anytype) @TypeOf(a, b) {
    return if (a > b) a else b;
}

// Ejemplo de uso
pub fn main() void {
    const result = max(10, 5);
    @import("std").debug.print("El máximo entre 10 y 5 es: {}\n", .{result});
    
    const result2 = max(3.14, 2.71);
    @import("std").debug.print("El máximo entre 3.14 y 2.71 es: {}\n", .{result2});
}