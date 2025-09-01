FROM php:8.1-apache

# Instalar extensiones necesarias
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Habilitar mod_rewrite (útil para frameworks)
RUN a2enmod rewrite

# Copiar el código fuente al contenedor
COPY ./src /var/www/html/

EXPOSE 80
