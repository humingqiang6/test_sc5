// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "unnamed",
};

// Пример использования структуры
const example_point: Point = .{
    .x = 3.14,
    .y = 2.71,
    .name = "origin",
};