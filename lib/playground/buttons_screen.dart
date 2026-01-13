import 'package:flutter/material.dart';
import 'package:all_widgets/widgets/buttons/all_buttons_demo.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Button Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [SizedBox(height: 300, child: AllButtonsDemo())],
      ),
    );
  }
}
