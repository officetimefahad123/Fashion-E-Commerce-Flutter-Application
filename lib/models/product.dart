import 'package:material_ui/material_ui.dart';

enum StoreCategory {
  all('All'),
  women('Women'),
  man('Man'),
  kids('Kids');

  const StoreCategory(this.label);
  final String label;
}

class ProductColorOption {
  const ProductColorOption({required this.name, required this.color});

  final String name;
  final Color color;
}

class ProductReview {
  const ProductReview({
    required this.author,
    required this.rating,
    required this.dateLabel,
    required this.comment,
    required this.verifiedSize,
  });

  final String author;
  final double rating;
  final String dateLabel;
  final String comment;
  final String verifiedSize;
}

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.fabricDetails,
    required this.sizes,
    required this.colors,
    required this.imageAsset,
    this.defaultScale = 1.0,
    this.defaultAlignment = Alignment.topCenter,
    required this.studioBackdropStart,
    required this.studioBackdropEnd,
    required this.galleryLabels,
    required this.reviews,
  });

  final String id;
  final String title;
  final String subtitle;
  final StoreCategory category;
  final double price;
  final double rating;
  final int reviewCount;
  final String description;
  final List<String> fabricDetails;
  final List<String> sizes;
  final List<ProductColorOption> colors;
  final String imageAsset;
  final double defaultScale;
  final Alignment defaultAlignment;
  final Color studioBackdropStart;
  final Color studioBackdropEnd;
  final List<String> galleryLabels;
  final List<ProductReview> reviews;
}
