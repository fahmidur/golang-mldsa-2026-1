#!/bin/bash 

printf "HEAD / HTTP/1.1\r\nHost: server \r\nConnection: close\r\n\r\n" | opessl s_client -connect server:443 -CAfile /opt/shared-1/cert.pem 

