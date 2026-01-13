// i
import 'package:flutter/material.dart';

class AllButtonsDemo extends StatefulWidget {
  const AllButtonsDemo({super.key});

  @override
  State<AllButtonsDemo> createState() => _AllButtonsDemoState();
}

class _AllButtonsDemoState extends State<AllButtonsDemo> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Floating Action Button & Choice Chip')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.cyan,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Center(
        child: ChoiceChip(
          label: const Text('Choice Chip'),
          selected: isSelected,
          selectedColor: Colors.cyan,
          onSelected: (bool selected) {
            setState(() {
              isSelected = selected;
            });
          },
        ),
      ),
    );
  }
}
