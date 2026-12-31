import 'package:flutter/material.dart';

/// Shadows are limited to raised controls and overlays, as specified by the
/// foundations. Standard cards should use their border instead.
abstract final class AppElevation {
  static const List<BoxShadow> raised = [
    BoxShadow(color: Color(0x0A182B3A), blurRadius: 12, offset: Offset(0, 4)),
  ];

  static const List<BoxShadow> overlay = [
    BoxShadow(color: Color(0x1F182B3A), blurRadius: 24, offset: Offset(0, 8)),
  ];
}
