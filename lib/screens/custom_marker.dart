import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomMarker extends StatefulWidget {
  const CustomMarker({super.key});

  @override
  State<CustomMarker> createState() => _CustomMarkerState();
}

class _CustomMarkerState extends State<CustomMarker> {
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();

  Uint8List?markerImage;

  List<String>images=[
    ' images/bicycle.png',
         'images/bus.png',
         'images/car.png',
        ' images/delivery.png',
         'images/motorbike.png'
  ];
  final List<Marker>_marker=<Marker>[];
  final List<LatLng> _latLng=<LatLng>[
    LatLng(22.7081, 75.9230),LatLng(22.7081, 75.9230),LatLng(22.7552, 75.8968
    ),LatLng(22.7373, 75.8909
    ),LatLng(22.7241, 75.8860
    )
  ];

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(22.7196, 75.8577
    ),
    zoom: 14.4746,
  );
  loadData(){
    for(int i=0;i<images.length;i++){
      _marker.add(Marker(markerId: MarkerId(i.toString(),
      ),
      position: _latLng[i],
      icon: BitmapDescriptor.defaultMarker,
      infoWindow: InfoWindow(
        title: "This is title marker"+i.toString()
      )),);
    }
  }
  // Future<Uint8List>getBytesFromAssets(String path,int width) async{
  //  ByteData data=await rootBundle.load(path);
  //  ui.Codec codec=await ui.
  // }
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
        title: Text("Custom Marker "),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
    body: SafeArea(
      child: GoogleMap(
        mapType: MapType.normal,
        markers: Set<Marker>.of(_marker),
        initialCameraPosition: _kGooglePlex,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    ),
    );
  }
}
