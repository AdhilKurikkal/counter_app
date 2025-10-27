import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;
  void _increment() {
    setState(() {
      counter += 2;

      if (counter >= 10) {
        counter = 0;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('counter reset to 0')));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter'), centerTitle: true),
      body: Column(
        children: [
          Center(child: Text("$counter", style: TextStyle(fontSize: 16))),
          Row(
            children: [
              ElevatedButton(onPressed: _increment, child: Icon(Icons.add)),
            ],
          ),
        ],
      ),
    );
  }
}
