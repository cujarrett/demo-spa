FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:563dfaa703575ce4b618270faed56751d25d38ce381e3287fd06dd1abdc4d3d0
COPY index.html favicon.svg /usr/share/nginx/html/
EXPOSE 80
