// lib/joke.dart or similar location

import 'package:flutter/material.dart';

class Joke {
  final int id;
  final String title;
  final String description;

  const Joke({
    required this.id,
    required this.title,
    required this.description,
  });
}