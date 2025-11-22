import 'package:flutter/material.dart';

class ListViewLazyDemo extends StatelessWidget {
  const ListViewLazyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 100000000000,
        itemBuilder: (context, index) {
          debugPrint('🌀 Item $index loaded');

          return Card(
            child: ListTile(
              leading: const Icon(Icons.flash_on, color: Colors.orange),
              title: Text('Item ${index + 1}'),
              subtitle: const Text('lazyloading '),
            ),
          );
        },
      ),
    );
  }
}
