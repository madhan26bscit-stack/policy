import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/policy_log_board_screen.dart';
import 'screens/policy_reference_screen.dart';
import 'screens/welcome_screen.dart';
import 'state/policy_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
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
      home: Builder(
        builder: (context) => WelcomeScreen(
          onOpenPolicyLog: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PolicyLogBoardScreen(policyState: policyState),
              ),
            );
          },
          onOpenPolicyReference: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const PolicyReferenceScreen(),
              ),
            );
          },
        ),
      ),
    );
  }
}
