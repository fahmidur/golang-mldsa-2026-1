# README

The idea here is to recreate the issues highlighted in 

https://github.com/golang/go/issues/81199
https://github.com/golang/go/issues/82536
https://github.com/golang/go/issues/84037

Design:
- We want maximum flexibility on:
  - The program that generates the certificate:
    - OpenSSL (most common)
    - Golang
  - The server program + cryptography stack
  - The client program + cryptography stack

We can get away with Docker/Podman intead of Vagrant because we won't be needing to test FIPS/non-FIPS related issues.
I don't think we need to do FIPS/non-FIPS host-guest combinations (yet).

## Scrap

```
server-x/
  - Dockerfile
  - Expose 443 HTTPS
client-x/
  - Some Golang version
  - Dockerfile
```

