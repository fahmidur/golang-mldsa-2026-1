##
# A simple HTTPS server using openssl s_server
##

FROM debian:trixie

RUN apt-get update
RUN apt-get install -y openssl
RUN openssl version

WORKDIR /opt/server
COPY ./server-1/entrypoint.sh .
ENTRYPOINT ./entrypoint.sh

