---
title: Demonstrationsstände
typ: demo
tags: [tauri/kompaktkurs/demo]
status: active
---

# Demonstrationsstände

> [!info] Zweck
> Jeder Modulabschluss ist ein annotierter Git-Tag `stand-k0` … `stand-k7`. Die Tags sind die einzige Quelle für vorhandene Stände; `demo.nu` öffnet sie als Worktree und startet sie mit einem eigenen Datenordner. Absichtliche Fehler gehören nicht in die Tags, sondern werden live eingebaut und hier beschrieben.

## Übersicht

| Stand | Fokus | Fehlerdemo |
|---|---|---|
| `stand-k0` | drei Dateien, Startbefehl, Fenster | fehlendes `</h1>` |
| `stand-k1` | Oberfläche und die zehn `id`s | fehlendes `</div>` |
| `stand-k2` | CSS-Regel, Selektoren, Flexbox | Semikolon und Klammer |
| `stand-k3` | Daten, Funktionen, Konsole | `undefined` und rote Meldung |
| `stand-k4` | DOM, drei Knöpfe, Anzeige | fehlender `listeAnzeigen()`-Aufruf |
| `stand-k5` | `invoke`, Speichern und Laden | fehlendes `await` |
| `stand-k6` | eigenes Farbschema, Löschknopf | keiner – Verbesserung vorstellen |
| `stand-k7` | Flatpak, Menüeintrag, Berechtigungen | keiner – Bau und Start vorführen |

## Umgang

```nu
nu demo.nu list            # Stände aus den Tag-Annotationen
nu demo.nu open k4         # Worktree demo/k4 anlegen
nu demo.nu run k4          # Stand im Tauri-Fenster starten
nu demo.nu verify k4       # cargo check + statische Prüfungen
nu demo.nu close k4        # Worktree schließen
nu demo.nu close k4 --force # auch bei Änderungen im Worktree
```

Die Worktrees liegen unter `demo/` und sind in `.gitignore` ausgeschlossen. `--detach` verhindert Commits aus einem Demo-Worktree. `run` setzt `XDG_DATA_HOME` auf `$HOME/.local/share/lernkarten-demo/<stand>` Demo-Daten bleiben so von den Teilnehmerdaten getrennt. Das Build-Verzeichnis legt `.cargo/config.toml` für Hauptstand und alle Worktrees gemeinsam auf `.cargo-target/`; Bibliotheken werden nur einmal übersetzt, beim Wechsel des Stands baut Cargo nur das Crate `lernkarten` neu.

```nu
nu demo.nu data seed k5    # zwei Beispielkarten anlegen
nu demo.nu data show k5    # Pfad und Inhalt anzeigen
nu demo.nu data reset k5   # alte Datei als .bak sichern und leeren
```

## K0 – Ankommen

| | |
|---|---|
| Fokus | Die drei Ebenen und Dateien; `toolbox enter tauri-dev`, `cargo tauri dev`; Fenster ist nicht weiß |
| Vorbereitung | `nu demo.nu open k0`, danach `nu demo.nu run k0` |
| Zeigen | Änderung am `<h1>` im Fenster wiederfinden; Container-Check aus der Befehlskarte |
| Fehlerdemo | `</h1>` entfernen, das veränderte Fenster zeigen, Zeile wieder einfügen |
| Aufräumen | `nu demo.nu close k0` |

## K1 – HTML – die Struktur

| | |
|---|---|
| Fokus | vollständige Oberfläche; alle Elemente mit eindeutiger `id`; CSS und JS noch leer |
| Vorbereitung | `nu demo.nu data seed k1` ist nicht nötig; `nu demo.nu verify k1` prüft die zehn `id`s |
| Zeigen | `id`-Liste mit der Datei abgleichen; leere `<ul>` als reservierter Platz |
| Fehlerdemo | `</div>` von `#eingabe` entfernen; an der Einrückung wiederfinden |
| Aufräumen | Zeile wiederherstellen, `nu demo.nu close k1` |

## K2 – CSS – das Aussehen

| | |
|---|---|
| Fokus | CSS-Regel, drei Selektoren, Boxmodell, Flexbox mit `#knopf-leiste` |
| Vorbereitung | `nu demo.nu open k2`; `nu demo.nu verify k2` prüft zusätzlich `knopf-leiste` |
| Zeigen | Hintergrundfarbe der Karte ändern und welche Datei dafür anfassen; `justify-content` ausprobieren |
| Fehlerdemo | erst ein Semikolon, dann die schließende Klammer einer Regel entfernen – zwei verschiedene Fehlerbilder |
| Aufräumen | Regel wiederherstellen, `nu demo.nu close k2` |

## K3 – JavaScript – die Bausteine

| | |
|---|---|
| Fokus | `const`/`let`, Datentypen, Funktionen, `if`, Liste und Objekt; Ausgaben **nur** in der Konsole |
| Vorbereitung | `nu demo.nu run k3`, Konsole im Anwendungsfenster öffnen (Rechtsklick → Element untersuchen); kein `data seed` nötig, der Probeabschnitt in `app.js` legt zwei Karten an |
| Zeigen | `karten[0].frage` in Worte auflösen; `return` gegen `console.log` |
| Fehlerdemo | `console.log(karten[5].frage)` – erst `undefined`, dann rote Meldung; nur die erste Zeile lesen |
| Aufräumen | Zeilen entfernen, `nu demo.nu close k3` |

## K4 – JavaScript im Fenster

| | |
|---|---|
| Fokus | `listeAnzeigen()`, die drei Klick-Handler, `.value` gegen `.textContent` |
| Vorbereitung | `nu demo.nu run k4`; Karten werden live angelegt (`data seed` wirkt erst ab K5, weil K4 noch nichts lädt) |
| Zeigen | Karte anlegen, umdrehen, weiter; Daten und Anzeige gehören zusammen |
| Fehlerdemo | `listeAnzeigen()` im Anlegen-Handler entfernen; außerdem `document.querySelector("#gibts-nicht")` → `null` |
| Aufräumen | Handler wiederherstellen, `nu demo.nu close k4` |

## K5 – Daten behalten

| | |
|---|---|
| Fokus | `invoke`, `async`/`await`, `lernkarten.json`, Speichern nach jeder Datenänderung |
| Vorbereitung | `nu demo.nu data reset k5`, dann `nu demo.nu run k5`; JSON-Datei im Demo-Datenordner zeigen |
| Zeigen | Karte anlegen, Anwendung schließen, neu starten – Karte ist da; Pfad der Datei benennen |
| Fehlerdemo | erst `await` in `laden()` entfernen → `Promise` in der Konsole, dann `listeAnzeigen()` nach dem Laden entfernen → Daten da, aber unsichtbar |
| Aufräumen | Zeilen wiederherstellen, `nu demo.nu close k5` |

## K6 – Feinschliff

| | |
|---|---|
| Fokus | eigenes Farbschema, Kontrast aus zwei Metern, genau eine Verbesserung: Löschknopf |
| Vorbereitung | `nu demo.nu data seed k6`, dann `nu demo.nu run k6` |
| Zeigen | Karte löschen, neu starten – sie bleibt gelöscht; die vier Schritte der Verbesserung benennen |
| Fehlerdemo | keiner; stattdessen zeigen, dass `indexOf`/`splice`, `confirm()` und `speichern()` aus drei Modulen stammen |
| Aufräumen | `nu demo.nu close k6`; Stand ist gesichert, bevor K7 beginnt |

## K7 – Als Anwendung ausliefern

| | |
|---|---|
| Fokus | `.desktop`-Datei, Flatpak-Bau auf dem Host, Menüeintrag, Berechtigungen, getrennte Datenordner |
| Vorbereitung | alle Worktrees schließen: `nu demo.nu list` prüfen, dann `nu demo.nu close <stand>` für jeden offenen |
| Zeigen | Start ohne Terminal; `~/.local/share/de.metarow.Lernkarten` gegen `~/.var/app/de.metarow.Lernkarten/data` ; `flatpak info --show-permissions de.metarow.Lernkarten` |
| Fehlerdemo | keiner; den fehlenden `await`-Fehler aus K5 nicht hier wiederholen |
| Aufräumen | `repo/`, `build-dir/` und `.flatpak-builder/` bleiben ignoriert; Tag `stand-k7` bleibt der letzte Stand |

## Fehlerrezepte zum Kopieren

Die Fehler werden im jeweiligen Worktree eingebaut, gezeigt und sofort wieder rückgängig gemacht. Nicht committen, nicht taggen.

**K0** – in `src/index.html` das Ende-Tag entfernen:

```html
<h1>Lernkarten</h1
```

**K1** – in `src/index.html` das `</div>` von `#eingabe` entfernen:

```html
<div id="eingabe">
  <h2>Neue Karte</h2>
  <input id="frage-feld" type="text" placeholder="Frage" />
  <textarea id="antwort-feld" placeholder="Antwort"></textarea>
  <button id="knopf-neu">Karte anlegen</button>
```

**K2** – erst das Semikolon, dann die schließende Klammer entfernen:

```css
#anzeige {
  background-color: #ffffff
  padding: 16px;
}
```

```css
#anzeige {
  background-color: #ffffff;
  padding: 16px;
```

**K3** – in `src/app.js` anhängen:

```js
console.log(karten[5]);
console.log(karten[5].frage);
```

**K4** – die Zeile `listeAnzeigen();` im Klick-Handler von `#knopf-neu` löschen. Zusätzlich:

```js
console.log(document.querySelector("#gibts-nicht"));
```

**K5** – in `laden()` das `await` entfernen:

```js
const geladen = window.__TAURI__.core.invoke("karten_laden");
```

Danach `listeAnzeigen();` aus `laden()` löschen und den Unterschied in Fenster und Konsole zeigen.

## Verknüpfung

- Fahrplan: [`AGENTS.md`](../AGENTS.md)
- Kurskonzept: [`00 Kompaktkurs Tauri Grundlagen.md`](<00 Kompaktkurs Tauri Grundlagen.md>)
- Befehle: [`Anhang Befehlskarte.md`](<Anhang/Anhang Befehlskarte.md>)
