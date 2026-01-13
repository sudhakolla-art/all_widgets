import 'package:flutter/material.dart';

class OrientationDemo extends StatelessWidget {
  const OrientationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Colors.purple,
      child: OrientationBuilder(
        builder: (context, orientation) {
          return Center(
            child: Text(
              orientation == Orientation.portrait
                  ? 'Orientation: Portrait'
                  : 'Orientation: Landscape',
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}
