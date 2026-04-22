import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:aura_english/core/theme/app_theme.dart';
import 'package:aura_english/core/util/animations.dart';
import 'package:aura_english/core/constants/app_colors.dart';

import 'package:aura_english/features/flashcard/presentation/screens/flashcard_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aura English',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const FlashcardScreen(),
    );
  }
}
