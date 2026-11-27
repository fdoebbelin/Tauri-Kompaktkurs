# Lernkarten

Kursprojekt „Vom Web zur Desktop-App – Kompaktkurs mit Tauri".

## Starten

```nu
toolbox enter tauri-dev
cd ~/Projekte/lernkarten
cargo tauri dev
```

## Prüfen

```nu
cargo check --manifest-path src-tauri/Cargo.toml
```

`Cargo.toml` liegt in `src-tauri/`; ein nacktes `cargo check` im Wurzelverzeichnis findet es nicht. `nu demo.nu verify k<n>` verwendet bereits den richtigen Pfad. `cargo tauri dev` dagegen läuft aus dem Wurzelverzeichnis.

## Die drei Dateien, an denen Sie arbeiten

| Datei | Zuständig für |
|---|---|
| `src/index.html` | was da ist |
| `src/style.css` | wie es aussieht |
| `src/app.js` | was passiert |

`src-tauri/` enthält den vorbereiteten Programmkern. Er bleibt im gesamten Kurs unverändert und wird in K5 nur gemeinsam gelesen. Die Dateien `de.metarow.Lernkarten.*` bleiben bis K7 unverändert; in K7 wird allein der Anzeigename in der `.desktop`-Datei angepasst.

## Fahrplan und Demonstrationsstände

Der verbindliche Fahrplan mit den Modulen K0–K7 liegt in [`AGENTS.md`](AGENTS.md). Jeder Modulabschluss wird als annotierter Tag `stand-k0` … `stand-k7` festgehalten.

Für die Kursleitung gibt es `demo.nu` und `doc/Demo-States.md`:

```nu
nu demo.nu list            # alle Stände anzeigen
nu demo.nu open k4         # Worktree demo/k4 anlegen
nu demo.nu run k4          # Stand im Tauri-Fenster starten
nu demo.nu verify k4       # cargo check + statische Prüfungen
nu demo.nu close k4        # Worktree wieder entfernen
nu demo.nu data seed k4    # zwei Beispielkarten anlegen
```

Die Stände werden als Git-Worktrees unter `demo/` geöffnet und mit eigenem `XDG_DATA_HOME` gestartet, damit Demo-Daten die Teilnehmerdaten nicht überschreiben. Hauptstand und Worktrees teilen sich über `.cargo/config.toml` das Build-Verzeichnis `.cargo-target/`; die Bibliotheken werden dadurch nur einmal übersetzt. Welche Stände es gibt und was jeweils gezeigt wird, steht in [`doc/Demo-States.md`](doc/Demo-States.md).

## Hinweise

- Die App läuft direkt aus `src/`. Es gibt **kein** Vue, Vite oder Node-Build.
- Alle Entwicklungsbefehle laufen in Nushell im Container `tauri-dev`. Der Flatpak-Bau in K7 läuft auf dem Host.
- Das verbindliche Kurskonzept ist [`doc/00 Kompaktkurs Tauri Grundlagen.md`](<doc/00 Kompaktkurs Tauri Grundlagen.md>); Abweichungen und offene Punkte stehen in `AGENTS.md`.
