# Clase 7 · El formulario de la web

Miércoles 9/12/2026.

## Qué vimos

- **No-code y low-code:** no-code es todo visual, sin ver ni tocar código (por ejemplo, Google Forms). Low-code es piezas visuales listas y código cuando hace falta: **n8n es low-code** (nodos, y expresiones o el nodo Code si hace falta). [Lovable](https://lovable.dev), [v0](https://v0.app) y [Replit](https://replit.com) también: una IA escribe el código de la página a partir de una descripción en texto.
- **Las cinco capas de una solución:** interfaz (Lovable), entrada (webhook), workflow (validar, Hunter, IA), almacenamiento (Sheets; Supabase en la Clase 8) y salida (respuesta y aviso). **La interfaz muestra, n8n decide.**
- **Respond to Webhook:** n8n le responde al formulario apenas valida, con un código (**200** todo bien, **400** faltan datos) y un JSON con `status` y `message`. Después, el lead sigue su camino.
- **CORS:** antes de enviar datos a otra dirección, el navegador pide permiso. n8n Cloud ya lo da; si ves `Failed to fetch`, revisa la URL.
- **La URL del webhook queda a la vista** en el navegador. Lo que protege es que n8n valida cada envío; nunca pongas la clave de un servicio en una página.
- La **Etapa 6** del proyecto, consignas 1 a 3: `PI_Etapa6_Interfaz_Leads_LowCode`.

## El workflow

Es una copia de la Etapa 5 (menú de tres puntos > **Duplicate**). Cambia esto:

| Nodo | Qué cambia |
|---|---|
| `Nuevo lead` (Webhook, POST) | **Respond:** `Using 'Respond to Webhook' Node`. La ruta sigue siendo `lead-estudio-rivas` |
| `Normalizar lead` (Edit Fields) | Suma `apellido`, `telefono`, `industria` y `tamano_empresa`; `fuente` pasa a `formulario_lovable` |
| `Responder lead recibido` (Respond to Webhook, nuevo) | En la salida **true** de `¿Datos válidos?`, antes de Hunter: JSON con un gracias y el nombre. Código 200 |
| `Responder datos incompletos` (Respond to Webhook, nuevo) | En la salida **false**, en lugar de `Lead para revisar`: JSON con qué corregir. Código 400 |
| `Avisar a Valeria` (Telegram) | El mensaje suma el apellido y el teléfono |

Hunter.io, el score con IA, `Leads Master` y el resto no cambian. La planilla sigue con sus columnas: los datos nuevos van a Supabase en la Clase 8.

**Documentación:** [Respond to Webhook](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.respondtowebhook/), [Webhook](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/), [CORS (MDN)](https://developer.mozilla.org/es/docs/Web/HTTP/Guides/CORS), [Lovable](https://docs.lovable.dev) y sus [planes y créditos](https://docs.lovable.dev/introduction/plans-and-credits).

## El formulario en Lovable

1. Copia el prompt: [codigo/prompt_lovable.txt](codigo/prompt_lovable.txt) (botón **Copy raw file**).
2. En [lovable.dev](https://lovable.dev), pégalo en la caja de la pantalla de inicio.
3. Busca `PEGA_AQUI_TU_TEST_URL`, haz doble clic sobre esa palabra y pega tu **Test URL** (la del nodo `Nuevo lead`).
4. Envíalo. Si Lovable ofrece **Lovable Cloud** o Supabase: no, hoy solo la página.
5. Para probar: en n8n, **Execute workflow**; en la vista previa de Lovable, completa el Lead 1 y **Enviar**.

El plan gratuito de Lovable da **5 créditos por día** (se renuevan a las 21:00 de Argentina) y cada mensaje gasta créditos: un solo pedido completo, y la URL dentro del prompt antes de enviarlo.

**Para pasar a producción:** en n8n, **Publish** y copia la **Production URL**; en Lovable envía `Cambia el valor de WEBHOOK_URL por esta URL y no cambies nada más: ` seguido de tu URL (un crédito), y después **Publish** en Lovable. Al terminar, **Unpublish** en n8n.

## La página de respaldo

[Pide tu diagnóstico gratuito (JSON)](https://leanaraque.github.io/n8n-agentes-ia-estudiantes/formulario-json/) envía exactamente el mismo JSON que el formulario de Lovable y muestra la respuesta de n8n. No valida nada a propósito, para que el Lead 3 llegue a n8n. Si te quedas sin créditos en Lovable, es tu formulario.

## Lo que se copia

| Para | Archivo |
|---|---|
| El prompt para Lovable | [codigo/prompt_lovable.txt](codigo/prompt_lovable.txt) |
| Los tres leads de prueba, con los nueve datos | [codigo/leads_de_prueba.txt](codigo/leads_de_prueba.txt) |
| Un ejemplo del JSON que envía el formulario | [codigo/ejemplo_json_lead.json](codigo/ejemplo_json_lead.json) |
| La respuesta de `Responder lead recibido` (en **Expression**) | [codigo/respuesta_lead_recibido.json](codigo/respuesta_lead_recibido.json) |
| La respuesta de `Responder datos incompletos` | [codigo/respuesta_datos_incompletos.json](codigo/respuesta_datos_incompletos.json) |
| El mensaje de Telegram para Valeria | [codigo/mensaje_telegram_lead.txt](codigo/mensaje_telegram_lead.txt) |

## Los workflows de la clase

| Carpeta | Qué tiene |
|---|---|
| `pasos/paso-1/` | La copia de la Etapa 5 con `Normalizar lead` de diez datos |
| `pasos/paso-2/` | + los dos Respond to Webhook y el mensaje de Telegram con el teléfono |
| `final/` | El paso 2 con notas en el lienzo |

**Al importar**, elige tus credenciales en cada nodo (Hunter.io, Groq, Google Sheets y Telegram), tu planilla y la hoja `Leads Master` en `Registrar lead en Sheets` y tu Chat ID en `Avisar a Valeria`. Si la Etapa 5 está publicada, despublícala: las dos usan la misma ruta.

Para importar (n8n Cloud ya no tiene **Import > From URL**):

1. Abre la página del archivo en GitHub, por ejemplo el final:

   ```text
   https://github.com/leanaraque/n8n-agentes-ia-estudiantes/blob/main/clase-07/final/PI_Etapa6_Interfaz_Leads_LowCode.json
   ```

2. Botón **Copy raw file** (arriba a la derecha del contenido).
3. En n8n, **Overview** > **Create workflow**. Haz clic en el lienzo vacío y **Ctrl + V**.
4. Pegar trae los nodos, no el nombre: haz clic en el nombre del workflow, pega `PI_Etapa6_Interfaz_Leads_LowCode` y **Ctrl + S**.

Si tienes tu propio `.json`: menú de tres puntos > **Import** > **From file**.

### Comprobación

| Lead | Lo que ve la persona | Después |
|---|---|---|
| 1 · Sofía Herrera, Stripe | Verde, 200: "Gracias, Sofía. Recibimos tu pedido: Valeria te escribe en el día." | 100, hot: planilla y aviso con el teléfono |
| 2 · Martín Sosa, Café Molino | Verde, 200: "Gracias, Martín. ..." | 45, warm: planilla, sin aviso |
| 3 · Pedro Gómez | Rojo, 400: "Revisa tu email y el sitio web de tu empresa: faltan o no son válidos." | Nada más |

En Lovable, el Lead 3 no se puede enviar: el botón queda deshabilitado con un email sin @. La página valida para ayudar a la persona; n8n valida para proteger el sistema.

## Importante al terminar

Si publicaste el workflow (**Publish**), despublícalo: menú de tres puntos > **Unpublish**. Mientras está publicado, cada lead usa una búsqueda de Hunter y una llamada a Groq. Guarda la dirección de tu proyecto de Lovable: en la Clase 8 le agregamos el panel de Valeria.

## Tarea (de 1 a 3 horas)

1. **Desafío del Módulo 6** (asistente de ideas para redes sociales), en la plataforma: formulario en Lovable, webhook, IA y la respuesta en la página. Para devolver el post a la página, un **Respond to Webhook** al final, después de la IA. Supabase es opcional hasta la Clase 8.
2. **Export JSON** de `PI_Etapa6_Interfaz_Leads_LowCode` y guárdalo en `Documentos\Estudio Rivas`.
3. Desafío extra: en `Nuevo lead`, **Authentication** > **Header Auth** con una credencial (nombre `X-Clave-Formulario` y un valor inventado), y pídele a Lovable que envíe ese encabezado. Desde la página de respaldo, sin el encabezado, n8n responde **403**.

El examen del Módulo 6 se hace después de la Clase 8.

## Próxima clase

Lunes 14/12: los leads se guardan en Supabase, una base de datos, y Valeria tiene su panel en la página de Lovable.
