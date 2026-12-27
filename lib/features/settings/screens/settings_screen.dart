import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/providers/notification_permission_provider.dart';
import 'package:reintro_log/core/providers/package_info_provider.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

enum _DataOp { exportJson, exportCsv, importData, deleteAll }

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  _DataOp? _activeDataOp;

  Future<void> _applySetting(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t save that setting. Please try again.',
          error: e,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(notificationPermissionRefresherProvider);

    final settingsAsync = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final dataBusy = _activeDataOp != null;

    return Scaffold(
      appBar: AppBar(title: const Text(UiCopy.settingsTitle)),
      body: settingsAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, st) => ErrorStateView(
          error: e,
          onRetry: () => ref.invalidate(settingsProvider),
        ),
        data: (settings) => ListView(
          padding: EdgeInsets.fromLTRB(
            0,
            0,
            0,
            MediaQuery.paddingOf(context).bottom + 16,
          ),
          children: [
            _SettingsSection(
              label: 'Appearance',
              child: Padding(
                padding: const EdgeInsets.all(6),
                // Groups the segmented control under an accessible "Theme" name
                // for screen reader users.
                child: Semantics(
                  container: true,
                  label: 'Theme',
                  child: _ThemeModeSelector(
                    value: settings.themeMode,
                    onChanged: (mode) =>
                        _applySetting(() => notifier.setThemeMode(mode)),
                  ),
                ),
              ),
            ),
            _SettingsSection(
              label: 'Accessibility',
              child: Column(
                children: [
                  _ToggleRow(
                    title: 'Reduce Motion',
                    value: settings.reducedMotion,
                    onChanged: (v) =>
                        _applySetting(() => notifier.setReducedMotion(v)),
                  ),
                  const _RowDivider(),
                  _ToggleRow(
                    title: 'Large Text',
                    value: settings.largeText,
                    onChanged: (v) =>
                        _applySetting(() => notifier.setLargeText(v)),
                  ),
                  const _RowDivider(),
                  _ToggleRow(
                    title: 'Increase Contrast',
                    value: settings.highContrast,
                    onChanged: (v) =>
                        _applySetting(() => notifier.setHighContrast(v)),
                  ),
                ],
              ),
            ),
            _SettingsSection(
              label: 'Data & Backup',
              child: Column(
                children: [
                  _ActionRow(
                    icon: Icons.save_alt_outlined,
                    title: 'Back Up All Data',
                    isLoading: _activeDataOp == _DataOp.exportJson,
                    loadingLabel: 'Exporting…',
                    onTap: dataBusy
                        ? null
                        : () => _export(context, ref, asJson: true),
                  ),
                  const _RowDivider(),
                  _ActionRow(
                    icon: Icons.table_chart_outlined,
                    title: 'Export as Spreadsheet',
                    isLoading: _activeDataOp == _DataOp.exportCsv,
                    loadingLabel: 'Exporting…',
                    onTap: dataBusy
                        ? null
                        : () => _export(context, ref, asJson: false),
                  ),
                  const _RowDivider(),
                  _ActionRow(
                    icon: Icons.file_upload_outlined,
                    title: 'Import Data',
                    isLoading: _activeDataOp == _DataOp.importData,
                    loadingLabel: 'Importing…',
                    onTap: dataBusy ? null : () => _import(context, ref),
                  ),
                  const _RowDivider(),
                  _ActionRow(
                    icon: Icons.delete_forever_outlined,
                    title: 'Delete All Data',
                    color: AppTheme.destructiveText(
                      Theme.of(context).brightness,
                      highContrast: MediaQuery.highContrastOf(context),
                    ),
                    isLoading: _activeDataOp == _DataOp.deleteAll,
                    loadingLabel: 'Deleting…',
                    onTap: dataBusy
                        ? null
                        : () => _confirmDeleteAllData(context, ref),
                  ),
                ],
              ),
            ),
            const _SettingsSection(
              label: 'Notifications',
              child: _NotificationsSectionBody(),
            ),
            _SettingsSection(
              label: UiCopy.aboutSectionLabel,
              child: Column(
                children: [
                  _ActionRow(
                    icon: Icons.info_outline,
                    title: UiCopy.aboutTheAppTitle,
                    navigatesToScreen: true,
                    onTap: () => context.push('/settings/about'),
                  ),
                  const _RowDivider(),
                  _ActionRow(
                    icon: Icons.slideshow_outlined,
                    title: UiCopy.replayIntroTitle,
                    navigatesToScreen: true,
                    onTap: () => context.push(replayIntroPath),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Consumer(
                builder: (context, ref, _) {
                  final packageInfoAsync = ref.watch(packageInfoProvider);
                  final label = packageInfoAsync.maybeWhen(
                    data: (info) => 'VERSION ${info.displayBuildNumber}',
                    orElse: () => '',
                  );
                  return Text(
                    label,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export(
    BuildContext context,
    WidgetRef ref, {
    required bool asJson,
  }) async {
    if (_activeDataOp != null) return;
    final saveToDevice = await showDialog<bool>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Export'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(true),
            child: const ListTile(
              leading: Icon(Icons.save_alt_outlined),
              title: Text('Save to device'),
            ),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(false),
            child: const ListTile(
              leading: Icon(Icons.ios_share_outlined),
              title: Text('Share'),
            ),
          ),
        ],
      ),
    );
    if (saveToDevice == null || !mounted) return;

    setState(
      () => _activeDataOp = asJson ? _DataOp.exportJson : _DataOp.exportCsv,
    );
    try {
      final exportService = ref.read(exportServiceProvider);
      final bool saved;
      if (asJson) {
        saved = await exportService.exportAsJson(saveToDevice: saveToDevice);
      } else {
        saved = await exportService.exportAsCsv(saveToDevice: saveToDevice);
      }
      if (saveToDevice && saved && mounted && context.mounted) {
        AppSnackBar.success(context, 'Saved.');
      }
    } catch (e) {
      if (mounted && context.mounted) {
        AppSnackBar.error(
          context,
          'Export failed. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _activeDataOp = null);
    }
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    if (_activeDataOp != null) return;
    final confirmed = await confirmAction(
      context,
      title: 'Import data?',
      message:
          'Foods, categories, and trial history from the backup are '
          'added to this device. Matching entries are overwritten.',
      confirmLabel: 'Choose File',
    );
    if (confirmed != true || !mounted) return;

    setState(() => _activeDataOp = _DataOp.importData);
    try {
      final exportService = ref.read(exportServiceProvider);
      final summary = await exportService.pickAndImportJson();
      if (summary == null || !mounted) return;

      // Every list provider a backup can touch: foods, categories, trial
      // history and check-ins.
      ref.invalidate(allFoodsProvider);
      ref.invalidate(allFoodCategoriesProvider);
      ref.invalidate(allHistoryProvider);
      ref.invalidate(allHistoryWithFoodProvider);
      ref.invalidate(foodHistoryProvider);
      ref.invalidate(foodByIdProvider);

      if (context.mounted) {
        AppSnackBar.success(
          context,
          'Imported ${summary.foodsImported} foods, '
          '${summary.categoriesImported} categories, and '
          '${summary.trialHistoryEntriesImported} trial history entries.',
        );
      }
    } on ImportFormatException catch (e) {
      if (mounted && context.mounted) {
        AppSnackBar.show(context, e.message, kind: AppSnackBarKind.error);
      }
    } catch (e) {
      if (mounted && context.mounted) {
        AppSnackBar.error(
          context,
          'Import failed. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _activeDataOp = null);
    }
  }

  Future<void> _confirmDeleteAllData(
    BuildContext context,
    WidgetRef ref,
  ) async {
    if (_activeDataOp != null) return;
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete all data?',
      message:
          'Permanently erases your journal and settings from this app. '
          'This can\'t be undone. Backup files you exported or shared are '
          'kept wherever you saved or sent them and are not deleted.',
      confirmLabel: 'Delete Everything',
    );
    if (confirmed != true || !mounted) return;

    setState(() => _activeDataOp = _DataOp.deleteAll);
    var succeeded = false;
    try {
      await ref.read(storageServiceProvider).clearAll();
      await ExportService.deleteTempExports();
      // Without this, a pending stage alarm and the repeating daily reminder
      // would keep firing for data that no longer exists.
      if (mounted) {
        await ref.read(notificationServiceProvider).cancelAll();
      }
      succeeded = true;
    } catch (e) {
      if (mounted && context.mounted) {
        AppSnackBar.error(
          context,
          'Failed to delete data. Please try again.',
          error: e,
        );
      }
    } finally {
      // Refresh every provider holding local data so the UI matches the store
      // whether the delete succeeded or failed partway. Invalidating the
      // `foodHistoryProvider` family with no argument covers every created
      // instance.
      if (mounted) {
        ref.invalidate(settingsProvider);
        ref.invalidate(allFoodsProvider);
        ref.invalidate(allFoodCategoriesProvider);
        ref.invalidate(foodHistoryProvider);
        ref.invalidate(foodByIdProvider);
        ref.invalidate(allHistoryProvider);
        ref.invalidate(allHistoryWithFoodProvider);
        ref.invalidate(activeTrialProvider);
        setState(() => _activeDataOp = null);
      }
    }

    if (succeeded && mounted && context.mounted) context.go('/');
  }
}

class _SettingsSection extends StatelessWidget {
  final String label;
  final Widget child;

  const _SettingsSection({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: SemanticHeading(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        GlassCard(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: child,
        ),
      ],
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 20,
      endIndent: 20,
      color: Theme.of(context).colorScheme.outlineVariant
          .withValues(alpha: 0.4),
    );
  }
}

class _NotificationsSectionBody extends ConsumerStatefulWidget {
  const _NotificationsSectionBody();

  @override
  ConsumerState<_NotificationsSectionBody> createState() =>
      _NotificationsSectionBodyState();
}

class _NotificationsSectionBodyState
    extends ConsumerState<_NotificationsSectionBody> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final statusAsync = ref.watch(notificationPermissionStatusProvider);
    final hasRequestedOsPermission =
        ref.watch(settingsProvider).value?.hasRequestedNotificationPermission ??
        false;

    return statusAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      error: (e, st) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Text(
          "Couldn't read notification settings.",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      data: (status) => Column(
        children: [
          _PermissionStatusRow(
            title: 'Stage & Check-In Alerts',
            subtitle: status.notificationsEnabled
                ? null
                : (hasRequestedOsPermission
                      ? 'Turn on in system settings'
                      : 'Allow reminders for stage timers and daily check-ins'),
            granted: status.notificationsEnabled,
            actionLabel: 'Enable',
            onTap: () => _handleNotificationsTap(hasRequestedOsPermission),
          ),
        ],
      ),
    );
  }

  Future<void> _handleNotificationsTap(bool hasRequestedOsPermission) async {
    if (_busy) return;
    _busy = true;
    try {
      final service = ref.read(notificationServiceProvider);
      if (hasRequestedOsPermission) {
        await service.openNotificationSettings();
        if (!mounted) return;
        ref.invalidate(notificationPermissionStatusProvider);
        if (await service.areNotificationsEnabled() && mounted) {
          await ref
              .read(trialWorkflowProvider.notifier)
              .rescheduleActiveTrialNotifications();
        }
        return;
      }

      final result = await service.requestPermission();
      if (!mounted) return;
      await ref
          .read(settingsProvider.notifier)
          .markNotificationPrompted(osPromptRequested: true);
      if (!mounted) return;
      ref.invalidate(notificationPermissionStatusProvider);
      if (result.notificationsEnabled) {
        await ref
            .read(trialWorkflowProvider.notifier)
            .rescheduleActiveTrialNotifications();
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t update notification settings. Please try again.',
          error: e,
        );
      }
    } finally {
      _busy = false;
    }
  }
}

class _PermissionStatusRow extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool granted;
  final String actionLabel;
  final VoidCallback onTap;

  const _PermissionStatusRow({
    required this.title,
    this.subtitle,
    required this.granted,
    required this.actionLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    // MergeSemantics, like _ToggleRow and _ActionRow, so title, subtitle and
    // button read as one stop, including "Allowed" when granted.
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (granted)
              const _PermissionStatusBadge(label: 'Allowed')
            else
              TextButton(onPressed: onTap, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}

class _PermissionStatusBadge extends StatelessWidget {
  final String label;

  const _PermissionStatusBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: color, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Same InkWell, padding and text style as _ActionRow and
    // _PermissionStatusRow, so all settings rows look and feel alike.
    return MergeSemantics(
      child: InkWell(
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Expanded + natural height: a long title wraps and the row
              // grows with large text instead of clipping.
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: value,
                onChanged: onChanged,
                // The whole row is the touch target, so the switch doesn't
                // need its own padded 48dp area.
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? loadingLabel;
  final Color? color;
  final VoidCallback? onTap;
  final bool isLoading;
  // Chevron signals a row that pushes a screen. Rows that open a dialog, share
  // sheet or file picker default to none; pass true only for navigating rows
  // (e.g. About).
  final bool navigatesToScreen;

  const _ActionRow({
    required this.icon,
    required this.title,
    this.loadingLabel,
    this.color,
    required this.onTap,
    this.isLoading = false,
    this.navigatesToScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final fg = color ?? colorScheme.onSurface;

    return MergeSemantics(
      child: InkWell(
        onTap: isLoading ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              if (isLoading)
                SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: color ?? colorScheme.primary,
                  ),
                )
              else
                Icon(icon, color: color ?? colorScheme.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: fg,
                      ),
                    ),
                    if (isLoading && loadingLabel != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        loadingLabel!,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!isLoading && navigatesToScreen)
                Icon(Icons.chevron_right, color: colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeModeSelector extends StatelessWidget {
  final AppThemeMode value;
  final ValueChanged<AppThemeMode> onChanged;

  const _ThemeModeSelector({required this.value, required this.onChanged});

  static const _labels = {
    AppThemeMode.system: 'System',
    AppThemeMode.light: 'Light',
    AppThemeMode.dark: 'Dark',
  };
  static const _icons = {
    AppThemeMode.system: Icons.brightness_auto_outlined,
    AppThemeMode.light: Icons.light_mode_outlined,
    AppThemeMode.dark: Icons.dark_mode_outlined,
  };

  static const _iconSize = 18.0;
  // Icon-to-label gap and the segment's horizontal padding, plus a little
  // slack so the check errs toward dropping icons rather than clipping text.
  static const _iconGap = 8.0;
  static const _segmentPadding = 24.0;
  static const _slack = 8.0;

  /// Whether every segment can show its icon and label without clipping.
  /// Measures the widest label at the user's current text scale, so icons drop
  /// out only when a large text setting leaves too little room. Labels always
  /// stay, and the icons are decorative, so nothing is lost for screen
  /// readers.
  bool _iconsFit(BuildContext context, double maxWidth) {
    final style = Theme.of(context).textTheme.labelLarge;
    final textScaler = MediaQuery.textScalerOf(context);

    var widestLabel = 0.0;
    for (final label in _labels.values) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: Directionality.of(context),
        textScaler: textScaler,
        maxLines: 1,
      )..layout();
      widestLabel = math.max(widestLabel, painter.width);
      painter.dispose();
    }

    final needed =
        widestLabel + _iconSize + _iconGap + _segmentPadding + _slack;
    return needed <= maxWidth / _labels.length;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final showIcons =
            !constraints.hasBoundedWidth ||
            _iconsFit(context, constraints.maxWidth);

        return SegmentedButton<AppThemeMode>(
          segments: [
            for (final mode in AppThemeMode.values)
              ButtonSegment(
                value: mode,
                label: Text(_labels[mode]!),
                icon: showIcons ? Icon(_icons[mode], size: _iconSize) : null,
              ),
          ],
          selected: {value},
          showSelectedIcon: false,
          expandedInsets: EdgeInsets.zero,
          onSelectionChanged: (selection) {
            HapticFeedback.selectionClick();
            onChanged(selection.first);
          },
          style:
              SegmentedButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(vertical: 2),
                side: BorderSide.none,
                backgroundColor: Colors.transparent,
                foregroundColor: colorScheme.onSurfaceVariant,
                selectedBackgroundColor: colorScheme.primary.withValues(
                  alpha: 0.14,
                ),
                selectedForegroundColor: colorScheme.primary,
              ).copyWith(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
                side: const WidgetStatePropertyAll(BorderSide.none),
              ),
        );
      },
    );
  }
}
