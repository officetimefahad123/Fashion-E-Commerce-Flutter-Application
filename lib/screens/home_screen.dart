import 'package:material_ui/material_ui.dart';

import '../data/mock_catalog.dart';
import '../models/product.dart';
import '../state/store_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/product_card.dart';
import '../widgets/responsive_layout.dart';
import 'notifications_screen.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openProductDetails(BuildContext context, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailsScreen(
          product: product,
          heroTag: 'catalog-hero-${product.id}',
        ),
      ),
    );
  }

  void _openNotifications(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const NotificationsScreen()),
    );
  }

  void _openFilters(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final products = store.filteredProducts;
    final unreadCount = store.unreadNotificationCount;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final horizontalPad = isDesktop ? 32.0 : 20.0;

    return SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: ResponsiveLayout.maxContentWidth,
          ),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPad,
                  isDesktop ? 28 : 14,
                  horizontalPad,
                  0,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isDesktop) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ClipOval(
                                  child: SizedBox(
                                    width: 44,
                                    height: 44,
                                    child: Image.asset(
                                      MockCatalog.alexaAvatarAsset,
                                      fit: BoxFit.cover,
                                      alignment: Alignment.topCenter,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Hello!',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.mutedText,
                                      ),
                                    ),
                                    Text(
                                      'Alexa',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Material(
                                  color: AppColors.surface,
                                  shape: const CircleBorder(),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: () => _openNotifications(context),
                                    child: const SizedBox(
                                      width: 44,
                                      height: 44,
                                      child: Icon(
                                        Icons.notifications_none_rounded,
                                        color: AppColors.ink,
                                        size: 22,
                                      ),
                                    ),
                                  ),
                                ),
                                if (unreadCount > 0)
                                  Positioned(
                                    right: 2,
                                    top: 2,
                                    child: Container(
                                      width: 10,
                                      height: 10,
                                      decoration: BoxDecoration(
                                        color: AppColors.ink,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                      if (isDesktop)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Tailored Trends,',
                                    style: AppTypography.headlineSans(size: 36),
                                  ),
                                  Text(
                                    'Handpicked for you.',
                                    style: AppTypography.headlineSerifItalic(
                                      size: 34,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 24),
                            SizedBox(
                              width: 420,
                              child: _SearchAndFilterRow(
                                controller: _searchController,
                                searchQuery: store.searchQuery,
                                hasActiveFilters: store.hasActiveFilters,
                                onSearchChanged: store.updateSearchQuery,
                                onClearSearch: () {
                                  _searchController.clear();
                                  store.updateSearchQuery('');
                                },
                                onOpenFilters: () => _openFilters(context),
                              ),
                            ),
                          ],
                        )
                      else ...[
                        Text(
                          'Tailored Trends,',
                          style: AppTypography.headlineSans(size: 28),
                        ),
                        Text(
                          'Handpicked for you.',
                          style: AppTypography.headlineSerifItalic(size: 26),
                        ),
                        const SizedBox(height: 18),
                        _SearchAndFilterRow(
                          controller: _searchController,
                          searchQuery: store.searchQuery,
                          hasActiveFilters: store.hasActiveFilters,
                          onSearchChanged: store.updateSearchQuery,
                          onClearSearch: () {
                            _searchController.clear();
                            store.updateSearchQuery('');
                          },
                          onOpenFilters: () => _openFilters(context),
                        ),
                      ],
                      SizedBox(height: isDesktop ? 24 : 18),
                      Row(
                        children: [
                          Expanded(
                            child: CategoryChipBar(
                              selected: store.selectedCategory,
                              onSelected: store.selectCategory,
                            ),
                          ),
                          if (isDesktop) ...[
                            const SizedBox(width: 16),
                            Text(
                              '${products.length} piece(s)',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.mutedText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              if (products.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 42,
                              color: AppColors.mutedText,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'No matching pieces found',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Try clearing your filters or switching categories.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.mutedText),
                            ),
                            const SizedBox(height: 18),
                            OutlinedButton(
                              onPressed: () {
                                _searchController.clear();
                                store.updateSearchQuery('');
                                store.resetFilters();
                                store.selectCategory(StoreCategory.all);
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.ink,
                                side: const BorderSide(color: AppColors.border),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text('Explore All Pieces'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPad,
                    0,
                    horizontalPad,
                    32,
                  ),
                  sliver: SliverLayoutBuilder(
                    builder: (context, constraints) {
                      final crossAxisCount =
                          ResponsiveLayout.gridColumnsForWidth(
                            constraints.crossAxisExtent,
                          );
                      return SliverGrid(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final product = products[index];
                          return ProductCard(
                            product: product,
                            heroTag: 'catalog-hero-${product.id}',
                            onTap: () => _openProductDetails(context, product),
                          );
                        }, childCount: products.length),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: isDesktop ? 26 : 18,
                          crossAxisSpacing: isDesktop ? 20 : 14,
                          childAspectRatio: isDesktop ? 0.68 : 0.66,
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchAndFilterRow extends StatelessWidget {
  const _SearchAndFilterRow({
    required this.controller,
    required this.searchQuery,
    required this.hasActiveFilters,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onOpenFilters,
  });

  final TextEditingController controller;
  final String searchQuery;
  final bool hasActiveFilters;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onSearchChanged,
            style: const TextStyle(fontSize: 14, color: AppColors.ink),
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppColors.mutedText,
                size: 21,
              ),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.mutedText,
                      ),
                      onPressed: onClearSearch,
                    )
                  : null,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: AppColors.ink,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onOpenFilters,
                child: const SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(
                    Icons.tune_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
            if (hasActiveFilters)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.starGold,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
