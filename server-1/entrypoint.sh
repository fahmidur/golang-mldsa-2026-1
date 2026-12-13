#!/bin/bash 


echo "+--------------------------------"
echo "| Entrypoint "
echo "+--------------------------------"

openssl version

# tail -f /dev/null

openssl req -x509 \
  -newkey ML-DSA-65 \
  -keyout key.pem \
  -out cert.pem \
  -days 365 \
  -nodes \
  -subj "/CN=localhost" 

openssl s_server \
  -accept 443 \
  -cert cert.pem \
  -key key.pem \
  -www \
  -groups X25519


