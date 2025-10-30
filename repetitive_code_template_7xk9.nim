# Template for generating repetitive code in Nim
# This template demonstrates how to create functions with similar patterns

import strformat

# Generic template for creating repetitive functions
template createFunction(name: string, operation: untyped): untyped =
  proc `name`*(a, b: int): int =
    result = operation

# Example: Create multiple math operations using the template
createFunction(add, a + b)
createFunction(multiply, a * b)
createFunction(subtract, a - b)
createFunction(power, a ^ b)

# Template for creating repetitive data structures
template createRecord(recordName: untyped, field1Name: untyped, field1Type: typed, field2Name: untyped, field2Type: typed): untyped =
  type
    recordName* = object
      field1Name*: field1Type
      field2Name*: field2Type

# Example: Create multiple record types using the template
createRecord(Person, name, string, age, int)
createRecord(Product, title, string, price, float)

# Template for generating repetitive loops
template repeatNtimes(n: int, body: untyped): untyped =
  for i in 0..<n:
    body

# Template for creating getter/setter pairs
template createProperty(obj: untyped, prop: untyped, propType: typed): untyped =
  proc get`prop`*(obj: var obj): propType =
    return obj.prop
  
  proc set`prop`*(obj: var obj, value: propType) =
    obj.prop = value

# Usage example:
when isMainModule:
  var p: Person
  p.name = "John"
  p.age = 30
  
  echo fmt"Name: {p.name}, Age: {p.age}"
  
  echo "5 + 3 = ", add(5, 3)
  echo "5 * 3 = ", multiply(5, 3)
  echo "5 - 3 = ", subtract(5, 3)
  
  repeatNtimes(3):
    echo "This is repeated"