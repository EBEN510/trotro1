import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';


class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}


class _MapScreenState extends State<MapScreen> {

  GoogleMapController? mapController;


  static const LatLng accra = LatLng(
    5.6037,
    -0.1870,
  );


  final Set<Marker> markers = {

    const Marker(
      markerId: MarkerId("accra"),
      position: accra,
      infoWindow: InfoWindow(
        title: "Accra Station",
        snippet: "Starting Point",
      ),
    ),

  };


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("TroTroTrack Map"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),


      body: GoogleMap(

        initialCameraPosition: const CameraPosition(

          target: accra,

          zoom: 14,

        ),


        markers: markers,


        onMapCreated: (GoogleMapController controller){

          mapController = controller;

        },

      ),

    );

  }

}