# README

The idea here is to recreate the issues highlighted in 

https://github.com/golang/go/issues/81199
https://github.com/golang/go/issues/82536
https://github.com/golang/go/issues/84037

## Scrap

Design:
- I want maximum flexibility on:
  - The program that generates the certificate:
    - OpenSSL (most common)
    - Golang
  - The server program + cryptography stack
  - The client program + cryptography stack

```
server-x/
  - Dockerfile
  - Expose 443 HTTPS
client-x/
  - Some Golang version
  - Dockerfile
```

