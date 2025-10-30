#!/bin/bash

# Компилируем и запускаем Zig-программу для создания файла с точкой
./zig/zig run create_point_file.zig

# Генерируем случайное имя файла
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1).txt

# Переименовываем файл с фиксированным именем в файл со случайным именем
mv point_data.txt "$random_name"

echo "Point data saved to file: $random_name"