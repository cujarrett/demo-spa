FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:e5fceb86de27f215b4ab986b168e7d1602a055e6f54c3b8f65131947638fb56c
COPY index.html favicon.svg /usr/share/nginx/html/
EXPOSE 80
