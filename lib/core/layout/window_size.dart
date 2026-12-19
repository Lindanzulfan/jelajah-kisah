import 'package:flutter/widgets.dart';

/// Kelas layar berdasarkan lebar (docs: ui-anak.instructions.md).
enum WindowSize { compact, medium, expanded }

/// compact < 600 dp, medium 600–839 dp, expanded ≥ 840 dp.
WindowSize windowSizeForWidth(double width) {
  if (width < 600) return WindowSize.compact;
  if (width < 840) return WindowSize.medium;
  return WindowSize.expanded;
}

WindowSize windowSizeOf(BuildContext context) =>
    windowSizeForWidth(MediaQuery.sizeOf(context).width);
