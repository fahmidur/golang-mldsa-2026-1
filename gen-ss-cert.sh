#!/bin/bash

##
# Generate a self-signed cert 
# with OpenSSL.
##

openssl req -x509 \
  -newkey ML-DSA-65 \
  -keyout key.pem \
  -out cert.pem \
  -days 365 \
  -nodes \
  -subj "/CN=localhost" 

