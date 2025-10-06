import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class ArequipaMapView extends StatelessWidget {
  const ArequipaMapView({super.key});

  @override
  Widget build(BuildContext context) {
    const LatLng arequipa = LatLng(-16.409, -71.537);
    return FlutterMap(
      options: const MapOptions(
        initialCenter: arequipa,
        initialZoom: 12,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: ['a', 'b', 'c'],
          userAgentPackageName: 'com.example.agrosyntax',
        ),
        MarkerLayer(markers: <Marker>[
          Marker(
            point: arequipa,
            width: 40,
            height: 40,
            child: const Icon(Icons.place, color: Colors.red),
          ),
        ]),
      ],
    );
  }
}


