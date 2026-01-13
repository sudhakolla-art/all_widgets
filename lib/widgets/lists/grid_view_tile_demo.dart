import 'package:flutter/material.dart';

class GridViewTileDemo extends StatelessWidget {
  const GridViewTileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemBuilder: (_, index) => GridTile(
        header: const GridTileBar(
          backgroundColor: Colors.black54,
          leading: Icon(Icons.star, color: Colors.white),
          title: Text('Header', style: TextStyle(color: Colors.white)),
          trailing: Icon(Icons.menu, color: Colors.white),
        ),
        footer: const GridTileBar(
          backgroundColor: Colors.black54,
          title: Text('Footer', style: TextStyle(color: Colors.white)),
        ),
        child: Image.network(
          'https://picsum.photos/200/300?random=$index',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
