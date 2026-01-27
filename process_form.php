<?php
// Скрипт для обработки формы и сохранения данных в файл с случайным именем

// Проверяем, что форма была отправлена
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';
    
    // Создаем случайное имя файла
    $randomName = uniqid('form_data_') . '.txt';
    $filePath = __DIR__ . '/' . $randomName;
    
    // Формируем содержимое файла
    $content = "Дата: " . date('Y-m-d H:i:s') . "\n";
    $content .= "Имя: " . $name . "\n";
    $content .= "Email: " . $email . "\n";
    $content .= "Сообщение: " . $message . "\n";
    $content .= str_repeat('-', 30) . "\n\n";
    
    // Сохраняем данные в файл
    if (file_put_contents($filePath, $content)) {
        echo "Данные успешно сохранены в файл: " . $randomName;
    } else {
        echo "Ошибка при сохранении данных!";
    }
} else {
    echo "Форма не была отправлена!";
}
?>