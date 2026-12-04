// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/bx_app_widget.dart
// Architecture: Bx Widgets for the entire application
// purpose: To provide a single widget that can be used to render the entire application

import 'package:tayara/core/constant/bx_app_constant.dart';
import 'package:tayara/core/routes/bx_route_generator.dart';
import 'package:tayara/core/routes/bx_route_names.dart';
import 'package:tayara/core/theme/bx_app_theme.dart';
import 'package:tayara/domain/usecase/bx_upsert_push_token_usecase.dart';
import 'package:tayara/injection/bx_dependency_injector.dart';
import 'package:tayara/l10n/generated/app_localizations.dart';
import 'package:tayara/presentation/bloc/bx_localization_controller/bx_localization_controller_bloc.dart';
import 'package:tayara/presentation/bloc/bx_splash_screen_controller/bx_splash_screen_controller_bloc.dart';
import 'package:tayara/presentation/bloc/bx_theme_controller/bx_theme_controller_bloc.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:una/material.dart';
import 'package:una/una.dart';

/// Root widget of the application that sets up all necessary
/// [BlocProvider]s and builds the [UnaApp] with theming, localization and
/// routing.
///
/// This widget is intended to be the top‑most widget in the widget tree
/// (e.g. passed to `runApp`). It injects the following BLoCs:
/// - [BxSplashScreenControllerBloc] – manages the splash screen timer and
///   APNs token registration.
/// - [BxThemeControllerBloc] – manages the app theme (light/dark/system).
/// - [BxLocalizationControllerBloc] – manages the app locale.
///
/// The [UnaApp] is configured with:
/// * Light and dark themes from [BxAppTheme].
/// * Theme mode from [BxThemeControllerBloc].
/// * Locale from [BxLocalizationControllerBloc].
/// * Localization delegates for generated [AppLocalizations]; una adds its
///   own, and [UnaMaterial] adds the Material and Cupertino ones its widgets
///   need.
/// * Route generation via [BxRouteGenerator].
class BxAppWidget extends StatelessWidget {
  const BxAppWidget({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// Builds the application widget tree with multi‑bloc providers and
  /// nested [BlocBuilder]s to reactively configure the [UnaApp].
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<BxSplashScreenControllerBloc>(
          create: (context) => BxSplashScreenControllerBloc(
            sharedPreferencesDataSource: BxDependencyInjector.instance.get(),
            upsertPushTokenUsecase: BxDependencyInjector.instance
                .get<BxUpsertPushTokenUsecase>(),
          )..add(const BxStartSplashTimer()),
        ),
        BlocProvider<BxThemeControllerBloc>(
          create: (context) =>
              BxThemeControllerBloc(BxDependencyInjector.instance.get())
                ..add(BxLoadThemeEvent()),
        ),
        BlocProvider<BxLocalizationControllerBloc>(
          create: (context) =>
              BxLocalizationControllerBloc(BxDependencyInjector.instance.get())
                ..add(BxLoadLocalizationEvent()),
        ),
      ],
      child: BlocBuilder<BxThemeControllerBloc, BxThemeControllerState>(
        builder: (context, themeState) {
          return BlocBuilder<
            BxLocalizationControllerBloc,
            BxLocalizationControllerState
          >(
            builder: (context, state) {
              final locale = Locale(state.languageCode);
              return BlocBuilder<
                BxSplashScreenControllerBloc,
                BxSplashScreenControllerState
              >(
                builder: (context, splashState) {
                  return UnaApp(
                    navigatorKey: navigatorKey,
                    onGenerateTitle: (context) =>
                        BxAppConfiguration.bxAppName(context),
                    debugShowCheckedModeBanner: false,
                    theme: BxAppTheme.lightTheme,
                    darkTheme: BxAppTheme.darkTheme,
                    themeMode: _unaThemeMode(themeState.themeMode),
                    locale: locale,
                    localizationsDelegates: const [AppLocalizations.delegate],
                    supportedLocales: AppLocalizations.supportedLocales,
                    initialRoute: BxRouteNames.bxSplashScreen,
                    onGenerateRoute: BxRouteGenerator.generateRoute,
                    builder: (context, child) => UnaMaterial(child: child!),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  /// Maps the persisted Material [ThemeMode] onto una's theme mode.
  static UnaThemeMode _unaThemeMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => UnaThemeMode.light,
      ThemeMode.dark => UnaThemeMode.dark,
      ThemeMode.system => UnaThemeMode.system,
    };
  }
}
