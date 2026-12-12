FROM alpine
RUN apk add --no-cache ca-certificates && mkdir -p /www && echo "size probe ok" > /www/index.html
WORKDIR /www
CMD ["httpd", "-f", "-p", "3000", "-h", "/www"]
