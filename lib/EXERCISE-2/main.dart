import 'package:flutter/material.dart';

// Use the correct relative path to the data file within the EXERCISE-2 folder
import 'data/profile_data.dart'; 
import 'ui/screens/profile.dart'; // Path to ProfileApp

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      // Pass the ronanProfile data (which must be correctly loaded)
      home: ProfileApp(profile: ronanProfile), 
    )
  );
}