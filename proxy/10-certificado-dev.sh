#!/bin/sh
# Gera um certificado autoassinado para desenvolvimento, se ainda não existir.
# Executado pela imagem nginx (/docker-entrypoint.d) antes de iniciar o servidor.
# Nomes extras (ex.: IP da máquina na rede) em PROXY_HOSTNAMES="192.168.0.10,superar.local".
set -eu

DIR=/etc/nginx/certs
CRT="$DIR/superar.crt"
KEY="$DIR/superar.key"

if [ -s "$CRT" ] && [ -s "$KEY" ]; then
    echo "certificado: usando $CRT"
    exit 0
fi

SAN="DNS:localhost,IP:127.0.0.1"
for nome in $(echo "${PROXY_HOSTNAMES:-}" | tr ',' ' '); do
    if echo "$nome" | grep -Eq '^[0-9.]+$'; then
        SAN="$SAN,IP:$nome"
    else
        SAN="$SAN,DNS:$nome"
    fi
done

mkdir -p "$DIR"
openssl req -x509 -nodes -newkey rsa:2048 -days 825 \
    -keyout "$KEY" -out "$CRT" \
    -subj "/CN=SuperAr desenvolvimento" \
    -addext "subjectAltName=$SAN" \
    -addext "extendedKeyUsage=serverAuth"
chmod 600 "$KEY"
echo "certificado: gerado $CRT ($SAN)"
