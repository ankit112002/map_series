import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DrawPolyline extends StatefulWidget {
  const DrawPolyline({super.key});

  @override
  State<DrawPolyline> createState() => _DrawPolylineState();
}

class _DrawPolylineState extends State<DrawPolyline> {
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();
  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(22.734674, 75.909850
    ),
    zoom: 14.4746,
  );
  Set<Marker>_marker={};
  Set<Polyline>_polyline={};
  List<LatLng>points=[
    LatLng(22.734674, 75.909850
    ),
    LatLng(22.733447, 75.908442),
    // LatLng(22.737665, 75.890003),
    // LatLng(22.735824, 75.886070)
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    for(int i=0;i<points.length;i++){
      _marker.add(Marker(markerId: MarkerId(i.toString()),position: points[i],infoWindow: InfoWindow(
        title: "56 dukan",
        snippet: "5 star rating"

      )));
      setState(() {

      });
      _polyline.add(Polyline(polylineId: PolylineId("1"),points: points,color: Colors.orange));
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Polyline"),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        polylines: _polyline,
         markers: Set<Marker>.of(_marker),
        initialCameraPosition: _kGooglePlex,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    );
  }
}
