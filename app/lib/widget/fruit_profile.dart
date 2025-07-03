import 'package:flutter/material.dart';

class FruitProfile extends StatelessWidget {
  final String fruitName;
  final double radius;

  const FruitProfile(
      {super.key, required this.fruitName, required this.radius});

  String getSecondWord(String name) {
    List<String> words = name.split(' ');
    return words.length > 1 ? words[1] : words[0];
  }

  @override
  Widget build(BuildContext context) {
    String secondWord = getSecondWord(fruitName).toLowerCase();

    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: CircleAvatar(
          radius: radius,
          child: Image.asset(
            'assets/fruits/$secondWord.png',
            height: radius * 1.4,
          )),
    );
  }
}
