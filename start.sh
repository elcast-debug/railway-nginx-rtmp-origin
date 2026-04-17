#!/usr/bin/env sh
set -eu

RTMP_PORT="${RTMP_PORT:-1935}"
HTTP_PORT="${HTTP_PORT:-8080}"
STREAM_APP="${STREAM_APP:-live}"
STREAM_KEY="${STREAM_KEY:-mystream}"

sed -i "s/__RTMP_PORT__/${RTMP_PORT}/g" /etc/nginx/nginx.conf
sed -i "s/__HTTP_PORT__/${HTTP_PORT}/g" /etc/nginx/conf.d/default.conf
sed -i "s/__STREAM_APP__/${STREAM_APP}/g" /etc/nginx/nginx.conf /etc/nginx/conf.d/default.conf
sed -i "s/__STREAM_KEY__/${STREAM_KEY}/g" /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
