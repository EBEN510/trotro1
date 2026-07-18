import 'package:flutter/material.dart';
import 'ticket_screen.dart';

class PaymentScreen extends StatefulWidget {

  final String origin;
  final String destination;

  const PaymentScreen({
    super.key,
    required this.origin,
    required this.destination,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();

}


class _PaymentScreenState extends State<PaymentScreen> {

  String selectedPayment = "MTN MoMo";


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Payment"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),


      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [


            const Text(
              "Trip Summary",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 20),



            Card(

              child: ListTile(

                leading: const Icon(
                  Icons.location_on,
                  color: Colors.green,
                ),


                title: Text(
                  "${widget.origin} → ${widget.destination}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),


                subtitle: const Text(
                  "Estimated Time: 35 mins",
                ),


                trailing: const Text(
                  "GH₵8",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ),

            ),



            const SizedBox(height: 30),



            const Text(
              "Select Payment Method",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),



            const SizedBox(height: 10),



            RadioListTile(

              title: const Text(
                "MTN Mobile Money",
              ),

              value: "MTN MoMo",

              groupValue: selectedPayment,

              onChanged: (value){

                setState(() {

                  selectedPayment = value.toString();

                });

              },

            ),



            RadioListTile(

              title: const Text(
                "Telecel Cash",
              ),

              value: "Telecel Cash",

              groupValue: selectedPayment,

              onChanged: (value){

                setState(() {

                  selectedPayment = value.toString();

                });

              },

            ),



            RadioListTile(

              title: const Text(
                "AirtelTigo Money",
              ),

              value: "AirtelTigo Money",

              groupValue: selectedPayment,

              onChanged: (value){

                setState(() {

                  selectedPayment = value.toString();

                });

              },

            ),



            const Spacer(),



            SizedBox(

              width: double.infinity,

              height: 50,


              child: ElevatedButton(


                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.green,

                  foregroundColor: Colors.white,

                ),



                onPressed: (){


                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (_) => TicketScreen(

                        origin: widget.origin,

                        destination: widget.destination,

                        paymentMethod: selectedPayment,

                      ),

                    ),

                  );


                },



                child: const Text(

                  "Pay Now",

                  style: TextStyle(

                    fontSize: 18,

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