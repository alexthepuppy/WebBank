FROM php:8.1-apache

# sqlite3 and pdo_sqlite are compiled into the official PHP images by default.
# Install the dev library so the extensions can be confirmed/recompiled if needed.
RUN apt-get update && apt-get install -y libsqlite3-dev && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

COPY . /var/www/html/

# The database directory must be writable by the web server at runtime.
# The actual .db file is provided via a volume mount (see docker-compose.yml).
RUN mkdir -p /var/www/html/database \
    && chown -R www-data:www-data /var/www/html/database

# Allow .htaccess overrides (useful if URL rewriting is added later).
RUN sed -i 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf \
    && a2enmod rewrite
