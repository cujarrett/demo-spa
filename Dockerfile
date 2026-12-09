FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:d8be28643b987317bcb9fca4526dd5cd48a4d11db991f88a6c4b6f52873c0837
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
