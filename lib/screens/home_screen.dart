import 'package:flutter/material.dart';
import 'package:tic_tac_toe_app/widgets/container_item.dart';

class HomeScreen extends StatelessWidget {
  static String routePath = 'homeScreen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        child: Column(
          children: [
            Image.asset(
              'assets/images/background_image.png',
              width: .infinity,
              fit: BoxFit.cover,
            ),
            Text(
              'Pick who goes first?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, right: 16, top: 15),
              child: Row(
                spacing: 15,
                children: [
                  ContainerItem(imagePath: 'x'),
                  ContainerItem(imagePath: 'o'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
