#!/bin/bash

CRT_DIR="./certs"
STOREPASS="changeit"

for crt in "$CRT_DIR"/*.crt; do
  alias=$(basename $crt .crt)
  keytool -importcert -trustcacerts -alias "$alias" \
    -file "$crt" -cacerts -storepass "$STOREPASS" -noprompt
done
