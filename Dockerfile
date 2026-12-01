# Static partner preview: nginx serves the repo root (no build step).
FROM nginx:1.27-alpine

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html
RUN find /usr/share/nginx/html -type f -exec chmod 644 {} \;

EXPOSE 80