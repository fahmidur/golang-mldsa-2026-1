from ubuntu:26.10

RUN apt-get update
RUN apt-get install openssl

RUN openssl version

RUN apt-get install nginx

ENTRYPOINT ./entrypoint.sh

