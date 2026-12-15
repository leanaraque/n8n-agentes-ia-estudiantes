# Clase 9 · De una necesidad a un flujo

Miércoles 16/12/2026. Última clase del curso.

## Qué vimos

- **Un método para pensar cualquier automatización, antes de abrir n8n.** Cuatro preguntas:
  1. **¿Qué lo inicia?** Un formulario, un email, una hora del día. En n8n, el disparador.
  2. **¿Qué datos entran?** Lo que necesitas saber para hacer la tarea.
  3. **¿Qué hay que decidir?** Las preguntas de sí o no que hoy te haces tú. En n8n, un IF.
  4. **¿Qué tiene que pasar al final?** Dónde queda registrado y a quién se le avisa.
- **Un problema real, resuelto entre todos:** Carolina recibe pedidos (tóner, vacaciones, equipos) por cualquier lado. Quiere que todo quede anotado y enterarse en el momento solo de lo urgente.
- **Antes de entregar, tres preguntas:** ¿dónde vive?, ¿cómo sé si falló?, ¿cómo lo guardo?
- **La IA**, solo cuando hay texto libre que leer, resumir o clasificar y una regla fija no alcanza.

El método completo, con una plantilla para tu propia tarea: [codigo/metodo_cuatro_preguntas.md](codigo/metodo_cuatro_preguntas.md).

## El flujo: `Solicitudes_Internas_Estudio_Rivas`

| Pregunta | Respuesta | Nodo |
|---|---|---|
| ¿Qué lo inicia? | Alguien completa un formulario de solicitud | `Nueva solicitud` (n8n Form, **On form submission**) |
| ¿Qué datos entran? | Nombre, tipo (Insumos, Vacaciones, Equipos), detalle y si es urgente (Sí o No) | Los cuatro campos del formulario |
| ¿Qué pasa siempre? | Queda anotada en la planilla, como Pendiente | `Registrar solicitud` (Google Sheets, **Append Row**) |
| ¿Qué hay que decidir? | ¿Es urgente? | `¿Es urgente?` (If: `Urgente` es igual a `Sí`) |
| Si es urgente | Carolina recibe un aviso | `Avisar a Carolina` (Telegram) |
| Si no | Nada más: espera en la planilla | `Sin urgencia` (No Operation) |

**La planilla:** `Solicitudes Estudio Rivas`, hoja `Solicitudes`, con las columnas `Fecha`, `Nombre`, `Tipo`, `Detalle`, `Urgente` y `Estado`. Estado lo llena n8n con `Pendiente` y lo cambia Carolina a mano.

**Tres detalles que hacen la diferencia:**
- En el formulario, el **Label** de cada campo es también el nombre del dato: palabras simples (`Nombre`, `Urgente`).
- La planilla va **antes** del IF: todo pedido queda anotado, urgente o no.
- Después de un IF, al arrastrar un dato, n8n escribe el nombre del nodo de donde sale: `{{ $('Registrar solicitud').item.json.Nombre }}`. Se lee "el Nombre que guardó Registrar solicitud".

**Documentación:** [n8n Form Trigger](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.formtrigger/), [Google Sheets](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.googlesheets/), [If](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.if/), [Telegram](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.telegram/), [Executions](https://docs.n8n.io/workflows/executions/) y [dónde puede vivir n8n](https://docs.n8n.io/hosting/).

### Comprobación

| Solicitud | En la planilla | Aviso |
|---|---|---|
| Tomás Ferreyra · Insumos · Urgente: Sí | Fila nueva, Pendiente | Sí, con nombre, tipo y detalle |
| Valeria Méndez · Vacaciones · Urgente: No | Fila nueva, Pendiente | No: termina en `Sin urgencia` |

Las dos solicitudes completas: [codigo/solicitudes_de_prueba.txt](codigo/solicitudes_de_prueba.txt).

## Entregarlo

1. **Publish**, y en `Nueva solicitud` > **Production URL**: esa es la dirección del formulario para tu equipo. Funciona aunque cierres la computadora.
2. **Executions**: cada envío, nodo por nodo, con **Success** o **Error**.
3. Menú de tres puntos > **Download**: el archivo, en tu carpeta.

Las tres preguntas y una lista para entregar: [codigo/entrega_tres_preguntas.md](codigo/entrega_tres_preguntas.md).

## La IA (opcional)

Un **Basic LLM Chain** con el Groq Chat Model (`openai/gpt-oss-20b`) entre la salida true de `¿Es urgente?` y `Avisar a Carolina` resume el pedido en una oración, y el aviso muestra el resumen en lugar del detalle. ¿Vale la pena? Solo si los pedidos son largos o desordenados: cada aviso suma una llamada al modelo. [Documentación del Basic LLM Chain](https://docs.n8n.io/integrations/builtin/cluster-nodes/root-nodes/n8n-nodes-langchain.chainllm/).

## Los respaldos (solo si te perdiste)

El flujo se construye en vivo, desde cero. Estos archivos son para quien se perdió o faltó:

| Carpeta | Qué tiene |
|---|---|
| `pasos/paso-1/` | El formulario y el registro |
| `pasos/paso-2/` | + la decisión, el aviso y `Sin urgencia` |
| `final/` | El paso 2 con notas en el lienzo |
| `opcional-ia/` | El final con el resumen de la IA antes del aviso |

**Al importar**, elige tus credenciales (Google Sheets, Telegram y, en el opcional, Groq), tu planilla, tu hoja y tu Chat ID.

Para importar (n8n Cloud ya no tiene **Import > From URL**):

1. Abre la página del archivo en GitHub, por ejemplo el final:

   ```text
   https://github.com/leanaraque/n8n-agentes-ia-estudiantes/blob/main/clase-09/final/Solicitudes_Internas_Estudio_Rivas.json
   ```

2. Botón **Copy raw file**.
3. En n8n, **Overview** > **Create workflow**. Clic en el lienzo vacío y **Ctrl + V**.
4. Ponle el nombre `Solicitudes_Internas_Estudio_Rivas` y **Ctrl + S**.

## Importante: la cuenta 3 vence el lunes 21/12

Al vencer la prueba de n8n Cloud se borra el espacio. Antes, haz **Download** de todo lo que quieras conservar (este flujo y la Etapa 6) y guárdalo en `Documentos\Estudio Rivas`. Las credenciales no viajan en el archivo: en otra cuenta se eligen de nuevo.

## Para seguir

- Tu tarea, pensada con las cuatro preguntas: [codigo/metodo_cuatro_preguntas.md](codigo/metodo_cuatro_preguntas.md).
- [Plantillas de n8n](https://n8n.io/workflows/): miles de flujos para mirar cómo resolvieron otros algo parecido.
- [Documentación de n8n](https://docs.n8n.io) y su [comunidad](https://community.n8n.io/).

**Opcional:**
1. **Desafío del Módulo 7**, en la plataforma: preparar para un cliente una automatización que recibe consultas de un formulario, las registra en Sheets y avisa al equipo. Es casi el flujo de hoy: úsalo como base.
2. **Etapa 7** del proyecto integrador, en la plataforma.

Gracias por estas nueve clases.
