import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';

class Conversion extends StatefulWidget {
  const Conversion({super.key});

  @override
  State<Conversion> createState() => _ConversionState();
}

class _ConversionState extends State<Conversion> {
  String address='';
  String textadd="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Conversion",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,


        children: [
          Text(address),
          Text(textadd),
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green
                ),
                onPressed: () async{

                  List<Location> locations = await locationFromAddress("Gronausestraat 710, Enschede");
                  var location=locations.last.latitude.toString()+" "+locations.last.longitude.toString();
                  print(location);
                  setState(() {
                    address=location;
                  });
                  List<Placemark> placemarks = await placemarkFromCoordinates(52.2165157, 6.9437819);
                  var textlocation=placemarks.reversed.last.country.toString()+" "+placemarks.reversed.last.postalCode.toString();
                  print(textlocation);
                  setState(() {
                    textadd=textlocation;
                  });



                }, child: Text("Convert",style: TextStyle(color: Colors.white),)),
          )
        ],
      ),
    );
  }
}
