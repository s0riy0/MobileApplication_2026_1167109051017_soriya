import 'package:flutter/material.dart';
import '../Model/uniqlo.dart';
import '../theme/app_colors.dart';
import '../widgets/announcement_strip.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/cart_sheet.dart';
import '../widgets/featured_collections.dart';
import '../widgets/hero_banner.dart';
import '../widgets/product_card.dart';
import '../widgets/product_detail_sheet.dart';
import '../widgets/uniqlo_footer.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const List<String> _genderTabs = [
    'ผู้หญิง',
    'ผู้ชาย',
    'เด็ก',
    'เด็กอ่อน',
  ];

  int _selectedGenderIndex = 0;
  int _currentNavIndex = 0;
  String _searchQuery = '';
  final Set<String> _favoriteIds = {};
  final List<Uniqlo> _cartItems = [];
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _listSectionKey = GlobalKey();

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<Uniqlo> get _filteredItems {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return Uniqlo.samples;
    return Uniqlo.samples.where((item) {
      return item.imgLabel.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q);
    }).toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (!_favoriteIds.add(id)) {
        _favoriteIds.remove(id);
      }
    });
  }

  void _addToCart(Uniqlo item, String size) {
    setState(() => _cartItems.add(item));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('เพิ่ม ${item.imgLabel} (ไซส์ $size) ลงตะกร้าแล้ว'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        backgroundColor: kTextPrimary,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
    );
  }

  void _scrollToList() {
    final ctx = _listSectionKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _onNavTap(int index) {
    setState(() => _currentNavIndex = index);
    if (index == 0) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    } else {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ตัวอย่างนี้แสดงเฉพาะหน้าแรก (Home)'),
          duration: Duration(milliseconds: 1400),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: HeroBanner(
              genderTabs: _genderTabs,
              selectedGenderIndex: _selectedGenderIndex,
              onGenderSelected: (index) =>
                  setState(() => _selectedGenderIndex = index),
              searchController: _searchController,
              searchQuery: _searchQuery,
              onSearchChanged: (value) => setState(() => _searchQuery = value),
              onSearchSubmitted: _scrollToList,
              onSearchCleared: () {
                setState(() {
                  _searchQuery = '';
                  _searchController.clear();
                });
              },
              cartCount: _cartItems.length,
              onCartPressed: () => showCartSheet(
                context: context,
                cartItems: _cartItems,
              ),
              onViewAllPressed: _scrollToList,
            ),
          ),
          const SliverToBoxAdapter(child: AnnouncementStrip()),
          SliverToBoxAdapter(
            child: FeaturedCollections(onTapCollection: _scrollToList),
          ),
          SliverToBoxAdapter(
            child: Container(
              key: _listSectionKey,
              color: kSurfaceGray,
              height: 8,
            ),
          ),
          SliverToBoxAdapter(child: _buildListHeader(items.length)),
          const SliverToBoxAdapter(
            child: Divider(height: 1, thickness: 1, color: kDividerGray),
          ),
          if (items.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 48, horizontal: 24),
                child: Center(
                  child: Text(
                    'ไม่พบสินค้าที่ค้นหา',
                    style: TextStyle(fontSize: 14.5, color: kTextSecondary),
                  ),
                ),
              ),
            )
          else
            SliverList.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const Divider(
                height: 1,
                thickness: 1,
                color: kDividerGray,
                indent: 16,
                endIndent: 16,
              ),
              itemBuilder: (context, index) {
                final product = items[index];
                return ProductCard(
                  product: product,
                  isFavorite: _favoriteIds.contains(product.id),
                  onTap: () => showProductDetailSheet(
                    context: context,
                    item: product,
                    isFavorite: _favoriteIds.contains,
                    onToggleFavorite: _toggleFavorite,
                    onAddToCart: _addToCart,
                  ),
                  onToggleFavorite: () => _toggleFavorite(product.id),
                );
              },
            ),
          const SliverToBoxAdapter(child: UniqloFooter()),
        ],
      ),
      bottomNavigationBar: UniqloBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildListHeader(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'รายการสินค้าแนะนำ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: kTextPrimary,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'สินค้าทั้งหมด $count รายการ',
                style: const TextStyle(fontSize: 12, color: kTextSecondary),
              ),
            ],
          ),
          if (_searchQuery.isNotEmpty)
            GestureDetector(
              onTap: () {
                setState(() {
                  _searchQuery = '';
                  _searchController.clear();
                });
              },
              child: const Text(
                'ดูทั้งหมด',
                style: TextStyle(
                  color: kUniqloRed,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                  decoration: TextDecoration.underline,
                  decorationColor: kUniqloRed,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
