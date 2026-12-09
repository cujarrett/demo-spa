FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:8fa6c60f97006b537ae2994e7590f1338ef69a3f2d09d04c9d399f2268e13375
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
