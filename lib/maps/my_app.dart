import 'dart:async';
import 'dart:core';

import 'package:flutter/material.dart';
import 'package:flutter_with_google_maps/core/functions/determine_location.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  GoogleMapController? _mapController;
  bool _isLoadingLocation = false;
  final Marker cairoTower = Marker(
    markerId: MarkerId('cairoTower'),
    position: LatLng(30.0459, 31.2243),
    infoWindow: InfoWindow(
      title: "برج القاهرة",
      snippet: "من اهم المعالم السياحية في القاهرة",
    ),
    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
  );

  final Set<Polyline> routeLine ={ 
    Polyline(
      polylineId: PolylineId("route_line"),

      points: const <LatLng>[
        LatLng(30.0444, 31.2357),
        LatLng(30.0500, 31.2400),
        LatLng(30.0600, 31.2500),
      ],
      color: Colors.cyan,
    ),
  };

  Future<void> _moveToUserLocation(double lat, double lng) async {
    if (_mapController == null) return;

    await _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: LatLng(lat, lng), zoom: 20.0),
      ),
    );
  }

  Future<void> _getUserLocation() async {
    if (_isLoadingLocation) {
      return;
    }

    setState(() {
      _isLoadingLocation = true;
    });

    try {
      final Position position = await determinePosition();

      if (!mounted) {
        return;
      }
      _moveToUserLocation(position.latitude, position.longitude);
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to get location: $e")));
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingLocation = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Maps"),
        centerTitle: true,
        elevation: 50,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          zoom: 10,
          target: LatLng(30.822565, 28.944509),
        ),
        mapType: MapType.hybrid,
        markers: {cairoTower},
        polylines: routeLine,

        onMapCreated: (controller) {
          _mapController = controller;
        },
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isLoadingLocation ? null : _getUserLocation,
        child: _isLoadingLocation
            ? const CircularProgressIndicator(color: Colors.white)
            : const Icon(Icons.location_on),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniStartFloat,
    );
  }
}
