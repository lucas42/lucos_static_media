FROM httpd:2.4.72-alpine
ARG VERSION
ENV VERSION=$VERSION

RUN echo "Include conf/vhost.conf" >> /usr/local/apache2/conf/httpd.conf
COPY vhost.conf /usr/local/apache2/conf/
COPY _info.json /usr/local/apache2/