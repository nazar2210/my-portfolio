<?php
/**
 * Простой PHP встроенный сервер для локальной разработки
 * 
 * Запуск: php server-php.php
 * Или: php -S localhost:8080
 */

$port = 8080;
$host = 'localhost';
$root = __DIR__;

echo "🐘 PHP сервер запущен на http://{$host}:{$port}\n";
echo "📁 Рабочая директория: {$root}\n";
echo "\nДля остановки нажмите Ctrl+C\n\n";

// Запуск встроенного сервера PHP
exec("php -S {$host}:{$port} -t {$root}");

