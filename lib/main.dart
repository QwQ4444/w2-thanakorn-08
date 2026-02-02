import 'package:flutter/material.dart';
import 'rectangle_page.dart';
import 'rhombus_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'คำนวณพื้นที่',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context) => const MyHomePage(),
        '/rectangle': (context) => const RectanglePage(),
        '/rhombus': (context) => const RhombusPage(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เมนูคำนวณพื้นที่")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/rectangle'),
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("คำนวณพื้นที่สี่เหลี่ยม"),
            ),

            const SizedBox(height: 16),

            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/rhombus'),
              style: TextButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text("พื้นที่ขนมเปียกปูน"),
            ),
          ],
        ),
      ),
    );
  }
}
