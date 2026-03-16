import 'package:flutter/material.dart';
import 'package:movies/screens/edit_profile_screen.dart';
import 'package:movies/screens/forget%20_password_screen.dart';
import 'package:movies/screens/home_screen.dart';
import 'package:movies/screens/login_screen.dart';
import 'package:movies/screens/movies_details_screen.dart';
import 'package:movies/screens/onboarding_screen.dart';
import 'package:movies/screens/register_screen.dart';
import 'package:movies/screens/splash_screen.dart';

abstract final class AppRoutes {
  static MaterialPageRoute get splash =>
      MaterialPageRoute(builder: (_) => SplashScreen());

  static MaterialPageRoute get onboarding =>
      MaterialPageRoute(builder: (_) => OnboardingScreen());

  static MaterialPageRoute get login =>
      MaterialPageRoute(builder: (_) => LoginScreen());

  static MaterialPageRoute get register =>
      MaterialPageRoute(builder: (_) => RegisterScreen());

  static MaterialPageRoute get home =>
      MaterialPageRoute(builder: (_) => HomeScreen());

  static MaterialPageRoute get forgetPassword =>
      MaterialPageRoute(builder: (_) => ForgetPasswordScreen());

  static MaterialPageRoute get profile =>
      MaterialPageRoute(builder: (_) => EditProfileScreen());

  static MaterialPageRoute moviesDetails(int movieId) =>
      MaterialPageRoute(builder: (_) => MoviesDetailsScreen(movieId: movieId));

  static MaterialPageRoute get editProfile =>
      MaterialPageRoute(builder: (_) => EditProfileScreen());
}
