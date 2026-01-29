<?php
// Скрипт обработки формы и сохранения в файл с случайным именем

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Проверка, что форма была отправлена
    $formData = [
        'timestamp' => date('Y-m-d H:i:s'),
        'ip' => $_SERVER['REMOTE_ADDR'],
        'data' => $_POST
    ];
    
    // Генерация случайного имени файла
    $randomName = bin2hex(random_bytes(16)) . '.json';
    $filePath = __DIR__ . '/data/' . $randomName;
    
    // Создание директории, если она не существует
    if (!is_dir(__DIR__ . '/data')) {
        mkdir(__DIR__ . '/data', 0755, true);
    }
    
    // Сохранение данных в JSON формате
    $jsonContent = json_encode($formData, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
    
    if (file_put_contents($filePath, $jsonContent)) {
        echo "Данные успешно сохранены в файл: " . htmlspecialchars($randomName);
    } else {
        echo "Ошибка при сохранении данных.";
    }
} else {
    // Форма для отправки данных
    ?>
    <!DOCTYPE html>
    <html lang="ru">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Обработка формы</title>
    </head>
    <body>
        <h1>Отправка данных</h1>
        <form method="POST" action="">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name" required><br><br>
            
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required><br><br>
            
            <label for="message">Сообщение:</label><br>
            <textarea id="message" name="message" rows="5" required></textarea><br><br>
            
            <button type="submit">Отправить</button>
        </form>
    </body>
    </html>
    <?php
}
?>
