import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class UserCurrentLocation extends StatefulWidget {
  const UserCurrentLocation({super.key});

  @override
  State<UserCurrentLocation> createState() => _UserCurrentLocationState();
}

class _UserCurrentLocationState extends State<UserCurrentLocation> {
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
  List<Marker>_marker=<Marker> [
    Marker(markerId: MarkerId('1'),
        position: LatLng(37.42796133580664, -122.085749655962),
        infoWindow: InfoWindow(
            title: "my position"
        )
    ),
  ];

  Future<Position> getUserCurrentLocation() async{
    await Geolocator.requestPermission().then((value){

    }).onError((error, stackTrace) {
      print("error"+error.toString());
    });
    return await Geolocator.getCurrentPosition();
  }
  loadData() {
    getUserCurrentLocation().then((value) async{
      print(value.latitude.toString()+" "+value.longitude.toString());
      _marker.add(Marker(markerId:  MarkerId("2"),
          position: LatLng(value.latitude, value.longitude),
          infoWindow: InfoWindow(
              title: "My Current Location"
          )
      ));

      CameraPosition cameraPosition=CameraPosition(target:  LatLng(value.latitude, value.longitude),zoom: 14);

      final GoogleMapController controller=await _controller.future;
      controller.animateCamera(CameraUpdate.newCameraPosition(cameraPosition));
      setState(() {

      });

    });
  }
  @override
  void initState() {
    loadData();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Map Screen"),
      ),
      body:  SafeArea(
        child: GoogleMap(
          mapType: MapType.normal,
          markers: Set<Marker>.of(_marker),
          initialCameraPosition: _kGooglePlex,
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
          },
        ),
      ) ,
      floatingActionButton: FloatingActionButton(onPressed: () async{
        getUserCurrentLocation().then((value) async{
          print(value.latitude.toString()+" "+value.longitude.toString());
          _marker.add(Marker(markerId:  MarkerId("2"),
          position: LatLng(value.latitude, value.longitude),
            infoWindow: InfoWindow(
              title: "My Current Location"
            )
          ));

          CameraPosition cameraPosition=CameraPosition(target:  LatLng(value.latitude, value.longitude),zoom: 14);

          final GoogleMapController controller=await _controller.future;
          controller.animateCamera(CameraUpdate.newCameraPosition(cameraPosition));
          setState(() {

          });

        });

      },child: Icon(Icons.local_activity_sharp),),
    );
  }
}
