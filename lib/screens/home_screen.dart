import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  List<Marker>_marker=[];
  List<Marker>_list=[
    Marker(markerId: MarkerId('1'),
      position: LatLng(37.42796133580664, -122.085749655962),
      infoWindow: InfoWindow(
        title: "my position"
      )
    ),
    Marker(markerId: MarkerId('2'),
        position: LatLng( 22.736, 75.886 ),
        infoWindow: InfoWindow(
            title: "my current location"
        )
    )
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _marker.addAll(_list);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  SafeArea(
        child: GoogleMap(
          mapType: MapType.normal,
          markers: Set<Marker>.of(_marker),
          initialCameraPosition: _kGooglePlex,
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(child: Icon(Icons.location_disabled_outlined),onPressed: () async{
        GoogleMapController controller=await _controller.future;
        controller.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: LatLng( 22.736, 75.886 ),zoom: 14)));
        setState(() {

        });
      }),
    );
  }
}
