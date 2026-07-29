---
name: resolving-merge-conflicts-de
description: "Nutze diesen Skill, wenn ein laufender Merge-/Rebase-Konflikt in git aufzulösen ist."
---

1. **Verschaff dir den aktuellen Stand** des Merges/Rebases. Sieh dir die git-Historie an und die konfliktbehafteten Dateien.

2. **Finde die Primärquellen** für jeden Konflikt. Verstehe gründlich, warum jede Änderung gemacht wurde und was die ursprüngliche Absicht war. Lies die Commit-Nachrichten, sieh dir die PRs an, prüfe die ursprünglichen Issues/Tickets.

3. **Löse jeden Hunk auf.** Erhalte beide Absichten, wo es geht. Wo sie unvereinbar sind, nimm die, die zum erklärten Ziel des Merges passt, und vermerke die Abwägung. Erfinde **kein** neues Verhalten. Löse immer auf; niemals `--abort`.

4. Finde die **automatisierten Prüfungen** des Projekts und lass sie laufen — typischerweise erst Typprüfung, dann Tests, dann Formatierung. Repariere alles, was der Merge kaputt gemacht hat.

5. **Schließe den Merge/Rebase ab.** Stage alles und committe. Beim Rebase: führe den Rebase fort, bis alle Commits rebased sind.
