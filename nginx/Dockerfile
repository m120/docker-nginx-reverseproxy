FROM nginx:1.31.0-alpine@sha256:2f07d83bf561b506400dc183b1b2003803e39efbd22451f848adaba14d28c7c7
LABEL org.opencontainers.image.source="https://github.com/m120/docker-nginx-reverseproxy" \
      org.opencontainers.image.licenses="MIT"

# ベースイメージの更新より先に出た Alpine のセキュリティ修正を取り込む
RUN apk upgrade --no-cache

COPY nginx.conf /etc/nginx/nginx.conf.template
COPY run.sh /usr/local/bin/run.sh

USER nginx

EXPOSE 8080 8123

HEALTHCHECK --interval=10s --timeout=3s --start-period=5s \
  CMD wget -q -O /dev/null http://127.0.0.1:8123/ || exit 1

CMD ["/bin/sh", "/usr/local/bin/run.sh"]
