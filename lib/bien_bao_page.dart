import 'package:flutter/material.dart';

class BienBaoPage extends StatelessWidget {
  const BienBaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Biển báo đường bộ"),
      ),
      body: ListView(
        children: const [
          BienBaoItem("P.101", "Đường cấm"),
          BienBaoItem("P.102", "Cấm đi ngược chiều"),
          BienBaoItem("P.103a", "Cấm ô tô"),
          BienBaoItem("P.103b", "Cấm ô tô rẽ phải"),
          BienBaoItem("P.103c", "Cấm ô tô rẽ trái"),
          BienBaoItem("P.104", "Cấm mô tô"),
        ],
      ),
    );
  }
}

class BienBaoItem extends StatelessWidget {
  final String code;
  final String title;

  const BienBaoItem(this.code, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.block, color: Colors.white),
      ),
      title: Text(
        code,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
