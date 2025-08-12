#!/bin/bash

# Validar argumento
if [ -z "$1" ]; then
  echo "Uso: $0 <archivo>"
  exit 1
fi

FILE="$1"
BASE64_CONTENT=$(base64 -i "$FILE")
FILENAME=$(basename "$FILE")

# Datos fijos que defines tú
API_KEY="[api key de usuario]"
ID_COLECCION="2"
ENDPOINT="paginas"
URL="https://n8n.sombrasystems.com/webhook-test/$ENDPOINT"

# Crear JSON temporal
JSON_FILE="pagina.json"
cat > "$JSON_FILE" <<EOL
{
  "api_key": "$API_KEY",
  "id_coleccion": "$ID_COLECCION",
  "archivo": "$FILENAME",
  "contenido": "$BASE64_CONTENT"
}
EOL

# Hacer la petición, timeout de un minuto
curl --max-time 600 -X POST "$URL" \
  -H "Content-Type: application/json" \
  -H "RAG-SECRET: [api key n8n]" \
  -d @"$JSON_FILE"

# Opcional: borrar el JSON temporal
rm "$JSON_FILE"

