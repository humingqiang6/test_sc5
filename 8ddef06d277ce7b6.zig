// Función que devuelve el máximo de dos números
pub fn max(a: anytype, b: anytype) @TypeOf(a, b) {
    return if (a > b) a else b;
}