import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class UniqloLogo extends StatelessWidget {
  const UniqloLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSquare('ユニ', 'クロ'),
        const SizedBox(width: 2.5),
        _buildSquare('UNI', 'QLO'),
      ],
    );
  }

  Widget _buildSquare(String top, String bottom) {
    return Container(
      width: 30,
      height: 30,
      color: kUniqloRed,
      padding: const EdgeInsets.all(2),
      alignment: Alignment.center,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              top,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 8.5,
                height: 1.0,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
              ),
            ),
            Text(
              bottom,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 8.5,
                height: 1.0,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
