#!/bin/sh

mkdir certificates

if [ $# -gt 1 ]; then
  days=$1
else
  days=365
fi

openssl genrsa -out certificates/key.pem 2048

openssl req -x509 -new -nodes -key certificates/key.pem -sha256 -days $days -out certificates/cert.crt

openssl x509 -in certificates/cert.crt -out certificates/cert.pem

cat certificates/key.pem certificates/cert.pem > certificates/server.pem