FROM nginx:alpine
WORKDIR /app

COPY mysite.conf /etc/nginx/conf.d/default.conf

COPY index.html /usr/share/nginx/html/index.html

