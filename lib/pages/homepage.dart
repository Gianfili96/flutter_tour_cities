import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // TODO: Istanzia l'ApiService
  // TODO: Dichiara una variabile per tenere il Tour scaricato, variabile di tipo Tour (vai a vedere la classe in /models)
  // TODO: Dichiara un Set<Marker> da passare alla GoogleMap

  // Stato di caricamento (mostra uno spinner mentre aspetti i dati)
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // TODO: chiama _downloadTour() qui dentro per avviare il download del tour che ti interessa
    // al lancio della pagina
  }

  // Metodo _downloadTour().
  //   - Scegli UNO tra: _apiService.getJapanTours() / getFranceTours() / getUsaTours()
  //   - Metti setState per aggiornare _tour e _isLoading
  //   - Costruisci i Marker dalle città del tour (usa _buildMarkers)
  //
  Future<void> _downloadTour() async {
    setState(() => _isLoading = true);
    final tours = await _apiService.getJapanTours(); // ← cambia a piacere
    if (tours.isNotEmpty) {
      setState(() {
        _tour = tours.first;
        _markers = _buildMarkers(_tour!.cities);
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  // TODO: Implementa _buildMarkers(List<City> cities).
  //   - Per ogni City crea un Marker con MarkerId(city.cityName)
  //   - Usa LatLng(city.lat, city.lng) come position
  //   - NON AGGIUNGERE un InfoWindow
  //
  Set<Marker> _buildMarkers(List<City> cities) {
    return ...;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Mostra il titolo del tour scelto nell'AppBar (usa _tour?.title)
        title: const Text('Tour'),
        actions: [
          // Aggiungi un IconButton (es. Icons.list) che navighi
          // alla CityListPage passando _tour!.cities come argomento.
          // Disabilita il pulsante se _tour è null.
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Immagine di copertina del Tour ─────────────────────
                // Mostra l'immagine del tour
                // Usa un placeholder se null.
                const SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: ColoredBox(
                    color: Colors.black12,
                    child: Center(
                      child: Text(
                        'Immagine di copertina del Tour',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mostra i dettagli del tour come da design',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: Card(
                      child: Center(
                        child: Text(
                          'TODO: mappa',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
