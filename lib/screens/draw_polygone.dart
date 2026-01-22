import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DrawPolygone extends StatefulWidget {
  const DrawPolygone({super.key});

  @override
  State<DrawPolygone> createState() => _DrawPolygoneState();
}

class _DrawPolygoneState extends State<DrawPolygone> {
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();
  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(22.735824, 75.886070
    ),
    zoom: 14.4746,
  );
  Set<Polygon> _polygone=HashSet<Polygon>();

  List<LatLng>points=[
    LatLng(22.735824, 75.886070
    ),
    LatLng(22.740966, 75.885093),
    LatLng(22.737665, 75.890003),
    LatLng(22.735824, 75.886070)
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _polygone.add(Polygon(polygonId: PolygonId("1"),fillColor: Colors.red,strokeWidth: 2,points: points));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Polygone"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body:  GoogleMap(
        mapType: MapType.normal,
       // markers: Set<Marker>.of(_marker),
        polygons: _polygone,
        initialCameraPosition: _kGooglePlex,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    );
  }
}
