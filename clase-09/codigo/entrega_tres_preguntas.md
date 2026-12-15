# Antes de entregar una automatización: tres preguntas

## 1. ¿Dónde vive?
- **n8n Cloud** (lo que usamos): n8n se encarga del servidor. Pagas un plan; la prueba gratuita dura 14 días y al vencer se borra el espacio.
- **Servidor propio** (una VPS con Docker, o una computadora de la empresa): no pagas el plan, pero alguien tiene que instalarlo, actualizarlo y hacer copias de seguridad.
- Para empezar en un trabajo real: n8n Cloud o la persona de sistemas de la empresa.

## 2. ¿Cómo sé si falló?
- **Executions** (menú de la izquierda): cada ejecución, con su estado (Success o Error) y lo que pasó en cada nodo.
- Revisarlo los primeros días. Después, una alerta: un Error Workflow que te avise por Telegram (Módulo 7).

## 3. ¿Cómo lo guardo?
- Menú de tres puntos > **Download** (Export JSON) y guardarlo en una carpeta propia.
- Para volver a usarlo: **Import from File**, y elegir otra vez las credenciales en cada nodo (no viajan dentro del archivo).

## Lista para entregar
- [ ] Probado con un caso que sí y uno que no.
- [ ] Ninguna salida suelta: cada camino termina en un nodo con nombre.
- [ ] Publicado (Publish) y con la dirección de producción compartida.
- [ ] Exportado y guardado.
- [ ] Una nota para quien lo use: qué hace, qué no hace y a quién avisar si falla.

