import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';
import '../../services/firestore_service.dart';
import '../../models/khutbah_model.dart';
import '../../l10n/app_localizations.dart';

class EditKhutbahScreen extends StatefulWidget {
  final KhutbahModel khutbah;

  const EditKhutbahScreen({
    super.key,
    required this.khutbah,
  });

  @override
  State<EditKhutbahScreen> createState() => _EditKhutbahScreenState();
}

class _EditKhutbahScreenState extends State<EditKhutbahScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _textController;
  late TextEditingController _speakerController;
  late TextEditingController _mosqueController;
  late DateTime _selectedDate;
  late bool _isApproved;
  final FirestoreService _firestoreService = FirestoreService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.khutbah.title);
    _textController = TextEditingController(text: widget.khutbah.text);
    _speakerController = TextEditingController(text: widget.khutbah.speaker);
    _mosqueController = TextEditingController(text: widget.khutbah.mosque);
    _selectedDate = widget.khutbah.date;
    _isApproved = widget.khutbah.isApproved;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _textController.dispose();
    _speakerController.dispose();
    _mosqueController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _submit() async {
    final loc = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final updatedKhutbah = widget.khutbah.copyWith(
        title: _titleController.text.trim(),
        text: _textController.text.trim(),
        mosque: _mosqueController.text.trim(),
        date: _selectedDate,
        speaker: _speakerController.text.trim(),
        isApproved: _isApproved,
      );

      await _firestoreService.updateKhutbah(updatedKhutbah);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.khutbahUpdatedSuccessfully),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.failedToUpdateKhutbah}: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final isRTL = languageProvider.isRTL();
    final loc = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(loc.editKhutbah),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: loc.titleArabic,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterTitle;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _textController,
                  decoration: InputDecoration(
                    labelText: loc.textArabic,
                    border: const OutlineInputBorder(),
                  ),
                  maxLines: 10,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterKhutbahText;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _speakerController,
                  decoration: InputDecoration(
                    labelText: loc.speaker,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterSpeakerName;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _mosqueController,
                  decoration: InputDecoration(
                    labelText: loc.mosque,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.pleaseEnterMosqueName;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => _selectDate(context),
                  icon: const Icon(Icons.calendar_today),
                  label: Text(_selectedDate.toString().split(' ')[0]),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: Text(loc.approved),
                  subtitle: Text(loc.approvedSubtitle),
                  value: _isApproved,
                  onChanged: (value) {
                    setState(() {
                      _isApproved = value;
                    });
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(loc.updateKhutbah),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
