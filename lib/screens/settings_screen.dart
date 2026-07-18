import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool notifications = true;
  bool darkMode = false;
  bool location = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Settings",
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),


      body: ListView(

        padding: const EdgeInsets.all(16),

        children: [

          const Text(
            "General",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),


          Card(
            child: SwitchListTile(

              secondary: const Icon(
                Icons.notifications,
                color: Colors.green,
              ),

              title: const Text("Notifications"),

              subtitle: const Text(
                "Receive updates about routes",
              ),

              value: notifications,

              onChanged: (value) {

                setState(() {
                  notifications = value;
                });

              },

            ),
          ),



          Card(
            child: SwitchListTile(

              secondary: const Icon(
                Icons.dark_mode,
                color: Colors.green,
              ),

              title: const Text("Dark Mode"),

              subtitle: const Text(
                "Change app appearance",
              ),

              value: darkMode,

              onChanged: (value) {

                setState(() {
                  darkMode = value;
                });

              },

            ),
          ),



          Card(
            child: SwitchListTile(

              secondary: const Icon(
                Icons.location_on,
                color: Colors.green,
              ),

              title: const Text("Location Access"),

              subtitle: const Text(
                "Allow location tracking",
              ),

              value: location,

              onChanged: (value) {

                setState(() {
                  location = value;
                });

              },

            ),
          ),



          const SizedBox(height: 25),



          const Text(
            "More",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),


          const SizedBox(height: 10),



          Card(
            child: ListTile(

              leading: const Icon(
                Icons.info,
                color: Colors.green,
              ),

              title: const Text(
                "About TroTroTrack",
              ),

              subtitle: const Text(
                "Version 1.0.0",
              ),

              onTap: () {},

            ),
          ),



          Card(
            child: ListTile(

              leading: const Icon(
                Icons.help,
                color: Colors.green,
              ),

              title: const Text(
                "Help & Support",
              ),

              onTap: () {},

            ),
          ),



          Card(
            child: ListTile(

              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),

              title: const Text(
                "Logout",
              ),

              onTap: () {},

            ),
          ),

        ],

      ),

    );

  }
}