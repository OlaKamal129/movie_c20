import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:movie_c20/core/providers/app_provider.dart';
import 'package:movie_c20/core/theme/app_theme.dart';
import 'package:movie_c20/firebase_options.dart';
import 'package:movie_c20/onboarding/onboarding_screen.dart';
import 'package:movie_c20/screeen/browse_screen.dart';
import 'package:movie_c20/screeen/forget_password_screen.dart';
import 'package:movie_c20/screeen/home_screen.dart';
import 'package:movie_c20/screeen/login_screen.dart';
import 'package:movie_c20/screeen/main_shell.dart';
import 'package:movie_c20/screeen/register_screen.dart';
import 'package:movie_c20/screeen/search_screen.dart';
import 'package:movie_c20/screeen/splash_screen.dart';
import 'package:movie_c20/screeen/movie_details_screen.dart';
import 'package:movie_c20/screeen/profile_screen.dart';
import 'package:movie_c20/screeen/update_profile_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
       initialRoute: SplashScreen.routeName,
      // home: MovieDetails
      //Screen(movieId: 550),
      routes: {
        
        SplashScreen.routeName: (_) => const SplashScreen(),
        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        ForgetPasswordScreen.routeName: (_) => const ForgetPasswordScreen(),
        MainShell.routeName: (_) => const MainShell(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        SearchScreen.routeName: (_) => const SearchScreen(),
        BrowseScreen.routeName: (_) => const BrowseScreen(),
        ProfileScreen.routeName: (_) => const ProfileScreen(),
        UpdateProfileScreen.routeName: (_) => const UpdateProfileScreen(),
      },
     onGenerateRoute: (settings) {
  if (settings.name == MovieDetailsScreen.routeName) {
    final movieId = settings.arguments as int;

    return MaterialPageRoute(
      builder: (_) => MovieDetailsScreen(movieId: movieId),
    );
  }
  return null;
},
    );
  }
}