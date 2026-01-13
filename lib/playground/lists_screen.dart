import 'package:all_widgets/widgets/lists/grid_view_tile_demo.dart';
import 'package:all_widgets/widgets/lists/list_view_tile_demo.dart';
import 'package:flutter/material.dart';
import 'package:all_widgets/widgets/lists/reorderable_listview_demo.dart';

class ListsScreen extends StatelessWidget {
  const ListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(height: 300, child: ReorderableListViewDemo()),
          const SizedBox(height: 20),
          SizedBox(height: 300, child: GridViewTileDemo()),
          const SizedBox(height: 20),
          SizedBox(height: 300, child: ListViewTileDemo()),
        ],
      ),
    );
  }
}
