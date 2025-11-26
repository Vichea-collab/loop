import 'package:flutter/material.dart';

import 'jokes.dart'; // Import the joke database
import 'joke.dart'; // Import the Joke model

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: JokeScreen(),
    ));


// STATEFUL PARENT WIDGET: Manages the favorite state for the entire list
class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  // STATE: Stores the ID of the single favorite joke (null if none is selected)
  int? _favoriteJokeId;

  // CALLBACK FUNCTION: Toggles the favorite status
  void toggleFavorite(int jokeId) {
    setState(() {
      // If the clicked joke is already the favorite, set it to null (unfavorite)
      // Otherwise, set the clicked joke as the new favorite.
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
      // Use ListView to make the list scrollable
      body: ListView(
        children: jokeDatabase.map((joke) {
          // Determine if the current joke is the favorite
          bool isFavorite = joke.id == _favoriteJokeId;

          // Pass the joke data, favorite status, and the callback to the child widget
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

// STATELESS CHILD WIDGET: Just displays the data and reports interaction
class FavoriteCard extends StatelessWidget {
  final Joke joke;
  final bool isFavorite;
  final void Function(int) onFavoriteClick; // Callback that accepts the joke ID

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
                Text(joke.description) // Bind description from data
              ],
            ),
          ),
          IconButton(
              // Call the callback function, passing this joke's ID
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