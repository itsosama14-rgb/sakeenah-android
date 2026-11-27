import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/navigation/sakeenah_shell.dart';

class SakeenahApp extends StatelessWidget {
  const SakeenahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'سكينة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      locale: const Locale('ar'),
      home: const SakeenahShell(),
    );
  }
}
