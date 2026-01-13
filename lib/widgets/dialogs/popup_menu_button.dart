import 'package:flutter/material.dart';

class PopupMenuButton1 extends StatefulWidget {
  const PopupMenuButton1({super.key});

  @override
  State<PopupMenuButton1> createState() => _PopupMenuButton1State();
}

class _PopupMenuButton1State extends State<PopupMenuButton1> {
  String title = 'popup menu button';
  String item1 = '1st item';
  String item2 = '2nd item';
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(value: item1, child: Text(item1)),
            PopupMenuItem(value: item2, child: Text(item2)),
          ],
          onSelected: (String newValue) {
            setState(() {
              title = newValue;
            });
          },
        ),
      ),
    );
  }
}
