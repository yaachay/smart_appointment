import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';

export 'localization/app_localization.dart';
export 'providers/app_providers.dart';
export 'providers/locale_provider.dart';
export 'router/app_router.dart';
export 'router/route_names.dart';
export 'theme/app_colors.dart';
export 'theme/app_styles.dart';
export 'theme/app_theme.dart';
export 'theme/app_typography.dart';

class SmartAppointmentApp extends StatefulWidget {
  const SmartAppointmentApp({required this.themeMode, super.key});

  final ThemeMode themeMode;

  @override
  State<SmartAppointmentApp> createState() => _SmartAppointmentAppState();
}

class _SmartAppointmentAppState extends State<SmartAppointmentApp>
    with WidgetsBindingObserver {
  late Brightness _platformBrightness;

  @override
  void initState() {
    super.initState();
    _platformBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    WidgetsBinding.instance.addObserver(this);
    _syncBrightness();
  }

  @override
  void didUpdateWidget(covariant SmartAppointmentApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncBrightness();
  }

  @override
  void didChangePlatformBrightness() {
    _platformBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    _syncBrightness();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _syncBrightness() {
    final brightness = switch (widget.themeMode) {
      ThemeMode.system => _platformBrightness,
      ThemeMode.light => Brightness.light,
      ThemeMode.dark => Brightness.dark,
    };
    if (AppColors.brightnessNotifier.value != brightness) {
      AppColors.isDarkMode = brightness == Brightness.dark;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Brightness>(
      valueListenable: AppColors.brightnessNotifier,
      builder: (context, _, _) {
        return MaterialApp.router(
          title: 'Smart Appointment',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: widget.themeMode,
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          routerConfig: appRouter,
          themeAnimationDuration: const Duration(milliseconds: 200),
          themeAnimationCurve: Curves.easeInOut,
        );
      },
    );
  }
}
