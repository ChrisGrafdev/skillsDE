---
name: git-guardrails-claude-code-de
description: Richtet Claude-Code-Hooks ein, die gefährliche git-Befehle (push, reset --hard, clean, branch -D usw.) vor der Ausführung blockieren. Nutze diesen Skill, wenn zerstörerische git-Operationen verhindert, git-Sicherheits-Hooks ergänzt oder git push/reset in Claude Code blockiert werden sollen.
---

# Git-Leitplanken einrichten

Richtet einen PreToolUse-Hook ein, der gefährliche git-Befehle abfängt und blockiert, bevor Claude sie ausführt.

## Was blockiert wird

- `git push` (alle Varianten, auch `--force`)
- `git reset --hard`
- `git clean -f` / `git clean -fd`
- `git branch -D`
- `git checkout .` / `git restore .`

Wird etwas blockiert, sieht Claude eine Meldung, die ihm mitteilt, dass es keine Befugnis für diese Befehle hat.

## Schritte

### 1. Geltungsbereich erfragen

Frag den Nutzer: Installation **nur für dieses Projekt** (`.claude/settings.json`) oder **für alle Projekte** (`~/.claude/settings.json`)?

### 2. Das Hook-Skript kopieren

Das mitgelieferte Skript liegt unter: [scripts/block-dangerous-git.sh](scripts/block-dangerous-git.sh)

Kopiere es je nach Geltungsbereich an den Zielort:

- **Projekt**: `.claude/hooks/block-dangerous-git.sh`
- **Global**: `~/.claude/hooks/block-dangerous-git.sh`

Mach es mit `chmod +x` ausführbar.

### 3. Den Hook in die Einstellungen eintragen

Ergänze die passende Einstellungsdatei:

**Projekt** (`.claude/settings.json`):

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/block-dangerous-git.sh"
          }
        ]
      }
    ]
  }
}
```

**Global** (`~/.claude/settings.json`):

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/block-dangerous-git.sh"
          }
        ]
      }
    ]
  }
}
```

Existiert die Einstellungsdatei bereits, füge den Hook in das vorhandene Array `hooks.PreToolUse` ein — überschreib keine anderen Einstellungen.

### 4. Nach Anpassungen fragen

Frag, ob der Nutzer Muster zur Sperrliste hinzufügen oder daraus entfernen will. Passe das kopierte Skript entsprechend an.

### 5. Prüfen

Führe einen kurzen Test aus:

```bash
echo '{"tool_input":{"command":"git push origin main"}}' | <pfad-zum-skript>
```

Sollte mit Code 2 beenden und eine BLOCKIERT-Meldung auf stderr ausgeben.
