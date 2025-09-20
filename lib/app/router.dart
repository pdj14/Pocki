import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pocki/l10n/app_localizations.dart';

import '../features/chat/chat_page.dart';
import '../features/play/play_page.dart';
import '../features/settings/settings_page.dart';
import '../features/teach/teach_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _chatNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'chatBranch');
final _teachNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'teachBranch');
final _playNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'playBranch');
final _settingsNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'settingsBranch',
);

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/chat',
    routes: [
      GoRoute(path: '/', name: 'root', redirect: (_, __) => '/chat'),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            PockiTabShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _chatNavigatorKey,
            routes: [
              GoRoute(
                path: '/chat',
                name: 'chat',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ChatPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _teachNavigatorKey,
            routes: [
              GoRoute(
                path: '/teach',
                name: 'teach',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: TeachPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _playNavigatorKey,
            routes: [
              GoRoute(
                path: '/play',
                name: 'play',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: PlayPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _settingsNavigatorKey,
            routes: [
              GoRoute(
                path: '/settings',
                name: 'settings',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: SettingsPage()),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Bottom navigation shell that keeps each branch alive for the Tamagotchi-like multi-screen flow.
class PockiTabShell extends StatelessWidget {
  const PockiTabShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onItemTapped(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onItemTapped,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.chat_bubble_outline),
            selectedIcon: const Icon(Icons.chat_bubble),
            label: l10n?.tab_chat ?? 'Chat',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: l10n?.tab_teach ?? 'Teach',
          ),
          NavigationDestination(
            icon: const Icon(Icons.videogame_asset_outlined),
            selectedIcon: const Icon(Icons.videogame_asset),
            label: l10n?.tab_play ?? 'Play',
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n?.tab_settings ?? 'Settings',
          ),
        ],
      ),
    );
  }
}
