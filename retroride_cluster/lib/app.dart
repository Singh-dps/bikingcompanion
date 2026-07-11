import 'package:flutter/material.dart';
import 'core/theme/retro_theme.dart';
import 'core/router/app_router.dart';

class RetroRideApp extends StatelessWidget {
  const RetroRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'RetroRide Cluster',
      theme: RetroTheme.nightMode,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
