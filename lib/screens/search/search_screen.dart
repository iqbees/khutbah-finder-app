import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/khutbah_provider.dart';
import '../../providers/language_provider.dart';
import '../details/khutbah_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    final provider = context.read<KhutbahProvider>();
    if (query.trim().isNotEmpty) {
      provider.searchKhutbahs(query.trim());
    } else {
      provider.clearSearchResults();
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final khutbahProvider = context.watch<KhutbahProvider>();
    final isRTL = languageProvider.isRTL();
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.search)),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: l10n.searchByKeywords,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            khutbahProvider.clearSearchResults();
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onSubmitted: _performSearch,
                onChanged: (value) {
                  if (value.isEmpty) {
                    khutbahProvider.clearSearchResults();
                  }
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ElevatedButton.icon(
                onPressed: () => _performSearch(_searchController.text),
                icon: const Icon(Icons.search),
                label: Text(l10n.search),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: khutbahProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : khutbahProvider.searchResults.isEmpty
                  ? Center(
                      child: Text(
                        _searchController.text.isEmpty
                            ? l10n.enterSearchQuery
                            : l10n.noResultsFound,
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: khutbahProvider.searchResults.length,
                      itemBuilder: (context, index) {
                        final result = khutbahProvider.searchResults[index];
                        final khutbah = result.khutbah;
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(
                              result.khutbah.getTitle(
                                languageProvider.currentLanguage,
                              ),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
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
                                const SizedBox(height: 4),
                                Text(
                                  '${l10n.relevance}: ${(result.score * 100).toStringAsFixed(1)}%',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => KhutbahDetailsScreen(
                                    khutbahId: khutbah.id,
                                  ),
                                ),
                              );
                            },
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
}
