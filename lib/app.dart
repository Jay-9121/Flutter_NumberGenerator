import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:number_generator/Pages/second_page.dart';


class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SecondPage(),
    );
  }
}