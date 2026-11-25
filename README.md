# Lernkarten

Kursprojekt „Vom Web zur Desktop-App – Kompaktkurs mit Tauri".

## Starten

```nu
toolbox enter tauri-dev
cd ~/Projekte/lernkarten
cargo tauri dev
```

## Die drei Dateien, an denen Sie arbeiten

| Datei | Zuständig für |
|---|---|
| `src/index.html` | was da ist |
| `src/style.css` | wie es aussieht |
| `src/app.js` | was passiert |

`src-tauri/` enthält den vorbereiteten Programmkern. Er bleibt bis M07 unverändert und wird ab **M08** um einen eigenen Command erweitert. Die Dateien `de.metarow.Lernkarten.*` bleiben bis M11 im Kern unverändert.

## Demonstrationsstände

Der gemeinsame Fahrplan liegt in [`AGENTS.md`](AGENTS.md). Jeder Modulabschluss wird als annotierter Tag `stand-m00` … `stand-m13` festgehalten; `stand-k0` ist die historische Vorstufe.

```nu
nu demo.nu list            # alle Stände anzeigen
nu demo.nu open m05        # Worktree demo/m05 anlegen
nu demo.nu run m05         # Stand im Tauri-Fenster starten
nu demo.nu verify m05      # cargo check + vorhandene Tests
nu demo.nu close m05       # Worktree wieder entfernen
```

Welche Stände es gibt und was jeweils gezeigt wird, steht in [`doc/Demo-States.md`](doc/Demo-States.md).

## Hinweise

- Die App läuft direkt aus `src/`. Es gibt **kein** Vue, Vite oder Node-Build.
- Alle Entwicklungsbefehle laufen in Nushell im Container `tauri-dev`. Der Host bleibt unverändert.
- Die Abweichungen vom Kurskonzept sind in [`doc/Abweichungen-vom-Kurskonzept.md`](doc/Abweichungen-vom-Kurskonzept.md) begründet.
