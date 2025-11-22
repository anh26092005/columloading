import 'package:flutter/material.dart';

class ListViewNormalDemo extends StatelessWidget {
  const ListViewNormalDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(100000000000, (index) => 'Item ${index + 1}');
    return Scaffold(
      appBar: AppBar(title: const Text('ListView Normal 1 triệu phần tử')),
      body: ListView(
        children: items.map((item) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.list),
              title: Text(item),
              subtitle: const Text('Tạo tất cả phần tử cùng lúc'),
            ),
          );
        }).toList(),
      ),
    );
  }
}
