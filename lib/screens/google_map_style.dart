import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapStyle extends StatefulWidget {
  const GoogleMapStyle({super.key});

  @override
  State<GoogleMapStyle> createState() => _GoogleMapStyleState();
}

class _GoogleMapStyleState extends State<GoogleMapStyle> {
  String maptheme='';
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();
  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(22.734674, 75.909850
    ),
    zoom: 14.4746,
  );
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    DefaultAssetBundle.of(context).loadString("assets/maptheme/silver_maptheme.json").then((value){
      maptheme=value;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Map Styling"),
        centerTitle: true,
        backgroundColor: Colors.red,
        actions: [
          PopupMenuButton(itemBuilder: (context) => [
            PopupMenuItem(
                onTap: (){
                  _controller.future.then((value){
                    DefaultAssetBundle.of(context).loadString("assets/maptheme/silver_maptheme.json").then((String){
                      value.setMapStyle(String);
                    });
                  });

                },

                child: Text("silver")),
            PopupMenuItem(
                onTap: (){
                  _controller.future.then((value){
                    DefaultAssetBundle.of(context).loadString("assets/maptheme/retro.json").then((String){
                      value.setMapStyle(String);
                    });
                  });

                },

                child: Text("Retro")),
            PopupMenuItem(
                onTap: (){
                  _controller.future.then((value){
                    DefaultAssetBundle.of(context).loadString("assets/maptheme/dark.json").then((String){
                      value.setMapStyle(String);
                    });
                  });

                },

                child: Text("Dark")),
            PopupMenuItem(
                onTap: (){
                  _controller.future.then((value){
                    DefaultAssetBundle.of(context).loadString("assets/maptheme/night.json").then((String){
                      value.setMapStyle(String);
                    });
                  });

                },

                child: Text("Night"))
          ],)
        ],
      ),
      body: GoogleMap(
        //mapType: MapType.normal,
        initialCameraPosition: _kGooglePlex,
        onMapCreated: (GoogleMapController controller) {
          controller.setMapStyle(maptheme);
          _controller.complete(controller);
        },
      ),
    );
  }
}
