import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/providers/package_info_provider.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/section_label.dart';
import 'package:reintro_log/core/widgets/version_tap_unlock.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

class AboutScreen extends ConsumerStatefulWidget {
  const AboutScreen({super.key});

  @override
  ConsumerState<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends ConsumerState<AboutScreen> {
  bool _togglingDeveloperMode = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final packageInfoAsync = ref.watch(packageInfoProvider);
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(UiCopy.aboutTheAppTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          12,
          20,
          MediaQuery.paddingOf(context).bottom + 32,
        ),
        children: [
          Center(
            child: Column(
              children: [
                const _AppIconBadge(),
                const SizedBox(height: 16),
                SemanticHeading(
                  child: Text(UiCopy.homeTitle, style: textTheme.headlineSmall),
                ),
                const SizedBox(height: 6),
                packageInfoAsync.when(
                  loading: () => const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  error: (e, st) => Text(
                    'Version unavailable',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  // The dev-mode tap gesture lives on About's version label,
                  // not Settings', whose label sits where this gesture's
                  // countdown SnackBar renders.
                  data: (info) => VersionTapUnlock(
                    label: 'Version ${info.displayBuildNumber}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onUnlock: () async {
                      if (_togglingDeveloperMode) return;
                      _togglingDeveloperMode = true;
                      try {
                        final currentSettings = settingsAsync.value;
                        final developerMode =
                            currentSettings?.developerMode ?? false;
                        final alreadyWarned =
                            currentSettings
                                ?.hasAcknowledgedDeveloperModeWarning ??
                            false;

                        // Turning it off, or on again after the warning was
                        // shown, needs no dialog.
                        if (developerMode || alreadyWarned) {
                          await ref
                              .read(settingsProvider.notifier)
                              .setDeveloperMode(!developerMode);
                          if (mounted && context.mounted) {
                            AppSnackBar.show(
                              context,
                              developerMode
                                  ? 'Developer Mode disabled.'
                                  : 'Developer Mode enabled.',
                            );
                          }
                          return;
                        }

                        final confirmed = await confirmDestructiveAction(
                          context,
                          title: UiCopy.developerModeWarningTitle,
                          message: UiCopy.developerModeWarningBody,
                          confirmLabel: UiCopy.developerModeWarningConfirm,
                        );
                        if (!confirmed || !mounted || !context.mounted) return;

                        await ref
                            .read(settingsProvider.notifier)
                            .enableDeveloperModeAfterWarning();
                        if (mounted && context.mounted) {
                          AppSnackBar.show(context, 'Developer Mode enabled.');
                        }
                      } catch (e) {
                        if (mounted && context.mounted) {
                          AppSnackBar.error(
                            context,
                            'Couldn\'t update Developer Mode. Please try again.',
                            error: e,
                          );
                        }
                      } finally {
                        _togglingDeveloperMode = false;
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _AboutSectionCard(
            label: 'What it does',
            child: Text(UiCopy.aboutWhatItDoes, style: textTheme.bodyLarge),
          ),
          const SizedBox(height: 16),
          _AboutSectionCard(
            label: UiCopy.aboutDeveloperBioTitle,
            child: Text(
              UiCopy.aboutDeveloperBio,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: 0.25),
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Icon(
                        Icons.verified_outlined,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SemanticHeading(
                        child: Text(
                          'Not a certified medical device',
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  UiCopy.aboutUncertifiedNotice,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  UiCopy.wellnessDisclaimer,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 8),
            child: SectionLabel(UiCopy.legalSectionLabel),
          ),
          GlassCard(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                _LegalNavRow(
                  icon: Icons.description_outlined,
                  title: UiCopy.termsOfServiceNavTitle,
                  onTap: () => context.pushNamed(legalTermsRouteName),
                ),
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                  color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                ),
                _LegalNavRow(
                  icon: Icons.privacy_tip_outlined,
                  title: UiCopy.privacyPolicyNavTitle,
                  onTap: () => context.pushNamed(legalPrivacyRouteName),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _sendFeedback(
                context,
                packageInfoAsync.value?.displayVersion,
              ),
              icon: const Icon(Icons.mail_outline),
              label: const Text('Send Feedback'),
            ),
          ),
        ],
      ),
    );
  }

  /// Opens the mail app with a drafted feedback email, pre-filled with the app
  /// version and device OS.
  Future<void> _sendFeedback(BuildContext context, String? appVersion) async {
    final platformName = kIsWeb ? 'Web' : Platform.operatingSystem;
    final emailLaunchUri = Uri(
      scheme: 'mailto',
      path: UiCopy.feedbackEmail,
      query: _encodeQueryParameters({
        'subject': 'Reintro Log - Feedback / Issue Report',
        'body':
            'App Version: ${appVersion ?? 'unknown'}\n'
            'Device OS: $platformName\n\n'
            'Describe your issue here (please don\'t include health details '
            'you\'d rather keep private):\n',
      }),
    );

    var launched = false;
    try {
      launched = await launchUrl(emailLaunchUri);
    } catch (_) {
      launched = false;
    }

    // No mail app configured: fall back to copying the address.
    if (!launched && context.mounted) {
      await _showFeedbackFallbackSheet(context);
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }

  Future<void> _showFeedbackFallbackSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => const _FeedbackFallbackSheet(),
    );
  }
}

class _FeedbackFallbackSheet extends StatefulWidget {
  const _FeedbackFallbackSheet();

  @override
  State<_FeedbackFallbackSheet> createState() => _FeedbackFallbackSheetState();
}

class _FeedbackFallbackSheetState extends State<_FeedbackFallbackSheet> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SemanticHeading(
              child: Text('Send Feedback', style: textTheme.titleLarge),
            ),
            const SizedBox(height: 8),
            Text(
              'Reach out any time at:',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    UiCopy.feedbackEmail,
                    style: textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _copied ? Icons.check : Icons.copy_outlined,
                    color: _copied ? colorScheme.primary : null,
                  ),
                  tooltip: _copied ? 'Email copied' : 'Copy Email',
                  onPressed: () async {
                    await Clipboard.setData(
                      const ClipboardData(text: UiCopy.feedbackEmail),
                    );
                    if (mounted) setState(() => _copied = true);
                  },
                ),
              ],
            ),
            if (_copied)
              Semantics(
                liveRegion: true,
                child: Text(
                  'Copied to clipboard.',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AboutSectionCard extends StatelessWidget {
  final String label;
  final Widget child;

  const _AboutSectionCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [SectionLabel(label), const SizedBox(height: 10), child],
        ),
      ),
    );
  }
}

class _LegalNavRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _LegalNavRow({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: colorScheme.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppIconBadge extends StatelessWidget {
  const _AppIconBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cachePx = (60 * MediaQuery.devicePixelRatioOf(context)).round();

    return Container(
      width: 92,
      height: 92,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary,
            colorScheme.primary.withValues(alpha: 0.3),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.32 : 0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colorScheme.surface,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: ExcludeSemantics(
            child: Image.asset(
              'assets/icons/leaf_rounded_256.png',
              fit: BoxFit.cover,
              cacheWidth: cachePx,
              cacheHeight: cachePx,
            ),
          ),
        ),
      ),
    );
  }
}
