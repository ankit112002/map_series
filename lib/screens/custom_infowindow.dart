import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomInfowindow extends StatefulWidget {
  const CustomInfowindow({super.key});

  @override
  State<CustomInfowindow> createState() => _CustomInfowindowState();
}

class _CustomInfowindowState extends State<CustomInfowindow> {
  CustomInfoWindowController _customInfoWindowController=CustomInfoWindowController();

  final List<Marker>_marker=<Marker>[];
  final List<LatLng> _latLng=<LatLng>[
    LatLng(22.7081, 75.9230),LatLng(22.7081, 75.9230),LatLng(22.7552, 75.8968
    ),LatLng(22.7373, 75.8909
    ),LatLng(22.7241, 75.8860
    )
  ];
  loadData(){
    for(int i=0;i<_latLng.length;i++){
      _marker.add(Marker(markerId: MarkerId(i.toString(),
      ),
          position: _latLng[i],
          icon: BitmapDescriptor.defaultMarker,
          onTap: (){
          _customInfoWindowController.addInfoWindow!(
            Container(
              width: 300,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.red
              ),
              child: Image.asset("images/car.png"),
            ),
            _latLng[i],
          );
          }),);
      setState(() {

      });
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Custom InfoWindow"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
   body: Stack(
     children: [
     GoogleMap(
     mapType: MapType.normal,
     markers: Set<Marker>.of(_marker),
     initialCameraPosition: CameraPosition(target:  LatLng(22.7081, 75.9230),zoom: 15),
     onMapCreated: (GoogleMapController controller) {
       _customInfoWindowController.googleMapController=controller;
     },
       onTap: (position){
          _customInfoWindowController.hideInfoWindow!();
       },
       onCameraMove: (position){
          _customInfoWindowController.onCameraMove!();
       },

     ),
       CustomInfoWindow(controller: _customInfoWindowController,
         height: 300,
         width: 300,
         offset: 35,
       )
     ],
   ),
    );
  }
}
