import 'package:material_ui/material_ui.dart';

import '../data/mock_catalog.dart';
import '../state/store_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/runova_cta_bar.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.studioTop,
              AppColors.studioMid,
              AppColors.studioBottom,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 900) {
                return _DesktopOnboardingLayout(
                  onGetStarted: store.completeOnboarding,
                );
              }
              return _MobileOnboardingLayout(
                constraints: constraints,
                onGetStarted: store.completeOnboarding,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _MobileOnboardingLayout extends StatelessWidget {
  const _MobileOnboardingLayout({
    required this.constraints,
    required this.onGetStarted,
  });

  final BoxConstraints constraints;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Image.asset(
                MockCatalog.onboardingModelAsset,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: constraints.maxHeight * 0.48,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.55),
                      Colors.black.withValues(alpha: 0.80),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Elevate Your ',
                          style: AppTypography.headlineSans(
                            size: 32,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: 'Style\nGame',
                          style: AppTypography.headlineSerifItalic(
                            size: 32,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: ' With Fven.',
                          style: AppTypography.headlineSans(
                            size: 32,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Discover the latest trends, curated collections and exclusive offers to keep yourself dashing.',
                    style: AppTypography.body(
                      size: 13.5,
                      color: Colors.white.withValues(alpha: 0.88),
                    ),
                  ),
                  const SizedBox(height: 22),
                  RunovaCtaBar(label: 'Get Started', onTap: onGetStarted),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopOnboardingLayout extends StatelessWidget {
  const _DesktopOnboardingLayout({required this.onGetStarted});

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1220),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
          child: Row(
            children: [
              Expanded(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.only(right: 48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'FVEN',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 3.0,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 28),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Elevate Your ',
                              style: AppTypography.headlineSans(
                                size: 54,
                                color: Colors.white,
                              ),
                            ),
                            TextSpan(
                              text: 'Style\nGame',
                              style: AppTypography.headlineSerifItalic(
                                size: 54,
                                color: Colors.white,
                              ),
                            ),
                            TextSpan(
                              text: ' With Fven.',
                              style: AppTypography.headlineSans(
                                size: 54,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Text(
                          'Discover the latest trends, architectural silhouettes, curated studio collections, and exclusive seasonal drops.',
                          style: AppTypography.body(
                            size: 16,
                            color: Colors.white.withValues(alpha: 0.90),
                          ),
                        ),
                      ),
                      const SizedBox(height: 36),
                      SizedBox(
                        width: 340,
                        child: RunovaCtaBar(
                          label: 'Get Started',
                          onTap: onGetStarted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 680),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          MockCatalog.onboardingModelAsset,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                        Positioned(
                          left: 24,
                          bottom: 22,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Autumn / Winter Studio',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
