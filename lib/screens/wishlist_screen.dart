import 'package:material_ui/material_ui.dart';

import '../state/store_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/product_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/runova_cta_bar.dart';
import 'product_details_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final items = store.wishlistProducts;
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: ResponsiveLayout.maxContentWidth,
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              isDesktop ? 32 : 20,
              isDesktop ? 24 : 16,
              isDesktop ? 32 : 20,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saved Wardrobe',
                  style: AppTypography.headlineSans(size: isDesktop ? 30 : 26),
                ),
                const SizedBox(height: 2),
                Text(
                  '${items.length} saved piece(s)',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedText,
                  ),
                ),
                const SizedBox(height: 18),
                if (items.isEmpty)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.surface,
                            ),
                            child: const Icon(
                              Icons.favorite_border_rounded,
                              size: 32,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No saved pieces yet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Tap the heart icon on any item to keep it here.',
                            style: TextStyle(color: AppColors.mutedText),
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            width: 240,
                            child: RunovaCtaBar(
                              label: 'Browse Catalog',
                              onTap: () => store.setActiveTab(0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount =
                            ResponsiveLayout.gridColumnsForWidth(
                              constraints.maxWidth,
                            );
                        return GridView.builder(
                          padding: const EdgeInsets.only(bottom: 28),
                          itemCount: items.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                mainAxisSpacing: isDesktop ? 24 : 18,
                                crossAxisSpacing: isDesktop ? 20 : 14,
                                childAspectRatio: isDesktop ? 0.68 : 0.67,
                              ),
                          itemBuilder: (context, index) {
                            final product = items[index];
                            final tag = 'wishlist-hero-${product.id}';
                            return ProductCard(
                              product: product,
                              heroTag: tag,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => ProductDetailsScreen(
                                      product: product,
                                      heroTag: tag,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
