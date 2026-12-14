#!/bin/bash 


echo "+--------------------------------"
echo "| Entrypoint "
echo "+--------------------------------"

openssl version

cd /opt/shared-1

# Generate a self-signed cert. The client will wait for cert.pem
openssl req -x509 \
  -newkey ML-DSA-65 \
  -keyout key.pem \
  -out cert.pem \
  -days 365 \
  -nodes \
  -subj "/CN=server" 

cd /opt/server

openssl s_server \
  -accept 443 \
  -cert /opt/shared-1/cert.pem \
  -key /opt/shared-1/key.pem \
  -www \
  -groups X25519


