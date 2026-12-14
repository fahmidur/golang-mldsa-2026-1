#!/bin/bash

echo "+--------------------------------"
echo "| Entrypoint | client-5 "
echo "+--------------------------------"

echo "PAIRING_NAME=$PAIRING_NAME"
if [ -z "$PAIRING_NAME" ]; then 
  echo "ERROR: missing PAIRING_NAME=$PAIRING_NAME"
  exit 1
fi

mkdir -p /opt/reports/$PAIRING_NAME
INFO_PATH=/opt/reports/$PAIRING_NAME/client_info.txt
echo "Writing client info to: $INFO_PATH"
echo "gohttp1 | gotip tlssigalgscert=1" > $INFO_PATH
gotip version | tee -a $INFO_PATH

sleep 5

GODEBUG=tlssigalgscert=1 gotip run /opt/client/gohttp1.go 2>&1 | tee /opt/reports/$PAIRING_NAME/client.log
mystatus=${PIPESTATUS[0]}
echo $mystatus > /opt/reports/$PAIRING_NAME/client_exit.log

