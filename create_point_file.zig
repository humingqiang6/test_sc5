const std = @import("std");

const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile("point_data.txt", .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().print("Point: x = {d}, y = {d}\n", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: point_data.txt\n", .{});
}