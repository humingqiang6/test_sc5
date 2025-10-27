-- Функция для объединения двух списков
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Пример использования:
-- mergeLists [1, 2, 3] [4, 5, 6] возвращает [1, 2, 3, 4, 5, 6]
-- mergeLists "hello" "world" возвращает "helloworld"