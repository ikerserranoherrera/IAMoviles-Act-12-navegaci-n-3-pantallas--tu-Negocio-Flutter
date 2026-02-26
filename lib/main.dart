import 'package:flutter/material.dart';
// Importamos las páginas desde la carpeta widgets
import 'widgets/home_page.dart';
import 'widgets/burgers_page.dart';
import 'widgets/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Carl's Jr Isaac",
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/categorias': (context) => const BurgersPage(),
        '/login': (context) => const LoginPage(),
      },
    );
  }
}