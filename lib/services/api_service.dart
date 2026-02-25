import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/tour.dart';

/// Servizio responsabile di tutte le chiamate di rete (HTTP).
/// Utilizza il pacchetto [dio] che è molto potente per gestire le API.
class ApiService {
  static const String _baseUrl =
      'https://69846b7e885008c00db120c3.mockapi.io/api/v1';

  final Dio _dio = Dio(BaseOptions(baseUrl: _baseUrl));

  /// Recupera i tour del Giappone.
  Future<List<Tour>> getJapanTours() => _getToursByKey('japan');

  /// Recupera i tour della Francia.
  Future<List<Tour>> getFranceTours() => _getToursByKey('france');

  /// Recupera i tour degli Stati Uniti.
  Future<List<Tour>> getUsaTours() => _getToursByKey('usa');

  /// Helper privato: scarica l'intero JSON e restituisce i tour
  /// corrispondenti alla [countryKey] (es. "japan", "france", "usa").
  Future<List<Tour>> _getToursByKey(String countryKey) async {
    try {
      final response = await _dio.get('/Exam1');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        if (data.isEmpty) return [];

        final Map<String, dynamic> countriesMap =
            data[0] as Map<String, dynamic>;

        final List<dynamic>? countryList =
            countriesMap[countryKey] as List<dynamic>?;
        if (countryList == null) return [];

        return countryList
            .map((t) => Tour.fromJson(t as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      debugPrint('Errore _getToursByKey($countryKey): $e');
      return [];
    }
  }
}
