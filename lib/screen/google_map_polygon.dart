import 'dart:async';
import 'dart:collection';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_map/screen/custom_info_window.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapPolygon extends StatefulWidget {
  const GoogleMapPolygon({super.key});

  @override
  State<GoogleMapPolygon> createState() => _GoogleMapPolygonState();
}

class _GoogleMapPolygonState extends State<GoogleMapPolygon> {
  Set<Polygon> polygons = {};
  Set<Marker> markers = {};

  List<LatLng> polygonPoints = [
    const LatLng(28.535517, 77.391029),
    const LatLng(28.535517, 77.411029),
    const LatLng(28.515517, 77.411029),
    const LatLng(28.515517, 77.391029),
  ];

  @override
  void initState() {
    super.initState();

    // ✅ Polygon add
    polygons.add(
      Polygon(
        polygonId: const PolygonId("area1"),
        points: polygonPoints,
        strokeColor: Colors.blue,
        strokeWidth: 5,
        fillColor: Colors.blue.withOpacity(0.3),
      ),
    );

    // ✅ Har point par marker add
    for (int i = 0; i < polygonPoints.length; i++) {
      markers.add(
        Marker(
          markerId: MarkerId('marker_$i'),
          position: polygonPoints[i],
          infoWindow: InfoWindow(title: 'Point ${i + 1}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Google Map Polygon')),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CustomInfoWindows(),
                ),
              );
            },
            icon: const Icon(Icons.arrow_forward),
          ),
        ],
      ),
      body: GoogleMap(
        polygons: polygons,
        markers: markers,
        initialCameraPosition: CameraPosition(
          target: polygonPoints[0],
          zoom: 13,
        ),
      ),
    );
  }
}

class GoogleMapPolyline extends StatelessWidget {
  const GoogleMapPolyline({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text('Google Map Polyline'))),
      body: const Center(child: Text('Polyline screen not implemented yet')),
    );
  }
}
