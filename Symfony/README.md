# Symfony Template

Made by [Kylian "Krixs" BARUSSEAU](https://github.com/KriKrixs)

## Versions tested

- 6.4

## Requirements

- Your Symfony Project should be in the public_html folder of the website (so it does public_html/public/index.php)
- Composer packages should all be installed
- Inside public_html folder, run the following command `chown youruser:www-data -R public_html/` and `chmod 770 -R public_html/` (It seems i can't be less permissive)

## Installation

- Push the [symfony.stpl](symfony.stpl) and [symfony.tpl](symfony.tpl) files into 
`/usr/local/hestia/data/templates/web/apache2/php-fpm`
- Go to your HestiaCP instance and apply the Apache2 template on the website you want
- Select the wanted and installed PHP version in `Backend Template`
- Rebuild the website