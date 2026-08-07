FROM nginx:alpine

LABEL org.opencontainers.image.title="developer-workspace-web"
LABEL org.opencontainers.image.description="Docker practice web server"

ENV APP_ENV=development

COPY site/ /usr/share/nginx/html/

EXPOSE 80