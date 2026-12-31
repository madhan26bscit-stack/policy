import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PolicyVAApp());
}

class PolicyVAApp extends StatelessWidget {
  const PolicyVAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'PolicyVA',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Text('PolicyVA'),
        ),
      ),
    );
  }
}
