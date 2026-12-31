import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'state/policy_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final policyState = PolicyState(prefs: prefs);
  await policyState.loadFromStorage();
  runApp(PolicyVAApp(policyState: policyState));
}

class PolicyVAApp extends StatelessWidget {
  final PolicyState policyState;

  const PolicyVAApp({super.key, required this.policyState});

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
