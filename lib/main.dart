import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_map/screen/custom_info_window.dart';
import 'package:google_map/screen/google_map_polygon.dart';
import 'package:google_map/screen/google_map_polyline.dart';
import 'package:google_map/screen/home_screen.dart';

void main() {
  runApp(const GoggleMap());
}

class GoggleMap extends StatefulWidget {
  const GoggleMap({super.key});

  @override
  State<GoggleMap> createState() => _GoggleMapState();
}

class _GoggleMapState extends State<GoggleMap> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}
