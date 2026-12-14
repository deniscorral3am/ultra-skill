## Ultracode en Claude Code (skill ultra, comprobado en la documentación oficial, diciembre de 2026)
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
