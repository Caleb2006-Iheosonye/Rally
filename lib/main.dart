import 'package:material_ui/material_ui.dart';
import 'package:rally/component/app_state.dart';
import 'screens/auth/loginScreen.dart';
import 'screens/auth/signupScreen.dart';
import 'screens/auth/forgetpass.dart';
import 'screens/auth/onboarding.dart';
import 'package:rally/theme/app_theme.dart';
import 'component/appShell.dart';
import 'screens/pages/SettingsScreen.dart';
import 'screens/pages/ActiveworkoutScreen.dart';
import 'screens/pages/detailScreen.dart';
import 'screens/auth/splash_screen.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadState();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rally',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: mode,
      home:const SplashScreen(),
         routes: {
      '/onboarding': (context) => const onboarding(),
       '/login': (context) => const LoginScreen(),
      '/signup': (context) => const SignupScreen(),
      '/forgetPass': (context) => const Forgetpasscreen(),
       '/homePage': (context) => const AppShell(),
       '/workoutsPage': (context) => const AppShell(initialIndex: 1),
       '/progressPage': (context) => const AppShell(initialIndex: 2),
       '/profilePage': (context) => const AppShell(initialIndex: 3),
       '/settingScreen':(context) => const SettingScreen(),
      '/activeScreen':(context) => const ActiveworkoutScreen(),
      '/detailScreen':(context) => const detailScreen(),
      },
    );
      }
    );
  }
}
