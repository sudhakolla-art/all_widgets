import 'package:all_widgets/playground/buttons_screen.dart';
import 'package:all_widgets/playground/inputs_screen.dart';
import 'package:all_widgets/playground/lists_screen.dart';
import 'package:flutter/material.dart';

import 'dialogs_screen.dart';
import 'layout_screen.dart';

class WidgetPlaygroundScreen extends StatelessWidget {
  const WidgetPlaygroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Playground')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _navButton(context, 'Dialogs', const DialogsScreen()),
          _navButton(context, 'Layout', const LayoutScreen()),
          _navButton(context, 'Lists', const ListsScreen()),
          _navButton(context, 'Inputs', const InputsScreen()),
          _navButton(context, 'Buttons', const ButtonsScreen()),
        ],
      ),
    );
  }

  Widget _navButton(BuildContext context, String title, Widget screen) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
        child: Text(title),
      ),
    );
  }
}
