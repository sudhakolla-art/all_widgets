import 'package:flutter/material.dart';

class AboutDialogDemo extends StatefulWidget {
  const AboutDialogDemo({super.key});

  @override
  State<AboutDialogDemo> createState() => _AboutDialogDemoState();
}

class _AboutDialogDemoState extends State<AboutDialogDemo> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        child: const Text("Show About Dialog"),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AboutDialog(
              applicationIcon: const FlutterLogo(size: 50),
              applicationName: "Flutter Widget Playground",
              applicationLegalese: 'legalese here',
              applicationVersion: 'v1.0.0',
              children: [
                const Text("This is a demo of the AboutDialog widget."),
              ],
            ),
          );
        },
      ),
    );
  }
}
