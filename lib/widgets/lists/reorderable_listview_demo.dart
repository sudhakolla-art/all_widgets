import 'package:flutter/material.dart';

class ReorderableListViewDemo extends StatefulWidget {
  const ReorderableListViewDemo({super.key});

  @override
  State<ReorderableListViewDemo> createState() =>
      _ReorderableListViewDemoState();
}

class _ReorderableListViewDemoState extends State<ReorderableListViewDemo> {
  final List<int> items = List.generate(5, (index) => index);

  @override
  Widget build(BuildContext context) {
    return ReorderableListView(
      children: List.generate(
        items.length,
        (index) => ListTile(
          key: ValueKey(items[index]),
          title: Text(
            'Item ${items[index]}',
            style: const TextStyle(color: Colors.white),
          ),
          tileColor: Colors.blue,
          trailing: ReorderableDragStartListener(
            index: index,
            child: const Icon(Icons.drag_handle, color: Colors.white),
          ),
        ),
      ),
      onReorder: (oldIndex, newIndex) {
        setState(() {
          if (newIndex > oldIndex) newIndex--;
          final item = items.removeAt(oldIndex);
          items.insert(newIndex, item);
        });
      },
    );
  }
}
