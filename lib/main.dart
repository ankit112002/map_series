import 'package:flutter/material.dart';
import 'package:survey_app/screens/conversion.dart';
import 'package:survey_app/screens/custom_infowindow.dart';
import 'package:survey_app/screens/custom_marker.dart';
import 'package:survey_app/screens/draw_polygone.dart';
import 'package:survey_app/screens/draw_polyline.dart';
import 'package:survey_app/screens/google_map_style.dart';
import 'package:survey_app/screens/google_place_api.dart';
import 'package:survey_app/screens/home_screen.dart';
import 'package:survey_app/screens/user_current_location.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: GoogleMapStyle()
    );
  }
}
