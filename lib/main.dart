import 'package:flutter/material.dart';
import 'screens/skeleton_screen.dart';

void main() {
  runApp(const AnatomiaApp());
}

class AnatomiaApp extends StatelessWidget {
  const AnatomiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anatomía 3D',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.dark(
          primary: Colors.blueAccent,
        ),
      ),
      home: const SkeletonScreen(),
    );
  }
}