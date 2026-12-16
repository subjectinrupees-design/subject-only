
import 'package:flutter/material.dart';

void main() {
  runApp(const SubjectOnlyApp());
}

class SubjectOnlyApp extends StatelessWidget {
  const SubjectOnlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SUBJECT ONLY',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SUBJECT ONLY'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Welcome to SUBJECT ONLY!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
