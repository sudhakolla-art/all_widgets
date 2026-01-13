import 'package:flutter/material.dart';

class WrapDemo extends StatefulWidget {
  const WrapDemo({super.key});

  @override
  State<WrapDemo> createState() => _WrapDemoState();
}

class _WrapDemoState extends State<WrapDemo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: List.generate(8, (index) {
            return Chip(
              avatar: CircleAvatar(
                backgroundColor: Colors.blue.shade900,
                child: Text('${index + 1}'),
              ),
              label: Text('Item ${index + 1}'),
            );
          }),
        ),
      ),
    );
  }
}
