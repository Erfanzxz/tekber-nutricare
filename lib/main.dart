import 'package:flutter/material.dart';

import 'core/supabase_config.dart';
import 'core/theme.dart';
import 'features/tracking/pages/food_diary_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initSupabase();
  runApp(const NutriCareApp());
}

class NutriCareApp extends StatelessWidget {
  const NutriCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriCare',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const FoodDiaryPage(),
    );
  }
}
