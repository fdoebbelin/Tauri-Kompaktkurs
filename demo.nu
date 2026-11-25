#!/usr/bin/env nu
# demo.nu – Demonstrationsstände der Lernkarten-App.
# Fahrplan: AGENTS.md · Details: doc/Demo-States.md

def hilfe [] {
  print "
demo.nu – Stände der Lernkarten-App

  nu demo.nu list              alle Stände mit Kurzbeschreibung
  nu demo.nu open k4           Worktree demo/k4 öffnen
  nu demo.nu run k4            Stand im Tauri-Fenster starten
  nu demo.nu verify k4         cargo check + statische Prüfungen
  nu demo.nu close k4          Worktree schließen (--force bei Änderungen)
  nu demo.nu data seed k4      zwei Beispielkarten in den Demo-Daten legen
  nu demo.nu data reset k4     Demo-Daten sichern und leeren
  nu demo.nu data show k4      Pfad und Inhalt der Demo-Daten anzeigen

Läuft im Container tauri-dev, aus dem Projektwurzelverzeichnis heraus.
"
}

def arg-oder-fehler [args: list<string>, index: int] {
  if ($args | length) <= $index {
    error make { msg: $"Argument ($index) fehlt. Siehe: nu demo.nu help" }
  }
  $args | get $index
}

def projekt-wurzel [] {
  if ((^git rev-parse --is-inside-work-tree | str trim) != "true") {
    error make { msg: "demo.nu muss in einem Git-Arbeitsverzeichnis aufgerufen werden." }
  }
  let top = (^git rev-parse --show-toplevel | str trim)
  if (($top | path basename) == "demo") {
    $top | path dirname
  } else {
    $top
  }
}

def voller-tag [stand: string] {
  let s = ($stand | str trim | str lowercase)
  if ($s | str starts-with "stand-") { $s } else { $"stand-($s)" }
}

def kurzname [tag: string] {
  $tag | str replace 'stand-' ''
}

def xdg-basis [kurz: string] {
  $"($nu.home-dir)/.local/share/lernkarten-demo/($kurz)"
}

def daten-datei [kurz: string] {
  let basis = (xdg-basis $kurz)
  $"($basis)/de.metarow.Lernkarten/lernkarten.json"
}

def stände [] {
  ^git for-each-ref --format='%(refname:short)|%(contents:subject)' 'refs/tags/stand-k*'
  | lines
  | where { |zeile| ($zeile | str trim) != "" }
  | each { |zeile|
      let teile = ($zeile | split row '|')
      let tag = ($teile | get 0 | str trim)
      let kurz = (kurzname $tag)
      {
        stand: $tag,
        beschreibung: ($teile | get 1 | str trim),
        worktree: $"demo/($kurz)"
      }
    }
}

def stand-prüfen [tag: string] {
  if not ($tag in (stände | get stand)) {
    error make { msg: $"Unbekannter Stand: ($tag). Mit 'nu demo.nu list' ansehen." }
  }
}

def öffne [stand: string] {
  let tag = (voller-tag $stand)
  stand-prüfen $tag
  let kurz = (kurzname $tag)
  let wurzel = (projekt-wurzel)
  let ziel = $"($wurzel)/demo/($kurz)"
  if ($ziel | path exists) {
    print $"Worktree ($ziel) ist schon offen."
  } else {
    ^git -C $wurzel worktree add --detach $ziel $tag
    print $"Stand ($tag) unter ($ziel) geöffnet."
  }
}

def starte [stand: string] {
  let tag = (voller-tag $stand)
  stand-prüfen $tag
  let kurz = (kurzname $tag)
  let wurzel = (projekt-wurzel)
  let ziel = $"($wurzel)/demo/($kurz)"
  if not ($ziel | path exists) { öffne $stand }
  print $"Starte ($tag) mit eigenem Datenordner aus ($ziel)."
  with-env {
    XDG_DATA_HOME: (xdg-basis $kurz),
    CARGO_TARGET_DIR: $"($wurzel)/.cargo-target"
  } {
    cd $ziel
    ^cargo tauri dev
  }
}

def prüfe [stand: string] {
  let tag = (voller-tag $stand)
  stand-prüfen $tag
  let kurz = (kurzname $tag)
  let wurzel = (projekt-wurzel)
  let ziel = $"($wurzel)/demo/($kurz)"
  if not ($ziel | path exists) { öffne $stand }

  let nr = ($kurz | str replace 'k' '' | into int)
  if $nr >= 1 {
    let html = (open $"($ziel)/src/index.html")
    let ids = [
      eingabe frage-feld antwort-feld knopf-neu anzeige
      karte-frage karte-antwort knopf-umdrehen knopf-weiter karten-liste
    ]
    for id in $ids {
      let such = 'id="' + $id + '"'
      if not ($html | str contains $such) {
        error make { msg: $"Statische Prüfung: id '($id)' fehlt in ($ziel)/src/index.html" }
      }
    }
  }
  if $nr >= 2 {
    let html = (open $"($ziel)/src/index.html")
    if not ($html | str contains 'id="knopf-leiste"') {
      error make { msg: $"Statische Prüfung: id 'knopf-leiste' fehlt in ($ziel)/src/index.html" }
    }
  }
  print "Statische Prüfung OK; cargo check läuft."
  with-env { CARGO_TARGET_DIR: $"($wurzel)/.cargo-target" } {
    cd $ziel
    ^cargo check --manifest-path src-tauri/Cargo.toml
  }
}

def schließe [stand: string, --force] {
  let tag = (voller-tag $stand)
  let kurz = (kurzname $tag)
  let wurzel = (projekt-wurzel)
  let ziel = $"($wurzel)/demo/($kurz)"
  if not ($ziel | path exists) {
    print $"Kein offener Worktree für ($tag)."
    return
  }
  if $force {
    ^git -C $wurzel worktree remove --force $ziel
  } else {
    try {
      ^git -C $wurzel worktree remove $ziel
    } catch {
      error make {
        msg: $"Worktree ($ziel) hat Änderungen. Erst sichern oder --force verwenden."
      }
    }
  }
  print $"Worktree ($ziel) geschlossen."
}

def daten [befehl: string, stand: string] {
  let kurz = (kurzname (voller-tag $stand))
  let basis = (xdg-basis $kurz)
  let ordner = $"($basis)/de.metarow.Lernkarten"
  let datei = $"($ordner)/lernkarten.json"
  match $befehl {
    "seed" => {
      mkdir $basis
      mkdir $ordner
      [
        { frage: "Was ist HTML?", antwort: "Die Struktur einer Seite" },
        { frage: "Was ist CSS?", antwort: "Das Aussehen einer Seite" }
      ] | to json --indent 2 | save -f $datei
      print $"Zwei Beispielkarten nach ($datei) geschrieben."
    }
    "reset" => {
      if ($datei | path exists) {
        cp $datei $"($datei).bak"
      }
      mkdir $ordner
      [] | to json | save -f $datei
      print $"Demo-Daten geleert, alte Datei als .bak gesichert: ($datei)"
    }
    "show" => {
      if ($datei | path exists) {
        print $"Pfad: ($datei)"
        print (open $datei)
      } else {
        print $"Keine Demo-Daten unter ($datei). Mit 'data seed' anlegen."
      }
    }
    _ => {
      error make { msg: $"Unbekannter Datenbefehl: ($befehl). Erlaubt: seed, reset, show." }
    }
  }
}

def main [...args: string] {
  let cli = $args
  let befehl = if ($cli | length) == 0 { "help" } else { $cli | first }

  match $befehl {
    "help" => { hilfe }
    "-h" => { hilfe }
    "--help" => { hilfe }
    "list" => {
      let alle = (stände)
      if ($alle | is-empty) {
        print "Noch keine Stände vorhanden. Modulabschlüsse als stand-k0 … stand-k7 taggen."
      } else {
        print $alle
      }
    }
    "open" => { öffne (arg-oder-fehler $cli 1) }
    "run" => { starte (arg-oder-fehler $cli 1) }
    "verify" => { prüfe (arg-oder-fehler $cli 1) }
    "close" => {
      let stand = (arg-oder-fehler $cli 1)
      if ($cli | length) > 2 and ($cli | get 2) == "--force" {
        schließe $stand --force
      } else {
        schließe $stand
      }
    }
    "data" => {
      daten (arg-oder-fehler $cli 1) (arg-oder-fehler $cli 2)
    }
    _ => {
      hilfe
      error make { msg: $"Unbekannter Befehl: ($befehl)" }
    }
  }
}
