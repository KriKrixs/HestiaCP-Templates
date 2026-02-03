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

proto=${clean_proxy_exts%%,*}
rest=${clean_proxy_exts#*,}

ip=${rest%%,*}
rest=${rest#*,}

port=${rest%%,*}
path=${rest#*,}

if [[ "$path" == "$rest" ]]; then
    rp_target="$proto://$ip:$port"
else
    path=${path//,/\/}
    rp_target="$proto://$ip:$port/$path"
fi

echo $rp_target > /tmp/last.log
echo $conf_1 >> /tmp/last.log

# Replace "0.0.0.0:0" in both files
sed -i "s|http://0.0.0.0:0|$rp_target|g" $conf_1
sed -i "s|http://0.0.0.0:0|$rp_target|g" $conf_2

exit 0
