FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:7a098de13059faf7a0d62511ddc7ff0444f6aab29986ec90f84230a6c46d157e
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
