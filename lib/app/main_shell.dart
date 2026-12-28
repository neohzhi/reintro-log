import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/app/navigation_shell_provider.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';

class MainShell extends ConsumerStatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  @override
  void initState() {
    super.initState();
    // Deferred to post-frame: mutating a provider during build (initState
    // counts) is unsafe in Riverpod.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _syncActiveBranchIndex(),
    );
  }

  @override
  void didUpdateWidget(covariant MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.navigationShell.currentIndex !=
        widget.navigationShell.currentIndex) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _syncActiveBranchIndex(),
      );
    }
  }

  void _syncActiveBranchIndex() {
    if (!mounted) return;
    ref
        .read(activeShellBranchIndexProvider.notifier)
        .set(widget.navigationShell.currentIndex);
  }

  /// Android back on a top-level tab.
  ///
  /// By the time this runs, anything above the tab's root (a pushed detail
  /// screen, a multi-select mode, a dialog) has already handled the press:
  /// go_router offers it to the innermost navigator first. What reaches here
  /// is back on a tab's root screen, which follows the platform convention:
  /// any other tab returns to Home first, and only Home exits the app.
  void _handleRootBack(bool didPop, Object? result) {
    if (didPop) return;
    final shell = widget.navigationShell;
    if (shell.currentIndex != 0) {
      shell.goBranch(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final navigationShell = widget.navigationShell;
    final colorScheme = Theme.of(context).colorScheme;
    final indicatorColor = colorScheme.primaryContainer;
    final isHomeTab = navigationShell.currentIndex == 0;
    final expandNavBar = MediaQuery.textScalerOf(context).scale(1.0) > 1.3;

    return PopScope(
      // Allow native Android 14+ predictive back animation on the Home tab.
      canPop: isHomeTab,
      onPopInvokedWithResult: _handleRootBack,
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            border: Border(
              top: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: Theme.of(context).brightness == Brightness.dark
                      ? 0.16
                      : 0.04,
                ),
                blurRadius: 16,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: SafeArea(
            child: NavigationBarTheme(
              data: NavigationBarThemeData(
                iconTheme: WidgetStateProperty.resolveWith(
                  (states) => IconThemeData(
                    color: states.contains(WidgetState.selected)
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                labelTextStyle: WidgetStateProperty.resolveWith(
                  (states) => TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: states.contains(WidgetState.selected)
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              child: NavigationBar(
                height: expandNavBar ? null : 64,
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                indicatorColor: indicatorColor,
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: (index) => navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                ),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home),
                    label: context.l10n.navActiveTrial,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.inventory_2_outlined),
                    selectedIcon: const Icon(Icons.inventory_2),
                    label: context.l10n.navFoodVault,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.bar_chart_outlined),
                    selectedIcon: const Icon(Icons.bar_chart),
                    label: context.l10n.navStatistics,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.settings_outlined),
                    selectedIcon: const Icon(Icons.settings),
                    label: context.l10n.navSettings,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
