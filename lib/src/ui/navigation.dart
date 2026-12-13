import 'package:flutter/material.dart';

import '../state/browser_controller.dart';
import '../state/vault_controller.dart';
import 'pages/downloads_page.dart';
import 'pages/bookmarks_page.dart';
import 'pages/history_page.dart';
import 'pages/library_page.dart';
import 'pages/settings_page.dart';
import 'pages/vault_page.dart';
import 'tabs_overview.dart';

Future<void> openBookmarks(BuildContext context, BrowserController controller) {
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => BookmarksPage(controller: controller)),
  );
}

Future<void> openHistory(BuildContext context, BrowserController controller) {
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => HistoryPage(controller: controller)),
  );
}

Future<void> openDownloads(BuildContext context, BrowserController controller) {
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => DownloadsPage(controller: controller)),
  );
}

Future<void> openSettings(
  BuildContext context,
  BrowserController controller,
  VaultController vault,
) {
  return Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => SettingsPage(controller: controller, vault: vault),
    ),
  );
}

Future<void> openVault(
  BuildContext context,
  BrowserController controller,
  VaultController vault,
) {
  return Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => VaultPage(controller: controller, vault: vault),
    ),
  );
}

Future<void> openTabs(BuildContext context, BrowserController controller) {
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => TabsOverviewPage(controller: controller)),
  );
}

Future<void> openLibrary(BuildContext context, BrowserController controller) {
  return Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => LibraryPage(controller: controller)),
  );
}
