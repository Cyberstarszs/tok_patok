import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router/app_router.dart';

void main() {
  runApp(const ProviderScope(child: TokPatokApp()));
}

class TokPatokApp extends ConsumerWidget {
  const TokPatokApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final base = ThemeData.light();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Tok Patok',
      theme: base.copyWith(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: const Color(0xFFFF2D2D),
        colorScheme: base.colorScheme.copyWith(
          primary: const Color(0xFFFF2D2D),
          secondary: const Color(0xFF00C853),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        useMaterial3: false,
      ),
      routerConfig: AppRouter.router,
    );
  }
}
