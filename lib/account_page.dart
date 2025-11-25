import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(   // <<<<<< يمدد الصفحة بالكامل ويمنع ظهور النصفين
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          const CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white24,
            child: Icon(
              Icons.person,
              size: 60,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "اسم المستخدم",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "marwa@email.com",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
