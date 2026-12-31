import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/apk_download_stub.dart'
    if (dart.library.html) '../utils/apk_download_web.dart';
import '../widgets/policy_button.dart';

/// Welcome screen for PolicyVA with app branding, tagline,
/// shield/document icon, and primary navigation actions.
class WelcomeScreen extends StatelessWidget {
  final VoidCallback? onOpenPolicyLog;
  final VoidCallback? onOpenPolicyReference;

  const WelcomeScreen({
    super.key,
    this.onOpenPolicyLog,
    this.onOpenPolicyReference,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: AppColors.navyDark,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.6),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.policy_outlined,
                        size: 46,
                        color: AppColors.tealLight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'PolicyVA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.navyDark,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Understand policies . Track acknowledgements.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.slate,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 40),
                  PolicyButton(
                    label: 'Open Policy Log',
                    icon: Icons.fact_check_outlined,
                    onPressed: onOpenPolicyLog ?? () {},
                  ),
                  const SizedBox(height: 12),
                  PolicyButton(
                    label: 'Policy Reference',
                    icon: Icons.menu_book_outlined,
                    isSecondary: true,
                    onPressed: onOpenPolicyReference ?? () {},
                  ),
                  if (kIsWeb) ...[
                    const SizedBox(height: 12),
                    PolicyButton(
                      label: 'Download Android APK',
                      icon: Icons.android_outlined,
                      isSecondary: true,
                      onPressed: () => downloadAndroidApk(
                        'policyVA-1.0.0.apk',
                        'policyVA-1.0.0.apk',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
