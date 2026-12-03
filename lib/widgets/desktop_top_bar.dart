import 'package:material_ui/material_ui.dart';

import '../data/mock_catalog.dart';
import '../screens/notifications_screen.dart';
import '../state/store_state.dart';
import '../theme/app_colors.dart';

class DesktopTopBar extends StatelessWidget {
  const DesktopTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final activeIndex = store.activeTabIndex;
    final bagCount = store.totalCartCount;
    final unreadCount = store.unreadNotificationCount;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.canvas,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => store.setActiveTab(0),
                  child: const MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Text(
                      'FVEN',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.8,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    _TopNavLink(
                      label: 'Discover',
                      isActive: activeIndex == 0,
                      onTap: () => store.setActiveTab(0),
                    ),
                    const SizedBox(width: 28),
                    _TopNavLink(
                      label: 'Wishlist',
                      isActive: activeIndex == 1,
                      onTap: () => store.setActiveTab(1),
                    ),
                    const SizedBox(width: 28),
                    _TopNavLink(
                      label: bagCount > 0 ? 'Bag ($bagCount)' : 'Bag',
                      isActive: activeIndex == 2,
                      onTap: () => store.setActiveTab(2),
                    ),
                    const SizedBox(width: 28),
                    _TopNavLink(
                      label: 'Profile',
                      isActive: activeIndex == 3,
                      onTap: () => store.setActiveTab(3),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Material(
                          color: AppColors.surface,
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const NotificationsScreen(),
                                ),
                              );
                            },
                            child: const SizedBox(
                              width: 40,
                              height: 40,
                              child: Icon(
                                Icons.notifications_none_rounded,
                                color: AppColors.ink,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                        if (unreadCount > 0)
                          Positioned(
                            right: 1,
                            top: 1,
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
                    const SizedBox(width: 14),
                    InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: () => store.setActiveTab(3),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Row(
                          children: [
                            ClipOval(
                              child: SizedBox(
                                width: 34,
                                height: 34,
                                child: Image.asset(
                                  MockCatalog.alexaAvatarAsset,
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Alexa',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopNavLink extends StatelessWidget {
  const _TopNavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? AppColors.ink : AppColors.mutedText,
              ),
            ),
            const SizedBox(height: 3),
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              height: 2,
              width: isActive ? 18 : 0,
              decoration: BoxDecoration(
                color: AppColors.ink,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
