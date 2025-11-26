import 'package:flutter/material.dart';

import 'ui/screens/welcome_screen.dart';
import 'ui/screens/temperature_screen.dart'; // Import the new screen

class TemperatureApp extends StatefulWidget {
  const TemperatureApp({super.key});

  @override
  State<TemperatureApp> createState() {
    return _TemperatureAppState();
  }
}

class _TemperatureAppState extends State<TemperatureApp> {
  // 1. State variable to track which screen to display
  bool _showWelcomeScreen = true;

  // 2. Function to switch the screen (callback)
  void _startConversion() {
    setState(() {
      _showWelcomeScreen = false;
    });
  }

  @override
  Widget build(context) {
    // 3. Conditional rendering: select the active screen
    final Widget activeScreen = _showWelcomeScreen
        ? WelcomeScreen(startConversion: _startConversion) // Pass the callback
        : TemperatureScreen();

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff16C062),
                Color(0xff00BCDC),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: activeScreen, // Use the active screen
        ),
      ),
    );
  }
}

void main() {
  runApp(const TemperatureApp());
}