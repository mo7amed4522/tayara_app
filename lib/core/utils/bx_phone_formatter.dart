// Copyright (c) 2026 Tayara. All rights reserved.
//
/// Utility that formats phone numbers for display, adapting to the
/// current locale and text direction.
///
/// All methods are static and handle both LTR (English) and RTL (Arabic)
/// contexts while preserving the Western digit representation. The class
/// adds proper directional markers so numbers remain readable regardless of
/// the surrounding text direction.
///
/// No Material dependency: [BuildContext], [Directionality], [Localizations]
/// and [TextDirection] come from `flutter/widgets.dart`, which is what una
/// builds on.
///
/// File: lib/core/utils/bx_phone_formatter.dart
/// Architecture: Core Layer - Phone Formatter
/// Purpose: Format phone numbers based on language
library;

import 'package:flutter/widgets.dart';

class BxPhoneFormatter {
  /// Formats a phone number according to the current locale and text
  /// direction.
  ///
  /// For Arabic or RTL contexts the result includes a left‑to‑right marker
  /// (`\u200E`) so the bidirectional algorithm does not rearrange the
  /// digits. Otherwise a standard English grouping is used.
  static String formatPhoneNumber(String phoneNumber, BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context);
    final isArabic = locale.languageCode == 'ar';

    if (isArabic || isRtl) {
      return _formatForArabicDisplay(phoneNumber);
    }
    return _formatForEnglish(phoneNumber);
  }

  /// Formats a phone number for a left‑to‑right (English) context.
  ///
  /// Groups a UAE number (`+971XXXXXXXXX`) as `+971 XX XXX XXXX`.
  /// For other international numbers with 13 characters it uses a
  /// `+XXX XX XXX XXXX` pattern. Returns the original string if no pattern
  /// matches.
  static String _formatForEnglish(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    if (cleaned.startsWith('+971')) {
      final withoutCode = cleaned.substring(4);
      if (withoutCode.length == 9) {
        return '+971 ${withoutCode.substring(0, 2)} '
            '${withoutCode.substring(2, 5)} ${withoutCode.substring(5)}';
      }
    }

    if (cleaned.length == 13 && cleaned.startsWith('+')) {
      return '${cleaned.substring(0, 4)} ${cleaned.substring(4, 6)} '
          '${cleaned.substring(6, 9)} ${cleaned.substring(9)}';
    }

    return phoneNumber;
  }

  /// Formats a phone number for Arabic / RTL display while keeping English
  /// digits, prepending a left‑to‑right mark (`\u200E`) so the number stays
  /// correctly ordered within an RTL paragraph.
  static String _formatForArabicDisplay(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    String formatted;
    if (cleaned.startsWith('+971')) {
      final withoutCode = cleaned.substring(4);
      formatted = withoutCode.length == 9
          ? '+971 ${withoutCode.substring(0, 2)} '
                '${withoutCode.substring(2, 5)} ${withoutCode.substring(5)}'
          : cleaned;
    } else if (cleaned.length == 13 && cleaned.startsWith('+')) {
      formatted =
          '${cleaned.substring(0, 4)} ${cleaned.substring(4, 6)} '
          '${cleaned.substring(6, 9)} ${cleaned.substring(9)}';
    } else {
      formatted = phoneNumber;
    }

    return '\u200E$formatted';
  }

  /// Formats a phone number for display, adding a directional marker only
  /// when the locale is Arabic. Safe output for mixed‑direction UIs.
  static String formatPhoneNumberForDisplay(
    String phoneNumber,
    BuildContext context,
  ) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final formatted = _formatForEnglish(phoneNumber);
    return isArabic ? '\u200E$formatted' : formatted;
  }

  /// Formats a phone number without requiring a [BuildContext]. Uses the
  /// same English‑style grouping; no directional markers are added.
  static String formatSimple(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    if (cleaned.startsWith('+971')) {
      final withoutCode = cleaned.substring(4);
      if (withoutCode.length == 9) {
        return '+971 ${withoutCode.substring(0, 2)} '
            '${withoutCode.substring(2, 5)} ${withoutCode.substring(5)}';
      }
    }

    if (cleaned.length == 13 && cleaned.startsWith('+')) {
      return '${cleaned.substring(0, 4)} ${cleaned.substring(4, 6)} '
          '${cleaned.substring(6, 9)} ${cleaned.substring(9)}';
    }

    return phoneNumber;
  }
}
