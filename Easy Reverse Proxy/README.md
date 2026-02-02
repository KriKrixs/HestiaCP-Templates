# Easy Reverse Proxy Template

Template and file edit made by [HardCPP](https://github.com/hardcpp)
Others made by made by [Kylian "Krixs" BARUSSEAU](https://github.com/KriKrixs)



## Installation

- Push the [easy_reverse_proxy.stpl](easy_reverse_proxy.stpl), [easy_reverse_proxy.tpl](easy_reverse_proxy.tpl) and [easy_reverse_proxy.sh](easy_reverse_proxy.sh) files into 
`/usr/local/hestia/data/templates/web/nginx`
- Change permission of the sh file with `chmod +x /usr/local/hestia/data/templates/web/nginx/easy_reverse_proxy.sh`
- We need to add a little variable in the `add_web_config()` function of the `/usr/local/hestia/func/domain.sh`
Here is the command to do so
```bash
perl -0777 -i -pe '
if (/add_web_config\(\)\s*\{.*?\n\}/s) {
    s{
        (add_web_config\(\)\s*\{.*?)
        (\$WEBTPL_LOCATION/\$trigger\s*\\\s*
        \s*\$user\s+\$domain\s+\$local_ip\s+\$HOMEDIR\s*\\\s*
        \s*\$HOMEDIR/\$user/web/\$domain/public_html)
    }{$1$2 "$PROXY_EXT"}xs
}
' fichier.sh
```
Basically, it will scope the edit in the wanted function and add "$PROXY_EXT" to the end of a line so you can use the HestiaCP web interface to put the PROTOCOL, IP and PORT of the service you want to reverse

- Go to your HestiaCP instance and apply the nginx template on the website you want
- Remove all the Proxy Extensions, with this template we are waiting for the following value `protocol, ip, port` (ie: `http, 192.168.14.15, 8080`) /!\ There is no default value so be sure to put all the information in this exact order !
- Rebuild the website

## For informations

It doesn't seems like the file we edit is being overwritten when update occurs.
If it do change, try reapply the commands and if it stills doesn't work, try fix our command or wait for us to patch it.