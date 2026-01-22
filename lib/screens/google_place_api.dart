import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

class GooglePlaceApi extends StatefulWidget {
  const GooglePlaceApi({super.key});

  @override
  State<GooglePlaceApi> createState() => _GooglePlaceApiState();
}

class _GooglePlaceApiState extends State<GooglePlaceApi> {
  TextEditingController _controller=TextEditingController();
  var uuid=Uuid();
  String _sessionToken="12345";
  List<dynamic>_placeList=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.addListener((){
      onChange();
    });
  }
  void onChange(){
    if(_sessionToken != null) {
      setState(() {
        _sessionToken=uuid.v4();
      });
    }
    getSuggestion(_controller.text);
  }
  void getSuggestion(String input) async{
    String KEY="AIzaSyClfQCXaacR_nTUGRENFiba5VkzMK_AReo";
    String baseURL ='https://maps.googleapis.com/maps/api/place/autocomplete/json';
    String request = '$baseURL?input=$input&key=$KEY&sessiontoken=$_sessionToken';
    var response=await http.get(Uri.parse(request));
    var data=response.body.toString();
    print(data);
    if(response.statusCode == 200){
      setState(() {
        _placeList=jsonDecode(response.body.toString())  ['predictions'];
      });
    }else{
      throw Exception("failed to load suggestion");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: Text("Google Map Search Api"),
      ),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 10),child: Column(
        children: [
          TextFormField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: "Search Place with Name"

            ),
          ),
          Expanded(child: ListView.builder(
            itemCount: _placeList.length,
            itemBuilder: (context, index) {
            return ListTile(
              title: Text(_placeList[index]['description']),
            );
          },))
        ],
      ),),
    );
  }
}
