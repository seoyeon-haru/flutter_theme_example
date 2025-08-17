import 'package:flutter/material.dart';
import 'package:flutter_theme_example/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Container(
            height: 100,
            color: context.appColor.main,
          ),
          Container(
            height: 100,
            color: context.appColor.mainLight,
          ),
          Container(
            height: 100,
            color: context.appColor.sub,
          ),
        ],
      ),
    );
  }
}
