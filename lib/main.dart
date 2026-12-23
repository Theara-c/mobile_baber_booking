
import 'package:flutter/material.dart';

import 'routes/app_router.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const TrimlyApp());
}

class TrimlyApp extends StatelessWidget {
  const TrimlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Trimly',

      routerConfig: appRouter,

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',

        brightness: Brightness.light,

        scaffoldBackgroundColor: kBackground,

        colorScheme: const ColorScheme.light(
          primary: kAccent,
          secondary: kSecondary,
          surface: kSurface,
        ),
      ),
    );
  }
}
