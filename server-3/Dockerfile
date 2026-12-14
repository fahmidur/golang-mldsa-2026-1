##
# A simple HTTPS server using openssl s_server
##

FROM ubuntu:26.10

RUN apt-get update
RUN apt-get install -y openssl
RUN openssl version

WORKDIR /opt/server
COPY ./server-3/entrypoint.sh .
ENTRYPOINT ./entrypoint.sh

