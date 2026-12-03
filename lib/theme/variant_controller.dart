import 'package:flutter/material.dart';

import 'design_variant.dart';

/// Holds the app's current [DesignVariant] and notifies listeners when it
/// changes, so picking a new variant in [InfoScreen] repaints the whole app.
class VariantController extends ValueNotifier<DesignVariant> {
  VariantController([super.initial = DesignVariant.classic]);
}

/// Exposes the nearest [VariantController] to descendants, and rebuilds them
/// when the variant changes.
class AppVariantScope extends InheritedNotifier<VariantController> {
  const AppVariantScope({
    super.key,
    required VariantController controller,
    required super.child,
  }) : super(notifier: controller);

  static VariantController of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AppVariantScope>();
    assert(scope != null, 'No AppVariantScope found in context');
    return scope!.notifier!;
  }
}
