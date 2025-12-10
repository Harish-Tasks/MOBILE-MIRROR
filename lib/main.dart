import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'services/permission_service.dart';
import 'services/screen_mirror_service.dart';
import 'services/app_history_service.dart';
import 'providers/connection_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MobileMirrorApp());
}

class MobileMirrorApp extends StatelessWidget {
  const MobileMirrorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<PermissionService>(
          create: (_) => PermissionService(),
        ),
        Provider<ScreenMirrorService>(
          create: (_) => ScreenMirrorService(),
        ),
        Provider<AppHistoryService>(
          create: (_) => AppHistoryService(),
        ),
        ChangeNotifierProvider<ConnectionProvider>(
          create: (_) => ConnectionProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Mobile Mirror',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
          ),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
      ),
    );
  }
}
