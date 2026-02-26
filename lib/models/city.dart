class City {
  const City({
    required this.cityName,
    required this.lat,
    required this.lng,
    required this.cityDesc,
    required this.imgUrl,
    required this.gallery,
  });

  final String cityName;
  final double lat;
  final double lng;
  final String cityDesc;
  final String imgUrl;
  final List<String> gallery;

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

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'lat': lat,
      'lng': lng,
      'cityDesc': cityDesc,
      'imgUrl': imgUrl,
      'gallery': gallery,
    };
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
