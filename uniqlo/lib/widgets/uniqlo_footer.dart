import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'uniqlo_logo.dart';

class UniqloFooter extends StatelessWidget {
  const UniqloFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kSurfaceGray,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UniqloLogo(),
          SizedBox(height: 12),
          Text(
            'UNIQLO THAILAND (Demo Home Page)',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: kTextPrimary,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Copyright © UNIQLO Co., Ltd. All rights reserved.',
            style: TextStyle(fontSize: 11, color: kTextSecondary),
          ),
        ],
      ),
    );
  }
}
