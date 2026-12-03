import 'package:material_ui/material_ui.dart';

class ResponsiveLayout {
  ResponsiveLayout._();

  static const double tabletBreakpoint = 720;
  static const double desktopBreakpoint = 960;
  static const double wideDesktopBreakpoint = 1180;
  static const double maxContentWidth = 1280;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static bool isTabletOrLarger(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tabletBreakpoint;

  static int gridColumnsForWidth(double width) {
    if (width >= wideDesktopBreakpoint) return 4;
    if (width >= tabletBreakpoint) return 3;
    return 2;
  }
}
