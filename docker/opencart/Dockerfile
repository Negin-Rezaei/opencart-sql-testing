FROM php:8.2-apache

ARG OC_VERSION=4.1.0.4
ARG OC_SHA256=cdef537f5a0a7e1b4ddbe16f589dd2e80b10150a09bfbe93ce76ef2d5c3218c0

RUN apt-get -o Acquire::Retries=10 update \
 && apt-get -o Acquire::Retries=10 install -y --no-install-recommends \
      libpng-dev libjpeg62-turbo-dev libfreetype6-dev libzip-dev unzip \
 && docker-php-ext-configure gd --with-freetype --with-jpeg \
 && docker-php-ext-install -j2 gd mysqli zip \
 && a2enmod rewrite \
 && rm -rf /var/lib/apt/lists/*

# opencart.zip is optional: if it is not next to this file, it is downloaded.
COPY entrypoint.sh opencart.zi[p] /tmp/oc/
RUN set -e; cd /tmp/oc; \
    [ -f opencart.zip ] || curl -fSL --retry 10 --retry-all-errors -o opencart.zip \
      "https://github.com/opencart/opencart/releases/download/${OC_VERSION}/opencart-${OC_VERSION}.zip"; \
    echo "${OC_SHA256}  opencart.zip" | sha256sum -c -; \
    unzip -q opencart.zip -d src; \
    cp -a "$(find src -type d -name upload | head -n 1)/." /var/www/html/; \
    cp /var/www/html/config-dist.php /var/www/html/config.php; \
    cp /var/www/html/admin/config-dist.php /var/www/html/admin/config.php; \
    chown -R www-data:www-data /var/www/html; \
    install -m 755 entrypoint.sh /usr/local/bin/shop-entrypoint; \
    rm -rf /tmp/oc

ENTRYPOINT ["shop-entrypoint"]
CMD ["apache2-foreground"]
