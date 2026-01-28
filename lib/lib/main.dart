import 'package:flutter/material.dart';
import 'pages/splash_gate.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/dashboard.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Anime Watchlist UAS",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      routes: {
        "/": (_) => const SplashGate(),
        "/login": (_) => const LoginPage(),
        "/register": (_) => const RegisterPage(),
        "/dashboard": (_) => const Dashboard(),
      },
    );
  }
}
