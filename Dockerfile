# 1. Base Image
FROM php:8.2-fpm-alpine

# 2. Instal Dependensi Sistem (APK)
# Menggunakan satu RUN untuk semua instalasi sistem
RUN apk update && apk add --no-cache \
    autoconf \
    libjpeg-turbo-dev \
    libpng-dev \
    freetype-dev \
    libzip-dev \
    postgresql-dev \
    mariadb-client \
    imagemagick-dev \
    gmp-dev \
    openssh-client

# 3. Instal Ekstensi PHP Umum
# Menggunakan RUN terpisah untuk semua ekstensi yang tidak memerlukan configure
RUN docker-php-ext-install -j$(nproc) \
    pdo_mysql \
    mysqli \
    pdo_pgsql \
    zip \
    curl \
    opcache \
    gmp \
    pcntl \
    sockets

# 4. Instal Ekstensi Khusus (Contoh: GD)
# Perintah configure harus dilakukan sebelum install dan dalam RUN yang sama.
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd

# 5. Bersihkan Cache (agar Image tetap kecil)
RUN apk del autoconf \
    && rm -rf /var/cache/apk/* /tmp/* /usr/share/man /usr/share/doc \
    && rm -rf /var/lib/apt/lists/*

# Set direktori kerja ke lokasi kode web
WORKDIR /var/www/html
