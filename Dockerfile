FROM php:7.2-apache

# Copy web files
COPY ./web/ /var/www/html/

# Enable Apache modules
RUN a2enmod rewrite headers

# Set server name to prevent warnings
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf

# Expose port
EXPOSE 80

# Start Apache
CMD ["apache2-foreground"]