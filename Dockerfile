# Use official PHP with Apache image
FROM php:8.2-apache

# Enable mod_rewrite (optional, useful if using friendly URLs)
RUN a2enmod rewrite

# Copy app code into web root
COPY . /var/www/html

# Set working directory
WORKDIR /var/www/html

# Set ownership to www-data (optional)
RUN chown -R www-data:www-data /var/www/html

# Expose port 80
EXPOSE 80
