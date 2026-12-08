import 'package:flutter/material.dart';
import 'dart:math';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

  // Generate random numbers
  void generateNumbers() {
    number1 = Random().nextInt(100) + 1;
    number2 = Random().nextInt(100) + 1;

    while (number1 == number2) {
      number2 = Random().nextInt(100) + 1;
    }
  }

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Check selected number
  void checkAnswer(int number) {

    if (gameOver) return;

    setState(() {

      if (number == max(number1, number2)) {
        correct++;
      } else {
        incorrect++;
      }

      if (round == 10) {
        gameOver = true;
      } else {
        round++;
        generateNumbers();
      }

    });
  }

  // Restart game
  void restartGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 1;
      gameOver = false;
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      appBar: AppBar(
        title: const Text("Number Generator"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [

            Text(
              gameOver ? "Game Finished!" : "Round $round / 10",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            if (!gameOver)

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  numberButton(number1),
                  numberButton(number2),
                ],
              ),

            if (gameOver)

              Column(
                children: [

                  const Text(
                    "RESULT",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Correct: $correct",
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Incorrect: $incorrect",
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 25),

                  if (correct >= 7)
                    const Text(
                      "YOU WON!",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    )
                  else
                    const Text(
                      "YOU LOST!",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: restartGame,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text("Play Again"),
                  ),

                ],
              ),

          ],
        ),
      ),
    );
  }

  // Number button design
  Widget numberButton(int number) {

    return ElevatedButton(
      onPressed: () => checkAnswer(number),

      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        minimumSize: const Size(130, 130),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),

      child: Text(
        "$number",
        style: const TextStyle(
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
