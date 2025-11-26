import 'package:flutter/material.dart';

import 'jokes.dart'; 
import 'joke.dart'; 

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: JokeScreen(),
    ));


class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  int? _favoriteJokeId;

  void toggleFavorite(int jokeId) {
    setState(() {
      _favoriteJokeId = (jokeId == _favoriteJokeId) ? null : jokeId;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.done, color: Colors.white),
          )
        ],
      ),
      body: ListView(
        children: jokeDatabase.map((joke) {
          bool isFavorite = joke.id == _favoriteJokeId;

          return FavoriteCard(
            joke: joke,
            isFavorite: isFavorite,
            onFavoriteClick: toggleFavorite,
          );
        }).toList(),
      ),
    );
  }
}

class FavoriteCard extends StatelessWidget {
  final Joke joke;
  final bool isFavorite;
  final void Function(int) onFavoriteClick; 

  const FavoriteCard({
    super.key,
    required this.joke,
    required this.isFavorite,
    required this.onFavoriteClick,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title, // Bind title from data
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                Text(joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: () => onFavoriteClick(joke.id),
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
  }
}