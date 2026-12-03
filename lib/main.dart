import 'package:material_ui/material_ui.dart';

import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/wishlist_screen.dart';
import 'state/store_state.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/desktop_top_bar.dart';
import 'widgets/responsive_layout.dart';
import 'widgets/runova_bottom_nav.dart';

void main() {
  runApp(const RunovaApp());
}

class RunovaApp extends StatefulWidget {
  const RunovaApp({super.key});

  @override
  State<RunovaApp> createState() => _RunovaAppState();
}

class _RunovaAppState extends State<RunovaApp> {
  final StoreState _storeState = StoreState();

  @override
  void dispose() {
    _storeState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreScope(
      state: _storeState,
      child: MaterialApp(
        title: 'Fven',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const _RunovaRootShell(),
      ),
    );
  }
}

class _RunovaRootShell extends StatefulWidget {
  const _RunovaRootShell();

  @override
  State<_RunovaRootShell> createState() => _RunovaRootShellState();
}

class _RunovaRootShellState extends State<_RunovaRootShell> {
  late final PageController _pageController;
  int _lastTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);

    if (!store.hasCompletedOnboarding) {
      return const OnboardingScreen();
    }

    if (store.activeTabIndex != _lastTabIndex) {
      _lastTabIndex = store.activeTabIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_pageController.hasClients &&
            _pageController.page?.round() != _lastTabIndex) {
          _pageController.animateToPage(
            _lastTabIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        }
      });
    }

    const screens = <Widget>[
      HomeScreen(),
      WishlistScreen(),
      CartScreen(),
      ProfileScreen(),
    ];

    final isDesktop = ResponsiveLayout.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Column(
        children: [
          if (isDesktop) const DesktopTopBar(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: isDesktop
                  ? const NeverScrollableScrollPhysics()
                  : const BouncingScrollPhysics(),
              onPageChanged: (index) {
                _lastTabIndex = index;
                store.setActiveTab(index);
              },
              children: screens,
            ),
          ),
        ],
      ),
      bottomNavigationBar: isDesktop ? null : const RunovaBottomNav(),
    );
  }
}
