import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/khutbah_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/audio_provider.dart';
import '../../providers/language_provider.dart';
import '../../services/api_service.dart';
import '../../constants/languages.dart';
import '../../widgets/audio_player_control.dart';

class KhutbahDetailsScreen extends StatefulWidget {
  final String khutbahId;

  const KhutbahDetailsScreen({super.key, required this.khutbahId});

  @override
  State<KhutbahDetailsScreen> createState() => _KhutbahDetailsScreenState();
}

class _KhutbahDetailsScreenState extends State<KhutbahDetailsScreen> {
  String? _summary;
  bool _loadingSummary = false;
  final ApiService _apiService = ApiService();
  String _selectedTranslation = 'ar';

  @override
  void initState() {
    super.initState();
    context.read<KhutbahProvider>().loadKhutbahById(widget.khutbahId);
    // Set default translation to user's preferred language
    final languageProvider = context.read<LanguageProvider>();
    _selectedTranslation = languageProvider.currentLanguage;
  }

  Future<void> _generateSummary() async {
    final khutbah = context.read<KhutbahProvider>().selectedKhutbah;
    if (khutbah == null) return;

    setState(() => _loadingSummary = true);

    try {
      final text = khutbah.getText(_selectedTranslation);

      final summary = await _apiService.generateSummary(
        khutbahText: text,
        languageCode: _selectedTranslation,
      );
      setState(() {
        _summary = summary;
        _loadingSummary = false;
      });
    } catch (e) {
      setState(() => _loadingSummary = false);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.failedToGenerateSummary}: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _playTTS() async {
    final khutbah = context.read<KhutbahProvider>().selectedKhutbah;
    if (khutbah == null) return;

    final text = khutbah.getText(_selectedTranslation);

    try {
      await context.read<AudioProvider>().playTTS(
        khutbahId: widget.khutbahId,
        text: text,
        languageCode: _selectedTranslation,
      );
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.failedToPlayAudio}: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _shareKhutbah() {
    final khutbah = context.read<KhutbahProvider>().selectedKhutbah;
    if (khutbah == null) return;

    final languageProvider = context.read<LanguageProvider>();
    final text = khutbah.getText(languageProvider.currentLanguage);
    final title = khutbah.getTitle(languageProvider.currentLanguage);

    Share.share('$title\n\n$text');
  }

  void _toggleBookmark() {
    context.read<AuthProvider>().toggleBookmark(widget.khutbahId);
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final khutbahProvider = context.watch<KhutbahProvider>();
    final authProvider = context.watch<AuthProvider>();
    final audioProvider = context.watch<AudioProvider>();
    final isRTL = languageProvider.isRTL();
    final l10n = AppLocalizations.of(context)!;

    final khutbah = khutbahProvider.selectedKhutbah;

    if (khutbahProvider.isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.khutbahDetails)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (khutbah == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.khutbahDetails)),
        body: Center(child: Text(l10n.khutbahNotFound)),
      );
    }

    final availableLanguages = ['ar', ...khutbah.translations.keys.toList()];

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.khutbahDetails),
          actions: [
            IconButton(
              icon: Icon(
                khutbahProvider.isKhutbahOffline(widget.khutbahId)
                    ? Icons.offline_pin
                    : Icons.offline_pin_outlined,
              ),
              tooltip: khutbahProvider.isKhutbahOffline(widget.khutbahId)
                  ? l10n.removeFromOffline
                  : l10n.saveForOffline,
              onPressed: () {
                if (khutbahProvider.isKhutbahOffline(widget.khutbahId)) {
                  khutbahProvider.removeOfflineKhutbah(widget.khutbahId);
                } else {
                  khutbahProvider.saveKhutbahForOffline(khutbah);
                }
              },
            ),
            IconButton(
              icon: Icon(
                authProvider.isBookmarked(widget.khutbahId)
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),
              onPressed: _toggleBookmark,
            ),
            IconButton(icon: const Icon(Icons.share), onPressed: _shareKhutbah),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      khutbah.getTitle(_selectedTranslation),
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    // Metadata
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildMetadataRow(
                              Icons.person,
                              l10n.speaker,
                              khutbah.speaker,
                            ),
                            const SizedBox(height: 8),
                            _buildMetadataRow(
                              Icons.mosque,
                              l10n.mosque,
                              khutbah.mosque,
                            ),
                            const SizedBox(height: 8),
                            _buildMetadataRow(
                              Icons.calendar_today,
                              l10n.date,
                              khutbah.date.toString().split(' ')[0],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Language selector
                    if (availableLanguages.length > 1)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.availableTranslations,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children: availableLanguages.map((lang) {
                                  return ChoiceChip(
                                    label: Text(
                                      LanguageConstants.getLanguageName(lang),
                                    ),
                                    selected: _selectedTranslation == lang,
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(
                                          () => _selectedTranslation = lang,
                                        );
                                      }
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: audioProvider.isPlaying
                                ? () => audioProvider.pause()
                                : _playTTS,
                            icon: Icon(
                              audioProvider.isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                            ),
                            label: Text(
                              audioProvider.isPlaying
                                  ? l10n.pause
                                  : l10n.playTTS,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _loadingSummary
                                ? null
                                : _generateSummary,
                            icon: _loadingSummary
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.summarize),
                            label: Text(l10n.generateSummary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Summary
                    if (_summary != null) ...[
                      Card(
                        color: Colors.blue[50],
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.aiSummary,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _summary!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    // Text content
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedTranslation == 'ar'
                                  ? l10n.arabicText
                                  : '${l10n.translation} (${LanguageConstants.getLanguageName(_selectedTranslation)})',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _selectedTranslation == 'ar'
                                  ? khutbah.text
                                  : khutbah.getText(_selectedTranslation),
                              style: const TextStyle(fontSize: 16, height: 1.6),
                              textDirection:
                                  LanguageConstants.isRTL(_selectedTranslation)
                                  ? TextDirection.rtl
                                  : TextDirection.ltr,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Add padding at bottom to avoid content being hidden by sticky player
                    if (audioProvider.isPlaying || audioProvider.isLoading)
                      const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
            // Sticky Audio Player
            if (audioProvider.isPlaying || audioProvider.isLoading)
              const AudioPlayerControl(),
          ],
        ),
      ),
    );
  }

  Widget _buildMetadataRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        Expanded(
          child: Text(value, style: TextStyle(color: Colors.grey[800])),
        ),
      ],
    );
  }
}
