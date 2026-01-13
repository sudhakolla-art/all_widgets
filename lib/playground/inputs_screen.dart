import 'package:all_widgets/widgets/inputs/all_inputs.dart';
import 'package:flutter/material.dart';

class InputsScreen extends StatelessWidget {
  const InputsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [SizedBox(height: 500, child: AllInputs())],
      ),
    );
  }
}
