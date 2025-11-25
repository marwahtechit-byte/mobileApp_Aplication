import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // عناصر القائمة: لكل عنصر عنوان + وصف
  List<Map<String, String>> items = [
    {"title": "كتاب Flutter", "subtitle": "تعلم تطوير التطبيقات"},
    {"title": "دورة برمجة", "subtitle": "أساسيات Dart"},
    {"title": "مشروع تخرج", "subtitle": "إدارة الطلاب"},
    {"title": "واجهة مستخدم", "subtitle": "تصميم واجهات جميلة"},
    {"title": "قاعدة بيانات", "subtitle": "MySQL + SQLite"},
  ];

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    // الفلترة: نبحث في العنوان فقط
    List<Map<String, String>> filteredItems = items
        .where((item) => item["title"]!.contains(searchText))
        .toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white38),
            ),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "ابحث هنا...",
                hintStyle: TextStyle(color: Colors.white60),
                prefixIcon: Icon(Icons.search, color: Colors.white),
                border: InputBorder.none,
                contentPadding:
                EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, i) {
                return Card(
                  color: Colors.white70,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.book, color: Colors.black),
                    title: Text(
                      filteredItems[i]["title"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      filteredItems[i]["subtitle"]!,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
