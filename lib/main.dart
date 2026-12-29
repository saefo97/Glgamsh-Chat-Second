import 'package:chat_second/screens/onboarding_screens.dart';
import 'package:chat_second/themes/app_theme.dart';
import 'package:chat_second/themes/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'authentication/auth_wrapper.dart';

Future<void> main()  async {
  WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp();
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => ThemeProvider()),
    ],
    child: MyApp(),
    )
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isFirstTime = false;
  getFirstOpen() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isFirstTime = prefs.getBool('isFirstTime') ?? false;
    });
  }

  @override
  void initState() {
    getFirstOpen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, themeProvider, child) {
      return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: ThemeMode.dark,
          theme: themeProvider.isDark ? AppTheme.darkTheme :AppTheme.lightTheme,

          home: isFirstTime? AuthWrapper() : OnboardingScreens()
      );
    },);
  }
}


//       home: isFirstTime ? WelcomeScreen() : OnboardingScreens(),