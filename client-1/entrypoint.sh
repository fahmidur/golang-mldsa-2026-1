#!/bin/bash 

echo "+--------------------------------"
echo "| Entrypoint | client-1 "
echo "+--------------------------------"

# Toggle for testing
# tail -f /dev/null
# exit 0

echo "PAIRING_NAME=$PAIRING_NAME"
if [ -z "$PAIRING_NAME" ]; then 
  echo "ERROR: missing PAIRING_NAME=$PAIRING_NAME"
  exit 1
fi

mkdir -p /opt/reports/$PAIRING_NAME
INFO_PATH=/opt/reports/$PAIRING_NAME/client_info.txt
echo "Writing client info to: $INFO_PATH"
echo "openssl s_client" > $INFO_PATH
openssl version -a | tee -a $INFO_PATH

# This should be enough time for Server to generate 
# the cert and for the server to boot.
# Alternatively, we can poll for server:443 to be open
sleep 5

# Conduct an HTTP 1.1 request using Bash printf + s_client
# s_client_http1 | tee /opt/reports/$PAIRING_NAME/client.log 

printf 'GET / HTTP/1.1\r\nHost: server\r\nConnection: close\r\n\r\n' | openssl s_client -connect server:443 -tls1_3 -CAfile /opt/shared-1/cert.pem -servername server -quiet -verify_return_error 2>&1 | tee /opt/reports/$PAIRING_NAME/client.log
mystatus=${PIPESTATUS[1]}
echo $mystatus > /opt/reports/$PAIRING_NAME/client_exit.log
