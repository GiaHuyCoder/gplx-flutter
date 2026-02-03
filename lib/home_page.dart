import 'package:flutter/material.dart';
import 'bien_bao_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Ôn thi GPLX"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: [
            menuItem(context, Icons.school, "Đề ngẫu nhiên", Colors.orange),
            menuItem(context, Icons.assignment, "Thi theo bộ đề", Colors.red),
            menuItem(context, Icons.person, "Các câu bị sai", Colors.green),
            menuItem(context, Icons.menu_book, "Ôn tập câu hỏi", Colors.teal),
            menuItem(context, Icons.traffic, "Các biển báo", Colors.blue),
            menuItem(context, Icons.lightbulb, "Mẹo ghi nhớ", Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget menuItem(
      BuildContext context,
      IconData icon,
      String title,
      Color color,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        if (title == "Các biển báo") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const BienBaoPage(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 42, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
