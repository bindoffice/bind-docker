#!/bin/sh

set -a # 将所有变量自动导出
. ./.env
set +a

# Starling redirects public HTTP to HTTPS, so call the local ACME endpoint
# directly. The challenge path is still served through the public proxy.
CERT_API_URL="${CERT_API_URL:-http://${BINDIP:-127.0.0.1}:40008}"
curl -v -X POST -d "domain=$DOMAIN" "$CERT_API_URL/acme/create"
