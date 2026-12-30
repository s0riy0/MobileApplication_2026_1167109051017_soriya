import 'package:flutter/material.dart';
import '../Model/uniqlo.dart';
import '../theme/app_colors.dart';

void showProductDetailSheet({
  required BuildContext context,
  required Uniqlo item,
  required bool Function(String id) isFavorite,
  required ValueChanged<String> onToggleFavorite,
  required void Function(Uniqlo item, String size) onAddToCart,
}) {
  String selectedSize = 'M';
  const sizes = ['XS', 'S', 'M', 'L', 'XL'];

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          final fav = isFavorite(item.id);
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 3,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        item.imageUrl,
                        width: 112,
                        height: 112,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${item.gender} · ${item.category}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: kTextSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.imgLabel,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: kTextPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.formattedPrice,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: kUniqloRed,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 14,
                                  color: kTextPrimary,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  '${item.rating} (${item.reviewCount} รีวิว)',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: kTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          onToggleFavorite(item.id);
                          setModalState(() {});
                        },
                        icon: Icon(
                          fav ? Icons.favorite : Icons.favorite_border,
                          color: fav ? kUniqloRed : kTextPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    item.description,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: kTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'สีที่มีจำหน่าย',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: kTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: item.colors
                        .map(
                          (color) => Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: color,
                              border: Border.all(
                                color: Colors.grey.shade400,
                                width: 1,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'เลือกไซส์',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: kTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: sizes.map((size) {
                      final selected = size == selectedSize;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: InkWell(
                          onTap: () =>
                              setModalState(() => selectedSize = size),
                          child: Container(
                            width: 46,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected ? kTextPrimary : Colors.white,
                              border: Border.all(
                                color: selected ? kTextPrimary : kDividerGray,
                              ),
                            ),
                            child: Text(
                              size,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: selected ? Colors.white : kTextPrimary,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kUniqloRed,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        onAddToCart(item, selectedSize);
                      },
                      child: const Text(
                        'เพิ่มลงตะกร้า',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
