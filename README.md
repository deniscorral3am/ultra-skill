# /ultra · ultracode bien activado en Claude Code

Una skill de Claude Code para que tu Claude sepa siempre cómo se activa ultracode (los workflows con muchos
subagentes en paralelo) y no te invente comandos:

- Las 3 formas oficiales: la palabra `ultracode` en el prompt, `/effort ultracode` y `claude --effort ultracode`.
- Cómo decirle el tamaño del equipo y los límites reales: 16 agentes a la vez por defecto, hasta 1.000 por ejecución.
- El prompt para montar un equipo de subagentes y 3 usos para tu agencia.
- Al instalarla, guarda la chuleta en tu `~/.claude/CLAUDE.md` para que se acuerde en todas las sesiones.

Hecha por [Denis Corral · Sell Your AI](https://sellyourai.io). Comprobado con la documentación oficial de Claude Code
(code.claude.com/docs, diciembre de 2026).

## Instalación
```bash
git clone https://github.com/deniscorral3am/ultra-skill.git ~/.claude/skills/ultra && bash ~/.claude/skills/ultra/instalar.sh
```
El script hace una copia de tu CLAUDE.md antes de tocarlo y no duplica nada si lo repites. Luego, en Claude Code: `/ultra`.

## Qué hay dentro
- `SKILL.md`: la chuleta, el prompt y los 3 usos.
- `memoria.md`: lo que se guarda en tu CLAUDE.md.
- `instalar.sh`: lo guarda (entre `<!-- ultra-skill:inicio -->` y `<!-- ultra-skill:fin -->`).
