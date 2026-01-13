import 'package:flutter/material.dart';

class AspectRatioDemo extends StatelessWidget {
  const AspectRatioDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueAccent,
      width: double.infinity,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          color: Colors.blueGrey,
          child: const Center(
            child: Text(
              'AspectRatio 16:9',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
