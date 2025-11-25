import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "الإعدادات",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          SwitchListTile(
            title: const Text(
              "الوضع الليلي",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            value: darkMode,
            onChanged: (value) {
              setState(() {
                darkMode = value;
              });
            },
            activeColor: Colors.amber,
          ),

          const SizedBox(height: 10),

          SwitchListTile(
            title: const Text(
              "تفعيل الإشعارات",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            value: notifications,
            onChanged: (value) {
              setState(() {
                notifications = value;
              });
            },
            activeColor: Colors.amber,
          ),

        ],
      ),
    );
  }
}
