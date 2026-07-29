#!/usr/bin/env bash
set -euo pipefail

# HINWEIS: Das ist ein reines Entwicklungsskript für Maintainer dieses Repos.
# Es ist kein unterstützter Installer. Änderungen daran — oder Anfragen nach
# Änderungen — werden nicht genehmigt.
#
# Verlinkt alle Skills des Repos in die lokalen Skill-Verzeichnisse, die die
# einzelnen Agenten-Harnesses nutzen:
#   - ~/.claude/skills  — Claude Code
#   - ~/.agents/skills  — Codex und andere Harnesses nach dem Agent-Skills-Standard
# Jeder Eintrag ist ein Symlink in dieses Repo, ein `git pull` genügt also,
# um die installierten Skills aktuell zu halten.

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DESTS=("$HOME/.claude/skills" "$HOME/.agents/skills")

# Die Skills des Repos einmal einsammeln, dann in jedes Ziel verlinken.
#
# Verlinkt werden ausschließlich Skills mit `-de`-Suffix. Das ist der Grund:
# Die Skill-Verzeichnisse der Harnesses sind ein flacher Namensraum, den sich
# dieses Repo mit dem englischen Original teilt. Ein Skill ohne Suffix würde
# den gleichnamigen des Originals überschreiben — der Filter macht diese
# Kollision unmöglich, statt sich darauf zu verlassen, dass gerade nichts
# Unübersetztes im Repo liegt. Übersetzt du einen neuen Skill, bekommt er den
# Suffix und wird damit automatisch mitverlinkt.
names=()
srcs=()
skipped=()
while IFS= read -r -d '' skill_md; do
  src="$(dirname "$skill_md")"
  name="$(basename "$src")"
  case "$name" in
    *-de)
      names+=("$name")
      srcs+=("$src")
      ;;
    *)
      skipped+=("$name")
      ;;
  esac
done < <(find "$REPO/skills" -name SKILL.md -not -path '*/node_modules/*' -print0)

if [ ${#skipped[@]} -gt 0 ]; then
  echo "übersprungen (kein -de-Suffix, würde mit dem englischen Original kollidieren): ${skipped[*]}" >&2
fi

for DEST in "${DESTS[@]}"; do
  # Ist $DEST ein Symlink, der in dieses Repo zeigt, würden wir die Symlinks der
  # einzelnen Skills zurück in den eigenen skills/-Baum schreiben. Das erkennen
  # und abbrechen, statt die Arbeitskopie zu verschmutzen.
  if [ -L "$DEST" ]; then
    resolved="$(readlink -f "$DEST")"
    case "$resolved" in
      "$REPO"|"$REPO"/*)
        echo "Fehler: $DEST ist ein Symlink in dieses Repo ($resolved)." >&2
        echo "Entferne ihn (rm \"$DEST\") und führ das Skript erneut aus; es legt ihn dann als echtes Verzeichnis an." >&2
        exit 1
        ;;
    esac
  fi

  mkdir -p "$DEST"

  for i in "${!names[@]}"; do
    name="${names[$i]}"
    src="${srcs[$i]}"
    target="$DEST/$name"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
      rm -rf "$target"
    fi

    ln -sfn "$src" "$target"
    echo "verlinkt: $name -> $src ($DEST)"
  done
done
