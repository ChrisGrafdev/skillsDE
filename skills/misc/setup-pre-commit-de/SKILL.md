---
name: setup-pre-commit-de
description: Richtet Husky-Pre-Commit-Hooks mit lint-staged (Prettier), Typprüfung und Tests im aktuellen Repo ein. Nutze diesen Skill, wenn Pre-Commit-Hooks ergänzt, Husky eingerichtet, lint-staged konfiguriert oder Formatierung/Typprüfung/Tests zum Commit-Zeitpunkt hinzugefügt werden sollen.
---

# Pre-Commit-Hooks einrichten

## Was hier eingerichtet wird

- **Husky**-Pre-Commit-Hook
- **lint-staged**, das Prettier auf allen gestageten Dateien ausführt
- **Prettier**-Konfiguration (falls sie fehlt)
- **typecheck**- und **test**-Skripte im Pre-Commit-Hook

## Schritte

### 1. Paketmanager erkennen

Prüfe auf `package-lock.json` (npm), `pnpm-lock.yaml` (pnpm), `yarn.lock` (yarn), `bun.lockb` (bun). Nimm, was vorhanden ist. Im Zweifel npm.

### 2. Abhängigkeiten installieren

Als devDependencies installieren:

```
husky lint-staged prettier
```

### 3. Husky initialisieren

```bash
npx husky init
```

Das legt das Verzeichnis `.husky/` an und ergänzt `prepare: "husky"` in der package.json.

### 4. `.husky/pre-commit` anlegen

Schreib diese Datei (ab Husky v9 ist kein Shebang nötig):

```
npx lint-staged
npm run typecheck
npm run test
```

**Anpassen**: Ersetze `npm` durch den erkannten Paketmanager. Hat das Repo kein `typecheck`- oder `test`-Skript in der package.json, lass diese Zeilen weg und sag es dem Nutzer.

### 5. `.lintstagedrc` anlegen

```json
{
  "*": "prettier --ignore-unknown --write"
}
```

### 6. `.prettierrc` anlegen (falls sie fehlt)

Nur anlegen, wenn keine Prettier-Konfiguration existiert. Nimm diese Standardwerte:

```json
{
  "useTabs": false,
  "tabWidth": 2,
  "printWidth": 80,
  "singleQuote": false,
  "trailingComma": "es5",
  "semi": true,
  "arrowParens": "always"
}
```

### 7. Prüfen

- [ ] `.husky/pre-commit` existiert und ist ausführbar
- [ ] `.lintstagedrc` existiert
- [ ] Das `prepare`-Skript in der package.json lautet `"husky"`
- [ ] Eine Prettier-Konfiguration existiert
- [ ] `npx lint-staged` ausführen, um zu prüfen, dass es funktioniert

### 8. Committen

Stage alle geänderten/angelegten Dateien und committe mit der Nachricht: `Add pre-commit hooks (husky + lint-staged + prettier)`

Damit laufen die neuen Pre-Commit-Hooks einmal durch — ein guter Rauchtest, dass alles funktioniert.

## Anmerkungen

- Ab Husky v9 brauchen Hook-Dateien keine Shebangs
- `prettier --ignore-unknown` überspringt Dateien, die Prettier nicht parsen kann (Bilder usw.)
- Der Pre-Commit führt zuerst lint-staged aus (schnell, nur gestagete Dateien), dann die vollständige Typprüfung und die Tests
