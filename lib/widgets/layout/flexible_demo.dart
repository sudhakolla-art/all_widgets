import 'package:flutter/material.dart';

class FlexibleDemo extends StatefulWidget {
  const FlexibleDemo({super.key});

  @override
  State<FlexibleDemo> createState() => _FlexibleDemoState();
}

class _FlexibleDemoState extends State<FlexibleDemo> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(border: Border.all(color: Colors.white)),
      child: SizedBox(
        height: 200,
        child: Column(
          children: [
            const Text(
              'Flexible(2 : 3)',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Flexible(flex: 2, child: Container(color: Colors.orange)),
            Flexible(flex: 3, child: Container(color: Colors.purple)),
            Flexible(flex: 2, child: Container(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
