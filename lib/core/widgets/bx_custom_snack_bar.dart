// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/core/widgets/bx_custom_snack_bar.dart
// Architecture: Core Layer - Bx Custom Snack Bar
// Purpose: App-wide toasts, drawn by the una design system (UnaToaster/UnaToast).

import 'package:flutter/widgets.dart';
import 'package:tayara/l10n/generated/app_localizations.dart';
import 'package:una/una.dart';

enum BxSnackBarType { success, warning, error, info }

/// Thin, typed facade over una's toast stack.
///
/// Call [show] (or one of [success], [warning], [error], [info]) from a
/// context under one of the app's screens: `UnaApp` already installs the
/// `UnaToaster` these go through.
class BxCustomSnackBar {
  const BxCustomSnackBar._();

  static void show({
    required BuildContext context,
    required String message,
    required BxSnackBarType type,
    String? title,
    Widget? logo,
    String? buttonText,
    VoidCallback? onButtonPressed,
    Duration duration = const Duration(seconds: 4),
  }) {
    UnaToaster.of(context).show(
      UnaToast(
        title: Text(title ?? _defaultTitle(context, type)),
        description: Text(message),
        leading: logo == null
            ? null
            : SizedBox.square(dimension: 24, child: logo),
        variant: _variantFor(type),
        duration: duration,
        action: (buttonText != null && onButtonPressed != null)
            ? UnaButton.outline(
                onPressed: onButtonPressed,
                child: Text(buttonText),
              )
            : null,
      ),
    );
  }

  static void success({
    required BuildContext context,
    String? title,
    required String message,
    Widget? logo,
    String? buttonText,
    VoidCallback? onButtonPressed,
  }) {
    show(
      context: context,
      title: title,
      message: message,
      type: BxSnackBarType.success,
      logo: logo,
      buttonText: buttonText,
      onButtonPressed: onButtonPressed,
    );
  }

  static void warning({
    required BuildContext context,
    String? title,
    required String message,
    Widget? logo,
    String? buttonText,
    VoidCallback? onButtonPressed,
  }) {
    show(
      context: context,
      title: title,
      message: message,
      type: BxSnackBarType.warning,
      logo: logo,
      buttonText: buttonText,
      onButtonPressed: onButtonPressed,
    );
  }

  static void error({
    required BuildContext context,
    String? title,
    required String message,
    Widget? logo,
    String? buttonText,
    VoidCallback? onButtonPressed,
  }) {
    show(
      context: context,
      title: title,
      message: message,
      type: BxSnackBarType.error,
      logo: logo,
      buttonText: buttonText,
      onButtonPressed: onButtonPressed,
    );
  }

  static void info({
    required BuildContext context,
    String? title,
    required String message,
    Widget? logo,
    String? buttonText,
    VoidCallback? onButtonPressed,
  }) {
    show(
      context: context,
      title: title,
      message: message,
      type: BxSnackBarType.info,
      logo: logo,
      buttonText: buttonText,
      onButtonPressed: onButtonPressed,
    );
  }

  static UnaToastVariant _variantFor(BxSnackBarType type) {
    switch (type) {
      case BxSnackBarType.success:
        return UnaToastVariant.success;
      case BxSnackBarType.warning:
        return UnaToastVariant.warning;
      case BxSnackBarType.error:
        return UnaToastVariant.destructive;
      case BxSnackBarType.info:
        return UnaToastVariant.neutral;
    }
  }

  static String _defaultTitle(BuildContext context, BxSnackBarType type) {
    final l10n = AppLocalizations.of(context);
    return switch (type) {
      BxSnackBarType.success => l10n?.success ?? 'Success',
      BxSnackBarType.warning => l10n?.warning ?? 'Warning',
      BxSnackBarType.error => l10n?.error ?? 'Error',
      BxSnackBarType.info => l10n?.info ?? 'Info',
    };
  }
}

/// Kept for callers that asked for the old sliding overlay; it now shows the
/// same una toast as [BxCustomSnackBar.show].
class BxAnimatedSnackBar {
  const BxAnimatedSnackBar._();

  static void show({
    required BuildContext context,
    required String message,
    required BxSnackBarType type,
    Widget? logo,
    String? buttonText,
    VoidCallback? onButtonPressed,
    Duration duration = const Duration(seconds: 4),
  }) {
    BxCustomSnackBar.show(
      context: context,
      message: message,
      type: type,
      logo: logo,
      buttonText: buttonText,
      onButtonPressed: onButtonPressed,
      duration: duration,
    );
  }
}
