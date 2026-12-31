import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();
  runApp(const PolicyVAApp());
}

class PolicyVAApp extends StatelessWidget {
  const PolicyVAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PolicyVA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('PolicyVA'),
        ),
        body: const Center(
          child: Text('PolicyVA — Legal & Policy Assistant'),
        ),
      ),
    );
  }
}
