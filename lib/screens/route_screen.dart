import 'package:flutter/material.dart';
import 'payment_screen.dart';

class RouteScreen extends StatefulWidget {
  const RouteScreen({super.key});

  @override
  State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {

  String? selectedOrigin;
  String? selectedDestination;


  final List<String> stations = [
    "Accra",
    "Lapaz",
    "Kaneshie",
    "Circle",
  ];


  final Map<String, Map<String, dynamic>> routes = {

    "Accra-Circle": {
      "fare": "GH₵8",
      "time": "25 mins",
      "stops": [
        "Tudu",
        "Rawlings Park",
        "Kwame Nkrumah Circle"
      ],
    },


    "Circle-Kaneshie": {
      "fare": "GH₵6",
      "time": "20 mins",
      "stops": [
        "Awudome",
        "Graphic Road",
        "Kaneshie Market"
      ],
    },


    "Kaneshie-Lapaz": {
      "fare": "GH₵7",
      "time": "18 mins",
      "stops": [
        "Abelemkpe",
        "Tesano",
        "Lapaz Station"
      ],
    },


    "Accra-Lapaz": {
      "fare": "GH₵10",
      "time": "30 mins",
      "stops": [
        "Tudu",
        "Achimota",
        "Lapaz"
      ],
    },

  };


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Select Route"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),


      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [


            const Text(
              "Choose Your Journey",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height:20),


            DropdownButtonFormField<String>(

              decoration: const InputDecoration(
                labelText: "Origin",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),

              value: selectedOrigin,


              items: stations.map((station){

                return DropdownMenuItem(
                  value: station,
                  child: Text(station),
                );

              }).toList(),


              onChanged: (value){

                setState(() {
                  selectedOrigin = value;
                });

              },

            ),


            const SizedBox(height:20),


            DropdownButtonFormField<String>(

              decoration: const InputDecoration(
                labelText: "Destination",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.flag),
              ),

              value: selectedDestination,


              items: stations.map((station){

                return DropdownMenuItem(
                  value: station,
                  child: Text(station),
                );

              }).toList(),


              onChanged: (value){

                setState(() {
                  selectedDestination = value;
                });

              },

            ),
                        const SizedBox(height:30),


            if(selectedOrigin != null &&
               selectedDestination != null &&
               selectedOrigin != selectedDestination)


              Card(

                elevation:5,

                child: Padding(

                  padding: const EdgeInsets.all(16),

                  child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Route Details",
                        style: TextStyle(
                          fontSize:20,
                          fontWeight:FontWeight.bold,
                        ),
                      ),


                      const Divider(),


                      ListTile(
                        leading: const Icon(Icons.route),
                        title: Text(
                          "$selectedOrigin → $selectedDestination",
                        ),
                      ),


                      const ListTile(
                        leading: Icon(Icons.stop_circle),
                        title: Text("Stop 1"),
                      ),


                      const ListTile(
                        leading: Icon(Icons.stop_circle),
                        title: Text("Stop 2"),
                      ),


                      const ListTile(
                        leading: Icon(Icons.stop_circle),
                        title: Text("Stop 3"),
                      ),


                      const Divider(),


                      const ListTile(
                        leading: Icon(Icons.attach_money),
                        title: Text("Fare"),
                        trailing: Text(
                          "GH₵8",
                          style: TextStyle(
                            fontWeight:FontWeight.bold,
                          ),
                        ),
                      ),


                      const ListTile(
                        leading: Icon(Icons.timer),
                        title: Text("Estimated Time"),
                        trailing: Text("35 mins"),
                      ),

                    ],
                  ),
                ),
              ),



            const SizedBox(height:30),



            SizedBox(

              width:double.infinity,
              height:50,


              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.green,
                  foregroundColor:Colors.white,
                ),


                onPressed:(){

                  if(selectedOrigin == null ||
                     selectedDestination == null){

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:Text(
                          "Please select both origin and destination",
                        ),
                      ),
                    );

                    return;
                  }


                  if(selectedOrigin == selectedDestination){

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:Text(
                          "Origin and destination cannot be the same",
                        ),
                      ),
                    );

                    return;
                  }



                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>PaymentScreen(

                        origin:selectedOrigin!,

                        destination:selectedDestination!,

                      ),

                    ),

                  );


                },


                child:const Text(
                  "Continue to Payment",
                  style:TextStyle(
                    fontSize:18,
                  ),
                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}