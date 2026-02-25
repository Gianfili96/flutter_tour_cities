class City {
  // Scrivi le variabili della classe

  const City({
    // Scrivi qui le variabili del costruttore
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      cityName: json['cityName'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      cityDesc: json['cityDesc'] as String,
      imgUrl: json['imgUrl'] as String,
      gallery: List<String>.from(json['gallery'] as List),
    );
  }
}

/*
  Struttura JSON di City:
  {
    "cityName": String,
    "lat":      double,
    "lng":      double,
    "cityDesc": String,
    "imgUrl":   String,
    "gallery":  List<String>
  }
*/
