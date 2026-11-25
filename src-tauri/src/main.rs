// Programmkern der Lernkarten-Anwendung.
// Diese Datei ist vollständig vorbereitet und wird im Kurs nur gelesen (Baustein K5).

#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

use serde::{Deserialize, Serialize};
use std::fs;
use std::path::PathBuf;
use tauri::Manager;

// Eine Karte hat eine Frage und eine Antwort.
// Das entspricht genau dem Objekt { frage: "...", antwort: "..." } in app.js.
#[derive(Serialize, Deserialize)]
struct Karte {
    frage: String,
    antwort: String,
}

// Wo liegt die Datei? Im Datenordner der Anwendung:
// im Entwicklungslauf ~/.local/share/de.metarow.Lernkarten/lernkarten.json,
// als Flatpak im abgetrennten Bereich unter ~/.var/app/de.metarow.Lernkarten/
fn datei_pfad(app: &tauri::AppHandle) -> Result<PathBuf, String> {
    let ordner = app.path().app_data_dir().map_err(|e| e.to_string())?;
    fs::create_dir_all(&ordner).map_err(|e| e.to_string())?;
    Ok(ordner.join("lernkarten.json"))
}

// Aufruf aus app.js: invoke("karten_speichern", { karten: karten })
// Schreibt die ganze Liste als Text in die Datei.
#[tauri::command]
fn karten_speichern(app: tauri::AppHandle, karten: Vec<Karte>) -> Result<(), String> {
    let text = serde_json::to_string_pretty(&karten).map_err(|e| e.to_string())?;
    fs::write(datei_pfad(&app)?, text).map_err(|e| e.to_string())
}

// Aufruf aus app.js: invoke("karten_laden")
// Liest die Datei und gibt die Liste zurück.
// Gibt es die Datei noch nicht, kommt eine leere Liste zurück.
#[tauri::command]
fn karten_laden(app: tauri::AppHandle) -> Result<Vec<Karte>, String> {
    match fs::read_to_string(datei_pfad(&app)?) {
        Ok(text) => serde_json::from_str(&text).map_err(|e| e.to_string()),
        Err(_) => Ok(Vec::new()),
    }
}

fn main() {
    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![karten_speichern, karten_laden])
        .run(tauri::generate_context!())
        .expect("Fehler beim Start der Anwendung");
}
