import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class RunovaCtaBar extends StatelessWidget {
  const RunovaCtaBar({
    super.key,
    required this.label,
    required this.onTap,
    this.leadingStepper,
  });

  final String label;
  final VoidCallback onTap;
  final Widget? leadingStepper;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          if (leadingStepper != null) ...[
            leadingStepper!,
            const SizedBox(width: 6),
          ],
          Expanded(
            flex: leadingStepper != null ? 5 : 4,
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              child: InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: onTap,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: leadingStepper != null ? 3 : 5,
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: onTap,
              child: const Center(child: _ChevronTrail()),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChevronTrail extends StatelessWidget {
  const _ChevronTrail();

  @override
  Widget build(BuildContext context) {
    const opacities = [0.25, 0.45, 0.72, 1.0];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final opacity in opacities)
          Align(
            widthFactor: 0.55,
            child: Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: Colors.white.withValues(alpha: opacity),
            ),
          ),
      ],
    );
  }
}

class QuantityPillStepper extends StatelessWidget {
  const QuantityPillStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF262626),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _CircleStepperButton(icon: Icons.remove, onTap: onDecrement),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 28),
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _CircleStepperButton(icon: Icons.add, onTap: onIncrement),
        ],
      ),
    );
  }
}

class _CircleStepperButton extends StatelessWidget {
  const _CircleStepperButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.45)),
          ),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
      ),
    );
  }
}
