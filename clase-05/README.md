# Clase 5 · La bandeja de Carolina

Lunes 30/11/2026.

## Qué vimos

- El workflow sale del lienzo: lee emails reales de **Gmail** y actúa en **Google Sheets**, **Telegram**, **Gmail** y **Google Calendar**.
- **Polling** (n8n revisa Gmail cada minuto) frente a **webhook** (el otro sistema avisa a n8n; lo usamos en la Clase 6).
- Conectar cuentas con **Sign in with Google**, filtrar solo los emails del estudio, **borradores que revisa una persona** y cuotas de las APIs.
- La **Etapa 4** del proyecto: `PI_Etapa4_Centro_Inteligente_Emails`, con 10 nodos y **una sola llamada a la IA por email**.

## El workflow

| Nodo | Qué hace |
|---|---|
| `Nuevo email del estudio` (Gmail Trigger) | Cada minuto busca emails con "Estudio Rivas" en el asunto |
| `Datos del email` (Edit Fields) | Deja cinco datos: `messageId`, `threadId`, `remitente`, `asunto`, `cuerpo` |
| `Clasificar email con IA` (Basic LLM Chain, `openai/gpt-oss-120b`) | En una sola respuesta: categoría, prioridad, resumen, borrador y reunión |
| `Registrar en Sheets` | Una fila por email en la hoja `EmailLog` |
| `¿Avisar al equipo?` y `Avisar por Telegram` | Si es URGENTE, de prioridad alta o necesita revisión humana |
| `¿Responder?` y `Crear borrador en Gmail` | Si requiere respuesta: borrador en el mismo hilo, **sin enviarlo** |
| `¿Hay reunión?` y `Crear evento en Calendar` | Si el email trae fecha y hora concretas |

## Lo que se copia

| Para | Archivo |
|---|---|
| Los tres emails que te envías a ti mismo | [codigo/emails_de_prueba.txt](codigo/emails_de_prueba.txt) |
| El prompt del agente | [codigo/prompt_clasificar_email.txt](codigo/prompt_clasificar_email.txt) |
| El JSON Example del agente | [codigo/ejemplo_clasificar_email.json](codigo/ejemplo_clasificar_email.json) |
| La primera fila de la hoja `EmailLog` (pégala en A1) | [codigo/encabezados_emaillog.txt](codigo/encabezados_emaillog.txt) |
| El texto del mensaje de Telegram | [codigo/mensaje_telegram.txt](codigo/mensaje_telegram.txt) |

**Search** del Gmail Trigger: `subject:"Estudio Rivas"`.

## Tu bot de Telegram

1. En Telegram, `@BotFather` > `/newbot` > un nombre y un usuario que termine en `bot`.
2. Copia el **token**: es una contraseña, no lo compartas.
3. Abre tu bot y toca **Start**.
4. Tu **Chat ID**: abre `https://api.telegram.org/botTU_TOKEN/getUpdates` (con tu token) y copia el número que sigue a `"chat":{"id":`.

## Los workflows de la clase

| Carpeta | Qué tiene |
|---|---|
| `pasos/paso-1/` | Gmail Trigger y `Datos del email` |
| `pasos/paso-2/` | + `Clasificar email con IA` |
| `pasos/paso-3/` | + `Registrar en Sheets` |
| `pasos/paso-4/` | + aviso por Telegram |
| `pasos/paso-5/` | + borrador en Gmail |
| `pasos/paso-6/` | + evento en Calendar |
| `final/` | El paso 6 con notas en el lienzo |

**Al importar**, elige tus credenciales en cada nodo (Gmail, Groq, Google Sheets, Telegram y Google Calendar), tu planilla y hoja en `Registrar en Sheets` y tu Chat ID en `Avisar por Telegram`. Revisa también **Settings** > **Timezone** del workflow.

Para importar: en **Overview**, **Create workflow**; menú de tres puntos > **Import** > **From URL**; pega el link y confirma. El final:

```text
https://raw.githubusercontent.com/leanaraque/n8n-agentes-ia-estudiantes/main/clase-05/final/PI_Etapa4_Centro_Inteligente_Emails.json
```

### Comprobación

| Email | Planilla | Telegram | Borrador | Calendar |
|---|---|---|---|---|
| 1 · Intimación de ARCA | URGENTE, alta | sí | sí | no |
| 2 · Reunión del taller | REUNION, media | no | sí | jueves 3/12, de 10:00 a 11:00 |
| 3 · Boletín impositivo | INFORMATIVO, baja | no | no | no |

Cada ejecución manual vuelve a procesar el último email: es normal ver filas repetidas en la planilla.

## Importante al terminar

Si publicaste el workflow (**Publish**), despublícalo: menú de tres puntos > **Unpublish**. Mientras está publicado revisa tu Gmail cada minuto y cada email del estudio usa una llamada a Groq.

## Tarea (de 1 a 3 horas)

1. **Desafío del Módulo 4** (bandeja inteligente de atención), en la plataforma. Para no procesar dos veces un email: un nodo Google Sheets con **Get row(s) in sheet** que busque el Message ID, y un IF.
2. **Examen del Módulo 4**, en la plataforma.
3. **Export JSON** de `PI_Etapa4_Centro_Inteligente_Emails` y guárdalo en `Documentos\Estudio Rivas`.

## Próxima clase

Miércoles 2/12: empresas que quieren contratar al estudio. Los leads llegan por un webhook, se enriquecen, reciben un puntaje y se registran.
