FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:1fa7cbd5a4242c3075764af0c5e6bc13a494a70845d8a873b7569a5df25bd7fe
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
