import 'package:flutter/material.dart';
import 'package:google_map/screen/google_map_polygon.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapPolyline extends StatefulWidget {
  const GoogleMapPolyline({super.key});

  @override
  State<GoogleMapPolyline> createState() => _GoogleMapPolylineState();
}

class _GoogleMapPolylineState extends State<GoogleMapPolyline> {
  LatLng myCurrentLocation = const LatLng(28.535517, 77.391029);
  Set<Marker> markers = {};

  final Set<Polyline> _polyLine = {};

  List<LatLng> pointOnMap = [
    const LatLng(28.481303, 77.504137),
    const LatLng(28.459517, 77.507507),
    const LatLng(28.444482, 77.512596),
    const LatLng(28.432935, 77.518112),
    const LatLng(28.424823, 77.522823),
  ];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < pointOnMap.length; i++) {
      markers.add(
        Marker(
          markerId: MarkerId(i.toString()),
          position: pointOnMap[i],
          infoWindow: const InfoWindow(
            title: "place around my Country",
            snippet: " So Beautiful",
          ),
          icon: BitmapDescriptor.defaultMarker,
        ),
      );
      _polyLine.add(
        Polyline(
          polylineId: const PolylineId("Id1"),
          points: pointOnMap,
          color: Colors.blue,
          width: 4,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Google Map Polyline')),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GoogleMapPolygon(),
                ),
              );
            },
            icon: const Icon(Icons.arrow_forward),
          ),
        ],
      ),
      body: GoogleMap(
        polylines: _polyLine,
        myLocationEnabled: true,
        markers: markers,
        initialCameraPosition: CameraPosition(
          target: pointOnMap[0],
          zoom: 14.0,
        ),
      ),
    );
  }
}
