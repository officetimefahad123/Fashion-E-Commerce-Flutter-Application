import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

class ProductVisual extends StatelessWidget {
  const ProductVisual({
    super.key,
    required this.product,
    this.activeColor,
    this.angleIndex = 0,
    this.borderRadius = 20,
  });

  final Product product;
  final Color? activeColor;
  final int angleIndex;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final baseScale = product.defaultScale;
    final zoomBoost = switch (angleIndex % 4) {
      1 => 1.22,
      2 => 1.28,
      3 => 1.12,
      _ => 1.0,
    };

    final alignment = angleIndex == 0
        ? product.defaultAlignment
        : switch (angleIndex % 4) {
            1 => Alignment(
              product.defaultAlignment.x,
              (product.defaultAlignment.y - 0.35).clamp(-1.0, 1.0),
            ),
            2 => Alignment(
              (product.defaultAlignment.x + 0.12).clamp(-1.0, 1.0),
              (product.defaultAlignment.y + 0.2).clamp(-1.0, 1.0),
            ),
            _ => Alignment.center,
          };

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [product.studioBackdropStart, product.studioBackdropEnd],
          ),
        ),
        child: AnimatedScale(
          scale: baseScale * zoomBoost,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: alignment,
          child: Image.asset(
            product.imageAsset,
            fit: BoxFit.cover,
            alignment: alignment,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.checkroom_rounded,
                      size: 36,
                      color: Colors.white70,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.title,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
