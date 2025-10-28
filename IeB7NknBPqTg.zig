// Zig structure to store point information
const std = @import("std");

// Define a Point structure to store x and y coordinates
pub const Point = struct {
    x: f32,
    y: f32,
    
    // Method to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Method to calculate distance to another point
    pub fn distanceTo(self: Point, other: Point) f32 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return @sqrt(dx * dx + dy * dy);
    }
    
    // Method to create a new point
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
};

// Example usage
pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Create two points
    var point1 = Point.init(3.0, 4.0);
    var point2 = Point.init(0.0, 0.0);
    
    // Calculate distances
    const dist_origin = point1.distanceFromOrigin();
    const dist_between = point1.distanceTo(point2);
    
    try stdout.print("Point 1: ({d}, {d})\n", .{ point1.x, point1.y });
    try stdout.print("Distance from origin: {d}\n", .{dist_origin});
    try stdout.print("Distance to point 2: {d}\n", .{dist_between});
    
    // Store point information in a variable
    const my_point = Point{
        .x = 5.5,
        .y = 7.2,
    };
    
    try stdout.print("Stored point: ({d}, {d})\n", .{ my_point.x, my_point.y });
}