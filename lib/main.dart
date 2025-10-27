import 'package:counter_app/view/counter_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Counterapp());
}

class Counterapp extends StatelessWidget {
  const Counterapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
