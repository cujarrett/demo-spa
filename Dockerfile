FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:c9d825e75161819c8cfedc82b1c8c6d466ff418d704b7c178251fb67025ff984
COPY index.html favicon.svg /usr/share/nginx/html/
EXPOSE 80
