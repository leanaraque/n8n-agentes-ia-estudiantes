# Cuatro preguntas para pasar de una tarea a una automatización

Antes de abrir n8n, responde en palabras. Si no puedes responder alguna, todavía no es momento de automatizar.

## 1. ¿Qué lo inicia?
Lo que pasa justo antes de que empiece la tarea. Un formulario que alguien completa, un email que llega, una hora del día, una fila nueva en una planilla.
En n8n es el **disparador** (trigger): siempre el primer nodo.

## 2. ¿Qué datos entran?
La información que necesitas para hacer la tarea. Nombre, fecha, monto, tipo de pedido.
Si los datos llegan desordenados, primero se ordenan (un formulario con campos, Edit Fields).

## 3. ¿Qué hay que decidir?
Las preguntas de sí o no que hoy te haces tú. ¿Es urgente? ¿Supera tal monto? ¿Falta algún dato?
En n8n es un **IF**. Cada respuesta tiene su camino, y ninguno queda suelto.

## 4. ¿Qué tiene que pasar al final?
Dónde queda registrado y a quién se le avisa. Una fila en una planilla, un mensaje por Telegram, un email.
Son los nodos de **acción**.

## ¿Y la IA?
Solo cuando hay texto libre que leer, resumir o clasificar, y una regla fija no alcanza. Si un formulario ya pregunta lo que necesitas, no hace falta.

---

## Mi tarea

- La tarea que se repite:
- 1. ¿Qué lo inicia?
- 2. ¿Qué datos entran?
- 3. ¿Qué hay que decidir?
- 4. ¿Qué tiene que pasar al final?
- ¿Hace falta IA? ¿Para qué?

