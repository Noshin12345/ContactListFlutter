import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Class6 extends StatefulWidget {
  const Class6({super.key});

  @override
  State<Class6> createState() => _Class6State();
}

class _Class6State extends State<Class6> {

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    // Reset orientation when leaving this screen
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    double screenWidth = screenSize.width;
    double screenHeight = screenSize.height;

    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Class-6'),
      ),
      body: Center(
        child: orientation == Orientation.portrait
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 300,
              color: Colors.red,
            ),
            const SizedBox(height: 10),

            const Text(
              'Test text',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),

            Container(
              height: screenHeight * 0.2,
              width: screenWidth * 0.8,
              color: Colors.blue,
            ),
            const SizedBox(height: 10),

            Text(
              'Responsive Test',
              style: TextStyle(fontSize: 0.04 * screenWidth),
            ),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 300,
              color: Colors.red,
            ),
            const SizedBox(width: 10),

            const Text(
              'Test text',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(width: 10),

            Container(
              height: screenHeight * 0.2,
              width: screenWidth * 0.4,
              color: Colors.blue,
            ),
            const SizedBox(width: 10),

            Text(
              'Responsive Test',
              style: TextStyle(fontSize: 0.04 * screenWidth),
            ),
          ],
        ),
      ),
    );
  }
}
