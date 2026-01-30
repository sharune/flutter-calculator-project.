import 'package:flutter/material.dart';
import 'calculator_screen.dart';

void main() {
  runApp(const MyApp());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FavoritePlace(),
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}

class FavoritePlace extends StatelessWidget {
  const FavoritePlace({super.key});

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eiffel Tower'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'The Eiffel Tower is a famous landmark located in Paris, France.\n\n'
          'It was built in 1889 for the World Fair. The tower was designed by the '
          'engineer Gustave Eiffel.\n\n'
          'The structure is about 330 meters tall. For many years, it was the '
          'tallest man-made structure in the world.\n\n'
          'Today, the Eiffel Tower is one of the most visited tourist places and '
          'represents French culture.',
          style: TextStyle(fontSize: 16),
      appBar: AppBar(title: Text('My Projects')),
      body: Center(
        child: ElevatedButton(
          child: Text('Open Calculator'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CalculatorScreen(),
              ),
            );
          },
        ),
      ),
    );