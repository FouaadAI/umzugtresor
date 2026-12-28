/// Onboarding: maximal drei Seiten, überspringbar, keine
/// Berechtigungsanfragen. Erklärt Offline-Prinzip, Module und Backup.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/router.dart';
import '../../../core/database/daos/settings_dao.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref
        .read(settingsDaoProvider)
        .setBool(SettingKeys.onboardingSeen, true);
    ref.read(onboardingSeenProvider.notifier).state = true;
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = <(IconData, String, String)>[
      (
        Icons.lock_outlined,
        l10n.onboardingPage1Title,
        l10n.onboardingPage1Text,
      ),
      (
        Icons.key_outlined,
        l10n.onboardingPage2Title,
        l10n.onboardingPage2Text,
      ),
      (
        Icons.backup_outlined,
        l10n.onboardingPage3Title,
        l10n.onboardingPage3Text,
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.onboardingWelcome),
        actions: [
          TextButton(onPressed: _finish, child: Text(l10n.onboardingSkip)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (context, i) {
                final (icon, title, text) = pages[i];
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, size: 88),
                      const SizedBox(height: 24),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(text, textAlign: TextAlign.center),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < pages.length; i++)
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    i == _page ? Icons.circle : Icons.circle_outlined,
                    size: 12,
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () {
                if (_page < pages.length - 1) {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  _finish();
                }
              },
              child: Text(
                _page < pages.length - 1
                    ? l10n.onboardingNext
                    : l10n.onboardingStart,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
