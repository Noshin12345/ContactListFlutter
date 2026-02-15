import 'package:flutter/material.dart';

class class_3 extends StatelessWidget {
  const class_3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Class-3',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                print('clicked');
              },
              child: const Text('Submit'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Submit'),
            ),
            TextButton(
              onPressed: () {
                print('see more');
              },
              child: const Text('see more.....'),
            ),
            const Icon(
              Icons.phone_android,
              size: 50,
              color: Colors.pink,
            ),
          ],
        ),
      ),
    );
  }
}
