import 'package:flutter/material.dart';

class PositionedDemo extends StatelessWidget {
  const PositionedDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Positioned',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Container(
              width: 250,
              height: 250,
              color: Colors.blueGrey,
              child: Stack(
                children: [
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Image.network(
                      'https://images.unsplash.com/photo-1509395176047-4a66953fd231',
                      width: 80,
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Image.network(
                      'https://images.unsplash.com/photo-1523413651479-597eb2da0ad6',
                      width: 80,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
