#!/usr/bin/env bash
# Guarda la chuleta de ultracode en ~/.claude/CLAUDE.md para que Claude Code se acuerde siempre.
# Se puede ejecutar varias veces: sustituye el bloque anterior en vez de duplicarlo.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/CLAUDE.md"
INI="<!-- ultra-skill:inicio -->"
FIN="<!-- ultra-skill:fin -->"
mkdir -p "$HOME/.claude"
touch "$DEST"
cp "$DEST" "$DEST.antes-de-ultra"
if grep -qF "$INI" "$DEST"; then
  sed -i.tmp "/$INI/,/$FIN/d" "$DEST" && rm -f "$DEST.tmp"
fi
[ -s "$DEST" ] && perl -0pi -e 's/\s+\z/\n/' "$DEST"
{
  [ -s "$DEST" ] && printf '\n'
  echo "$INI"
  cat "$DIR/memoria.md"
  echo "$FIN"
} >> "$DEST"
echo "Listo: la chuleta de ultracode está en $DEST (copia del anterior en $DEST.antes-de-ultra)."
