# README

The idea here is to recreate the issues highlighted in 

https://github.com/golang/go/issues/81199
https://github.com/golang/go/issues/82536

## Design

- We want maximum flexibility on:
  - The program that generates the certificate:
    - OpenSSL (most common)
    - Golang
  - The server program + cryptography stack
  - The client program + cryptography stack

## Scrap

```
server-x/
  - Dockerfile
  - Expose 443 HTTPS
client-x/
  - Some Golang version
  - Dockerfile
```

