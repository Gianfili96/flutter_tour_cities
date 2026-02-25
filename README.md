[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/uDmriFMm)
# 🌍 Esame Flutter — Tour del Mondo

## 📋 Consegna

Crea un'app mobile Flutter per visualizzare tour di viaggio usando i dati scaricati dall'API.

> **Design di riferimento** → cartella `assets/plan/`
> - `design_tour_e_citta.png` → Homepage con dettagli del tour e mappa
> - `design_pagina_citta.png` → Pagina lista scrollabile delle città nel tour
> - `esempio_mappa_citta_nel_tour.png` → Esempio marker sulla mappa da mettere nella homepage

Link al design, ma vi bastano le foto in assets/plan/
https://dribbble.com/shots/22977184-Tripify-AI-Trip-Planner-App-UI-Kit

---

## ✅ Requisiti (in ordine di importanza)

| # | Requisito |
|---|-----------|
| 1 | Download del tour scelto all'apertura della Homepage |
| 2 | GoogleMap con marker per ogni città del campo `cities` del Tour |
| 3 | Tutti i dati del Tour visibili in Homepage (`title`, `flag`, `country`, `tourDesc`, `imgUrl`) |
| 4 | UI fedele al design in `assets/plan/` |
| 5 | Seconda pagina con lista scrollabile delle città del Tour |

**⭐ PUNTI EXTRA:** filtro di ricerca per nome nella pagina delle città.
Gestisci **due array separati**: `_allCities` (source of truth, non toccare mai) e `_filtered` (usato dalla ListView, aggiornato dal filtro) — così non riscarichi i dati ad ogni ricerca.

---

## 🗂️ Struttura da completare

```
lib/
├── models/
│   ├── tour.dart          parzialmente pronto
│   └── city.dart          parzialmente pronto
├── services/
│   └── api_service.dart   ✅ già pronto — vedi metodi sotto
└── pages/
    ├── homepage.dart      ← completa i TODO (1)-(16)
    └── city_list_page.dart← completa i TODO (1)-(6) + EXTRA per i punti bonus
```

---

## 🌐 API — Metodi disponibili in `ApiService`

Scegli **uno solo** dei tre metodi in base alla nazione che vuoi mostrare:

```dart
final _apiService = ApiService();

// Scegli UNO:
await _apiService.getJapanTours();   // 🇯🇵 Giappone
await _apiService.getFranceTours();  // 🇫🇷 Francia
await _apiService.getUsaTours();     // 🇺🇸 USA
```

Ogni metodo restituisce `Future<List<Tour>>`. Il tour che ti serve è `tours.first`.

---

## 🗺️ Struttura JSON

### Tour
```json
{
  "id":       1,
  "title":    "Il Cammino del Sol Levante",
  "tourDesc": "Un viaggio indimenticabile...",
  "country":  "Japan",
  "flag":     "🇯🇵",
  "lat":      35.6895,
  "lng":      139.6917,
  "imgUrl":   "https://...",
  "cities":   [ ... lista di City ... ]
}
```

### City
```json
{
  "cityName": "Tokyo",
  "lat":      35.6762,
  "lng":      139.6503,
  "cityDesc": "La vibrante capitale...",
  "imgUrl":   "https://...",
  "gallery":  ["https://...", "https://..."]
}
```

---

## 🔑 API Key Google Maps

La chiave è già configurata nel progetto (AndroidManifest e AppDelegate).
Puoi usarla direttamente senza modificare nulla.

---

# Mappe in Flutter: Google Maps & OS Free Map

Questo progetto pratico dimostra agli studenti come integrare correttamente le mappe all'interno di un'applicazione Flutter, illustrando sia la soluzione ufficiale (Google) che l'alternativa open-source gratuita.

## 1. Google Maps (Pacchetto: `google_maps_flutter`)

L'integrazione nativa di Google Maps offre prestazioni eccellenti (soprattutto nel rendering 3D) e l'ecosistema completo di Google.

### Come Ottenere l'API Key
Google Maps richiede **due chiavi API distinte** (o una configurata per entrambe le piattaforme) dalla Google Cloud Platform (GCP).
1. Vai su [Google Cloud Console](https://console.cloud.google.com/).
2. Crea un nuovo Progetto.
3. Nel menu di navigazione, seleziona "API e servizi" > "Libreria".
4. Cerca e abilita **Maps SDK for Android**, **Maps SDK for iOS** e, se ti interessa testare/rilasciare anche per web, abilita anche **Maps JavaScript API**.
5. Vai su "Credenziali" e clicca "Crea credenziali" > "Chiave API".

#### Come Proteggere la Chiave e Limitare i Costi
Per evitare che gli studenti (o terzi) abusino della tua chiave generandoti costi inaspettati su Google Cloud, **devi** impostare dei limiti:

1. **Restrizioni API (Fondamentale):**
   - Vai su "Credenziali", clicca sulla tua Chiave API.
   - Sotto "Restrizioni API", seleziona "Limita chiave" e spunta **SOLO** `Maps SDK for Android`, `Maps SDK for iOS` e `Maps JavaScript API` (se usi il web). In questo modo la chiave non potrà essere usata per servizi costosi come Directions API o Places API.

2. **Restrizioni Applicazione (Raccomandato):**
   - Sempre nella pagina della chiave, sotto "Restrizioni applicazione", seleziona "App Android" e "App iOS".
   - Inserisci il nome pacchetto (es. `com.example.g_maps`) e il fingerprint SHA-1 (per Android) o il Bundle ID (per iOS). Questo impedisce che la chiave venga usata in app diverse dalla tua.

3. **Quote e Limiti di Utilizzo (Sicurezza Extra):**
   - Vai su "API e servizi" > "API abilitate e servizi".
   - Clicca su "Maps SDK for Android" (e poi ripeti per iOS) > tab "Quote e limiti sistema".
   - Riduci il limite `Map loads per day` (Caricamenti mappa al giorno) a un numero basso come `100` o `500`. Di default è illimitato. Superato questo limite, la mappa nell'app smetterà semplicemente di caricarsi, ma tu non pagherai nulla.

### Configurazione Progetto

**Android:** in `android/app/src/main/AndroidManifest.xml`, dentro il tag `<application>`:
```xml
<meta-data android:name="com.google.android.geo.API_KEY"
           android:value="AIzaSyBR79cr8hz7xRlSvgLOh2bM6beMkUQllKE"/>
```

**iOS:** in `ios/Runner/AppDelegate.swift`:
```swift
import UIKit
import Flutter
import GoogleMaps // 1. Aggiungi questo

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("AIzaSyBR79cr8hz7xRlSvgLOh2bM6beMkUQllKE") // 2. Aggiungi questo
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

**Web:** in `web/index.html`, dentro il tag `<head>`:
```html
<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBR79cr8hz7xRlSvgLOh2bM6beMkUQllKE"></script>
```

### Personalizzazione (Styling)
Puoi personalizzare i colori della mappa passando una stringa JSON generata dal sito [Snazzy Maps](https://snazzymaps.com/) o [Google Styling Wizard](https://mapstyle.withgoogle.com/) al controller:
```dart
_mapController.setMapStyle(tuaStringaJson);
```

---

## 2. OpenStreetMap Free (Pacchetto: `flutter_map`)

Questa è l'alternativa più usata e votata, basata su un sistema a layer sovrapposti (simile a Leaflet in ambiente web).
- **Vantaggi:** Nessuna carta di credito richiesta. Nessuna API Key necessaria per il server Tile di base, niente configurazione su Android/iOS.
- **Svantaggi:** Richiede una connessione per scaricare i Tile, e server OSM standard possono essere bloccati se fai troppo traffico.

### Personalizzazione (Styling)
La "mappa" vera e propria è data dalle immagini scaricate dal parametro `urlTemplate` dentro il `TileLayer`.
Puoi cambiare totalmente l'aspetto (dark, satellitare, terrain) registrandoti a servizi Layer di terze parti (es. Mapbox, Stadia Maps) e cambiando semplicemente quell'URL! Ad esempio per MapBox:
`https://api.mapbox.com/styles/v1/mapbox/dark-v10/tiles/256/{z}/{x}/{y}@2x?access_token=TUO_TOKEN`

---

## 3. Casi d'Uso Didattici Introdotti nel Codice

Per arricchire la lezione, in entrambe le implementazioni (Google Maps e OSM) troverete i seguenti componenti visivi che mimano le feature delle app moderne:

*   **Marker / Pin (Punti di Interesse):**
    *   *A cosa serve:* Mostrare la posizione esatta di un ristorante, un utente in tempo reale, o una città.
    *   *Implementazione:* Al click su un Marker, la mappa reagisce aprendo un pannello informativo. Per una UI moderna e cross-platform, invece di usare i classici `InfoWindow` nativi (Google) o gli `SnackBar` (OSM), abbiamo implementato un **AnimedPositioned Custom Top Box**: una `Card` in cima allo schermo che scende fluidamente con un'animazione quando l'utente seleziona il luogo. Mostra un titolo, uno snippet di testo e un pulsante per essere chiuso. Questa tecnica usa lo `Stack` e il `setState` di Flutter, dimostrando massima flessibilità.
*   **Polylines (Percorsi):**
    *   *A cosa serve:* Tracciare itinerari da un punto A a un punto B (es. calcolo del percorso in Uber o Deliveroo) fornendo una lista ordinata di coordinate GPS.
*   **Circles (Geofencing e Copertura):**
    *   *A cosa serve:* Ottimo per mostrare all'utente l'area coperta da un servizio (es. "Consegniamo entro un raggio di 1.5km"). In un'app reale, se la posizione GPS dell'utente corrente si trova fuori dal raggio del cerchio (calcolabile tramite formule matematiche o librerie geolocator), l'app disabilita il checkout.
*   **Polygons (Quartieri e Aree Limitate):**
    *   *A cosa serve:* Stesso scopo del cerchio ma per aree asimmetriche (es. zone ZTL cittadine, confini di stato o quartieri). Definito unendo 3 o più Coordinate.
*   **Camera Animations (Navigazione Libera):**
    *   *A cosa serve:* Tramite il `MapController` nativo di entrambe le librerie, la pressione di un bottone scatena il ricalcolo e lo spostamento animato verso una nuova coordinata, replicando il concetto di "Vai alla mia posizione" o la ricerca dinamica di un indirizzo.
*   **Geolocalizzazione (GPS) e Gestione Permessi:**
    *   *A cosa serve:* Per permettere all'utente di centrare la mappa sulla propria posizione tramite un bottone dedicato.
    *   *Implementazione:* Abbiamo utilizzato il pacchetto esterno `geolocator`. 
        *   Su **Android**, abbiamo dichiarato nel file `AndroidManifest.xml` i permessi `ACCESS_FINE_LOCATION` e `ACCESS_COARSE_LOCATION`.
        *   Su **iOS**, abbiamo aggiunto in `Info.plist` le chiavi `NSLocationWhenInUseUsageDescription` e `NSLocationAlwaysUsageDescription`.
    *   *Gestione degli errori (Fallback):* Nel codice, abbiamo implementato un controllo asincrono (`Geolocator.checkPermission()` e `Geolocator.isLocationServiceEnabled()`). Se l'utente nega i permessi o ha il GPS spento, l'app non va in crash ma esegue un "fallback didattico": mostra uno `SnackBar` di avviso e sposta di default la camera al centro della città di Palermo. Questo insegna come gestire scenari in cui l'utente nega le autorizzazioni.
