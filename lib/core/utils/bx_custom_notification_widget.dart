// Copyright (c) 2026 Tayara. All rights reserved.
//
/// Custom in‑app notification widgets styled with a glass‑morphism effect,
/// plus a [NotificationHelper] that displays them as overlay entries.
///
/// The main widget [BxCustomNotificationWidget] is a visually rich, full‑width
/// notification banner with a blurred backdrop, gradient overlay, and an
/// optional dismiss button. A compact variant [CompactNotificationWidget] is
/// also provided for less intrusive alerts.
///
/// [NotificationHelper] offers a static API to show / dismiss these widgets
/// as root‑level overlays, with automatic timeout and convenience methods
/// for high‑priority or compact notifications.
///
/// Architecture: Clean Architecture
/// Layer: Core
/// Core: Constant
///
/// File: lib/core/constant/bx_custom_notification_widget.dart
library;

import 'dart:ui' show ImageFilter;

import 'package:tayara/core/constant/bx_app_constant.dart';
import 'package:flutter/widgets.dart';
import 'package:una/una.dart';

/// Priority level of a notification, used to control visual indicators
/// (e.g. a red dot) and display duration.
enum NotificationPriority { high, normal, low }

/// A full‑width notification banner with a glass‑morphism design.
///
/// Uses una's themed surfaces for colour and typography — [UnaColorScheme]
/// for the gradient (primary), text (primaryForeground) and the dismiss
/// button — and a live [BackdropFilter] for the frosted blur, which una's
/// themed glass does not provide. Taps go through [Pressable], so the
/// ripple and focus ring follow the theme like every other una control.
///
/// Tapping the entire widget invokes [onTap].
class BxCustomNotificationWidget extends StatelessWidget {
  /// The bold title shown at the top of the notification.
  final String title;

  /// The descriptive body text of the notification.
  final String message;

  /// Controls the priority appearance and default display duration.
  final NotificationPriority priority;

  /// Called when the notification body is tapped.
  final VoidCallback? onTap;

  /// Called when the dismiss button (X icon) is tapped.
  final VoidCallback? onDismiss;

  /// An optional network image to use as a leading icon.
  final String? imageUrl;

  /// An optional widget to replace the default leading icon.
  final Widget? leadingIcon;

  const BxCustomNotificationWidget({
    super.key,
    required this.title,
    required this.message,
    this.priority = NotificationPriority.normal,
    this.onTap,
    this.onDismiss,
    this.imageUrl,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = UnaTheme.of(context);
    final scheme = theme.colorScheme;
    final radii = theme.radii;

    final banner = ClipRRect(
      borderRadius: radii.lg,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaY: 15,
          sigmaX: 15,
          tileMode: TileMode.clamp,
        ),
        child: Stack(
          children: [
            // The brand gradient, from the theme's primary.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    scheme.primary.withValues(alpha: .95),
                    scheme.primary.withValues(alpha: .85),
                    scheme.primary.withValues(alpha: .75),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
              child: const SizedBox.expand(),
            ),
            // The glass sheen, kept as a white gradient: the notification
            // floats over arbitrary app content, so it does not read the
            // surface behind it.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFFFFFFFF).withValues(alpha: .25),
                    const Color(0xFFFFFFFF).withValues(alpha: .10),
                    const Color(0xFFFFFFFF).withValues(alpha: .05),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
                border: Border.all(
                  color: const Color(0xFFFFFFFF).withValues(alpha: .4),
                  width: 2,
                ),
                borderRadius: radii.lg,
              ),
              child: const SizedBox.expand(),
            ),
            // Content.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLeadingWidget(context),
                  const Gap.sm(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            if (priority == NotificationPriority.high) ...[
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFF5252),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                            ],
                            Expanded(
                              child: Text(
                                title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.large.copyWith(
                                  color: scheme.primaryForeground,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  letterSpacing: .3,
                                  shadows: [
                                    Shadow(
                                      color: const Color(0xFF000000)
                                          .withValues(alpha: .3),
                                      offset: const Offset(0, 1),
                                      blurRadius: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap.xs(),
                        Text(
                          message,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.small.copyWith(
                            color: scheme.primaryForeground.withValues(
                              alpha: .98,
                            ),
                            height: 1.5,
                            letterSpacing: .2,
                            shadows: [
                              Shadow(
                                color: const Color(0xFF000000)
                                    .withValues(alpha: .2),
                                offset: const Offset(0, 1),
                                blurRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (onDismiss != null) ...[
                    const Gap.xs(),
                    // una's glass icon button: the themed equivalent of the
                    // old white circle with an X.
                    UnaIconButton.glass(
                      size: UnaButtonSize.sm,
                      icon: const PhosphorIcon(PhosphorIconsBold.x),
                      semanticLabel: 'Dismiss',
                      onPressed: onDismiss,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final withShadow = Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: radii.lg,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: .2),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: .1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: banner,
    );

    if (onTap == null) return withShadow;
    return Pressable(
      onPressed: onTap,
      semanticLabel: title,
      builder: (context, states) => withShadow,
    );
  }

  /// Builds the leading widget based on [leadingIcon] or [imageUrl].
  /// Falls back to the app logo in a glass disc.
  Widget _buildLeadingWidget(BuildContext context) {
    final theme = UnaTheme.of(context);
    if (leadingIcon != null) {
      return _glassDisc(theme, leadingIcon!);
    }
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: theme.radii.md,
        child: SizedBox.square(
          dimension: 48,
          child: Image.network(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                _buildDefaultIcon(context),
          ),
        ),
      );
    }
    return _buildDefaultIcon(context);
  }

  Widget _buildDefaultIcon(BuildContext context) {
    final theme = UnaTheme.of(context);
    return _glassDisc(
      theme,
      Image.asset(
        BxAppConstant.appLogo,
        color: theme.colorScheme.primaryForeground,
        width: 26,
        height: 26,
      ),
    );
  }

  Widget _glassDisc(UnaThemeData theme, Widget child) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withValues(alpha: .3),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFFFFFFF).withValues(alpha: .4),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: .15),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// A more compact in‑app notification banner with a subtle gradient
/// background, ideal for less important messages or smaller screen spaces.
///
/// Shows a small bell icon, a single‑line title and message, and an
/// optional dismiss button — on una's themed colours and radii.
class CompactNotificationWidget extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;

  const CompactNotificationWidget({
    super.key,
    required this.title,
    required this.message,
    this.onTap,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final theme = UnaTheme.of(context);
    final scheme = theme.colorScheme;

    final banner = Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primary.withValues(alpha: .7),
            scheme.primary.withValues(alpha: .5),
          ],
        ),
        borderRadius: theme.radii.md,
        border: Border.all(
          color: const Color(0xFFFFFFFF).withValues(alpha: .3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: .1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withValues(alpha: .2),
              shape: BoxShape.circle,
            ),
            child: PhosphorIcon(
              PhosphorIconsFill.bell,
              size: 18,
              color: scheme.primaryForeground,
            ),
          ),
          const Gap.sm(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.small.copyWith(
                    color: scheme.primaryForeground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.caption.copyWith(
                    color: scheme.primaryForeground.withValues(alpha: .9),
                  ),
                ),
              ],
            ),
          ),
          if (onDismiss != null)
            Pressable(
              onPressed: onDismiss,
              semanticLabel: 'Dismiss',
              builder: (context, states) => PhosphorIcon(
                PhosphorIconsBold.x,
                size: 16,
                color: scheme.primaryForeground.withValues(alpha: .7),
              ),
            ),
        ],
      ),
    );

    if (onTap == null) return banner;
    return Pressable(
      onPressed: onTap,
      semanticLabel: title,
      builder: (context, states) => banner,
    );
  }
}

/// Static helper for displaying and dismissing custom in‑app notification
/// overlays using [BxCustomNotificationWidget] or [CompactNotificationWidget].
///
/// Notifications are shown as root‑level overlays positioned at the top of
/// the screen. Only one notification is displayed at a time; calling [show]
/// again will dismiss the current one before showing the new one.
///
/// Example:
/// ```dart
/// NotificationHelper.show(
///   context: context,
///   title: 'Success',
///   message: 'Your profile has been updated.',
/// );
/// ```
class NotificationHelper {
  static OverlayEntry? _currentOverlay;

  /// Shows a notification overlay.
  ///
  /// If a notification is already visible, it is dismissed first.
  /// The notification will auto‑dismiss after [duration] (default 4s).
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    NotificationPriority priority = NotificationPriority.normal,
    VoidCallback? onTap,
    String? imageUrl,
    Widget? leadingIcon,
    Duration duration = const Duration(seconds: 4),
    bool compact = false,
  }) {
    dismiss();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final overlayState = Overlay.of(context, rootOverlay: true);

        late OverlayEntry overlayEntry;

        overlayEntry = OverlayEntry(
          builder: (overlayContext) => Positioned(
            top: MediaQuery.of(overlayContext).padding.top + 16,
            left: 0,
            right: 0,
            // The overlay paints inside the root overlay, above
            // UnaMaterial; wrap the banner in Directionality so
            // RTL locales render it correctly outside the app's own
            // Directionality.
            child: Directionality(
              textDirection:
                  Directionality.maybeOf(overlayContext) ?? TextDirection.ltr,
              child: compact
                  ? CompactNotificationWidget(
                      title: title,
                      message: message,
                      onTap: () {
                        dismiss();
                        onTap?.call();
                      },
                      onDismiss: dismiss,
                    )
                  : BxCustomNotificationWidget(
                      title: title,
                      message: message,
                      priority: priority,
                      imageUrl: imageUrl,
                      leadingIcon: leadingIcon,
                      onTap: () {
                        dismiss();
                        onTap?.call();
                      },
                      onDismiss: dismiss,
                    ),
            ),
          ),
        );

        _currentOverlay = overlayEntry;
        overlayState.insert(overlayEntry);

        Future.delayed(duration, () {
          if (_currentOverlay == overlayEntry) {
            dismiss();
          }
        });
      } catch (e) {
        debugPrint('Failed to show custom notification overlay: $e');
      }
    });
  }

  /// Dismisses the currently visible notification overlay, if any.
  static void dismiss() {
    _currentOverlay?.remove();
    _currentOverlay = null;
  }

  /// Convenience method to show a high‑priority notification.
  static void showHighPriority({
    required BuildContext context,
    required String title,
    required String message,
    VoidCallback? onTap,
    String? imageUrl,
  }) {
    show(
      context: context,
      title: title,
      message: message,
      priority: NotificationPriority.high,
      onTap: onTap,
      imageUrl: imageUrl,
      duration: const Duration(seconds: 6),
    );
  }

  /// Convenience method to show a compact notification.
  static void showCompact({
    required BuildContext context,
    required String title,
    required String message,
    VoidCallback? onTap,
  }) {
    show(
      context: context,
      title: title,
      message: message,
      onTap: onTap,
      compact: true,
      duration: const Duration(seconds: 3),
    );
  }
}
