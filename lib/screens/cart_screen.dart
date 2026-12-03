import 'package:material_ui/material_ui.dart';

import '../state/store_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/product_visual.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/runova_cta_bar.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoController = TextEditingController();
  String? _promoFeedback;

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  void _applyPromo(StoreState store) {
    final success = store.applyPromoCode(_promoController.text);
    setState(() {
      _promoFeedback = success
          ? 'Code FVEN15 applied (15% off orders \$100+).'
          : 'Invalid code. Try FVEN15 on orders \$100+.';
    });
  }

  Widget _buildCartItemsList(StoreState store) {
    final items = store.cartItems;
    return ListView.separated(
      itemCount: items.length,
      padding: const EdgeInsets.only(bottom: 16),
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final item = items[index];
        return Dismissible(
          key: Key(item.itemKey),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Remove',
                  style: TextStyle(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.error,
                  size: 24,
                ),
              ],
            ),
          ),
          onDismissed: (direction) {
            store.removeCartItem(item.itemKey);
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                behavior: SnackBarBehavior.floating,
                backgroundColor: AppColors.ink,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                content: Text(
                  'Removed ${item.product.title} from Bag',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 88,
                  height: 106,
                  child: ProductVisual(
                    product: item.product,
                    activeColor: item.selectedColor.color,
                    borderRadius: 16,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.product.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: AppColors.mutedText,
                            ),
                            onPressed: () => store.removeCartItem(item.itemKey),
                          ),
                        ],
                      ),
                      Text(
                        'Size ${item.selectedSize} · ${item.selectedColor.name}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.mutedText,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\$${item.lineTotal.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          Row(
                            children: [
                              _QtySmallBtn(
                                icon: Icons.remove,
                                onTap: () =>
                                    store.updateCartQuantity(item.itemKey, -1),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                child: Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ),
                              _QtySmallBtn(
                                icon: Icons.add,
                                onTap: () =>
                                    store.updateCartQuantity(item.itemKey, 1),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummarySection(
    BuildContext context,
    StoreState store, {
    required bool isDesktop,
  }) {
    final summaryBody = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isDesktop) ...[
          const Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 16),
        ],
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _promoController,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  hintText: 'Promo code (try FVEN15)',
                  hintStyle: const TextStyle(
                    fontSize: 13,
                    color: AppColors.mutedText,
                  ),
                  fillColor: isDesktop ? AppColors.canvas : AppColors.surface,
                ),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => _applyPromo(store),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(26),
                ),
              ),
              child: const Text('Apply'),
            ),
          ],
        ),
        if (_promoFeedback != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(
              _promoFeedback!,
              style: TextStyle(
                fontSize: 12,
                color: store.appliedPromoCode.isNotEmpty
                    ? AppColors.success
                    : AppColors.mutedText,
              ),
            ),
          ),
        const SizedBox(height: 14),
        _SummaryRow(
          label: 'Subtotal',
          value: '\$${store.cartSubtotal.toStringAsFixed(2)}',
        ),
        if (store.cartDiscount > 0)
          _SummaryRow(
            label: 'Promo (${store.appliedPromoCode})',
            value: '-\$${store.cartDiscount.toStringAsFixed(2)}',
            valueColor: AppColors.success,
          ),
        _SummaryRow(
          label: 'Shipping',
          value: store.cartShipping == 0
              ? 'Complimentary'
              : '\$${store.cartShipping.toStringAsFixed(2)}',
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(),
        ),
        _SummaryRow(
          label: 'Total',
          value: '\$${store.cartTotal.toStringAsFixed(2)}',
          isBold: true,
        ),
        const SizedBox(height: 16),
        Padding(
          padding: EdgeInsets.only(bottom: isDesktop ? 0 : 14),
          child: RunovaCtaBar(
            label: 'Checkout',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CheckoutScreen()),
              );
            },
          ),
        ),
      ],
    );

    if (!isDesktop) {
      return summaryBody;
    }

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: summaryBody,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final items = store.cartItems;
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Bag',
                          style: AppTypography.headlineSans(
                            size: isDesktop ? 30 : 26,
                          ),
                        ),
                        Text(
                          '${store.totalCartCount} curated piece(s)',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                    if (items.isNotEmpty)
                      Text(
                        '\$${store.cartTotal.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                  ],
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
                              Icons.shopping_bag_outlined,
                              size: 32,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Your bag is empty',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Explore our tailored collections to add pieces.',
                            style: TextStyle(color: AppColors.mutedText),
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            width: 240,
                            child: RunovaCtaBar(
                              label: 'Discover Pieces',
                              onTap: () => store.setActiveTab(0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (isDesktop)
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 7, child: _buildCartItemsList(store)),
                        const SizedBox(width: 32),
                        Expanded(
                          flex: 5,
                          child: _buildSummarySection(
                            context,
                            store,
                            isDesktop: true,
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  Expanded(child: _buildCartItemsList(store)),
                  const SizedBox(height: 12),
                  _buildSummarySection(context, store, isDesktop: false),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QtySmallBtn extends StatelessWidget {
  const _QtySmallBtn({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 30,
          height: 30,
          child: Icon(icon, size: 16, color: AppColors.ink),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isBold ? 15 : 13.5,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
              color: isBold ? AppColors.ink : AppColors.mutedText,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isBold ? 16 : 13.5,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              color: valueColor ?? AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
