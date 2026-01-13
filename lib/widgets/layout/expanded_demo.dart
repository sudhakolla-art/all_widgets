import 'package:flutter/material.dart';

class ExpandedDemo extends StatelessWidget {
  const ExpandedDemo({super.key});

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
              'Expanded(2 : 3)',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Expanded(flex: 2, child: Container(color: Colors.red)),
            Expanded(flex: 3, child: Container(color: Colors.teal)),
          ],
        ),
      ),
    );
  }
}
