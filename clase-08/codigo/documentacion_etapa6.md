# Etapa 6 · Interfaz low-code conectada al sistema de leads

Completa cada línea con tus datos. Es la consigna 8 de la Etapa 6.

- Herramienta de interfaz: Lovable
- URL de la interfaz publicada: [pega la dirección lovable.app]
- Workflow de n8n: PI_Etapa6_Interfaz_Leads_LowCode
- Webhook del formulario: POST /webhook/lead-estudio-rivas
- Webhook del panel: GET /webhook/panel-estudio-rivas
- Base de datos: Supabase, tabla leads
- Campos que envía el formulario: nombre, apellido, email, telefono, empresa, sitio_web, industria, tamano_empresa, mensaje
- Cómo se evitan los duplicados: la columna email es UNIQUE; un duplicado termina en "Lead ya registrado"
- Qué recibe el panel: nombre, empresa, industria, score, grado, estado y fecha (sin email ni teléfono)
- Dónde están las claves: solo en las credenciales de n8n (Groq, Hunter, Supabase y Telegram); ninguna en la página

## Pruebas realizadas

- [ ] Envío correcto (Lead 1): mensaje verde, fila en Supabase y aviso a Valeria
- [ ] Email inválido (Lead 3): la página no deja enviar; desde la página de respaldo, n8n responde 400
- [ ] Campo obligatorio vacío: la página no deja enviar
- [ ] Lead duplicado (Lead 1 otra vez): mensaje verde, una sola fila y ningún aviso nuevo
- [ ] Panel: muestra el total, los hot y la tabla de los últimos leads

