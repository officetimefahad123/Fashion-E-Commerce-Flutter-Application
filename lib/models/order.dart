import 'cart_item.dart';

enum OrderStatus {
  confirmed('Confirmed'),
  processing('Preparing Dispatch'),
  shipped('In Transit'),
  delivered('Delivered');

  const OrderStatus(this.label);
  final String label;
}

class ShippingAddress {
  const ShippingAddress({
    required this.id,
    required this.label,
    required this.recipient,
    required this.street,
    required this.cityPostal,
    required this.phone,
  });

  final String id;
  final String label;
  final String recipient;
  final String street;
  final String cityPostal;
  final String phone;
}

class StoreOrder {
  const StoreOrder({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.discount,
    required this.total,
    required this.address,
    required this.paymentSummary,
    required this.status,
  });

  final String id;
  final DateTime createdAt;
  final List<CartItem> items;
  final double subtotal;
  final double shippingFee;
  final double discount;
  final double total;
  final ShippingAddress address;
  final String paymentSummary;
  final OrderStatus status;
}
