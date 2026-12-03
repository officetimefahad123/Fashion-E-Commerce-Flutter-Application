import 'package:material_ui/material_ui.dart';

import '../data/mock_catalog.dart';
import '../models/cart_item.dart';
import '../models/notification_item.dart';
import '../models/order.dart';
import '../models/product.dart';

enum SortOption {
  featured('Featured'),
  priceLowToHigh('Price: Low to High'),
  priceHighToLow('Price: High to Low'),
  topRated('Top Rated');

  const SortOption(this.label);
  final String label;
}

class StoreState extends ChangeNotifier {
  StoreState() {
    _notifications = List<StoreNotification>.from(
      MockCatalog.initialNotifications,
    );
    _wishlistIds.add('runova-oxford-01');
    _orders.add(
      StoreOrder(
        id: 'RNV-8492',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        items: [
          CartItem(
            product: MockCatalog.products[8],
            selectedSize: 'M',
            selectedColor: MockCatalog.products[8].colors.first,
            quantity: 1,
          ),
        ],
        subtotal: 240,
        shippingFee: 0,
        discount: 0,
        total: 240,
        address: MockCatalog.savedAddresses.first,
        paymentSummary: 'Apple Pay •••• 4242',
        status: OrderStatus.delivered,
      ),
    );
  }

  bool _hasCompletedOnboarding = false;
  int _activeTabIndex = 0;

  StoreCategory _selectedCategory = StoreCategory.women;
  String _searchQuery = '';
  SortOption _sortOption = SortOption.featured;
  RangeValues _priceRange = const RangeValues(0, 300);
  double _minRating = 0;

  final Set<String> _wishlistIds = <String>{};
  final List<CartItem> _cartItems = <CartItem>[];
  final List<StoreOrder> _orders = <StoreOrder>[];
  late List<StoreNotification> _notifications;
  String _appliedPromoCode = '';

  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  int get activeTabIndex => _activeTabIndex;
  StoreCategory get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  SortOption get sortOption => _sortOption;
  RangeValues get priceRange => _priceRange;
  double get minRating => _minRating;
  String get appliedPromoCode => _appliedPromoCode;

  List<CartItem> get cartItems => List<CartItem>.unmodifiable(_cartItems);
  List<StoreOrder> get orders => List<StoreOrder>.unmodifiable(_orders);
  List<StoreNotification> get notifications =>
      List<StoreNotification>.unmodifiable(_notifications);

  int get totalCartCount =>
      _cartItems.fold<int>(0, (sum, item) => sum + item.quantity);

  int get unreadNotificationCount =>
      _notifications.where((n) => !n.isRead).length;

  bool get hasActiveFilters =>
      _sortOption != SortOption.featured ||
      _priceRange.start > 0 ||
      _priceRange.end < 300 ||
      _minRating > 0;

  double get cartSubtotal =>
      _cartItems.fold<double>(0, (sum, item) => sum + item.lineTotal);

  double get cartShipping => _cartItems.isEmpty || cartSubtotal >= 150 ? 0 : 12;

  double get cartDiscount {
    if (_appliedPromoCode.toUpperCase() == 'FVEN15' && cartSubtotal >= 100) {
      return cartSubtotal * 0.15;
    }
    return 0;
  }

  double get cartTotal =>
      (cartSubtotal - cartDiscount + cartShipping).clamp(0, double.infinity);

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    final list = MockCatalog.products.where((product) {
      if (_selectedCategory != StoreCategory.all &&
          product.category != _selectedCategory) {
        return false;
      }
      if (product.price < _priceRange.start ||
          product.price > _priceRange.end) {
        return false;
      }
      if (product.rating < _minRating) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${product.title} ${product.subtitle} ${product.description}'
                .toLowerCase();
        if (!haystack.contains(query)) {
          return false;
        }
      }
      return true;
    }).toList();

    switch (_sortOption) {
      case SortOption.featured:
        break;
      case SortOption.priceLowToHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
      case SortOption.priceHighToLow:
        list.sort((a, b) => b.price.compareTo(a.price));
      case SortOption.topRated:
        list.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return list;
  }

  List<Product> get wishlistProducts => MockCatalog.products
      .where((product) => _wishlistIds.contains(product.id))
      .toList();

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  void completeOnboarding() {
    _hasCompletedOnboarding = true;
    _activeTabIndex = 0;
    notifyListeners();
  }

  void replayOnboarding() {
    _hasCompletedOnboarding = false;
    notifyListeners();
  }

  void setActiveTab(int index) {
    if (_activeTabIndex == index) return;
    _activeTabIndex = index;
    notifyListeners();
  }

  void selectCategory(StoreCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearchQuery(String value) {
    if (_searchQuery == value) return;
    _searchQuery = value;
    notifyListeners();
  }

  void applyFilters({
    required SortOption sortOption,
    required RangeValues priceRange,
    required double minRating,
  }) {
    _sortOption = sortOption;
    _priceRange = priceRange;
    _minRating = minRating;
    notifyListeners();
  }

  void resetFilters() {
    _sortOption = SortOption.featured;
    _priceRange = const RangeValues(0, 300);
    _minRating = 0;
    notifyListeners();
  }

  void toggleWishlist(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }

  void addToCart({
    required Product product,
    required String size,
    required ProductColorOption color,
    required int quantity,
  }) {
    final key = '${product.id}__${size}__${color.name}';
    final existingIndex = _cartItems.indexWhere((item) => item.itemKey == key);
    if (existingIndex >= 0) {
      final existing = _cartItems[existingIndex];
      _cartItems[existingIndex] = existing.copyWith(
        quantity: existing.quantity + quantity,
      );
    } else {
      _cartItems.add(
        CartItem(
          product: product,
          selectedSize: size,
          selectedColor: color,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  void updateCartQuantity(String itemKey, int delta) {
    final index = _cartItems.indexWhere((item) => item.itemKey == itemKey);
    if (index < 0) return;
    final updatedQty = _cartItems[index].quantity + delta;
    if (updatedQty <= 0) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index] = _cartItems[index].copyWith(quantity: updatedQty);
    }
    notifyListeners();
  }

  void removeCartItem(String itemKey) {
    _cartItems.removeWhere((item) => item.itemKey == itemKey);
    notifyListeners();
  }

  bool applyPromoCode(String code) {
    final normalized = code.trim().toUpperCase();
    if (normalized == 'FVEN15') {
      _appliedPromoCode = normalized;
      notifyListeners();
      return true;
    }
    return false;
  }

  void clearPromoCode() {
    _appliedPromoCode = '';
    notifyListeners();
  }

  StoreOrder placeOrder({
    required ShippingAddress address,
    required String paymentSummary,
  }) {
    final orderNumber = 8500 + _orders.length;
    final order = StoreOrder(
      id: 'RNV-$orderNumber',
      createdAt: DateTime.now(),
      items: List<CartItem>.from(_cartItems),
      subtotal: cartSubtotal,
      shippingFee: cartShipping,
      discount: cartDiscount,
      total: cartTotal,
      address: address,
      paymentSummary: paymentSummary,
      status: OrderStatus.confirmed,
    );
    _orders.insert(0, order);
    _notifications.insert(
      0,
      StoreNotification(
        id: 'notif-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Order #${order.id} Confirmed',
        body:
            'Thank you, Alexa. Your ${order.items.length} piece(s) are being prepared for dispatch.',
        timeAgo: 'Just now',
        isRead: false,
      ),
    );
    _cartItems.clear();
    _appliedPromoCode = '';
    notifyListeners();
    return order;
  }

  void markAllNotificationsRead() {
    _notifications = _notifications
        .map((item) => item.copyWith(isRead: true))
        .toList();
    notifyListeners();
  }
}

class StoreScope extends InheritedNotifier<StoreState> {
  const StoreScope({super.key, required StoreState state, required super.child})
    : super(notifier: state);

  static StoreState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StoreScope>();
    assert(scope != null, 'No StoreScope found in widget tree');
    return scope!.notifier!;
  }
}
