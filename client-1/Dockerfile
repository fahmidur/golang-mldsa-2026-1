##
# A simple HTTPS server using openssl s_client. 
##

FROM ubuntu:26.10

RUN apt-get update
RUN apt-get install openssl
RUN openssl version

COPY ./tmp/scripts/s_client_webreq.sh /usr/local/bin

