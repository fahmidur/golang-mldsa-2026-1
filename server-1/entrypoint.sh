#!/bin/bash 

set -euo pipefail

echo "+--------------------------------"
echo "| Entrypoint "
echo "+--------------------------------"

echo "PAIRING_NAME=$PAIRING_NAME"
if [ -z "$PAIRING_NAME" ]; then 
  echo "ERROR: missing PAIRING_NAME=$PAIRING_NAME"
  exit 1
fi

mkdir -p /opt/reports/$PAIRING_NAME
INFO_PATH=/opt/reports/$PAIRING_NAME/server_info.txt
echo "Writing server info to: $INFO_PATH"
echo "openssl s_server" > $INFO_PATH
openssl version -a | tee -a $INFO_PATH

cd /opt/shared-1


# Generate a self-signed cert. The client will wait for cert.pem
my_cert_alg="ML-DSA-65"
echo $my_cert_alg > /opt/reports/$PAIRING_NAME/server_cert_alg.txt
openssl req -x509 \
  -newkey $my_cert_alg \
  -keyout key.pem \
  -out cert.pem \
  -days 365 \
  -nodes \
  -subj "/CN=server" \
  -addext "subjectAltName=DNS:server,DNS:localhost,IP:127.0.0.1"


cd /opt/server

openssl s_server \
  -accept 443 \
  -cert /opt/shared-1/cert.pem \
  -key /opt/shared-1/key.pem \
  -www \
  -trace \
  -msgfile /opt/reports/$PAIRING_NAME/server_msg.log \
  -keylogfile /opt/reports/$PAIRING_NAME/server_keys.log \
  -groups X25519


