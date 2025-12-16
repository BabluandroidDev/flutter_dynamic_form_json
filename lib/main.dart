import 'package:flutter/material.dart';
import 'package:flutter_dynamic_form_json/ui/screens/dynamic_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DynamicFormScreen(),
    );
  }
}