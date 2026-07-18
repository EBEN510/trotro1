import 'package:flutter/material.dart';

class TicketScreen extends StatelessWidget {
  final String origin;
  final String destination;
  final String paymentMethod;

  const TicketScreen({
    super.key,
    required this.origin,
    required this.destination,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Trip Ticket"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Card(
              elevation: 5,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    const Icon(
                      Icons.confirmation_number,
                      color: Colors.green,
                      size: 70,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "TroTroTrack Ticket",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Divider(height: 30),

                    buildRow("Ticket ID", "TT2026001"),
                    buildRow("Passenger", "John Doe"),
                    buildRow("From", origin),
                    buildRow("Destination", destination),
                    buildRow("Fare", "GH₵8"),
                    buildRow("Seat Number", "12"),
                    buildRow("Driver", "Kwame Mensah"),
                    buildRow("Driver Contact", "0241234567"),
                    buildRow("Vehicle Colour", "White"),
                    buildRow("Plate Number", "GT 4523-24"),
                    buildRow("Departure Time", "10:30 AM"),
                    buildRow("Estimated Arrival", "11:05 AM"),
                    buildRow("Payment Method", paymentMethod),

                    const SizedBox(height: 25),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Column(
                        children: const [
                          Icon(Icons.qr_code, size: 120),

                          SizedBox(height: 10),

                          Text(
                            "QR Ticket Code",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          SizedBox(height: 5),

                          Text("TT2026001"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),

                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Ticket saved successfully.")),
                  );
                },

                child: const Text(
                  "Save Ticket",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

          Text(value),
        ],
      ),
    );
  }
}
