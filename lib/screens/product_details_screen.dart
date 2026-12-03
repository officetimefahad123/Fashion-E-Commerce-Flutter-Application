import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../state/store_state.dart';
import '../theme/app_colors.dart';
import '../widgets/product_visual.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/runova_cta_bar.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product, this.heroTag});

  final Product product;
  final String? heroTag;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late final PageController _pageController;
  int _currentPage = 0;
  late String _selectedSize;
  late ProductColorOption _selectedColor;
  int _quantity = 1;
  bool _detailsExpanded = true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _selectedSize = widget.product.sizes.contains('L')
        ? 'L'
        : widget.product.sizes.first;
    _selectedColor = widget.product.colors.first;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _stepGallery(int delta) {
    final total = widget.product.galleryLabels.length;
    final nextPage = (_currentPage + delta).clamp(0, total - 1);
    _pageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  void _jumpToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  void _handleAddToCart(StoreState store) {
    store.addToCart(
      product: widget.product,
      size: _selectedSize,
      color: _selectedColor,
      quantity: _quantity,
    );

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Text(
          'Added $_quantity × ${widget.product.title} ($_selectedSize) to Bag',
          style: const TextStyle(color: Colors.white),
        ),
        action: SnackBarAction(
          label: 'View Bag',
          textColor: AppColors.starGold,
          onPressed: () {
            Navigator.of(context).pop();
            store.setActiveTab(2);
          },
        ),
      ),
    );
  }

  Widget _buildGallery({required double height}) {
    final store = StoreScope.of(context);
    final product = widget.product;
    final isFavorite = store.isWishlisted(product.id);
    final galleryCount = product.galleryLabels.length;

    return Column(
      children: [
        SizedBox(
          height: height,
          child: Stack(
            children: [
              Hero(
                tag: widget.heroTag ?? 'product-hero-${product.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: galleryCount,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      return ProductVisual(
                        product: product,
                        activeColor: _selectedColor.color,
                        angleIndex: index,
                        borderRadius: 28,
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => store.toggleWishlist(product.id),
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFavorite ? AppColors.error : AppColors.ink,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
              if (_currentPage > 0)
                Positioned(
                  left: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _CarouselArrowButton(
                      icon: Icons.chevron_left_rounded,
                      onTap: () => _stepGallery(-1),
                    ),
                  ),
                ),
              if (_currentPage < galleryCount - 1)
                Positioned(
                  right: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _CarouselArrowButton(
                      icon: Icons.chevron_right_rounded,
                      onTap: () => _stepGallery(1),
                    ),
                  ),
                ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: AppColors.canvas,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(26),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Text(
                      '\$${product.price.toInt()}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(galleryCount, (index) {
            final isActive = index == _currentPage;
            return GestureDetector(
              onTap: () => _jumpToPage(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.symmetric(horizontal: 3.5),
                width: isActive ? 16 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: isActive ? AppColors.ink : AppColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildProductDetailsInfo({required bool isDesktop}) {
    final product = widget.product;
    final store = StoreScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.subtitle,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.mutedText,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          product.title,
          style: TextStyle(
            fontSize: isDesktop ? 32 : 22,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ...List.generate(5, (i) {
              final filled = i + 1 <= product.rating.floor();
              final half = !filled && (product.rating - i) >= 0.4;
              return Icon(
                half
                    ? Icons.star_half_rounded
                    : (filled ? Icons.star_rounded : Icons.star_border_rounded),
                size: 18,
                color: AppColors.starGold,
              );
            }),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                '(${product.rating}/5 based on ${product.reviewCount} reviews)',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.mutedText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: product.sizes.map((size) {
            final selected = size == _selectedSize;
            final isWideLabel = size.length > 3;
            return Material(
              color: selected ? AppColors.ink : AppColors.surface,
              borderRadius: BorderRadius.circular(22),
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => setState(() => _selectedSize = size),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: isWideLabel ? 84 : 44,
                    minHeight: 44,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWideLabel ? 16 : 8,
                    ),
                    child: Center(
                      widthFactor: 1,
                      child: Text(
                        size,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: selected ? Colors.white : AppColors.ink,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        InkWell(
          onTap: () => setState(() => _detailsExpanded = !_detailsExpanded),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Text(
                  'View Product Details',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  _detailsExpanded
                      ? Icons.keyboard_arrow_down_rounded
                      : Icons.keyboard_arrow_right_rounded,
                  size: 20,
                  color: AppColors.ink,
                ),
              ],
            ),
          ),
        ),
        if (_detailsExpanded) ...[
          const SizedBox(height: 6),
          Text(
            product.description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.55,
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 12),
          ...product.fabricDetails.map(
            (detail) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '•  ',
                    style: TextStyle(
                      color: AppColors.mutedText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      detail,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 18),
        Row(
          children: [
            const Text(
              'Color: ',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            Text(
              _selectedColor.name,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.mutedText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: product.colors.map((option) {
            final selected = option.name == _selectedColor.name;
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: () => setState(() => _selectedColor = option),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? AppColors.ink : Colors.transparent,
                      width: 1.8,
                    ),
                  ),
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: option.color,
                      border: Border.all(color: AppColors.border),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (isDesktop) ...[
          const SizedBox(height: 28),
          RunovaCtaBar(
            label: 'Add to Cart',
            leadingStepper: QuantityPillStepper(
              quantity: _quantity,
              onDecrement: () {
                if (_quantity > 1) {
                  setState(() => _quantity--);
                }
              },
              onIncrement: () => setState(() => _quantity++),
            ),
            onTap: () => _handleAddToCart(store),
          ),
        ],
        if (product.reviews.isNotEmpty) ...[
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 14),
          const Text(
            'Verified Reviews',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          ...product.reviews.map(
            (review) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${review.author} · Size ${review.verifiedSize}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${review.rating} ★',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    review.comment,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.mutedText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isDesktop ? 1180 : 540),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isDesktop ? 32 : 20,
                    12,
                    isDesktop ? 32 : 20,
                    12,
                  ),
                  child: Row(
                    children: [
                      Material(
                        color: AppColors.surface,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).pop(),
                          child: const SizedBox(
                            width: 42,
                            height: 42,
                            child: Icon(
                              Icons.chevron_left_rounded,
                              color: AppColors.ink,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'Product Details',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 42),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      isDesktop ? 32 : 20,
                      8,
                      isDesktop ? 32 : 20,
                      28,
                    ),
                    child: isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 11,
                                child: _buildGallery(height: 540),
                              ),
                              const SizedBox(width: 48),
                              Expanded(
                                flex: 10,
                                child: _buildProductDetailsInfo(
                                  isDesktop: true,
                                ),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildGallery(height: 310),
                              const SizedBox(height: 16),
                              _buildProductDetailsInfo(isDesktop: false),
                            ],
                          ),
                  ),
                ),
                if (!isDesktop)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                    child: RunovaCtaBar(
                      label: 'Add to Cart',
                      leadingStepper: QuantityPillStepper(
                        quantity: _quantity,
                        onDecrement: () {
                          if (_quantity > 1) {
                            setState(() => _quantity--);
                          }
                        },
                        onIncrement: () => setState(() => _quantity++),
                      ),
                      onTap: () => _handleAddToCart(store),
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

class _CarouselArrowButton extends StatelessWidget {
  const _CarouselArrowButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.35),
      shape: CircleBorder(
        side: BorderSide(color: Colors.white.withValues(alpha: 0.45)),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(icon, size: 20, color: Colors.white),
        ),
      ),
    );
  }
}
