import 'package:flutter/material.dart';

class ListViewTileDemo extends StatelessWidget {
  const ListViewTileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.label),
          title: Text('Item $index'),
          tileColor: Colors.amber,
          onTap: () {},
          trailing: const Icon(Icons.arrow_forward_ios),
          subtitle: const Text('Subtitle'),
        );
      },
      separatorBuilder: (_, index) => const Divider(color: Colors.grey),
    );
  }
}
