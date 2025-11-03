// Scala trait with both abstract and concrete methods
trait Vehicle {
  // Abstract methods (no implementation)
  def startEngine(): Boolean
  def stopEngine(): Boolean
  def maxSpeed: Int
  
  // Concrete method (with implementation)
  def honk(): Unit = {
    println("Beep! Beep!")
  }
  
  // Another concrete method using abstract methods
  def startAndGo(): Unit = {
    if (startEngine()) {
      println(s"Vehicle is moving at max speed: $maxSpeed")
    } else {
      println("Failed to start engine")
    }
  }
}

// Example implementation of the trait
class Car(val maxSpeed: Int) extends Vehicle {
  private var engineRunning = false
  
  def startEngine(): Boolean = {
    engineRunning = true
    println("Car engine started")
    true
  }
  
  def stopEngine(): Boolean = {
    engineRunning = false
    println("Car engine stopped")
    true
  }
}

// Example usage:
object Main extends App {
  val myCar = new Car(200)
  myCar.honk()           // Uses concrete method
  myCar.startAndGo()     // Uses concrete method that calls abstract methods
  println(s"Max speed: ${myCar.maxSpeed}") // Uses abstract field
}