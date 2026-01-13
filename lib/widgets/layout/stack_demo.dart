import 'package:flutter/material.dart';

class StackDemo extends StatefulWidget {
  const StackDemo({super.key});

  @override
  State<StackDemo> createState() => _StackDemoState();
}

class _StackDemoState extends State<StackDemo> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            'StackDemo',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.blueGrey,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(width: 150, height: 150, color: Colors.red),
                Container(width: 100, height: 100, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
