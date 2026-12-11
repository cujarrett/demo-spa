FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:d2bb83827563cc7543b64f5db8eb94d4288331751a4c3abf8d5e6955659f182b
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
