
import 'package:material_ui/material_ui.dart';

import 'theme/app_theme.dart';
import 'screens/categories_screen.dart';

void main() {
  runApp(const SoleApp());
}

class SoleApp extends StatelessWidget {
  const SoleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SOLE',
      theme: AppTheme.lightTheme,
      home: const CategoriesScreen(),
    );
  }
}
