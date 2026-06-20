import 'package:flutter/material.dart';

class BoardItem extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;

  const BoardItem({super.key, required this.imagePath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          color: Colors.transparent,
          alignment: Alignment.center,
          padding: EdgeInsets.all(8),
          child: imagePath.isEmpty
              ? const SizedBox()
              : Image.asset(
                  'assets/images/$imagePath.png',
                  width: .infinity,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}
