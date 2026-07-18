import 'package:flutter/material.dart';

class RouteCard extends StatelessWidget {
  final String from;
  final String to;
  final String fare;
  final String duration;
  final VoidCallback? onTap;

  const RouteCard({
    super.key,
    required this.from,
    required this.to,
    required this.fare,
    required this.duration,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(
            Icons.alt_route,
            color: Colors.white,
          ),
        ),

        title: Text(
          "$from → $to",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 5),
            Text("Fare: $fare"),
            Text("Estimated Time: $duration"),
          ],
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),

        onTap: onTap,
      ),
    );
  }
}