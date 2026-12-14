##
# A simple HTTPS server using openssl s_client. 
##

FROM ubuntu:26.10

RUN apt-get update
RUN apt-get install openssl
RUN openssl version

COPY ./scripts/s_client_http1 /usr/local/bin

WORKDIR /opt/client
COPY ./client-0/entrypoint.sh .
ENTRYPOINT ./entrypoint.sh

