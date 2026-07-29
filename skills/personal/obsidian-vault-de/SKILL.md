---
name: obsidian-vault-de
description: Sucht, erstellt und verwaltet Notizen im Obsidian-Vault mit Wikilinks und Index-Notizen. Nutze diesen Skill, wenn Notizen in Obsidian gefunden, angelegt oder organisiert werden sollen.
---

# Obsidian-Vault

## Ort des Vaults

`/mnt/d/Obsidian Vault/AI Research/`

Weitgehend flach auf oberster Ebene.

## Namenskonventionen

- **Index-Notizen**: bündeln verwandte Themen (z. B. `Ralph Wiggum Index.md`, `Skills Index.md`, `RAG Index.md`)
- **Title Case** für alle Notiznamen
- Keine Ordner zur Organisation — nutze stattdessen Links und Index-Notizen

## Verlinkung

- Nutze Obsidians `[[wikilinks]]`-Syntax: `[[Notiztitel]]`
- Notizen verlinken am Ende auf Abhängigkeiten/verwandte Notizen
- Index-Notizen sind schlicht Listen von `[[wikilinks]]`

## Arbeitsabläufe

### Nach Notizen suchen

```bash
# Nach Dateiname suchen
find "/mnt/d/Obsidian Vault/AI Research/" -name "*.md" | grep -i "stichwort"

# Nach Inhalt suchen
grep -rl "stichwort" "/mnt/d/Obsidian Vault/AI Research/" --include="*.md"
```

Oder nutze die Grep-/Glob-Werkzeuge direkt auf dem Vault-Pfad.

### Eine neue Notiz anlegen

1. **Title Case** für den Dateinamen nutzen
2. Den Inhalt als Lerneinheit schreiben (gemäß den Vault-Regeln)
3. Am Ende `[[wikilinks]]` auf verwandte Notizen ergänzen
4. Ist sie Teil einer nummerierten Folge, das hierarchische Nummerierungsschema nutzen

### Verwandte Notizen finden

Suche nach `[[Notiztitel]]` im gesamten Vault, um Rückverweise zu finden:

```bash
grep -rl "\\[\\[Notiztitel\\]\\]" "/mnt/d/Obsidian Vault/AI Research/"
```

### Index-Notizen finden

```bash
find "/mnt/d/Obsidian Vault/AI Research/" -name "*Index*"
```
