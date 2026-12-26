#!/bin/sh
set -eu

# 非rootでは /etc/localtime を書き換えられないため、TZ で指定する
export TZ="${TIMEZONE:-Etc/GMT}"
export PROXY_URL="${PROXY_URL:-http://checkip.amazonaws.com}"

echo "TIMEZONE is ${TZ}"
echo "PROXY_URL is ${PROXY_URL}"

# 対象を限定しないと、nginx の変数（$host など）まで置換されてしまう
# shellcheck disable=SC2016
envsubst '${PROXY_URL}' < /etc/nginx/nginx.conf.template > /tmp/nginx.conf

exec nginx -c /tmp/nginx.conf -g 'daemon off;'
