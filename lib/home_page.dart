import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController txt1 = TextEditingController();
  TextEditingController txt2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: txt1,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white70,
                labelText: "اكتب نص هنا",
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: txt2,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white70,
                labelText: "سيظهر النص هنا",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
              ),
              onPressed: () => txt2.text = txt1.text,
              child: const Text("نسخ النص"),
            ),
          ],
        ),
      ),
    );
  }
}
