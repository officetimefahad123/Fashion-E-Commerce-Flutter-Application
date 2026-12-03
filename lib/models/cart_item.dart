import 'product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    required this.quantity,
  });

  final Product product;
  final String selectedSize;
  final ProductColorOption selectedColor;
  final int quantity;

  String get itemKey => '${product.id}__${selectedSize}__${selectedColor.name}';

  double get lineTotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      selectedSize: selectedSize,
      selectedColor: selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }
}
