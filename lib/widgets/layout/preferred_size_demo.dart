import 'package:flutter/material.dart';

class PreferredSizeDemo extends StatelessWidget {
  const PreferredSizeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(80),
      child: Container(
        height: 80,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.redAccent, Colors.orangeAccent],
          ),
        ),
        child: const SafeArea(
          child: Center(
            child: Text(
              'Preferred Size Demo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
