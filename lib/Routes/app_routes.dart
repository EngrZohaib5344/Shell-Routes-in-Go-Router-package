import 'package:bnb/NavigationsPages/favorite.dart';
import 'package:bnb/NavigationsPages/home.dart';
import 'package:bnb/NavigationsPages/profile.dart';
import 'package:bnb/NavigationsPages/setting.dart';
import 'package:bnb/Pages/homescreen.dart';
import 'package:bnb/Pages/login.dart';
import 'package:bnb/Pages/onboardingscreen.dart';
import 'package:bnb/Pages/splashscreen.dart';
import 'package:go_router/go_router.dart';

final bool isLogedIn = false;

final GoRouter appRoutes = GoRouter(
  initialLocation: '/splash',
  redirect: (context, state) {
    if (isLogedIn) {
      return '/splash';
    }
    if (!isLogedIn) {
      return '/home';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => Splashscreen(),
    ),
    GoRoute(
      path: '/onboard',
      name: 'onboard',
      builder: (context, state) => Onboardingscreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => Homescreen(child: child),
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => Home(),
        ),
        GoRoute(
          path: '/favorite',
          name: 'favorite',
          builder: (context, state) => Favorite(),
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => Profile(),
        ),
        GoRoute(
          path: '/setting',
          name: 'setting',
          builder: (context, state) => Setting(),
        ),
      ],
    ),
  ],
);
