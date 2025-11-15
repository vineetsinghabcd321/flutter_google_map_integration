import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_map/screen/google_map_polyline.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  LatLng myCurrentLocation = const LatLng(28.535517, 77.391029);
  GoogleMapController? mapController;
  Set<Marker> markers = {};

  /* BitmapDescriptor customIcon = BitmapDescriptor.defaultMarker;

  @override
  void initState() {
    super.initState();
    customMarker();
  }

  void customMarker() {
    BitmapDescriptor.asset(
      const ImageConfiguration(),
      'assets/images/rapido.jpg',
    ).then((icon) {
      setState(() {
        customIcon = icon;
      });
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text('Home Screen')),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GoogleMapPolyline(),
                ),
              );
            },
            icon: const Icon(Icons.arrow_forward),
          ),
        ],
      ),
      body: GoogleMap(
        myLocationEnabled: true,
        markers: markers,
        onMapCreated: (GoogleMapController controller) {
          mapController = controller;
        },
        initialCameraPosition: CameraPosition(
          target: myCurrentLocation,
          zoom: 14.0,
        ),
        //   myLocationEnabled: true,
        myLocationButtonEnabled: true,
        /*    markers: {
          Marker(
            markerId: const MarkerId('currentLocation'),
            position: myCurrentLocation,
            infoWindow: const InfoWindow(title: 'My Current Location'),
            draggable: true,
            onDragEnd: (value) {},
            icon: customIcon,
          ),
        },
        */
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Position position = await currentLocation();
          mapController?.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: LatLng(position.latitude, position.longitude),
                zoom: 14.0,
              ),
            ),
          );
          markers.clear();
          markers.add(
            Marker(
              markerId: const MarkerId("This is my location"),
              position: LatLng(position.latitude, position.longitude),
            ),
          );
          setState(() {});
        },
        child: const Icon(Icons.my_location, size: 30),
      ),
    );
  }

  Future<Position> currentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // check if the location services are enabled or not
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled');
    }

    // check permission status and request if necessary
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    // Permissions granted -> get current position
    final Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Update UI state and marker
    setState(() {
      myCurrentLocation = LatLng(position.latitude, position.longitude);
      markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: myCurrentLocation,
          infoWindow: const InfoWindow(title: 'My Current Location'),
        ),
      );
      // Move camera if controller is ready
      try {
        mapController?.animateCamera(CameraUpdate.newLatLng(myCurrentLocation));
      } catch (_) {}
    });

    return position;
  }
}
