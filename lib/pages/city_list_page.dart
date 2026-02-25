import 'package:flutter/material.dart';

// TODO (1): Importa il modello City
// import '../models/city.dart';

class CityListPage extends StatefulWidget {
  // TODO (2): Aggiungi il parametro cities al costruttore
  // final List<City> cities;
  // const CityListPage({super.key, required this.cities});

  const CityListPage({super.key});

  @override
  State<CityListPage> createState() => _CityListPageState();
}

class _CityListPageState extends State<CityListPage> {
  // ── PUNTI EXTRA: Ricerca per nome ───────────────────────────────────────
  // Per il filtro di ricerca usiamo DUE liste separate:
  //   - _allCities    → "source of truth", non viene mai modificato
  //   - _filtered     → lista usata dalla ListView, aggiornata dal filtro

  // TODO (EXTRA-1): Dichiara le due liste
  // List<City> _allCities = [];
  // List<City> _filtered  = [];

  // TODO (EXTRA-2): Dichiara il TextEditingController per la barra di ricerca
  // final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // TODO (3): Inizializza _allCities e _filtered con widget.cities
    // _allCities = widget.cities;
    // _filtered  = widget.cities;

    // TODO (EXTRA-3): Aggiungi un listener al controller per aggiornare _filtered
    // _searchController.addListener(_applyFilter);
  }

  // TODO (EXTRA-4): Implementa _applyFilter().
  //   Filtra _allCities per cityName (ignora maiuscole/minuscole)
  //   e aggiorna _filtered con setState.
  //
  // void _applyFilter() {
  //   final query = _searchController.text.toLowerCase();
  //   setState(() {
  //     _filtered = _allCities
  //         .where((c) => c.cityName.toLowerCase().contains(query))
  //         .toList();
  //   });
  // }

  @override
  void dispose() {
    // TODO (EXTRA-5): Fai dispose del controller per evitare memory leak
    // _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Città del Tour')),
      body: Column(
        children: [
          // ── Barra di ricerca (PUNTI EXTRA) ─────────────────────────
          // TODO (EXTRA-6): Aggiungi un TextField con il _searchController.
          //   Usa InputDecoration con hintText "Cerca città..." e un
          //   suffisso IconButton(Icons.clear) che pulisce il campo.
          //
          // Padding(
          //   padding: const EdgeInsets.all(12),
          //   child: TextField(
          //     controller: _searchController,
          //     decoration: InputDecoration(
          //       hintText: 'Cerca città...',
          //       prefixIcon: const Icon(Icons.search),
          //       suffixIcon: IconButton(
          //         icon: const Icon(Icons.clear),
          //         onPressed: () => _searchController.clear(),
          //       ),
          //       border: const OutlineInputBorder(),
          //     ),
          //   ),
          // ),

          // ── Lista delle città ───────────────────────────────────────
          Expanded(
            child: ListView.builder(
              // TODO (4): Sostituisci 0 con _filtered.length (o _allCities.length
              //           se non implementi il filtro)
              itemCount: 0,
              itemBuilder: (context, index) {
                // TODO (5): Prendi la città corrente dalla lista _filtered[index]
                // final city = _filtered[index];

                // TODO (6): Costruisci la riga della città.
                //   Suggerimento: usa un ListTile o una Card con:
                //     - leading: Image.network(city.imgUrl) in un ClipRRect tondo
                //     - title: Text(city.cityName)
                //     - subtitle: Text(city.cityDesc, maxLines: 2)
                return const ListTile(
                  title: Text('TODO: nome città'),
                  subtitle: Text('TODO: descrizione città'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
