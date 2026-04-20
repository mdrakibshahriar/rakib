import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rakib/components/themes/theme_mode_provider.dart';
import 'package:rakib/views/home_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final themeController = ref.watch(themeModeProvider);
    return MaterialApp(
      themeMode: themeController ? ThemeMode.dark: ThemeMode.light,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        brightness: Brightness.light
      ),
      darkTheme: ThemeData(brightness: Brightness.dark),
home: HomeScreen(),
    );
  }
}
