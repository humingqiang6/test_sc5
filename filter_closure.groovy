// Groovy closure for filtering a list
def filterClosure = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenFilter = filterClosure { it % 2 == 0 }
def result = evenFilter(numbers)
println "Original list: ${numbers}"
println "Filtered (even numbers): ${result}"

// Another example with strings
def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWordsFilter = filterClosure { it.length() > 5 }
def longWords = longWordsFilter(words)
println "Original words: ${words}"
println "Words with length > 5: ${longWords}"