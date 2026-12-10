FROM nginx:1.29-alpine

COPY src_image/ui/default.conf /etc/nginx/conf.d/default.conf
COPY src_ui/build/web /usr/share/nginx/html/web

EXPOSE 80
