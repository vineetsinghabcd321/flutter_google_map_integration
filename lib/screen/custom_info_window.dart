import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomInfoWindows extends StatefulWidget {
  const CustomInfoWindows({super.key});

  @override
  State<CustomInfoWindows> createState() => _CustomInfoWindowsState();
}

class _CustomInfoWindowsState extends State<CustomInfoWindows> {
  final CustomInfoWindowController customInfoWindowController =
      CustomInfoWindowController();
  Set<Marker> marker = {};
  final List<LatLng> latlongPoint = [
    LatLng(28.5175, 81.77873),
    LatLng(27.7293, 85.3343),
    LatLng(28.2096, 83.9856),
  ];
  //coresponding names for the locations
  final List<String> locationNames = ["Surkhet", "Kathmandu", "Pokhara"];

  //Coresponding images URls fr the locations
  final List<String> locationImages = [
    "https://images.pexels.com/photos/13047350/pexels-photo-13047350.jpeg",
    "https://images.pexels.com/photos/14989387/pexels-photo-14989387.jpeg",
    "https://www.shutterstock.com/shutterstock/photos/2339296505/display_1500/stock-photo-most-beautiful-views-at-surkhet-nepal-that-places-natural-environment-and-not-pollution-area-it-2339296505.jpg",
  ];

  @override
  void initState() {
    displayInfo();
    super.initState();
  }

  displayInfo() {
    for (int i = 0; i < latlongPoint.length; i++) {
      marker.add(
        Marker(
          markerId: MarkerId(i.toString()),

          icon: BitmapDescriptor.defaultMarker,
          position: latlongPoint[i],
          onTap: () {
            customInfoWindowController.addInfoWindow!(
              Container(
                child: Column(
                  children: [
                    Image.network(
                      locationImages[i],
                      height: 125,
                      width: 200,
                      fit: BoxFit.cover,
                    ),
                    Text(
                      locationNames[i],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              latlongPoint[i],
            );
          },
        ),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text('Custom Info Window'))),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(28.478349, 77.503083),
              zoom: 5,
            ),

            markers: marker,
            onMapCreated: (GoogleMapController controller) {
              customInfoWindowController.googleMapController = controller;
            },
          ),
          CustomInfoWindow(
            controller: customInfoWindowController,
            height: 180,
            width: 260,
          ),
        ],
      ),
    );
  }
}
