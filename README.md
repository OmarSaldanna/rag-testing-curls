# Scripts de Testing para N8N RAG

Estos scripts permiten a los testers enviar peticiones al sistema N8N RAG para verificar el correcto funcionamiento de sus endpoints.

---

## 1. `subir_pagina.sh`
**Función:**  
Envía un archivo codificado en **Base64** al endpoint fijo `paginas`, dentro de un JSON con el formato requerido por la API.

**Uso:**
```bash
chmod +x subir_pagina.sh
./subir_pagina.sh <ruta_del_archivo>
````

Ejemplo:

```bash
./subir_pagina.sh ensayo_omar.md
```

**Parámetros fijos:**

* Método HTTP: `POST`
* Endpoint: `paginas`
* Timeout: 60 segundos

**Notas:**

* Reemplazar `[api key n8n]` y `[api key de usuario]` en el script.
* Estas claves serán provistas por los administradores del sistema.

---

## 2. `request.sh`

**Función:**
Permite probar **cualquier endpoint** del sistema enviando el contenido de `archivo.json` con el método HTTP deseado.

**Uso:**

```bash
chmod +x request.sh
./request.sh <metodo> <endpoint>
```

Ejemplo:

```bash
./request.sh POST usuarios
```

**Notas:**

* El JSON se toma de `archivo.json` en el mismo directorio.
* Reemplazar `[api key n8n]` en el script con la clave provista por los administradores.

---

## Claves de acceso

* **\[api key n8n]** → Llave de autenticación para N8N.
* **\[api key de usuario]** → Llave personal de cada tester para operaciones autenticadas.
  Estas claves **son confidenciales** y las entregan los administradores del sistema.

---