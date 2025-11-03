// Groovy Closure for Collection Manipulation
// This closure demonstrates various ways to manipulate collections in Groovy

def collectionManipulator = { collection ->
    return [
        // Filter elements based on a condition
        filter: { predicate -> collection.findAll(predicate) },
        
        // Transform each element
        map: { transformer -> collection.collect(transformer) },
        
        // Get the size of the collection
        size: { -> collection.size() },
        
        // Find elements matching a condition
        find: { predicate -> collection.find(predicate) },
        
        // Check if any element matches a condition
        any: { predicate -> collection.any(predicate) },
        
        // Check if all elements match a condition
        all: { predicate -> collection.every(predicate) },
        
        // Reduce the collection to a single value
        reduce: { initial, operation -> collection.inject(initial, operation) },
        
        // Sort the collection
        sort: { comparator -> collection.sort(comparator) },
        
        // Get unique elements
        unique: { -> collection.unique() }
    ]
}

// Example usage:
println "=== Collection Manipulation Examples ==="

// Example with numbers
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def numberProcessor = collectionManipulator(numbers)

println "Original numbers: ${numbers}"
println "Even numbers: ${numberProcessor.filter { it % 2 == 0 }}"
println "Squared numbers: ${numberProcessor.map { it * it }}"
println "Sum of all numbers: ${numberProcessor.reduce(0) { acc, val -> acc + val }}"
println "Numbers greater than 5: ${numberProcessor.find { it > 5 }}"

println ""

// Example with strings
def words = ["Groovy", "Closure", "Collection", "Manipulation", "Example"]
def wordProcessor = collectionManipulator(words)

println "Original words: ${words}"
println "Words with more than 6 characters: ${wordProcessor.filter { it.length() > 6 }}"
println "Uppercase words: ${wordProcessor.map { it.toUpperCase() }}"
println "Any word starts with 'C': ${wordProcessor.any { it.startsWith('C') }}"
println "All words have length > 3: ${wordProcessor.all { it.length() > 3 }}"

println ""

// Example with mixed data
def mixedList = [1, "hello", 3.14, "world", 42, "groovy"]
def mixedProcessor = collectionManipulator(mixedList)

println "Mixed list: ${mixedList}"
println "String elements: ${mixedProcessor.filter { it instanceof String }}"
println "Length of string elements: ${mixedProcessor.filter { it instanceof String }.collect { it.length() }}"
println "Unique elements: ${mixedProcessor.unique()}"

println ""
println "=== End of Examples ==="