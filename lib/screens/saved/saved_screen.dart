import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/language_provider.dart';
import '../offline/offline_khutbahs_screen.dart';
import 'bookmarks_tab.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageProvider = context.watch<LanguageProvider>();
    final isRTL = languageProvider.isRTL();

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(l10n.saved),
            bottom: TabBar(
              tabs: [
                Tab(icon: const Icon(Icons.bookmark), text: l10n.bookmarks),
                Tab(icon: const Icon(Icons.offline_pin), text: l10n.offline),
              ],
            ),
          ),
          body: const TabBarView(
            children: [BookmarksTab(), OfflineKhutbahsScreen(isTab: true)],
          ),
        ),
      ),
    );
  }
}
