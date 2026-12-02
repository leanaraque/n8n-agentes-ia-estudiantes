# Clase 6 · Empresas que quieren contratar al estudio

Miércoles 2/12/2026.

## Qué vimos

- Un **lead** es una persona o empresa que puede convertirse en cliente. Su camino: captura, validación, enriquecimiento, score, registro y aviso.
- **Webhook:** una dirección web que recibe datos al instante. La **Test URL** funciona mientras n8n escucha (**Listen for test event**); la **Production URL**, con el workflow publicado.
- **API:** se le pregunta algo a otro sistema (endpoint), con una clave que va en una **credencial** de n8n. Usamos [Hunter.io](https://hunter.io): si no conoce la empresa, responde vacío y el lead sigue.
- **Score explicable:** la IA aplica la tabla de puntos que escribe el estudio y devuelve cada punto por separado.
- **Mini CRM sin duplicados:** Google Sheets con **Append or update row in sheet**, por email.
- La **Etapa 5** del proyecto: `PI_Etapa5_Sistema_Inteligente_Leads`, con 10 nodos y **una sola llamada a la IA por lead**.

## El workflow

| Nodo | Qué hace |
|---|---|
| `Nuevo lead` (Webhook, POST) | Recibe el lead del formulario en la ruta `lead-estudio-rivas` |
| `Normalizar lead` (Edit Fields) | Deja seis datos: `nombre`, `email`, `empresa`, `dominio`, `mensaje`, `fuente` |
| `¿Datos válidos?` (IF) | El email tiene @ y el dominio no está vacío. Si no, va a `Lead para revisar` |
| `Hunter.io - Enriquecer dominio` (Hunter, Domain Search) | Pregunta a Hunter.io por el dominio, con la credencial `Hunter account`. **Only Emails** desactivado y **Limit** 1 |
| `Calcular score con IA` (Basic LLM Chain, `openai/gpt-oss-120b`) | Aplica la tabla de puntos: score, grado, servicio y acción recomendada |
| `Registrar lead en Sheets` | Crea o actualiza la fila del lead en la hoja `Leads Master` |
| `¿Lead hot?`, `Avisar a Valeria` y `Sin aviso` | Si el grado es hot, aviso por Telegram; si no, termina sin aviso |

### La tabla de puntos

| Criterio | Puntos |
|---|---|
| Hunter identificó la empresa | 30 |
| Hunter encontró emails de la empresa | 10 |
| El mensaje pide un servicio del estudio | 30 |
| El mensaje da datos concretos: empleados, locales o una fecha | 15 |
| Pide una reunión, una llamada o una respuesta pronto | 15 |

**hot:** 70 o más · **warm:** de 40 a 69 · **cold:** menos de 40.

## La página de prueba

[Pide tu diagnóstico gratuito](https://leanaraque.github.io/n8n-agentes-ia-estudiantes/formulario/): pega la URL de tu webhook, elige el Lead 1, 2 o 3 y toca **Enviar**. Antes, en n8n, **Listen for test event** (o **Execute workflow**).

## Lo que se copia

| Para | Archivo |
|---|---|
| Los tres leads de prueba (también están en la página) | [codigo/leads_de_prueba.txt](codigo/leads_de_prueba.txt) |
| El prompt del score | [codigo/prompt_score_lead.txt](codigo/prompt_score_lead.txt) |
| El JSON Example del score | [codigo/ejemplo_score_lead.json](codigo/ejemplo_score_lead.json) |
| La primera fila de la hoja `Leads Master` (pégala en A1) | [codigo/encabezados_leads.txt](codigo/encabezados_leads.txt) |
| El mensaje de Telegram para Valeria | [codigo/mensaje_telegram_lead.txt](codigo/mensaje_telegram_lead.txt) |

**El nodo Hunter** llama por ti al endpoint Domain Search de Hunter.io (`https://api.hunter.io/v2/domain-search`). Dos ajustes:

- **Only Emails: desactivado.** Activado, devuelve un ítem por email (varias llamadas a la IA por lead), o ninguno si Hunter no conoce la empresa.
- **Limit: 1.** El plan gratuito permite hasta 10 emails por búsqueda; con 100 responde con error.

**Documentación:** la [API de Hunter.io (Domain Search)](https://hunter.io/api-documentation/v2#domain-search), con todo lo que devuelve, y el [nodo Hunter de n8n](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.hunter/). Si un servicio no tiene nodo en n8n, se usa **HTTP Request** con el endpoint de su documentación. Los modelos de Groq, con sus nombres y límites, están en [console.groq.com/docs/models](https://console.groq.com/docs/models).

## Tu cuenta de Hunter.io

1. Crea una cuenta gratuita en [hunter.io](https://hunter.io) (50 búsquedas por mes).
2. Tu API key está en [hunter.io/api-keys](https://hunter.io/api-keys). Es una contraseña: no la compartas.
3. En n8n, en el nodo Hunter: **Create new credential** y pega tu clave en **API Key**.

Si no pudiste crear la cuenta, usa `test-api-key` como valor: funciona sin cuenta, pero devuelve siempre la misma empresa de ejemplo.

## Los workflows de la clase

| Carpeta | Qué tiene |
|---|---|
| `pasos/paso-1/` | Webhook y `Normalizar lead` |
| `pasos/paso-2/` | + `¿Datos válidos?`, `Lead para revisar` y Hunter.io |
| `pasos/paso-3/` | + el score con IA y el registro en Sheets |
| `pasos/paso-4/` | + `¿Lead hot?`, `Avisar a Valeria` y `Sin aviso` |
| `final/` | El paso 4 con notas en el lienzo |

**Al importar**, elige tus credenciales en cada nodo (Hunter.io, Groq, Google Sheets y Telegram), tu planilla y la hoja `Leads Master` en `Registrar lead en Sheets` y tu Chat ID en `Avisar a Valeria`.

Para importar: en **Overview**, **Create workflow**; menú de tres puntos > **Import** > **From URL**; pega el link y confirma. El final:

```text
https://raw.githubusercontent.com/leanaraque/n8n-agentes-ia-estudiantes/main/clase-06/final/PI_Etapa5_Sistema_Inteligente_Leads.json
```

### Comprobación

| Lead | Hunter | Score y grado | Camino |
|---|---|---|---|
| 1 · Sofía Herrera, Stripe | empresa conocida | 100, hot | planilla y Telegram |
| 2 · Martín Sosa, Café Molino | vacío | 45, warm | planilla y `Sin aviso` |
| 3 · Pedro Gómez | no se consulta | - | `Lead para revisar` |

Si envías dos veces el mismo lead, la fila se actualiza: no se duplica.

## Importante al terminar

Si publicaste el workflow (**Publish**), despublícalo: menú de tres puntos > **Unpublish**. Mientras está publicado, cada lead usa una búsqueda de Hunter y una llamada a Groq.

## Tarea (de 1 a 3 horas)

1. **Desafío del Módulo 5** (sistema de leads con mini CRM), en la plataforma. Para crear o actualizar por email: **Append or update row in sheet**.
2. **Examen del Módulo 5**, en la plataforma.
3. **Export JSON** de `PI_Etapa5_Sistema_Inteligente_Leads` y guárdalo en `Documentos\Estudio Rivas`.
4. Desafío extra: en la salida `Lead para revisar`, reemplaza el No Operation por un aviso de Telegram con el nombre y el mensaje del lead.

## Próxima clase

Miércoles 9/12: el formulario de la web con Lovable, conectado a este mismo webhook. Ese día creas la **cuenta 3** de n8n Cloud (el lunes 7/12): lleva tu `.json` de hoy.
