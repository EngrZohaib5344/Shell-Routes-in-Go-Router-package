import 'package:bnb/Routes/app_routes.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Go-Router-package with BnB',
      routerConfig: appRoutes,
      debugShowCheckedModeBanner: false,
    );
  }
}
