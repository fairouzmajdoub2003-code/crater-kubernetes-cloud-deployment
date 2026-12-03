
# Custom Crater application image
FROM php:8.1-fpm

# Install system packages and PHP extensions
RUN apt-get update && apt-get install -y \
    git curl unzip zip \
    libpng-dev libonig-dev libxml2-dev \
    libzip-dev libmagickwand-dev \
    mariadb-client \
    && pecl install imagick \
    && docker-php-ext-enable imagick \
    && docker-php-ext-install \
       pdo_mysql mbstring zip exif pcntl bcmath gd \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Application working directory
WORKDIR /var/www

# Copy Crater source code
COPY crater/ /var/www/

# Remove development-only Laravel provider
RUN sed -i '/IdeHelperServiceProvider::class/d' /var/www/config/app.php

# Install PHP dependencies
RUN composer install \
    --no-dev \
    --prefer-dist \
    --no-interaction \
    --optimize-autoloader \
    --no-scripts

# Set writable Laravel directories
RUN mkdir -p storage/framework/cache \
    storage/framework/sessions \
    storage/framework/views \
    storage/logs bootstrap/cache \
    && chown -R www-data:www-data storage bootstrap/cache

EXPOSE 9000

CMD ["php-fpm"]
