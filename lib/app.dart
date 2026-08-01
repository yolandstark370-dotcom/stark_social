import 'package:flutter/material.dart';
import 'package:stark_social/core/routes/app_router.dart';
import 'package:stark_social/core/theme/app_theme.dart';

class StarkSocialApp extends StatelessWidget {
  const StarkSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'STARK SOCIAL',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}