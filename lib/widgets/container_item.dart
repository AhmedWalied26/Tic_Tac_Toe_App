import 'package:flutter/material.dart';
import 'package:tic_tac_toe_app/screens/board_screen.dart';

class ContainerItem extends StatelessWidget {
  final String imagePath;
  const ContainerItem({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            BoardScreen.routePath,
            arguments: imagePath,
          );
        },
        child: Container(
          height: 210,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Image.asset(
              'assets/images/$imagePath.png',
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
    );
  }
}
