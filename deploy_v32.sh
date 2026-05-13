sudo rm -rf /var/www/html/*
sudo tar -xzf /tmp/garden_v32.tar.gz -C /var/www/html/
sudo chown -R www-data:www-data /var/www/html
echo "Done"
