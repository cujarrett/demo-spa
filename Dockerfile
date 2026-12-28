FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:d08965f1632e386430eb32a87e3a60f05bcc468003a034158b93189c4fa5f4df
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
