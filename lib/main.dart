import 'package:flutter/material.dart';
import 'package:tic_tac_toe_app/screens/board_screen.dart';
import 'package:tic_tac_toe_app/screens/home_screen.dart';

void main() {
  runApp(TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        'homeScreen': (context) => HomeScreen(),
        'boardScreen': (context) => BoardScreen(),
      },
      initialRoute: HomeScreen.routePath,
    );
  }
}
