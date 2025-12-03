import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/khutbah_provider.dart';
import '../../providers/language_provider.dart';
import '../../services/firestore_service.dart';
import '../details/khutbah_details_screen.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  String? _selectedMosque;
  String? _selectedSpeaker;
  DateTime? _selectedDate;
  List<String> _mosques = [];
  List<String> _speakers = [];

  @override
  void initState() {
    super.initState();
    _loadFilters();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadKhutbahs());
  }

  Future<void> _loadFilters() async {
    final mosques = await _firestoreService.getMosques();
    final speakers = await _firestoreService.getSpeakers();
    setState(() {
      _mosques = mosques;
      _speakers = speakers;
    });
  }

  void _loadKhutbahs() {
    context.read<KhutbahProvider>().loadKhutbahs(
      mosque: _selectedMosque,
      speaker: _selectedSpeaker,
      startDate: _selectedDate,
      endDate: _selectedDate != null
          ? DateTime(
              _selectedDate!.year,
              _selectedDate!.month,
              _selectedDate!.day,
              23,
              59,
              59,
            )
          : null,
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
      _loadKhutbahs();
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
        appBar: AppBar(title: Text(l10n.browseKhutbahs)),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.grey[200],
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _selectedMosque,
                    decoration: InputDecoration(
                      labelText: l10n.mosque,
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: [
                      DropdownMenuItem<String>(
                        value: null,
                        child: Text(l10n.allMosques),
                      ),
                      ..._mosques.map(
                        (mosque) => DropdownMenuItem(
                          value: mosque,
                          child: Text(mosque),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedMosque = value);
                      _loadKhutbahs();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _selectedSpeaker,
                    decoration: InputDecoration(
                      labelText: l10n.speaker,
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: [
                      DropdownMenuItem<String>(
                        value: null,
                        child: Text(l10n.allSpeakers),
                      ),
                      ..._speakers.map(
                        (speaker) => DropdownMenuItem(
                          value: speaker,
                          child: Text(speaker),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedSpeaker = value);
                      _loadKhutbahs();
                    },
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _selectDate(context),
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      _selectedDate == null
                          ? l10n.selectDate
                          : _selectedDate!.toString().split(' ')[0],
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_selectedMosque != null ||
                      _selectedSpeaker != null ||
                      _selectedDate != null)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedMosque = null;
                          _selectedSpeaker = null;
                          _selectedDate = null;
                        });
                        context.read<KhutbahProvider>().clearFilters();
                        _loadKhutbahs();
                      },
                      child: Text(l10n.clearFilters),
                    ),
                ],
              ),
            ),
            Expanded(
              child: khutbahProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : khutbahProvider.khutbahs.isEmpty
                  ? Center(child: Text(l10n.noKhutbahsFound))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: khutbahProvider.khutbahs.length,
                      itemBuilder: (context, index) {
                        final khutbah = khutbahProvider.khutbahs[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(
                              khutbah.getTitle(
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
