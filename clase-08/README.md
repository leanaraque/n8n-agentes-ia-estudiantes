# Clase 8 · La base de datos y el panel de Valeria

Lunes 14/12/2026.

## Qué vimos

- **Datos temporales y persistentes:** lo que pasa por n8n vive mientras dura la ejecución; lo que se guarda en una base de datos queda.
- **Supabase:** una base de datos **Postgres** en la nube, con plan gratuito. Tiene **tablas**, como una planilla, pero con **reglas**: cada columna tiene un tipo y puede tener restricciones.
- **Sin duplicados por una regla de la tabla:** la columna `email` es **UNIQUE**. Si el mismo email llega dos veces, Supabase rechaza la fila; en n8n ese error sale por la salida **Error** del nodo y termina en `Lead ya registrado`, sin un segundo aviso a Valeria.
- **Quién lee y escribe qué:** la **clave secreta** de Supabase la usa solo n8n: en n8n Cloud se conecta con **OAuth2** (como Google) y n8n la pide por su cuenta. La página nunca habla con Supabase: le pide los datos a n8n con un **GET**, y n8n responde siete datos por lead, **sin email ni teléfono**.
- La **Etapa 6** del proyecto, completa (consignas 4 a 8): `PI_Etapa6_Interfaz_Leads_LowCode`.

**Documentación:** [Supabase](https://supabase.com/docs/guides/getting-started), sus [tablas](https://supabase.com/docs/guides/database/tables), sus [claves](https://supabase.com/docs/guides/api/api-keys), la [Data API y sus permisos](https://supabase.com/docs/guides/database/data-api), la [seguridad por filas (RLS)](https://supabase.com/docs/guides/database/postgres/row-level-security) y el [plan gratuito](https://supabase.com/pricing); en n8n, el [nodo Supabase](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.supabase/), su [credencial](https://docs.n8n.io/integrations/builtin/credentials/supabase/) y el [manejo de errores](https://docs.n8n.io/flow-logic/error-handling/).

## La tabla `leads` en Supabase

1. En [supabase.com](https://supabase.com), **New project**: nombre `estudio-rivas`, una contraseña generada (guárdala), región **Americas**. En **Data access**: **Enable Data API** marcada (n8n usa esa API), **Grant API access to new tables automatically** desmarcada (el permiso lo da el script, solo a la clave secreta de n8n) y **Enable RLS on new tables automatically** marcada (seguridad por filas). **Postgres Type**: Postgres (Default).
2. **SQL Editor**: pega [codigo/crear_tabla_leads.sql](codigo/crear_tabla_leads.sql) (botón **Copy raw file**) y **Run**. Tiene que decir `Success. No rows returned`. La línea `grant` le da permiso a la API solo al rol de la clave secreta (`service_role`); sin ella, n8n recibe `permission denied for table leads`.
3. **Table Editor** > `leads`: 14 columnas, sin filas.
4. En n8n, en cada nodo Supabase: **Authentication** `OAuth2` > **Create new credential** > **Connect my account** > en Supabase, **Selected projects only** > `estudio-rivas` > **Authorize n8n Cloud**. Después, **Project Name or ID**: `estudio-rivas`. Alternativa sin OAuth2: **Authentication** `Secret Key`, con la **Project URL** (**Project Settings** > **Data API**) en **Host** y la **Secret key** `sb_secret_...` (**Project Settings** > **API Keys**). Esa clave nunca va en una página ni en un chat.

## El workflow

El mismo de la Clase 7. Cambia esto:

| Nodo | Qué cambia |
|---|---|
| `Registrar lead en Sheets` | Sale: ahora registra Supabase. La planilla queda como historial |
| `Registrar lead en Supabase` (Supabase, **Create a row**, nuevo) | Entre `Calcular score con IA` y `¿Lead hot?`. OAuth2, proyecto `estudio-rivas`, tabla `leads`, once columnas ([codigo/columnas_supabase.txt](codigo/columnas_supabase.txt)). **Settings** > **On Error**: `Continue (using error output)` |
| `Lead ya registrado` (No Operation, nuevo) | En la salida **Error** de `Registrar lead en Supabase` |
| `¿Lead hot?` (If) | Lee `{{ $json.grade }}`: la fila que devolvió Supabase |
| `Pedido del panel` (Webhook, nuevo) | **GET**, ruta `panel-estudio-rivas`, **Respond:** `Using 'Respond to Webhook' Node` |
| `Leer leads` (Supabase, **Get many rows**, nuevo) | Tabla `leads`, límite 50, **Order By** `created_at.desc` |
| `Datos para el panel` (Edit Fields, nuevo) | Siete datos: nombre, empresa, industria, score, grado, estado y fecha ([codigo/campos_panel.txt](codigo/campos_panel.txt)) |
| `Responder al panel` (Respond to Webhook, nuevo) | **Respond With:** `All Incoming Items` |

**Dos disparadores en un mismo workflow.** `Nuevo lead` y `Pedido del panel` funcionan los dos, cada uno por su lado: cada pedido empieza su propia ejecución y solo corre los nodos conectados después de su disparador. En el editor, **Execute workflow** tiene una flecha para elegir cuál probar. **Publish** y **Unpublish** valen para los dos: si despublicas, también se apaga el panel. En un proyecto real conviene muchas veces separarlos en dos workflows (cada uno se publica, falla y guarda su historial por su lado); acá van juntos porque la Etapa 6 es una sola entrega. Para separarlo: copia los cuatro nodos del panel a un workflow nuevo, elige la credencial y el proyecto, y bórralos del original; con la misma ruta, Lovable no cambia.

## El panel en Lovable

1. Copia el prompt: [codigo/prompt_lovable_panel.txt](codigo/prompt_lovable_panel.txt) (botón **Copy raw file**).
2. Pégalo en el chat de tu proyecto de Lovable de la Clase 7.
3. Busca `PEGA_AQUI_TU_URL_DEL_PANEL`, haz doble clic sobre esa palabra y pega la **Test URL** de `Pedido del panel`. Envíalo.
4. Para probar: en n8n, `Pedido del panel` > **Listen for test event**; en Lovable, **Panel de leads** > **Actualizar**.

Si no tienes el proyecto de la Clase 7, primero envía [codigo/prompt_lovable_formulario.txt](codigo/prompt_lovable_formulario.txt) con la Test URL de `Nuevo lead`, y después el del panel. El plan gratuito da **5 créditos por día**.

## Las páginas de respaldo

- [Pide tu diagnóstico gratuito (JSON)](https://leanaraque.github.io/n8n-agentes-ia-estudiantes/formulario-json/): envía el mismo JSON que el formulario de Lovable.
- [Panel de leads](https://leanaraque.github.io/n8n-agentes-ia-estudiantes/panel/): pega la URL de `Pedido del panel` y **Actualizar**. Hace el mismo pedido que el panel de Lovable.

## Lo que se copia

| Para | Archivo |
|---|---|
| La tabla `leads` (en el SQL Editor de Supabase) | [codigo/crear_tabla_leads.sql](codigo/crear_tabla_leads.sql) |
| Las columnas y valores de `Registrar lead en Supabase` | [codigo/columnas_supabase.txt](codigo/columnas_supabase.txt) |
| Los campos de `Datos para el panel` | [codigo/campos_panel.txt](codigo/campos_panel.txt) |
| Un ejemplo de lo que responde el panel | [codigo/ejemplo_respuesta_panel.json](codigo/ejemplo_respuesta_panel.json) |
| El prompt del panel para Lovable | [codigo/prompt_lovable_panel.txt](codigo/prompt_lovable_panel.txt) |
| El prompt del formulario (si no lo tienes de la Clase 7) | [codigo/prompt_lovable_formulario.txt](codigo/prompt_lovable_formulario.txt) |
| Los tres leads de prueba | [codigo/leads_de_prueba.txt](codigo/leads_de_prueba.txt) |
| La documentación de la Etapa 6, para completar | [codigo/documentacion_etapa6.md](codigo/documentacion_etapa6.md) |

## Los workflows de la clase

| Carpeta | Qué tiene |
|---|---|
| `pasos/paso-1/` | Supabase en lugar de Sheets, con su salida de error en `Lead ya registrado` |
| `pasos/paso-2/` | + el webhook del panel con sus cuatro nodos |
| `final/` | El paso 2 con notas en el lienzo |

**Al importar**, elige tus credenciales en cada nodo (Hunter.io, Groq, Telegram y Supabase), el proyecto `estudio-rivas` y la tabla `leads` en los dos nodos Supabase y tu Chat ID en `Avisar a Valeria`.

Para importar (n8n Cloud ya no tiene **Import > From URL**):

1. Abre la página del archivo en GitHub, por ejemplo el final:

   ```text
   https://github.com/leanaraque/n8n-agentes-ia-estudiantes/blob/main/clase-08/final/PI_Etapa6_Interfaz_Leads_LowCode.json
   ```

2. Botón **Copy raw file** (arriba a la derecha del contenido).
3. En n8n, **Overview** > **Create workflow**. Haz clic en el lienzo vacío y **Ctrl + V**.
4. Pegar trae los nodos, no el nombre: haz clic en el nombre del workflow, pega `PI_Etapa6_Interfaz_Leads_LowCode` y **Ctrl + S**.

Si tienes tu propio `.json`: menú de tres puntos > **Import** > **From file**.

### Comprobación

| Envío | Lo que ve la persona | En la tabla `leads` | Aviso |
|---|---|---|---|
| Lead 1 · Sofía Herrera | Verde, 200 | Fila nueva: 100, hot | Sí, con el teléfono |
| Lead 1 otra vez | Verde, 200 | Nada nuevo: termina en `Lead ya registrado` | No |
| Lead 2 · Martín Sosa | Verde, 200 | Fila nueva: 45, warm | No |
| Lead 3 · Pedro Gómez | Rojo, 400 | Nada | No |

El panel, después de esos envíos: **2** leads, **1** hot, score promedio **73**, Martín arriba (es el más nuevo) y Sofía abajo.

## Importante al terminar

Si publicaste el workflow (**Publish**), despublícalo: menú de tres puntos > **Unpublish**. Mientras está publicado, cada lead usa una búsqueda de Hunter y una llamada a Groq. El proyecto de Supabase gratuito se pausa solo después de una semana sin uso; se reactiva desde su panel.

## Tarea (de 1 a 3 horas)

1. Completa [codigo/documentacion_etapa6.md](codigo/documentacion_etapa6.md) con tus datos (consigna 8).
2. **Examen del Módulo 6**, en la plataforma.
3. **Export JSON** de `PI_Etapa6_Interfaz_Leads_LowCode` y guárdalo en `Documentos\Estudio Rivas`.
4. Si no lo hiciste: **Desafío del Módulo 6** (asistente de ideas para redes), guardando cada post en una tabla de Supabase con un nodo **Create a row**.
5. Prepara **2 minutos** para el miércoles: el problema, una demo y una decisión que tomaste.
6. Desafío extra: **Header Auth** en `Nuevo lead` (ver la tarea de la Clase 7).

## Próxima clase

Miércoles 16/12, la última: le entregamos el sistema a Carolina. Dónde vive, cómo se cuida y cómo se presenta. Cada uno muestra su proyecto en 2 minutos.
