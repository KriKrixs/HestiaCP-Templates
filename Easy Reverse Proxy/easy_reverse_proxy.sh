#!/bin/bash
# Changing public_html permission / Custom proxy target

user="$1"
domain="$2"
ip="$3"
home_dir="$4"
docroot="$5"

source /etc/hestiacp/hestia.conf
source $HESTIA/func/main.sh

USER_DATA="$HESTIA/data/users/$user"

proxy_exts=$(get_object_value 'web' 'DOMAIN' "$domain" '$PROXY_EXT')

if [ -z "$proxy_exts" ]; then
    echo "Error or empty variable for $domain" >> /tmp/last.log
    exit 0
fi

conf_1="$home_dir/$user/conf/web/$domain/nginx.conf"
conf_2="$home_dir/$user/conf/web/$domain/nginx.ssl.conf"

clean_proxy_exts=${proxy_exts//[[:space:]]/}

proto=${clean_proxy_exts%%,*}
rest=${clean_proxy_exts#*,}

ip_target=${rest%%,*}
rest=${rest#*,}

port=${rest%%,*}
path=${rest#*,}

if [[ "$path" == "$rest" ]]; then
    rp_target="$proto://$ip_target:$port"
else
    path=${path//,/\/}
    rp_target="$proto://$ip_target:$port/$path"
fi

echo "$rp_target" > /tmp/last.log
echo "$conf_1" >> /tmp/last.log

if [ -f "$conf_1" ]; then
    sed -i "s|http://0.0.0.0:0|$rp_target|g" "$conf_1"
fi

if [ -f "$conf_2" ]; then
    sed -i "s|http://0.0.0.0:0|$rp_target|g" "$conf_2"
fi

exit 0
