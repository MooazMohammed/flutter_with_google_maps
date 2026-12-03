import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  GoogleMapController? _controller;
  final Marker cairoTower = Marker(
    markerId: MarkerId('cairoTower'),
    position: LatLng(30.0459, 31.2243),
    infoWindow: InfoWindow(
      title: "برج القاهرة",
      snippet: "من اهم المعالم السياحية في القاهرة",
    ),
    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
  );

  final Polyline routeLine = Polyline(
    polylineId: PolylineId("route_line"),
    color: Colors.cyan,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Google Maps")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          zoom: 10,
          target: LatLng(30.822565, 28.944509),
        ),
        mapType: MapType.hybrid,
        markers: {cairoTower},

        onMapCreated: (controller) {
          _controller = controller;
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _controller?.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: LatLng(29.206883, 31.180611), zoom: 15),
            ),
            duration: Duration(milliseconds: 1000),
          );
        },
        child: Icon(Icons.location_on, color: Colors.redAccent, size: 35),
      ),
    );
  }
}
