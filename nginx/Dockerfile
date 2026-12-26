FROM nginx:1.30.9-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce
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
