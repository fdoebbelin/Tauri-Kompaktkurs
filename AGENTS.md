# AGENTS.md – Fahrplan für die Lernkarten-App

> [!info] Zweck
> Dieser Plan ist verbindlich für die gemeinsame Entwicklung der Lernkarten-App und für die Demonstration im Kurs. Er orientiert sich eins zu eins an den Kursunterlagen in [`doc/00 Kompaktkurs Tauri Grundlagen.md`](<doc/00 Kompaktkurs Tauri Grundlagen.md>) und den Modulen K0–K7.

## Inhaltsübersicht

- Aktueller Stand
- Ziel und Rahmen
- Grundregeln
- Schritt 0: Werkzeug und Dokumentation
- Modulplan K0–K7
- Definition of Done
- Demonstrationsstände
- Offene Punkte und Abweichungen
- Verknüpfung

## Aktueller Stand

> Zuletzt aktualisiert: 2026-11-27 · Nächster Schritt: K6 – Feinschliff

| Modul | Status | Commit | Tag | Verifikation |
|---|---|---|---|---|
| K0 | erledigt | `d694123` | `stand-k0` | `cargo tauri dev` zeigt das korrekte Fenster |
| K1 | erledigt | `768d550` | `stand-k1` | `cargo check` grün, zehn `id`s statisch geprüft |
| K2 | erledigt | `bced11c` | `stand-k2` | `cargo check` grün, elf `id`s statisch geprüft, CSS-Palette im Fenster geprüft |
| K3 | erledigt | `9330153` | `stand-k3` | `cargo check` grün, Konsolenausgabe im Fenster geprüft, Fehlerdemo `karten[5].frage` geprüft |
| K4 | erledigt | `9d90277` | `stand-k4` | `cargo check` grün, Anlegen/Umdrehen/Weiter und leere Eingabe im Fenster geprüft |
| K5 | erledigt | `ad59e07` | `stand-k5` | `cargo check` grün, Speichern, `lernkarten.json` und Neustart mit erhaltenen Karten im Fenster geprüft |
| K6 | offen | – | – | – |
| K7 | offen | – | – | – |

Schritt 0 (Werkzeug und Dokumentation): `7e0c3ae`, `59571a0`, `00a50f1`; Aufräumen nach dem Merge der Kursunterlagen und gemeinsames Build-Verzeichnis: siehe Commit „Aufräumen nach Merge“. Demo-Worktrees sind geschlossen (`git worktree list` zeigt nur den Hauptstand), `git status` ist sauber.

Die Referenz liegt auf dem Gerät der Kursleitung unter `~/Projekte/Tauri-Kompaktkurs`; die Kursunterlagen nennen für die Teilnehmenden bewusst `~/Projekte/lernkarten`. Kursunterlagen liegen ausschließlich unter `doc/`.

**Beim Session-Start:** `AGENTS.md` wird automatisch gelesen; zusätzlich `git status --short` und `nu demo.nu list` prüfen. **Beim Session-Ende:** diese Tabelle im selben Commit wie der Modulstand aktualisieren.

## Ziel und Rahmen

Es entsteht **eine Referenzimplementierung**, die nach jedem Modul lauffähig ist und als Rückfallstand für die Teilnehmenden sowie als Demonstrationsstand für die Kursleitung dient.

- Die Anwendung ist eine Lernkarten-App: Karten mit Frage und Antwort anlegen, anzeigen, umdrehen, durchblättern, löschen.
- Das Frontend besteht aus genau drei Dateien: `src/index.html` (was da ist), `src/style.css` (wie es aussieht), `src/app.js` (was passiert).
- `src-tauri/` ist der vorbereitete Programmkern. Er wird im gesamten Kurs **nicht verändert**, in K5 nur gemeinsam gelesen.
- Die drei Dateien `de.metarow.Lernkarten.desktop`, `de.metarow.Lernkarten.metainfo.xml` und `de.metarow.Lernkarten.yml` bleiben bis K7 unverändert. In K7 wird allein der Anzeigename in der `.desktop`-Datei angepasst.
- Kein Node, kein npm, kein Bundler, kein Framework. Alle Entwicklungsbefehle laufen in Nushell im Container `tauri-dev`; der Flatpak-Bau in K7 läuft auf dem Host.
- Der Code bleibt im Sprachumfang des Anhangs „Sprachumfang JavaScript". Was dort nicht steht, wird nicht verwendet – auch dann nicht, wenn es kürzer wäre.

## Grundregeln

1. **Ein Modul = ein Commit + ein annotierter Tag.** Der Tag ist der Rückfallstand; er wird erst gesetzt, wenn die Checkliste „Stand am Ende des Moduls" des Leitfadens erfüllt ist.
2. **Absichtliche Fehler werden nie eingecheckt.** Jeder Leitfaden enthält einen Fehler, der live eingebaut, gemeinsam gefunden und wieder rückgängig gemacht wird. Die Anleitung dafür kommt in `doc/Demo-States.md`.
3. **Kleine Schritte.** `app.js` wächst nicht über rund 150 Zeilen; wenn es zu viel wird, wird zusammengefasst statt weiter angebaut.
4. **Nichts auswendig.** Die Befehlskarte liegt auf dem Tisch; `demo.nu` ersetzt das Suchen nach Ständen.
5. **Geänderte Dateien je Schritt:** in K0–K6 nur die drei Frontend-Dateien, in K7 zusätzlich die `.desktop`-Datei. Alles andere bleibt unberührt.

## Schritt 0: Werkzeug und Dokumentation

Bevor der erste Modul-Tag gesetzt wird:

- `demo.nu` im Projektwurzelverzeichnis anlegen (Befehle siehe [Demonstrationsstände](#demonstrationsstände)).
- `doc/Demo-States.md` mit der Tabelle der Stände anlegen.
- `.gitignore` um `.cargo-target/` ergänzen.
- `.cargo/config.toml` mit `build.target-dir = ".cargo-target"` anlegen, damit Hauptstand und Worktrees ein Build-Verzeichnis teilen.
- `de.metarow.Lernkarten.yml` in der `sources`-Liste um `demo`, `.cargo-target` und `.cargo` ergänzen, damit Bau-Artefakte und Worktrees nicht in den Flatpak-Baucontext gelangen.
- `cargo check` und `cargo tauri dev` einmal im Container prüfen; danach `stand-k0` auf den Startzustand taggen.

## Modulplan K0–K7

| Schritt | Modul | Tag | Ergebnis |
|---|---|---|---|
| K0 | Ankommen und erste eigene Änderung | `stand-k0` | Fenster läuft, eigener Text steht drin |
| K1 | HTML – die Struktur | `stand-k1` | vollständige Oberfläche, noch ohne Funktion |
| K2 | CSS – das Aussehen | `stand-k2` | Oberfläche sieht aus wie eine Anwendung |
| K3 | JavaScript – die Bausteine | `stand-k3` | erste eigene Funktionen, Ausgabe in der Konsole |
| K4 | JavaScript im Fenster | `stand-k4` | Knöpfe funktionieren, Karten erscheinen |
| K5 | Daten behalten | `stand-k5` | Karten überleben den Neustart |
| K6 | Feinschliff | `stand-k6` | eigene Gestaltung, Löschknopf als Verbesserung |
| K7 | Als Anwendung ausliefern | `stand-k7` | Flatpak im Anwendungsmenü |

### K0 – Ankommen

- Keine Codeänderung; der bestehende Startzustand wird getaggt.
- Prüfen: `toolbox enter tauri-dev`, `cd ~/Projekte/lernkarten`, `cargo tauri dev` → Fenster mit „Lernkarten" erscheint, nicht weiß.
- Zeigen: die drei Ebenen Struktur/Aussehen/Verhalten und die drei Dateien.
- Fehlerdemo: `</h1>` in `src/index.html` entfernen, Veränderung beobachten, wiederherstellen.

### K1 – HTML – die Struktur

- `src/index.html` auf die vier Etappen des Leitfadens bringen: `#eingabe` mit `h2`, `input`, `textarea`, `#knopf-neu`; `#anzeige` mit `#karte-frage`, `#karte-antwort` und den beiden Knöpfen (`class="knopf-anzeige"`); danach `<h2>Alle Karten</h2>` und `<ul id="karten-liste">`.
- Die zehn `id`s: `eingabe`, `frage-feld`, `antwort-feld`, `knopf-neu`, `anzeige`, `karte-frage`, `karte-antwort`, `knopf-umdrehen`, `knopf-weiter`, `karten-liste`. Alle klein, auf Deutsch, mit Bindestrich, genau einmal vergeben.
- `src/style.css` und `src/app.js` bleiben leer.
- Fehlerdemo: `</div>` von `#eingabe` entfernen; an der Einrückung wiederfinden.

### K2 – CSS – das Aussehen

- `src/style.css`: Grundfarben, Rahmen, Innenabstände und Schrift für `body`, `#eingabe`, `#anzeige`, `input`, `textarea`, `.knopf-anzeige` und `#karten-liste li`. Nur Eigenschaften aus dem Merkblatt, Farben als Hex-Werte, ein `:hover` für Knöpfe.
- `src/index.html`: die beiden Anzeige-Knöpfe in `<div id="knopf-leiste">` einschließen (elfte `id`).
- Flexbox: `#eingabe` und `#anzeige` mit `flex-direction: column` und `gap`, `#knopf-leiste` mit `gap` sowie `justify-content`/`align-items` zum Ausprobieren.
- Fehlerdemo: fehlendes Semikolon und fehlende schließende Klammer – beide Fehlerbilder nacheinander erzeugen und reparieren.

### K3 – JavaScript – die Bausteine

- `src/app.js`: `const karten = [];` (leer, siehe [Abweichungen](#offene-punkte-und-abweichungen)), `let aktuelleKarte = 0;`, `anzahlKarten()` und `karteAnlegen(frage, antwort)` sowie mindestens eine eigene Funktion mit `if` und `return`.
- Alle Ergebnisse erscheinen nur in der Konsole: `console.log(karten[0].frage)` muss als „die Frage der ersten Karte" gelesen werden können. Kein Zugriff auf das Dokument.
- Fehlerdemo: `console.log(karten[5].frage)` → `undefined` und rote Meldung; Diagnosetabelle anwenden, erste Zeile der Meldung lesen.

### K4 – JavaScript im Fenster

- `listeAnzeigen()` ergänzen: Listenelement leeren, `for (const karte of karten)` mit `createElement("li")`, `textContent` und `appendChild` neu aufbauen.
- Drei Klick-Handler: „Karte anlegen" (Werte mit `.value` holen, leere Felder abfangen, anlegen, anzeigen, Felder leeren), „Umdrehen" (`.textContent` lesen und schreiben), „Nächste" (`aktuelleKarte` weiterzählen, nach der letzten Karte wieder bei der ersten).
- Am Dateiende einmal `listeAnzeigen()` aufrufen.
- Fehlerdemo: `listeAnzeigen()` im Anlegen-Handler entfernen – Daten sind da, Anzeige bleibt leer; außerdem falscher Selektor (`null`) zeigen.

### K5 – Daten behalten

- `async function speichern()`: `await window.__TAURI__.core.invoke("karten_speichern", { karten: karten });`
- `async function laden()`: `invoke("karten_laden")` abwarten, jede geladene Karte mit `push` übernehmen, danach `listeAnzeigen()` aufrufen; `laden();` steht ohne `await` am Dateiende.
- `await speichern()` an **jeder** Stelle, an der sich Daten ändern: nach dem Anlegen und – ab K6 – nach dem Löschen. Command-Namen müssen exakt zu `main.rs` passen.
- Prüfen: `~/.local/share/de.metarow.Lernkarten/lernkarten.json` existiert; Anwendung schließen und neu starten, Karten sind da.
- Fehlerdemo: `await` in `laden()` entfernen → `Promise` in der Konsole; danach `listeAnzeigen()` nach dem Laden entfernen → Daten da, aber unsichtbar.

### K6 – Feinschliff

- `src/style.css`: eigenes Farbschema mit drei aufeinander abgestimmten Hex-Farben; Kontrast aus zwei Metern prüfen. Keine neuen CSS-Eigenschaften.
- **Genau eine** Verbesserung: Löschknopf pro Listeneintrag. Dafür `createElement("button")`, `karten.indexOf(karte)`, `karten.splice(pos, 1)`, `confirm()` als Rückfrage, danach `listeAnzeigen()` und `await speichern()`. Der Klick-Handler muss `async function ()` sein (siehe [Abweichungen](#offene-punkte-und-abweichungen)). `indexOf`/`splice` sind nur hier als Rezept erlaubt.
- Stand vor dem Umbau sichern; nach der Änderung prüfen, dass Anlegen, Umdrehen und Weiter heil geblieben sind und gelöschte Karten auch nach Neustart weg bleiben.

### K7 – Als Anwendung ausliefern

- Vor dem Bau: alle Worktrees schließen (`nu demo.nu close <stand>`), damit `demo/` nicht in den Baucontext gelangt.
- Einzige Quelländerung: Anzeigename in `de.metarow.Lernkarten.desktop` personalisieren. Tag `stand-k7` wird danach gesetzt.
- Bau und Installation auf dem **Host** (nicht im Container), mit den Befehlen aus dem Leitfaden K7 bzw. der Befehlskarte.
- Zeigen: Start über das Anwendungsmenü ohne Terminal, die beiden Datenordner (`~/.local/share/…` und `~/.var/app/de.metarow.Lernkarten/data/…`) und `flatpak info --show-permissions de.metarow.Lernkarten`. Den Bau vorab ansagen – er dauert spürbar länger.

## Definition of Done

Ein Modul ist fertig, wenn **alle** Punkte zutreffen:

- [ ] Die Änderungen betreffen nur die für das Modul vorgesehenen Dateien.
- [ ] `cargo check --manifest-path src-tauri/Cargo.toml` im Container ist grün.
- [ ] `cargo tauri dev` gestartet und das Ergebnis im Fenster (oder in K3 in der Konsole) geprüft.
- [ ] Die Checkliste „Stand am Ende des Moduls" des jeweiligen Leitfadens ist erfüllt.
- [ ] Ein Commit mit aussagekräftiger Nachricht existiert.
- [ ] Der annotierte Tag `stand-k<Nr>` ist gesetzt; die Annotation enthält „Zeigen:" und „Fehlerdemo:".
- [ ] `doc/Demo-States.md` hat einen Eintrag mit Fokus, Vorbereitung, Fehlerdemo und Aufräumen.

## Demonstrationsstände

### Tags als Quelle

Die annotierten Tags `stand-k0` … `stand-k7` sind die einzige Quelle dafür, welche Stände es gibt. Beispiel:

```nu
git tag -a stand-k4 \
  -m "K4 – JavaScript im Fenster" \
  -m "Zeigen: Karte anlegen, umdrehen, weiter | Fehlerdemo: listeAnzeigen() im Handler entfernen"
```

`nu demo.nu list` liest die Annotationen aus und zeigt sie als Tabelle. Es gibt bewusst **keine** zweite, abweichende Standliste im Skript.

### `demo.nu`

Das Skript liegt in der Projektwurzel und läuft im Container `tauri-dev`:

| Befehl | Wirkung |
|---|---|
| `nu demo.nu list` | alle Stände mit Kurzbeschreibung anzeigen |
| `nu demo.nu open k4` | `git worktree add --detach demo/k4 stand-k4` |
| `nu demo.nu run k4` | `cargo tauri dev` im Worktree starten |
| `nu demo.nu verify k4` | `cargo check` und statische Smoke-Checks (u. a. sind alle `id`s vorhanden) |
| `nu demo.nu close k4` | Worktree entfernen; bei Änderungen im Worktree erst nach ausdrücklicher Bestätigung |
| `nu demo.nu data seed k4` | zwei Beispielkarten in den Demo-Datenordner schreiben |
| `nu demo.nu data reset k4` | vorhandene Demo-Datei als `.bak` sichern und leeren |
| `nu demo.nu data show k4` | Pfad und Inhalt der Demo-Datei anzeigen |

Worktrees liegen unter `demo/` und sind in `.gitignore` ausgeschlossen. `--detach` verhindert, dass aus einem Demo-Worktree versehentlich Commits auf den Hauptstand entstehen.

### Daten- und Build-Isolation

- `demo.nu run` setzt `XDG_DATA_HOME` auf `$env.HOME/.local/share/lernkarten-demo/<stand>`. Jeder Stand bekommt damit seinen eigenen `lernkarten.json` und greift **nicht** auf die Daten der Teilnehmenden zu.
- `.cargo/config.toml` legt das Build-Verzeichnis für Hauptstand **und** alle Worktrees auf `.cargo-target/` (Cargo sucht die Datei vom Arbeitsverzeichnis aufwärts, sie gilt also auch für alte Tags unter `demo/`). Bibliotheken werden nur bei Änderungen an `Cargo.lock`, Features, Profil oder Toolchain neu übersetzt; beim Standwechsel baut Cargo nur das Crate `lernkarten` neu. `cargo check` erzeugt nur Metadaten und wärmt den Zwischenspeicher für `cargo tauri dev` nicht vor.
- Alle Bauten mit **derselben** `CARGO_HOME` ausführen. Die Nushell-Konfiguration setzt im Container `CARGO_HOME`/`RUSTUP_HOME` auf `~/.local/share/toolbox/tauri-dev/{cargo,rustup}`. Ein Aufruf mit anderem `CARGO_HOME` (z. B. `podman exec … ~/.cargo/bin/cargo`) verwendet andere Quellpfade, überschreibt die Bibliotheken im gemeinsamen Build-Verzeichnis und löst beim nächsten normalen Lauf einen vollständigen Neubau aus. Achtung Symlink: `/home` zeigt auf `/var/home`. `/var/home/fritz/.local/share/toolbox/…` ist derselbe Ordner, für Cargo aber ein anderer Pfad und löst ebenfalls einen Komplettbau aus. Automatisierte Aufrufe von außen deshalb immer über die Nushell-Umgebung: `podman exec --user fritz -w /home/fritz/Projekte/Tauri-Kompaktkurs -e HOME=/home/fritz tauri-dev /home/fritz/.local/bin/nu -l -c 'cargo …'`.
- `.cargo-target` ist in `.gitignore` ausgeschlossen; `.cargo-target` **und** `.cargo` sind im Flatpak-Manifest ausgeschlossen – sonst würde `cargo build` im Flatpak-Bau nach `.cargo-target` schreiben und `install src-tauri/target/release/…` fände die Binärdatei nicht.
- Die K7-Daten liegen dagegen unter `~/.var/app/de.metarow.Lernkarten/data/…`; das wird beim Vorführen ausdrücklich gezeigt.
- Vor dem Flatpak-Bau in K7 werden alle Worktrees mit `nu demo.nu close <stand>` geschlossen.

### Begleitdokumentation

- `doc/Demo-States.md`: pro Stand eine Tabelle mit Fokus, Vorbereitung, Zeigen, Fehlerdemo und Aufräumen.
- `README.md`: Einstieg, Startbefehle und Verweis auf diesen Plan.
- `AGENTS.md`: dieser Fahrplan; bei jedem Schritt wird der nächste Schritt hier abgehakt bzw. fortgeschrieben.

## Offene Punkte und Abweichungen

- **Sprachumfang:** Die Leitfäden K3/K4 verwenden `%`, `||` und `!`, der Anhang „Sprachumfang JavaScript" listet sie nicht. Empfehlung: diese drei Formen minimal ergänzen, statt die Leitfadenbeispiele umzuschreiben.
- **K3-Startkarten:** Der Leitfaden zeigt drei vorbelegte Karten. Die Referenz startet mit einem leeren `karten`-Array, damit `laden()` in K5 keine Duplikate erzeugt. Beispielkarten kommen über `nu demo.nu data seed` in den Demo-Datenordner.
- **K3-Probeabschnitt:** Weil `karten` leer startet, legt ein markierter Probeabschnitt am Ende von `app.js` zwei Karten mit `karteAnlegen` an und gibt sie in der Konsole aus – sonst wäre `karten[0].frage` nicht vorführbar. Der Abschnitt entfällt in K4, wenn das Fenster die Anzeige übernimmt; sonst entstünden ab K5 bei jedem Start Duplikate. Zusätzlich zu den Leitfadenfunktionen gibt es `stapelBewerten(anzahl)` (`if`/`return` aus dem Leitfaden) und `eingabeLeer(text)` (`if`/`return` mit `.trim()`), die in K4 beim Abfangen leerer Felder hilft.
- **K4-Umsetzung ohne `||`, `!`, `%`:** Solange der Sprachumfang diese drei Formen nicht enthält, verwendet die Referenz gleichwertige erlaubte Formen: zwei `if` mit `eingabeLeer()` statt `||` (fängt auch reine Leerzeichen ab), `anzahlKarten() === 0` statt `!karte`, Weiterzählen mit `if (aktuelleKarte === anzahlKarten())` statt `%`. „Umdrehen“ blendet die Antwort ein und beim nächsten Klick wieder aus (der Leitfaden blendet nur ein). Die Elemente werden einmal am Dateianfang gegriffen. Der Probeabschnitt und `stapelBewerten()` aus K3 entfallen.
- **K5-Anlegen-Handler:** Weil nach dem Anlegen `await speichern()` steht, wird der Klick-Handler von `#knopf-neu` schon in K5 zu `async function ()` (der Leitfaden zeigt nur `speichern()`/`laden()`, nicht den umgebauten Handler). Der Aufruf `listeAnzeigen()` am Dateiende wird durch `laden();` ersetzt, das am Ende selbst `listeAnzeigen()` aufruft.
- **K6-Beispiel:** Im Leitfaden steht `await speichern()` in einem nicht-`async`-Klick-Handler. Die Referenz verwendet `async function ()` als Handler; `async`/`await` sind im Anhang ohnehin als Rezept erlaubt.
- **Anhänge:** „Befehlskarte" und „Sprachumfang JavaScript" haben noch `status: draft`. Sie sollten vor Kursbeginn auf `active` gesetzt und gedruckt werden.
- **K7 vorab prüfen:** Der Flatpak-Bau wird einmalig auf dem Host durchgezogen, bevor er im Kurs vorgeführt wird.
- **Fensterprüfung K0:** `cargo tauri dev` zeigt auf diesem Gerät das korrekte Fenster, kein weißes Fenster. `WEBKIT_DISABLE_DMABUF_RENDERER` ist hier nicht dauerhaft gesetzt; das Setting bleibt eine Aufgabe der Vorbereitung der drei Geräte (siehe Anhang), nicht der App-Entwicklung.
- **Aus dem Kurskonzept offen:** drei vorbereitete Container, Zwischenstände, ausgedruckte Befehlskarte, ausreichend große Bildschirme und die Frage, ob die Teilnehmenden ihre Geräte behalten.

## Verknüpfung

- Kurskonzept: [`doc/00 Kompaktkurs Tauri Grundlagen.md`](<doc/00 Kompaktkurs Tauri Grundlagen.md>)
- Leitfäden, Merkblätter und Übungsblätter: `doc/Leitfaden/`, `doc/Merkblatt/`, `doc/Übungen/` (jeweils K0–K7)
- Anhänge: `doc/Anhang/`
- Einstieg: [`README.md`](README.md)
