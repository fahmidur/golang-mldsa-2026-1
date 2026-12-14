FROM golang:1.27.5

RUN go install golang.org/dl/gotip@latest
RUN gotip download
RUN gotip version

WORKDIR /opt/client
COPY ./scripts/gohttp1.go .
COPY ./client-5/entrypoint.sh .
ENTRYPOINT ./entrypoint.sh


