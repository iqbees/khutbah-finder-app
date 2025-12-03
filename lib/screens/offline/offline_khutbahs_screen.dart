import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/khutbah_provider.dart';
import '../../providers/language_provider.dart';
import '../details/khutbah_details_screen.dart';

class OfflineKhutbahsScreen extends StatefulWidget {
  final bool isTab;
  const OfflineKhutbahsScreen({super.key, this.isTab = false});

  @override
  State<OfflineKhutbahsScreen> createState() => _OfflineKhutbahsScreenState();
}

class _OfflineKhutbahsScreenState extends State<OfflineKhutbahsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KhutbahProvider>().loadOfflineKhutbahs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final khutbahProvider = context.watch<KhutbahProvider>();
    final l10n = AppLocalizations.of(context)!;
    final languageProvider = context.watch<LanguageProvider>();
    final isRTL = languageProvider.isRTL();

    Widget content = khutbahProvider.isLoading
        ? const Center(child: CircularProgressIndicator())
        : khutbahProvider.offlineKhutbahs.isEmpty
        ? Center(child: Text(l10n.noSavedKhutbahs))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: khutbahProvider.offlineKhutbahs.length,
            itemBuilder: (context, index) {
              final khutbah = khutbahProvider.offlineKhutbahs[index];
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
          );

    if (widget.isTab) {
      return content;
    }

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.savedKhutbahs)),
        body: content,
      ),
    );
  }
}
