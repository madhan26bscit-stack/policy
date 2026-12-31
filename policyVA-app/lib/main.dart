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
  runApp(const PolicyVAApp());
}

class PolicyVAApp extends StatefulWidget {
  const PolicyVAApp({super.key});

  @override
  State<PolicyVAApp> createState() => _PolicyVAAppState();
}

class _PolicyVAAppState extends State<PolicyVAApp> {
  PolicyState? _policyState;

  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    final prefs = await SharedPreferences.getInstance();
    final state = PolicyState(prefs: prefs);
    await state.loadFromStorage();
    if (!mounted) return;
    setState(() {
      _policyState = state;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = _policyState;

    return MaterialApp(
      title: 'PolicyVA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: state == null
          ? const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            )
          : Builder(
              builder: (context) => WelcomeScreen(
                onOpenPolicyLog: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PolicyLogBoardScreen(policyState: state),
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
