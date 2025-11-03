const std = @import("std");
const fs = std.fs;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "unnamed",
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{
        .x = 3.14,
        .y = 2.71,
        .name = "origin",
    };

    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.getrandom(std.mem.asBytes(&seed));
        break :blk seed;
    });
    var rand = prng.random();
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = try std.fmt.allocPrint(allocator, "point_data_{}.dat", .{rand.int(u32)});
    defer allocator.free(filename);
    
    // Открываем файл для записи
    const file = try fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try std.json.stringify(point, .{}, file.writer());
    
    std.debug.print("Point data saved to file: {s}\n", .{filename});
    std.debug.print("Point: x={d}, y={d}, name={s}\n", .{ point.x, point.y, point.name });
}