import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'uniqlo_logo.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({
    super.key,
    required this.genderTabs,
    required this.selectedGenderIndex,
    required this.onGenderSelected,
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onSearchSubmitted,
    required this.onSearchCleared,
    required this.cartCount,
    required this.onCartPressed,
    required this.onViewAllPressed,
  });

  final List<String> genderTabs;
  final int selectedGenderIndex;
  final ValueChanged<int> onGenderSelected;
  final TextEditingController searchController;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSearchSubmitted;
  final VoidCallback onSearchCleared;
  final int cartCount;
  final VoidCallback onCartPressed;
  final VoidCallback onViewAllPressed;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return SizedBox(
      width: double.infinity,
      height: topPadding + 410,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/hero_bratop.jpg',
            fit: BoxFit.cover,
            alignment: const Alignment(0.15, -0.32),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.34),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.14),
                  Colors.black.withValues(alpha: 0.56),
                ],
                stops: const [0.0, 0.25, 0.58, 1.0],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  _buildTopBar(),
                  const SizedBox(height: 14),
                  _buildGenderTabs(),
                  const Spacer(),
                  _buildCampaignCopy(),
                  const SizedBox(height: 14),
                  _buildIndicators(),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        const UniqloLogo(),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              onSubmitted: (_) => onSearchSubmitted(),
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(fontSize: 12.5, color: kTextPrimary),
              decoration: InputDecoration(
                isDense: true,
                hintText: 'คุณกำลังมองหาอะไรอยู่?',
                hintStyle: TextStyle(
                  fontSize: 12.5,
                  color: Colors.grey.shade600,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.only(left: 14, right: 4),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close,
                          size: 16,
                          color: kTextSecondary,
                        ),
                        onPressed: onSearchCleared,
                      )
                    : Icon(
                        Icons.search,
                        size: 18,
                        color: Colors.grey.shade600,
                      ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              onPressed: onCartPressed,
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 23,
              ),
            ),
            if (cartCount > 0)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: kUniqloRed,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$cartCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(genderTabs.length, (index) {
        final isSelected = index == selectedGenderIndex;
        return GestureDetector(
          onTap: () => onGenderSelected(index),
          behavior: HitTestBehavior.opaque,
          child: Column(
            children: [
              Text(
                genderTabs[index],
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.8),
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
              const SizedBox(height: 5),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: isSelected ? 36 : 0,
                color: Colors.white,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCampaignCopy() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.9),
              width: 1,
            ),
          ),
          child: const Text(
            'BRATOP',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              letterSpacing: 3.4,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Bra Top',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 6),
        const SizedBox(
          width: 285,
          child: Text(
            'บราท็อปที่ช่วยซัพพอร์ตทรงสวยได้อย่างมั่นใจและลงตัว\nในทุกวันของคุณ',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.38,
            ),
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Colors.white, width: 1.2),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          onPressed: onViewAllPressed,
          child: const Text(
            'ดูสินค้าทั้งหมด',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        final active = i == 0;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 22 : 8,
          height: 2.5,
          color: active ? Colors.white : Colors.white.withValues(alpha: 0.45),
        );
      }),
    );
  }
}
