# Dockerfile
# Используем официальный образ PHP-FPM (FastCGI Process Manager) версии 8.3
# PHP-FPM - это интерфейс, который позволяет веб-серверам (как Nginx)
# взаимодействовать с PHP-интерпретатором.
FROM php:8.3-fpm

# Устанавливаем необходимые системные зависимости для расширений PHP
# libzip-dev, libpng-dev, libjpeg-dev, libonig-dev, libxml2-dev - для работы с архивами, изображениями, регулярными выражениями, XML
# zip, unzip, git - полезные утилиты
RUN apt-get update && apt-get install -y \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    git \
    # Устанавливаем PHP-расширения
    # pdo_mysql - для работы с MySQL через PDO (PHP Data Objects)
    # gd - для работы с изображениями
    # exif - для чтения метаданных изображений
    # pcntl - для управления процессами (полезно для фоновых задач)
    # bcmath - для высокоточной математики
    # opcache - для оптимизации производительности PHP
    # zip - для работы с zip-архивами
    && docker-php-ext-install pdo_mysql gd exif pcntl bcmath opcache zip \
    # Очищаем кэш пакетов, чтобы уменьшить размер образа
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Устанавливаем Composer (менеджер зависимостей PHP)
# Мы копируем Composer из его официального образа, чтобы не устанавливать его вручную
COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer

# Устанавливаем рабочую директорию внутри контейнера
WORKDIR /var/www/html

# Открываем порт 9000, на котором слушает PHP-FPM
EXPOSE 9000

# Команда, которая будет выполняться при запуске контейнера
CMD ["php-fpm"]