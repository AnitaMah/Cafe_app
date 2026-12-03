/// Companion app entry point — white-labelable via [BrandConfig], with a
/// pickable [DesignVariant] (see [InfoScreen]'s design picker) swapping the
/// whole visual language at runtime.
library;

import 'package:flutter/material.dart';

import 'screens/events_screen.dart';
import 'screens/home_screen.dart';
import 'screens/info_screen.dart';
import 'screens/location_screen.dart';
import 'screens/menu_screen.dart';
import 'theme/app_theme.dart';
import 'theme/brand.dart';
import 'theme/design_variant.dart';
import 'theme/variant_controller.dart';
import 'widgets/variant_background.dart';

const _appBarHeight = kToolbarHeight;

/// Starts the app.
void main() {
  runApp(const NaomisApp());
}

/// Root widget. Owns the [VariantController] and rebuilds [MaterialApp]'s
/// theme whenever the picked [DesignVariant] changes.
class NaomisApp extends StatefulWidget {
  const NaomisApp({super.key, this.brand = BrandConfig.naomis});

  final BrandConfig brand;

  @override
  State<NaomisApp> createState() => _NaomisAppState();
}

class _NaomisAppState extends State<NaomisApp> {
  final _variantController = VariantController();

  @override
  void dispose() {
    _variantController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppVariantScope(
      controller: _variantController,
      child: AnimatedBuilder(
        animation: _variantController,
        builder: (context, _) {
          return MaterialApp(
            title: widget.brand.name,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.themeFor(_variantController.value),
            home: RootNav(brand: widget.brand),
          );
        },
      ),
    );
  }
}

/// The app's five-tab shell: Home, Menu, Events, Location, and Info.
///
/// Keeps all five screens alive in an [IndexedStack] so switching tabs
/// doesn't rebuild them or lose scroll position, and owns the
/// [BottomNavigationBar] that drives [_selectedIndex].
class RootNav extends StatefulWidget {
  const RootNav({super.key, required this.brand});

  final BrandConfig brand;

  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {
  /// Index of the currently visible tab, in the same order as [_screens]
  /// and [_destinations].
  int _selectedIndex = 0;

  /// One instance per tab. [HomeScreen] gets [_onTap] so its "Find us" /
  /// "View menu" shortcuts can jump to another tab directly.
  late final List<Widget> _screens = [
    HomeScreen(brand: widget.brand, onNavigate: _onTap),
    const MenuScreen(),
    const EventsScreen(),
    const LocationScreen(),
    InfoScreen(brand: widget.brand),
  ];

  /// Bottom nav bar icon + label for each tab, in the same order as
  /// [_screens].
  static const _destinations = [
    BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'Menu'),
    BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'Events'),
    BottomNavigationBarItem(icon: Icon(Icons.place_outlined), label: 'Location'),
    BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'Info'),
  ];

  /// Switches the visible tab to [index]. Passed to [HomeScreen] as
  /// `onNavigate` and to the [BottomNavigationBar] as `onTap`.
  void _onTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isGlass = AppVariantScope.of(context).value == DesignVariant.liquidGlass;
    final topInset = isGlass
        ? MediaQuery.of(context).padding.top + _appBarHeight
        : 0.0;

    return Scaffold(
      extendBodyBehindAppBar: isGlass,
      appBar: AppBar(title: Text(widget.brand.name)),
      body: VariantBackground(
        child: SafeArea(
          top: !isGlass,
          child: Padding(
            padding: EdgeInsets.only(top: topInset),
            child: IndexedStack(
              index: _selectedIndex,
              children: _screens,
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        items: _destinations,
      ),
    );
  }
}
