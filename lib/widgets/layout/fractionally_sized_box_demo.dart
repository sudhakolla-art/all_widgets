import 'package:flutter/material.dart';

class FractionallySizedBoxDemo extends StatefulWidget {
  const FractionallySizedBoxDemo({super.key});

  @override
  State<FractionallySizedBoxDemo> createState() =>
      _FractionallySizedBoxDemoState();
}

class _FractionallySizedBoxDemoState extends State<FractionallySizedBoxDemo> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            'FractionallySizedBox Demo',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          Container(
            color: Colors.blueGrey,
            height: 200,
            width: 200,
            child: FractionallySizedBox(
              widthFactor: 0.6,
              heightFactor: 0.4,
              alignment: Alignment.center,
              child: Container(color: Colors.amber),
            ),
          ),
        ],
      ),
    );
  }
}
