import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/khutbah_provider.dart';
import '../../providers/language_provider.dart';
import '../search/search_screen.dart';
import '../browse/browse_screen.dart';
import '../details/khutbah_details_screen.dart';
import '../saved/saved_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeTab(),
      const BrowseScreen(),
      const SearchScreen(),
      const SavedScreen(),
    ];

    final languageProvider = context.watch<LanguageProvider>();
    final isRTL = languageProvider.isRTL();
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: screens[_currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: l10n.home,
            ),
            NavigationDestination(
              icon: const Icon(Icons.library_books_outlined),
              selectedIcon: const Icon(Icons.library_books),
              label: l10n.browse,
            ),
            NavigationDestination(
              icon: const Icon(Icons.search_outlined),
              selectedIcon: const Icon(Icons.search),
              label: l10n.search,
            ),
            NavigationDestination(
              icon: const Icon(Icons.bookmark_border),
              selectedIcon: const Icon(Icons.bookmark),
              label: l10n.saved,
            ),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KhutbahProvider>().loadKhutbahs(limit: 20);
    });
  }

  @override
  Widget build(BuildContext context) {
    final khutbahProvider = context.watch<KhutbahProvider>();
    final l10n = AppLocalizations.of(context)!;
    final languageProvider = context.watch<LanguageProvider>();
    final isRTL = languageProvider.isRTL();

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.appTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                Navigator.pushNamed(context, '/settings');
              },
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await khutbahProvider.loadKhutbahs(limit: 20);
          },
          child: khutbahProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : khutbahProvider.khutbahs.isEmpty
              ? Center(child: Text(l10n.noKhutbahsAvailable))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: khutbahProvider.khutbahs.length,
                  itemBuilder: (context, index) {
                    final khutbah = khutbahProvider.khutbahs[index];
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
                          );
                        },
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
