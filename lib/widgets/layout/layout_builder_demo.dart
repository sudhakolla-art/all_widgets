import 'package:flutter/material.dart';

class LayoutBuilderDemo extends StatelessWidget {
  const LayoutBuilderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Colors.black,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: Text(
              constraints.maxWidth < 600
                  ? 'LayoutBuilder: Small screen'
                  : 'LayoutBuilder: Large screen',
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}
