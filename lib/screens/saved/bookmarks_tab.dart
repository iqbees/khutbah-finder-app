import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/khutbah_provider.dart';
import '../../providers/language_provider.dart';
import '../details/khutbah_details_screen.dart';

class BookmarksTab extends StatefulWidget {
  const BookmarksTab({super.key});

  @override
  State<BookmarksTab> createState() => _BookmarksTabState();
}

class _BookmarksTabState extends State<BookmarksTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadBookmarks();
    });
  }

  void _loadBookmarks() {
    final authProvider = context.read<AuthProvider>();
    final khutbahProvider = context.read<KhutbahProvider>();

    if (authProvider.user != null) {
      khutbahProvider.loadBookmarkedKhutbahs(authProvider.user!.bookmarks);
    }
  }

  @override
  Widget build(BuildContext context) {
    final khutbahProvider = context.watch<KhutbahProvider>();
    final authProvider = context.watch<AuthProvider>();
    final l10n = AppLocalizations.of(context)!;
    final languageProvider = context.watch<LanguageProvider>();

    if (authProvider.user == null) {
      return Center(child: Text(l10n.loginToViewBookmarks));
    }

    if (khutbahProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (khutbahProvider.bookmarkedKhutbahs.isEmpty) {
      return Center(child: Text(l10n.noBookmarks));
    }

    return RefreshIndicator(
      onRefresh: () async {
        _loadBookmarks();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: khutbahProvider.bookmarkedKhutbahs.length,
        itemBuilder: (context, index) {
          final khutbah = khutbahProvider.bookmarkedKhutbahs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                khutbah.getTitle(languageProvider.currentLanguage),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('${l10n.speaker}: ${khutbah.speaker}'),
                  Text('${l10n.mosque}: ${khutbah.mosque}'),
                  Text(
                    '${l10n.date}: ${khutbah.date.toString().split(' ')[0]}',
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        KhutbahDetailsScreen(khutbahId: khutbah.id),
                  ),
                ).then((_) {
                  // Reload bookmarks when returning, in case one was removed
                  _loadBookmarks();
                });
              },
            ),
          );
        },
      ),
    );
  }
}
