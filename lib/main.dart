import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/services/storage_service.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/mood/providers/mood_provider.dart';
import 'features/ai_companion/providers/chat_provider.dart';
import 'features/growth/providers/growth_provider.dart';
import 'features/therapy/providers/workout_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load .env — gracefully skip if missing (app still works with defaults)
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // .env not found — EnvConfig will use hardcoded defaults, that's fine
  }

  // Init local storage
  await StorageService.instance.init();

  // Init local notifications — skip if not supported (no Firebase needed)
  try {
    await NotificationService.instance.init();
  } catch (_) {
    // Notifications unavailable — continue without them
  }

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Status bar style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MindBloomApp());
}

class MindBloomApp extends StatelessWidget {
  const MindBloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MoodProvider()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => GrowthProvider()),
        ChangeNotifierProvider(create: (_) => WorkoutProvider()),
      ],
      child: Builder(
        builder: (context) {
          final router = createRouter(context);
          return MaterialApp.router(
            title: 'MindBloom',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            routerConfig: router,
          );
        },
      ),
    );
  }
}
