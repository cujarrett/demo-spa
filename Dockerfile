FROM ghcr.io/cujarrett/base-nginx:1.31-alpine@sha256:ac2594b8eaf2bf59ac0e0754d08ca056ee66f8afa744e1b9360887748ee3d589
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
