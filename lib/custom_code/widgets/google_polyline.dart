// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Third-party packages
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GooglePolyline extends StatefulWidget {
  const GooglePolyline({
    super.key,
    this.width,
    this.height,
    required this.origin,
    required this.destination,
    required this.apiKey,
  });

  final double? width;
  final double? height;

  /// Pass FlutterFlow LatLng, will convert inside
  final LatLng origin; // FlutterFlow LatLng
  final LatLng destination; // FlutterFlow LatLng

  final String apiKey;

  @override
  State<GooglePolyline> createState() => _GooglePolylineState();
}

class _GooglePolylineState extends State<GooglePolyline> {
  late gmaps.GoogleMapController mapController;
  Set<gmaps.Marker> markers = {};
  Set<gmaps.Polyline> polylines = {};

  // Convert FlutterFlow LatLng → gmaps.LatLng
  gmaps.LatLng get originGmaps =>
      gmaps.LatLng(widget.origin.latitude, widget.origin.longitude);
  gmaps.LatLng get destinationGmaps =>
      gmaps.LatLng(widget.destination.latitude, widget.destination.longitude);

  @override
  void initState() {
    super.initState();
    _setupMarkers();
    _drawRoute();
  }

  void _setupMarkers() {
    markers.add(gmaps.Marker(
      markerId: const gmaps.MarkerId('origin'),
      position: originGmaps,
      infoWindow: const gmaps.InfoWindow(title: 'Origin'),
      icon: gmaps.BitmapDescriptor.defaultMarkerWithHue(
          gmaps.BitmapDescriptor.hueGreen), // Green for origin
      anchor: const Offset(0.5, 1.0), // Adjust anchor for bigger effect
    ));

    markers.add(gmaps.Marker(
      markerId: const gmaps.MarkerId('destination'),
      position: destinationGmaps,
      infoWindow: const gmaps.InfoWindow(title: 'Destination'),
      icon: gmaps.BitmapDescriptor.defaultMarkerWithHue(
          gmaps.BitmapDescriptor.hueRed), // Red for destination
      anchor: const Offset(0.5, 1.0),
    ));
  }

  void _drawRoute() async {
    final url =
        'https://maps.googleapis.com/maps/api/directions/json?origin=${widget.origin.latitude},${widget.origin.longitude}&destination=${widget.destination.latitude},${widget.destination.longitude}&mode=driving&key=${widget.apiKey}';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    if (data['status'] == 'OK') {
      final points = data['routes'][0]['overview_polyline']['points'];

      // Decode polyline
      final decodedPoints = PolylinePoints.decodePolyline(points);

      final polylineCoordinates = decodedPoints
          .map((e) => gmaps.LatLng(e.latitude, e.longitude))
          .toList();

      setState(() {
        polylines.add(gmaps.Polyline(
          polylineId: const gmaps.PolylineId('route'),
          points: polylineCoordinates,
          color: Colors.blue,
          width: 7,
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 300,
      child: gmaps.GoogleMap(
        mapType: gmaps.MapType.satellite, // Satellite mode
        initialCameraPosition: gmaps.CameraPosition(
          target: originGmaps,
          zoom: 12,
        ),
        markers: markers,
        polylines: polylines,
        zoomGesturesEnabled: true,
        scrollGesturesEnabled: true,
        tiltGesturesEnabled: true,
        rotateGesturesEnabled: true,
        myLocationEnabled: false,
        myLocationButtonEnabled: false,
        onMapCreated: (controller) {
          mapController = controller;
        },
      ),
    );
  }
}
