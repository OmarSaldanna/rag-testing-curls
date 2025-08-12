#!/bin/bash

METHOD=$(echo "$1" | tr '[:lower:]' '[:upper:]')
ENDPOINT=$2
JSON_FILE="archivo.json"

curl -X "$METHOD" "https://n8n.sombrasystems.com/webhook-test/$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "RAG-SECRET: [api key n8n]" \
  -d @"$JSON_FILE"
