import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../models/tour.dart';
import '../models/city.dart';
import '../services/api_service.dart';
import 'city_list_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final ApiService _apiService = ApiService();

  Tour? _tour;
  Set<Marker> _markers = {};
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _downloadTour();
  }

  Future<void> _downloadTour() async {
    setState(() => _isLoading = true);

    final tours = await _apiService.getJapanTours();

    if (tours.isNotEmpty) {
      final t = tours.first;

      t.gallery1 = "assets/images/gallery1.jpg";
      t.gallery2 = "assets/images/gallery2.jpg";
      t.gallery3 = "assets/images/gallery3.jpg";

      setState(() {
        _tour = t;
        _markers = _buildMarkers(_tour!.cities);
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Set<Marker> _buildMarkers(List<City> cities) {
    return cities.map((city) {
      return Marker(
        markerId: MarkerId(city.cityName),
        position: LatLng(city.lat, city.lng),
      );
    }).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),

                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _tour?.title ?? '',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Text(
                            _tour?.flag ?? '',
                            style: const TextStyle(fontSize: 26),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _tour?.country ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Text(
                        _tour?.tourDesc ?? '',
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        "Gallery",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          _buildGalleryImage(_tour?.gallery1),
                          const SizedBox(width: 12),
                          _buildGalleryImage(_tour?.gallery2),
                          const SizedBox(width: 12),
                          _buildGalleryImage(_tour?.gallery3),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: Card(
                      child: _tour == null
                          ? const Center(
                              child: Text(
                                'Nessuna mappa disponibile',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : GoogleMap(
                              initialCameraPosition: CameraPosition(
                                target: LatLng(_tour!.lat, _tour!.lng),
                                zoom: 5,
                              ),
                              markers: _markers,
                            ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildHeader() {
    if (_tour == null) {
      return const SizedBox(
        height: 350,
        child: ColoredBox(color: Colors.black12),
      );
    }

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(0),
        bottomRight: Radius.circular(0),
      ),
      child: Stack(
        children: [
          SizedBox(
            height: 350,
            width: double.infinity,
            child: Image.network(_tour!.imgUrl, fit: BoxFit.cover),
          ),

          Container(height: 350),

          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Row(
              children: [
                _buildTopButton(
                  icon: Icons.arrow_back,
                  onTap: null,
                  enabled: false,
                ),
                const Spacer(),

                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: _buildTopButton(
                    icon: Icons.list,
                    onTap: () {
                      if (_tour != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CityListPage(cities: _tour!.cities),
                          ),
                        );
                      }
                    },
                  ),
                ),

                const SizedBox(width: 12),

                _buildTopButton(icon: Icons.share, onTap: null, enabled: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopButton({
    required IconData icon,
    VoidCallback? onTap,
    bool enabled = true,
  }) {
    return Opacity(
      opacity: enabled ? 1.0 : 1.0,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 255, 255),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: const Color.fromARGB(255, 0, 0, 0),
            size: 22,
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryImage(String? url) {
    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 90,
          child: url != null
              ? Image.asset(url, fit: BoxFit.cover)
              : Container(color: Colors.black12),
        ),
      ),
    );
  }
}
