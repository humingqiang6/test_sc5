struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init() {
        self.x = 0.0
        self.y = 0.0
    }
    
    // Initialize with specific values
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Method to calculate distance from origin
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    // Method to calculate distance to another point
    func distance(to otherPoint: Point) -> Double {
        let deltaX = self.x - otherPoint.x
        let deltaY = self.y - otherPoint.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
}

// Example usage:
let origin = Point()
let point1 = Point(x: 3.0, y: 4.0)

print("Origin: (\(origin.x), \(origin.y))")
print("Point1: (\(point1.x), \(point1.y))")
print("Distance from origin: \(point1.distanceFromOrigin())")