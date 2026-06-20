import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tic_tac_toe_app/widgets/board_item.dart';

class BoardScreen extends StatefulWidget {
  static String routePath = 'boardScreen';
  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  Timer? timer;
  int seconds = 0;
  bool isInitialized = false;
  final List<String> board = ['', '', '', '', '', '', '', '', ''];

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        seconds++;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isInitialized) {
      String firstPlayer = ModalRoute.of(context)!.settings.arguments as String;

      isXturn = firstPlayer == 'x';

      isInitialized = true;
    }
    return Scaffold(
      body: Container(
        width: .infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: .topCenter,
            end: .bottomCenter,
            colors: [Color(0xff00D2FF), Color(0xff3A7BD5)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Container(
                  height: 76,
                  alignment: .center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(44),
                    color: Colors.white,
                  ),
                  child: Text(
                    "${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontSize: 36,
                    ),
                  ),
                ),
                SizedBox(height: 32),
                Text(
                  textAlign: .center,
                  winner.isNotEmpty
                      ? winner
                      : isXturn
                      ? 'Player 1’s Turn'
                      : 'Player 2’s Turn',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 24),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              BoardItem(
                                imagePath: board[0],
                                onTap: () => onBoardTap(0),
                              ),
                              VerticalDivider(color: Colors.black, indent: 20),
                              BoardItem(
                                imagePath: board[1],
                                onTap: () => onBoardTap(1),
                              ),
                              VerticalDivider(color: Colors.black, indent: 20),
                              BoardItem(
                                imagePath: board[2],
                                onTap: () => onBoardTap(2),
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          indent: 20,
                          endIndent: 20,
                          height: 1,
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              BoardItem(
                                imagePath: board[3],
                                onTap: () => onBoardTap(3),
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardItem(
                                imagePath: board[4],
                                onTap: () => onBoardTap(4),
                              ),
                              VerticalDivider(color: Colors.black),
                              BoardItem(
                                imagePath: board[5],
                                onTap: () => onBoardTap(5),
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          indent: 20,
                          endIndent: 20,
                          height: 1,
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              BoardItem(
                                imagePath: board[6],
                                onTap: () => onBoardTap(6),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                endIndent: 20,
                              ),
                              BoardItem(
                                imagePath: board[7],
                                onTap: () => onBoardTap(7),
                              ),
                              VerticalDivider(
                                color: Colors.black,
                                endIndent: 20,
                              ),
                              BoardItem(
                                imagePath: board[8],
                                onTap: () => onBoardTap(8),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String winner = '';
  bool isXturn = true;
  void onBoardTap(int index) {
    if (board[index] == '') {
      board[index] = isXturn ? 'x' : 'o';
      checkWinner();

      if (winner.isNotEmpty) {
        setState(() {});

        Timer(const Duration(seconds: 2), () {
          reset();
        });

        return;
      }
      if (!board.contains('')) {
        winner = 'Draw';

        setState(() {});

        Timer(const Duration(seconds: 2), () {
          reset();
        });

        return;
      }

      isXturn = !isXturn;
      setState(() {});
    }
  }

  checkWinner() {
    for (int i = 0; i < 9; i += 3) {
      if (board[i].isNotEmpty &&
          board[i] == board[i + 1] &&
          board[i] == board[i + 2]) {
        winner = board[i] == 'x' ? 'Player 1’s Win' : 'Player 2’s Win';
        return board[i];
      }
    }
    for (int i = 0; i < 3; i++) {
      if (board[i].isNotEmpty &&
          board[i] == board[i + 3] &&
          board[i] == board[i + 6]) {
        winner = board[i] == 'x' ? 'Player 1’s Win' : 'Player 2’s Win';
        return board[i];
      }
    }
    if (board[0].isNotEmpty && board[0] == board[4] && board[0] == board[8]) {
      winner = board[0] == 'x' ? 'Player 1’s Win' : 'Player 2’s Win';
      return board[0];
    }

    if (board[2].isNotEmpty && board[2] == board[4] && board[2] == board[6]) {
      winner = board[2] == 'x' ? 'Player 1’s Win' : 'Player 2’s Win';
      return board[2];
    }
    return;
  }

  void reset() {
    for (int i = 0; i < board.length; i++) {
      board[i] = '';
    }
    isXturn = true;
    winner = '';
    resetTimer();
    setState(() {});
  }

  void resetTimer() {
    timer?.cancel();
    seconds = 0;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        seconds++;
      });
    });
  }
}
