// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_login_widget/bx_login_widget_tablet.dart
// Architecture: Presentation Layer - Bx Login Widget
// Purpose: Professional Bx Login widget for tablet devices

// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/core/constant/bx_app_constant.dart';
import 'package:tayara/presentation/bloc/bx_login_controller/bx_login_controller_bloc.dart';
import 'package:una/una.dart';

class BxLoginWidgetTablet extends StatelessWidget {
  const BxLoginWidgetTablet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = UnaTheme.of(context);
    final colorScheme = theme.colorScheme;

    return UnaScaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Top pill container
              Container(
                width: 300,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "Ready for your next adventure?",
                  style: TextStyle(
                    color: colorScheme.primaryForeground,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // 2. Login logo (slightly larger for tablet)
              Image.asset(
                BxAppConstant.loginLogo,
                width: 320,
                height: 190,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),

              // 3. Welcome text
              Text(
                "Welcome to Taiyara",
                textAlign: TextAlign.center,
                style: theme.textTheme.h2.copyWith(
                  color: colorScheme.foreground,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // 4. Subtitle
              Text(
                "Discover amazing trips, compare trusted agencies, and book your next adventure in minutes.",
                textAlign: TextAlign.center,
                style: theme.textTheme.p.copyWith(
                  color: colorScheme.foreground.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 40),

              // 5. Social login buttons
              _buildSocialButton(
                context,
                logo: BxAppConstant.googleLogo,
                text: 'Continue with Google',
                onTap: () => context.read<BxLoginControllerBloc>().add(
                  BxLoginWithGoogle(),
                ),
              ),
              const SizedBox(height: 16),
              _buildSocialButton(
                context,
                logo: BxAppConstant.appleLogo,
                text: 'Continue with Apple',
                onTap: () => context.read<BxLoginControllerBloc>().add(
                  BxLoginWithApple(),
                ),
              ),
              const SizedBox(height: 16),
              _buildSocialButton(
                context,
                logo: BxAppConstant.facebookLogo,
                text: 'Continue with Facebook',
                onTap: () => context.read<BxLoginControllerBloc>().add(
                  BxLoginWithFacebook(),
                ),
              ),
              const SizedBox(height: 32),

              // 6. Divider with OR
              Row(
                children: [
                  Expanded(
                    child: UnaDivider(
                      color: colorScheme.foreground.withOpacity(0.2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        color: colorScheme.foreground.withOpacity(0.6),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: UnaDivider(
                      color: colorScheme.foreground.withOpacity(0.2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // 7. Phone number button with gradient
              Container(
                width: 420,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => context.read<BxLoginControllerBloc>().add(
                      BxLoginWithPhone(phoneNumber: ''),
                    ),
                    borderRadius: BorderRadius.circular(16),
                    child: const Center(
                      child: Text(
                        'Continue with Phone Number',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 8. Security note
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lock_outline,
                    size: 18,
                    color: colorScheme.foreground.withOpacity(0.5),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Secure login • Your data is protected",
                    style: TextStyle(
                      color: colorScheme.foreground.withOpacity(0.5),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 9. Terms and privacy
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    color: colorScheme.foreground.withOpacity(0.7),
                    fontSize: 13,
                  ),
                  children: [
                    const TextSpan(
                      text: "By continuing, you agree to Tayara's ",
                    ),
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: null,
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(
    BuildContext context, {
    required String logo,
    required String text,
    required VoidCallback onTap,
  }) {
    final theme = UnaTheme.of(context);
    return Container(
      width: 420,
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.foreground.withOpacity(0.2),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(logo, width: 24, height: 24, fit: BoxFit.contain),
              const SizedBox(width: 12),
              Text(
                text,
                style: TextStyle(
                  color: theme.colorScheme.foreground,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
