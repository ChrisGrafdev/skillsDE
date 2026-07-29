#!/usr/bin/env bash
# Reproduktions-Schleife mit Mensch in der Schleife (Human-in-the-loop).
# Kopiere diese Datei, passe die Schritte unten an und führe sie aus.
# Der Agent führt das Skript aus; der Nutzer folgt den Aufforderungen im Terminal.
#
# Aufruf:
#   bash hitl-loop.template.sh
#
# Zwei Helfer:
#   step "<Anweisung>"            → Anweisung anzeigen, auf Enter warten
#   capture VAR "<Frage>"         → Frage anzeigen, Antwort in VAR einlesen
#
# Am Ende werden die erfassten Werte als KEY=VALUE ausgegeben, damit der Agent sie parsen kann.

set -euo pipefail

step() {
  printf '\n>>> %s\n' "$1"
  read -r -p "    [Enter, wenn erledigt] " _
}

capture() {
  local var="$1" question="$2" answer
  printf '\n>>> %s\n' "$question"
  read -r -p "    > " answer
  printf -v "$var" '%s' "$answer"
}

# --- ab hier anpassen ---------------------------------------------------

step "Öffne die App unter http://localhost:3000 und melde dich an."

capture ERRORED "Klick auf den Button 'Export'. Kam ein Fehler? (j/n)"

capture ERROR_MSG "Füge die Fehlermeldung ein (oder 'keine'):"

# --- bis hier anpassen --------------------------------------------------

printf '\n--- Erfasst ---\n'
printf 'ERRORED=%s\n' "$ERRORED"
printf 'ERROR_MSG=%s\n' "$ERROR_MSG"
