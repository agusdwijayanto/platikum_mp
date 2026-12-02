import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class P14MapsPage extends StatelessWidget {
  const P14MapsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Koordinat Monas, Jakarta: -6.1754, 106.8272
    final LatLng monasCoord = LatLng(-6.1754, 106.8272);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 14 - Maps API (OpenStreetMap)'),
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: monasCoord,
              initialZoom: 15.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.pratikum_mp',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: monasCoord,
                    width: 80,
                    height: 80,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 48,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Monumen Nasional (Monas)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text('Koordinat: -6.1754, 106.8272'),
                    SizedBox(height: 2),
                    Text(
                      'Peta menggunakan flutter_map & OpenStreetMap (tanpa API key).',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
