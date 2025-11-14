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

import 'package:google_maps_flutter/google_maps_flutter.dart' as gmap;
import 'package:geolocator/geolocator.dart'; // For getting user location

class GoogleMapSinglePin extends StatefulWidget {
  const GoogleMapSinglePin({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<GoogleMapSinglePin> createState() => _GoogleMapSinglePinState();
}

class _GoogleMapSinglePinState extends State<GoogleMapSinglePin> {
  gmap.GoogleMapController? _mapController;
  gmap.Marker? _currentMarker;
  gmap.LatLng? _currentPosition;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = gmap.LatLng(position.latitude, position.longitude);
      _currentMarker = gmap.Marker(
        markerId: const gmap.MarkerId("selected"),
        position: _currentPosition!,
      );

      // Update AppState
      FFAppState().update(() {
        FFAppState().pinLatLng =
            "${_currentPosition!.latitude},${_currentPosition!.longitude}";
      });
    });

    // Move camera to current position
    _mapController?.animateCamera(
      gmap.CameraUpdate.newCameraPosition(
        gmap.CameraPosition(target: _currentPosition!, zoom: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: gmap.GoogleMap(
        mapType: gmap.MapType.satellite, // Satellite mode
        initialCameraPosition: gmap.CameraPosition(
          target: _currentPosition ?? const gmap.LatLng(14.9536161, 120.900944),
          zoom: 12,
        ),
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomGesturesEnabled: true,
        scrollGesturesEnabled: true,
        tiltGesturesEnabled: true,
        rotateGesturesEnabled: true,
        onMapCreated: (controller) {
          _mapController = controller;
          if (_currentPosition != null) {
            _mapController!.animateCamera(
              gmap.CameraUpdate.newCameraPosition(
                gmap.CameraPosition(target: _currentPosition!, zoom: 16),
              ),
            );
          }
        },
        markers: _currentMarker != null ? {_currentMarker!} : {},
        onTap: (gmap.LatLng position) {
          setState(() {
            _currentMarker = gmap.Marker(
              markerId: const gmap.MarkerId("selected"),
              position: position,
            );

            // Save to AppState as "lat,lng"
            FFAppState().update(() {
              FFAppState().pinLatLng =
                  "${position.latitude},${position.longitude}";
            });
          });
        },
      ),
    );
  }
}
