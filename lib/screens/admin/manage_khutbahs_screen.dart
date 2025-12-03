import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';
import '../../services/firestore_service.dart';
import '../../models/khutbah_model.dart';
import '../../constants/languages.dart';
import '../details/khutbah_details_screen.dart';
import 'edit_khutbah_screen.dart';
import '../../l10n/app_localizations.dart';

class ManageKhutbahsScreen extends StatefulWidget {
  const ManageKhutbahsScreen({super.key});

  @override
  State<ManageKhutbahsScreen> createState() => _ManageKhutbahsScreenState();
}

class _ManageKhutbahsScreenState extends State<ManageKhutbahsScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  bool _showApprovedOnly = false;

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final isRTL = languageProvider.isRTL();
    final loc = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(loc.manageKhutbahs),
          actions: [
            Switch(
              value: _showApprovedOnly,
              onChanged: (value) {
                setState(() {
                  _showApprovedOnly = value;
                });
              },
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(child: Text(loc.approvedOnly)),
            ),
          ],
        ),
        body: StreamBuilder<List<KhutbahModel>>(
          stream: _firestoreService.getAllKhutbahs(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('${loc.error}: ${snapshot.error}'));
            }

            final allKhutbahs = snapshot.data ?? [];
            final khutbahs = _showApprovedOnly
                ? allKhutbahs.where((k) => k.isApproved).toList()
                : allKhutbahs;

            if (khutbahs.isEmpty) {
              return Center(child: Text(loc.noKhutbahsFound));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: khutbahs.length,
              itemBuilder: (context, index) {
                final khutbah = khutbahs[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(
                      khutbah.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('${loc.speaker}: ${khutbah.speaker}'),
                        Text('${loc.mosque}: ${khutbah.mosque}'),
                        Text(
                          '${loc.date}: ${khutbah.date.toString().split(' ')[0]}',
                        ),
                        Text(
                          '${loc.status}: ${khutbah.isApproved ? loc.approved : loc.pending}',
                          style: TextStyle(
                            color: khutbah.isApproved
                                ? Colors.green
                                : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'view',
                          child: Row(
                            children: [
                              const Icon(Icons.visibility),
                              const SizedBox(width: 8),
                              Text(loc.view),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              const Icon(Icons.edit),
                              const SizedBox(width: 8),
                              Text(loc.edit),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'toggle_approval',
                          child: Row(
                            children: [
                              Icon(
                                khutbah.isApproved
                                    ? Icons.block
                                    : Icons.check_circle,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                khutbah.isApproved
                                    ? loc.unapprove
                                    : loc.approve,
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'add_translation',
                          child: Row(
                            children: [
                              const Icon(Icons.translate),
                              const SizedBox(width: 8),
                              Text(loc.addTranslation),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) async {
                        switch (value) {
                          case 'view':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    KhutbahDetailsScreen(khutbahId: khutbah.id),
                              ),
                            );
                            break;
                          case 'edit':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    EditKhutbahScreen(khutbah: khutbah),
                              ),
                            );
                            break;
                          case 'toggle_approval':
                            await _firestoreService.updateApprovalStatus(
                              khutbah.id,
                              !khutbah.isApproved,
                            );
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    khutbah.isApproved
                                        ? loc.khutbahUnapproved
                                        : loc.khutbahApproved,
                                  ),
                                ),
                              );
                            }
                            break;
                          case 'add_translation':
                            _showAddTranslationDialog(context, khutbah);
                            break;
                        }
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showAddTranslationDialog(BuildContext context, KhutbahModel khutbah) {
    final loc = AppLocalizations.of(context)!;

    final titleController = TextEditingController();
    final textController = TextEditingController();
    String? selectedLanguage;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(loc.addTranslation),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: loc.language,
                  border: const OutlineInputBorder(),
                ),
                items: LanguageConstants.supportedLanguages
                    .where((lang) => lang != 'ar')
                    .map((code) {
                      return DropdownMenuItem(
                        value: code,
                        child: Text(LanguageConstants.getLanguageName(code)),
                      );
                    })
                    .toList(),
                onChanged: (value) {
                  selectedLanguage = value;
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: loc.translatedTitle,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: textController,
                decoration: InputDecoration(
                  labelText: loc.translatedText,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 5,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(loc.cancel),
          ),
          TextButton(
            onPressed: () async {
              if (selectedLanguage != null &&
                  titleController.text.isNotEmpty &&
                  textController.text.isNotEmpty) {
                final firestoreService = FirestoreService();
                await firestoreService.addTranslation(
                  khutbah.id,
                  selectedLanguage!,
                  titleController.text.trim(),
                  textController.text.trim(),
                );
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(loc.translationAddedSuccessfully)),
                  );
                }
              }
            },
            child: Text(loc.add),
          ),
        ],
      ),
    );
  }
}
