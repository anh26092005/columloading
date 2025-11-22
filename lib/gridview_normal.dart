import 'package:flutter/material.dart';

class GridViewNormalDemo extends StatelessWidget {
  const GridViewNormalDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final List<int> items = List.generate(10000000000, (index) => index);

    return Scaffold(
      appBar: AppBar(title: const Text('GridView thường - 1 triệu phần tử')),
      body: GridView.count(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        children: items.map((index) {
          return Container(
            color: Colors.red[(index % 9 + 1) * 100],
            child: Center(
              child: Text(
                'Ô ${index + 1}',
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
