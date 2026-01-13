import 'package:flutter/material.dart';

class OverflowDemo extends StatelessWidget {
  const OverflowDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: OverflowBar(
        spacing: 8.0,
        children: <Widget>[
          Text(
            'OverflowBar Demo:',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          ElevatedButton(onPressed: () {}, child: const Text('Button 1')),
          ElevatedButton(onPressed: () {}, child: const Text('Button 2')),
          ElevatedButton(onPressed: () {}, child: const Text('Button 3')),
          ElevatedButton(onPressed: () {}, child: const Text('Button 4')),
          ElevatedButton(onPressed: () {}, child: const Text('Button 5')),
        ],
      ),
    );
  }
}
