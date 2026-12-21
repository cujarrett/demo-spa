FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:9a88f040000dd1fbee657ba98c5ab6c1fc93a5f6d8c323904ad3af0078165d1b
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
