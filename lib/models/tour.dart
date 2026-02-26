import 'city.dart';

class Tour {
  Tour({
    required this.id,
    required this.title,
    required this.tourDesc,
    required this.country,
    required this.flag,
    required this.lat,
    required this.lng,
    required this.imgUrl,
    required this.cities,
    this.gallery1,
    this.gallery2,
    this.gallery3,
  });

  final int id;
  final String title;
  final String tourDesc;
  final String country;
  final String flag;
  final double lat;
  final double lng;
  final String imgUrl;
  final List<City> cities;
  String? gallery1;
  String? gallery2;
  String? gallery3;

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

      gallery1: json['gallery1'] as String?,
      gallery2: json['gallery2'] as String?,
      gallery3: json['gallery3'] as String?,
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
