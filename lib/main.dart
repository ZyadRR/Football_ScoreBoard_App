import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';
import 'package:flutter_clean_starter/features/matches/presentation/pages/match_page.dart';
import 'package:flutter_clean_starter/features/matches/presentation/widgets/cards.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection_container.dart' as di;
import 'core/theme/app_theme.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(baseUrl: 'https://api.football-data.org/v4');
  runApp(const StarterApp());
}

class StarterApp extends StatelessWidget {
  const StarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      
      home: Match_Page(),
    );
  }
}


