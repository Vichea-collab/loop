import 'package:flutter/material.dart';

// Convert to StatefulWidget to manage temperature input and conversion result
class TemperatureScreen extends StatefulWidget {
  TemperatureScreen({super.key});

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  // 1. State Variables
  double _celsius = 0.0;
  double _fahrenheit = 32.0; // 0 Celsius = 32 Fahrenheit by default

  // 2. Controller to manage the TextField input
  final TextEditingController _textController = TextEditingController();

  final InputDecoration inputDecoration = InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white, width: 1.0),
      borderRadius: BorderRadius.circular(12),
    ),
    hintText: 'Enter a temperature',
    hintStyle: const TextStyle(color: Colors.white),
  );

  // 3. Conversion Logic (T(F) = T(C) * 9/5 + 32)
  void _convertTemperature(String input) {
    // Attempt to parse the input string to a double
    final double? parsedValue = double.tryParse(input);

    if (parsedValue != null) {
      // If parsing is successful, update the state
      setState(() {
        _celsius = parsedValue;
        // Calculation: F = C * 1.8 + 32
        _fahrenheit = (_celsius * 1.8) + 32;
      });
    } else if (input.isEmpty) {
      // Handle case where input is cleared
      setState(() {
        _celsius = 0.0;
        _fahrenheit = 32.0;
      });
    }
    // If parsing fails (e.g., user types letters), the state is not updated.
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.thermostat_outlined,
              size: 120,
              color: Colors.white,
            ),
            const Center(
              child: Text(
                "Converter",
                style: TextStyle(color: Colors.white, fontSize: 45),
              ),
            ),
            const SizedBox(height: 50),
            const Text(
              "Temperature in Degrees:",
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _textController,
              // 4. Attach the input handler
              onChanged: _convertTemperature,
              keyboardType: TextInputType.number,
              decoration: inputDecoration,
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),
            const Text(
              "Temperature in Fahrenheit:",
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                // 5. Display the calculated Fahrenheit value, formatted to 2 decimal places
                _fahrenheit.toStringAsFixed(2),
                style: TextStyle(
                  color: Colors.black, // Ensure text is visible on white background
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}