import 'city.dart';

class Tour {
  // Scrivi le variabili della classe

  const Tour({
    // Scrivi qui le variabili del costruttore
  });

  factory Tour.fromJson(Map<String, dynamic> json) {
    return Tour(
      id: json['id'] as int,
      title: json['title'] as String,
      tourDesc: json['tourDesc'] as String,
      country: json['country'] as String,
      flag: json['flag'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      imgUrl: json['imgUrl'] as String,
      cities: (json['cities'] as List)
          .map((c) => City.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}

/*
  Struttura JSON di Tour:
  {
    "id":       int,
    "title":    String,
    "tourDesc": String,
    "country":  String,
    "flag":     String,
    "lat":      double,
    "lng":      double,
    "imgUrl":   String,
    "cities":   List<City>
  }
*/
