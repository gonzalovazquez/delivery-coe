FROM nginx:alpine

LABEL maintainer="UsMakesTwo Delivery CoE"
LABEL description="Delivery Center of Excellence — Sylvan Ethos internal web app"

# Remove default nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy site files
COPY *.html /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Redirect bare / to overview.html
EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://localhost/overview.html || exit 1

CMD ["nginx", "-g", "daemon off;"]
