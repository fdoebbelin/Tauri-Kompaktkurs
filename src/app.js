// app.js – was passiert
// K4: Das Programm spricht das Fenster an. Die Knöpfe reagieren,
// die Karten erscheinen in der Liste.

// Der Datenbestand: eine Liste, darin Objekte mit den Feldern frage und antwort.
const karten = [];

// Die Nummer der angezeigten Karte. let, weil sie sich bei jedem Klick ändert.
let aktuelleKarte = 0;

// Die Elemente aus der id-Liste, einmal gegriffen.
const frageFeld = document.querySelector("#frage-feld");
const antwortFeld = document.querySelector("#antwort-feld");
const knopfNeu = document.querySelector("#knopf-neu");
const karteFrage = document.querySelector("#karte-frage");
const karteAntwort = document.querySelector("#karte-antwort");
const knopfUmdrehen = document.querySelector("#knopf-umdrehen");
const knopfWeiter = document.querySelector("#knopf-weiter");
const kartenListe = document.querySelector("#karten-liste");

function anzahlKarten() {
  return karten.length;
}

function karteAnlegen(frage, antwort) {
  const neueKarte = { frage: frage, antwort: antwort };
  karten.push(neueKarte);
  return neueKarte;
}

function eingabeLeer(text) {
  if (text.trim() === "") {
    return true;
  } else {
    return false;
  }
}

// Erst leeren, dann aus den Daten neu aufbauen.
function listeAnzeigen() {
  kartenListe.innerHTML = "";

  for (const karte of karten) {
    const eintrag = document.createElement("li");
    eintrag.textContent = karte.frage;
    kartenListe.appendChild(eintrag);
  }
}

knopfNeu.addEventListener("click", function () {
  const frage = frageFeld.value;
  const antwort = antwortFeld.value;

  if (eingabeLeer(frage)) {
    console.log("Bitte eine Frage eingeben");
    return;
  }
  if (eingabeLeer(antwort)) {
    console.log("Bitte eine Antwort eingeben");
    return;
  }

  karteAnlegen(frage, antwort);
  listeAnzeigen();

  frageFeld.value = "";
  antwortFeld.value = "";
});

knopfUmdrehen.addEventListener("click", function () {
  if (anzahlKarten() === 0) {
    console.log("Noch keine Karte da");
    return;
  }

  const karte = karten[aktuelleKarte];
  karteFrage.textContent = karte.frage;

  if (karteAntwort.textContent === "") {
    karteAntwort.textContent = karte.antwort;
  } else {
    karteAntwort.textContent = "";
  }
});

knopfWeiter.addEventListener("click", function () {
  if (anzahlKarten() === 0) {
    console.log("Noch keine Karte da");
    return;
  }

  // Nach der letzten Karte wieder bei der ersten anfangen.
  aktuelleKarte = aktuelleKarte + 1;
  if (aktuelleKarte === anzahlKarten()) {
    aktuelleKarte = 0;
  }

  karteFrage.textContent = karten[aktuelleKarte].frage;
  karteAntwort.textContent = "";
});

listeAnzeigen();
