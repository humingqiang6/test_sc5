const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Используем текущее время в качестве источника случайности для генерации имени файла
    const timestamp = @as(u32, @truncate(@as(u64, @intFromPtr(&point)) +% @as(u64, @bitCast(@as(u64, @ptrToInt(&main)))));
    
    // Генерируем имя файла на основе timestamp
    var filename: [32]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    var idx: usize = 0;
    var temp_timestamp = timestamp;
    
    while (idx < 16) {
        const char_idx = temp_timestamp % alphabet.len;
        filename[idx] = alphabet[char_idx];
        temp_timestamp /= @as(u32, @intCast(alphabet.len));
        idx += 1;
    }
    @memcpy(filename[16..20], ".txt");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(&filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().print("Point: x = {d}, y = {d}\n", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{filename[0..20]});
}