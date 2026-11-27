// app.js – was passiert
// K3: der Datenbestand und die ersten Funktionen. Alle Ausgaben erscheinen
// in der Konsole (Rechtsklick ins Fenster → Element untersuchen → Konsole).

// Der Datenbestand: eine Liste, darin Objekte mit den Feldern frage und antwort.
// Die Liste startet leer; Karten kommen über karteAnlegen hinein.
const karten = [];

// Die Nummer der angezeigten Karte. let, weil sie sich ändern wird.
let aktuelleKarte = 0;

function anzahlKarten() {
  return karten.length;
}

function karteAnlegen(frage, antwort) {
  const neueKarte = { frage: frage, antwort: antwort };
  karten.push(neueKarte);
  return neueKarte;
}

function stapelBewerten(anzahl) {
  if (anzahl > 10) {
    return "schon ein guter Stapel";
  } else {
    return "da geht noch mehr";
  }
}

function eingabeLeer(text) {
  if (text.trim() === "") {
    return true;
  } else {
    return false;
  }
}

// Probe in der Konsole. In K4 übernimmt das Fenster die Anzeige,
// dann entfällt dieser Abschnitt.
console.log("Hallo Konsole");

karteAnlegen("Was ist HTML?", "Die Struktur einer Seite");
karteAnlegen("Was ist CSS?", "Das Aussehen einer Seite");

console.log(anzahlKarten());
console.log(karten[0].frage);

for (const karte of karten) {
  console.log(karte.frage + " – " + karte.antwort);
}

console.log(stapelBewerten(anzahlKarten()));
console.log(eingabeLeer("   "));
console.log(eingabeLeer("Was ist eine id?"));
