import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AnnouncementStrip extends StatelessWidget {
  const AnnouncementStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kSurfaceGray,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      child: const Row(
        children: [
          Icon(
            Icons.local_shipping_outlined,
            size: 17,
            color: kTextPrimary,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'ส่งฟรีไม่มีขั้นต่ำเมื่อช้อปครั้งแรกผ่านแอปและเว็บไซต์ UNIQLO',
              style: TextStyle(
                fontSize: 12,
                color: kTextPrimary,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Icon(
            Icons.chevron_right,
            size: 18,
            color: kTextSecondary,
          ),
        ],
      ),
    );
  }
}
