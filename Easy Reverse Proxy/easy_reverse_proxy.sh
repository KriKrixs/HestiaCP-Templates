#!/bin/bash
# Changing public_html permission

user="$1"
domain="$2"
ip="$3"
home_dir="$4"
docroot="$5"
proxy_exts="$6"

conf_1="$home_dir/$user/conf/web/$domain/nginx.conf"
conf_2="$home_dir/$user/conf/web/$domain/nginx.ssl.conf"

clean_proxy_exts=${proxy_exts//[[:space:]]/}
read -r proto ip port <<< "${clean_proxy_exts//,/ }"
rp_target="$proto://$ip:$port"
echo $rp_target > /tmp/last.log
echo $conf_1 >> /tmp/last.log

# Replace "0.0.0.0:0" in both files
sed -i "s|http://0.0.0.0:0|$rp_target|g" $conf_1
sed -i "s|http://0.0.0.0:0|$rp_target|g" $conf_2

exit 0