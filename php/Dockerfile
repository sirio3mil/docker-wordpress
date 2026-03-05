FROM php:8.2-fpm-alpine

# Instalación de extensiones típicas de WordPress (ligero y rápido)
RUN apk add --no-cache \
    icu-dev libzip-dev oniguruma-dev \
    freetype-dev libjpeg-turbo-dev libpng-dev \
    mariadb-client \
  && docker-php-ext-configure gd --with-freetype --with-jpeg \
  && docker-php-ext-install -j"$(nproc)" mysqli pdo_mysql intl mbstring zip exif gd opcache \
  && rm -rf /tmp/*

# Ajustes recomendados PHP (simples para local)
RUN { \
  echo "memory_limit=512M"; \
  echo "upload_max_filesize=128M"; \
  echo "post_max_size=128M"; \
  echo "max_execution_time=120"; \
  echo "date.timezone=Europe/Madrid"; \
} > /usr/local/etc/php/conf.d/99-local.ini

WORKDIR /var/www/html
