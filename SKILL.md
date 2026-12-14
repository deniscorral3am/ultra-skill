---
name: ultra
description: Ultracode en Claude Code bien activado - la palabra ultracode en el prompt, /effort ultracode o claude --effort ultracode, el tamaño del equipo, el tope de 16 agentes a la vez, el prompt para montar un equipo de subagentes y 3 usos para una agencia (auditar 100 negocios, montar la web de un cliente, estudiar un nicho). La primera vez guarda la chuleta en tu CLAUDE.md para que Claude se acuerde siempre. Úsala cuando digan /ultra, «ultracode», «cien agentes», «monta un equipo de subagentes», «workflow con muchos agentes» o pregunten cómo se activa ultracode.
---

# /ultra: ultracode bien activado

## Paso 0 · Que no se olvide (la primera vez)
Mira si `~/.claude/CLAUDE.md` ya tiene el bloque `<!-- ultra-skill:inicio -->`. Si no lo tiene, ejecuta:
```bash
bash ~/.claude/skills/ultra/instalar.sh
```
Añade la chuleta de `memoria.md` a `~/.claude/CLAUDE.md` (hace copia antes y no duplica nada). Dile a la persona que
desde ahora cualquier sesión de Claude Code sabe cómo se activa ultracode. Si prefiere no tocar su CLAUDE.md, guarda
el contenido de `memoria.md` en tu memoria.

## La chuleta
- NO existe el comando `/ultracode`. Se activa de 3 formas:
  1. Una tarea: escribir la palabra `ultracode` en el prompt (o «usa un workflow para…»).
  2. Toda la sesión: `/effort ultracode` (quitar con `/effort ultracode off`).
  3. Desde que se abre: `claude --effort ultracode` (esfuerzo xhigh).
- Antes: `claude update`, plan de pago o API, en Pro activar «Dynamic workflows» en `/config`, modelo que admita xhigh.
- Tamaño del equipo: pedirlo en el prompt («monta 100 subagentes…») y/o `/config workflowSizeGuideline=small|medium|large|unrestricted`.
- Límites: 16 agentes a la vez por defecto (menos si hay pocos núcleos); se sube con
  `CLAUDE_CODE_WORKFLOW_MAX_CONCURRENT_AGENTS` (1-256, Claude Code 2.1.269+); máximo 1.000 agentes por ejecución.
- Seguir el trabajo: `/workflows` (Enter entra, `p` pausa, `x` para, `s` lo guarda como comando).
- Gasta bastante más que una conversación normal: probar en pequeño y quitarlo al acabar.
- El prompt para montar un equipo y los 3 usos para la agencia están en `~/.claude/skills/ultra/SKILL.md`.

Nunca digas que existe `/ultracode` ni inventes opciones que no estén aquí. Si algo no cuadra con su versión, mira la
documentación oficial (code.claude.com/docs) antes de contestar.

## Qué hacer cuando la usen
1. Pregunta qué quiere construir o investigar y de qué tamaño (por defecto, empezar en pequeño: 10 en vez de 100).
2. Comprueba la versión (`claude --version`) y si está en Pro, que tenga activado «Dynamic workflows».
3. Dale el prompt de abajo rellenado con su caso, o uno de los 3 usos.
4. Recuérdale: el plan sale antes de lanzar (Yes, run it / View raw script), el progreso en `/workflows`, y quitar el
   modo de sesión con `/effort ultracode off` al terminar.

## El prompt para montar un equipo
```
ultracode: monta un equipo de [100] subagentes para construir [lo que quieres: la web de una clínica dental con reservas, un panel de leads, una app interna…].

Organiza el trabajo en 4 fases:
1. Investigar: varios agentes analizan [la web del cliente / la competencia / los requisitos] y dejan lo que encuentren en investigacion.md.
2. Diseñar: decide la estructura y reparte el trabajo en piezas pequeñas e independientes.
3. Construir: un agente por pieza, cada uno en su propia copia aislada para que no se pisen.
4. Probar: otros agentes revisan cada pieza e intentan romperla. Lo que no pase la revisión se arregla y se vuelve a probar.

Antes de lanzar nada, enséñame el plan con cuántos agentes va a haber en cada fase. Al final dame un resumen de lo construido, qué se ha probado y qué queda pendiente.
```

## 3 usos para tu agencia
### 1 · Auditar 100 negocios de golpe
```
ultracode: en leads.csv tengo [100] negocios con su nombre y su web. Lanza un agente por negocio que:
1. Entre en su web y en sus reseñas de Google.
2. Encuentre las 3 cosas que más clientes le están haciendo perder (no contestar, no tener reservas online, reseñas sin responder, web lenta…), con la prueba de cada una.
3. Escriba un primer mensaje de 4 líneas para el dueño que empiece por lo que pierde, no por lo que vendo.

Después, otro agente revisa cada auditoría y descarta lo que no tenga prueba. Déjame todo en auditorias.csv, ordenado de más a menos oportunidad. No mandes nada a nadie.
```
### 2 · Montar la web de un cliente en una tarde
```
ultracode: monta la web de [negocio] a partir de [su web actual / sus datos]. Un agente para los textos, otro para el SEO, otro para las imágenes, otro para el diseño, otro para el código, otro para las reservas, otro para la velocidad y uno que revise a todos. Cada uno en su copia aislada y, al final, una sola versión probada.
```
### 3 · Estudiar un nicho antes de entrar
```
ultracode: quiero vender soluciones de IA a [nicho] en [ciudad o país]. Investiga en paralelo: los 30 negocios más grandes, qué agencias les venden ya y a qué precio, de qué se quejan sus clientes en las reseñas y qué procesos repiten a mano. Contrasta las fuentes entre sí y descarta lo que no se pueda comprobar. Termina con los 3 problemas por los que me pagarían de 1.000 a 3.000 € al mes y cómo se los auditaría.
```

## Reglas
- No mandar nada a nadie desde un workflow sin el OK de la persona.
- Avisar del consumo: con suscripción cuenta para los límites de sesión y semanales.
