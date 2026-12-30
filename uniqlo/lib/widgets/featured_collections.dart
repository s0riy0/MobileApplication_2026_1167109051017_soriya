import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class FeaturedCollections extends StatelessWidget {
  const FeaturedCollections({
    super.key,
    required this.onTapCollection,
  });

  final VoidCallback onTapCollection;

  static const List<Map<String, String>> _collections = [
    {
      'title': 'AIRism',
      'subtitle': 'เย็นสบายตลอดวัน',
      'image': 'assets/images/airism_oversized_tshirt.jpg',
    },
    {
      'title': 'Outerwear',
      'subtitle': 'น้ำหนักเบา กันลม',
      'image': 'assets/images/ultra_light_down_jacket.jpg',
    },
    {
      'title': 'Oxford Shirts',
      'subtitle': 'เรียบหรู ใส่ได้ทุกวัน',
      'image': 'assets/images/oxford_shirt.jpg',
    },
    {
      'title': 'Fleece',
      'subtitle': 'นุ่มฟู อบอุ่นกำลังดี',
      'image': 'assets/images/fleece_full_zip_jacket.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 18, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'คอลเลกชันไฮไลต์',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: kTextPrimary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 168,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _collections.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final col = _collections[index];
                return GestureDetector(
                  onTap: onTapCollection,
                  child: SizedBox(
                    width: 132,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            color: kSurfaceGray,
                            child: Image.asset(
                              col['image']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          col['title']!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: kTextPrimary,
                          ),
                        ),
                        Text(
                          col['subtitle']!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: kTextSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
