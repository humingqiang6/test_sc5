// Замыкание для фильтрации четных чисел из списка
def filterEvens = { list ->
    list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvens(numbers)
println "Оригинальный список: $numbers"
println "Четные числа: $evenNumbers"

// Замыкание также можно использовать для других типов фильтрации
def filterOdds = { list ->
    list.findAll { it % 2 != 0 }
}

def oddNumbers = filterOdds(numbers)
println "Нечетные числа: $oddNumbers"