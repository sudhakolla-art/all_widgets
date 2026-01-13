import 'package:flutter/material.dart';

class SafeAreaDemo extends StatelessWidget {
  const SafeAreaDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Colors.green,
      child: const SafeArea(
        child: Center(
          child: Text(
            'This text is within the safe area',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
