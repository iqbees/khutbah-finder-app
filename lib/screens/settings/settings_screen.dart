import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/audio_provider.dart';
import '../../constants/languages.dart';
import '../../services/local_storage_service.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final authProvider = context.watch<AuthProvider>();
    final isRTL = languageProvider.isRTL();
    final l10n = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.settings),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Language selection
            Card(
              child: ExpansionTile(
                leading: const Icon(Icons.language),
                title: Text(l10n.language),
                subtitle: Text(
                  LanguageConstants.getLanguageName(
                    languageProvider.currentLanguage,
                  ),
                ),
                children: LanguageConstants.supportedLanguages.map((code) {
                  return RadioListTile<String>(
                    title: Text(LanguageConstants.getLanguageName(code)),
                    value: code,
                    groupValue: languageProvider.currentLanguage,
                    onChanged: (value) {
                      if (value != null) {
                        languageProvider.setLanguage(value);
                        if (authProvider.user != null) {
                          authProvider.updatePreferredLanguage(value);
                        }
                      }
                    },
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            // Offline data
            Card(
              child: ListTile(
                leading: const Icon(Icons.offline_pin),
                title: Text(l10n.offlineData),
                subtitle: Text(l10n.manageCachedKhutbahs),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _showOfflineDataDialog(context);
                },
              ),
            ),
            const SizedBox(height: 16),
            // Audio cache
            Card(
              child: ListTile(
                leading: const Icon(Icons.audiotrack),
                title: Text(l10n.clearAudioCache),
                subtitle: Text(l10n.removeCachedTTS),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _clearAudioCache(context);
                },
              ),
            ),
            const SizedBox(height: 16),
            // Account info
            if (authProvider.user != null) ...[
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.account_circle),
                      title: Text(l10n.account),
                      subtitle: Text(authProvider.user?.email ?? ''),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.logout),
                      title: Text(l10n.signOut),
                      onTap: () async {
                        await authProvider.signOut();
                        if (context.mounted) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            // About
            Card(
              child: ListTile(
                leading: const Icon(Icons.info),
                title: Text(l10n.about),
                subtitle: Text(l10n.version),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: l10n.appTitle,
                    applicationVersion: '1.0.0',
                    applicationIcon: const Icon(Icons.mosque, size: 48),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOfflineDataDialog(BuildContext context) {
    final storageService = LocalStorageService();
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.offlineData),
        content: FutureBuilder<List<String>>(
          future: storageService.getOfflineKhutbahIds(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            final count = snapshot.data?.length ?? 0;
            return Text(l10n.youHaveKhutbahs(count));
          },
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await storageService.clearOfflineData();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.offlineDataCleared)),
                );
              }
            },
            child: Text(l10n.clearAll),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  void _clearAudioCache(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.clearAudioCache),
        content: Text(l10n.thisWillRemove),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              await context.read<AudioProvider>().clearCache();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.audioCacheCleared)),
                );
              }
            },
            child: Text(l10n.clearAll),
          ),
        ],
      ),
    );
  }
}

