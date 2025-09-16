import 'package:flutter/material.dart';
import 'package:mon_app/pages/widget.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.orange),
      initialRoute: '/',
      routes: {
        '/': (context)=> InitialPage(),
        '/login': (context) => LoginPage(),
        '/eplore': (context)=> ExplorePage()
      },
    );
  }
}

