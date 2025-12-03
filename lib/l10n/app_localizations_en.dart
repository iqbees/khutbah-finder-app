// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Khutbah Finder';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get preferredLanguage => 'Preferred Language';

  @override
  String get dontHaveAccount => 'Don\'t have an account? Register';

  @override
  String get alreadyHaveAccount => 'Already have an account? Login';

  @override
  String get home => 'Home';

  @override
  String get browse => 'Browse';

  @override
  String get search => 'Search';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get signOut => 'Sign Out';

  @override
  String get account => 'Account';

  @override
  String get about => 'About';

  @override
  String get offlineData => 'Offline Data';

  @override
  String get manageCachedKhutbahs => 'Manage cached khutbahs and audio';

  @override
  String get clearAudioCache => 'Clear Audio Cache';

  @override
  String get removeCachedTTS => 'Remove cached TTS audio files';

  @override
  String get speaker => 'Speaker';

  @override
  String get mosque => 'Mosque';

  @override
  String get date => 'Date';

  @override
  String get title => 'Title';

  @override
  String get text => 'Text';

  @override
  String get arabicText => 'Arabic Text';

  @override
  String get translation => 'Translation';

  @override
  String get availableTranslations => 'Available Translations';

  @override
  String get playTTS => 'Play TTS';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get stop => 'Stop';

  @override
  String get generateSummary => 'Generate Summary';

  @override
  String get aiSummary => 'AI Summary';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get share => 'Share';

  @override
  String get noKhutbahsAvailable => 'No khutbahs available';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get enterSearchQuery => 'Enter a search query';

  @override
  String get searchByKeywords => 'Search by keywords, speaker, or date...';

  @override
  String get allMosques => 'All Mosques';

  @override
  String get allSpeakers => 'All Speakers';

  @override
  String get selectDate => 'Select Date';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get adminPanel => 'Admin Panel';

  @override
  String get addKhutbah => 'Add Khutbah';

  @override
  String get uploadNewKhutbah => 'Upload new khutbah';

  @override
  String get manageKhutbahs => 'Manage Khutbahs';

  @override
  String get editAndApprove => 'Edit and approve';

  @override
  String get rebuildIndex => 'Rebuild Index';

  @override
  String get updateSearchIndex => 'Update search index';

  @override
  String get approveImmediately => 'Approve immediately';

  @override
  String get ifEnabledVisible =>
      'If enabled, this khutbah will be visible to users';

  @override
  String get addKhutbahTitle => 'Add Khutbah';

  @override
  String get editKhutbah => 'Edit Khutbah';

  @override
  String get titleArabic => 'Title (Arabic)';

  @override
  String get textArabic => 'Text (Arabic)';

  @override
  String get approved => 'Approved';

  @override
  String get pending => 'Pending';

  @override
  String get view => 'View';

  @override
  String get edit => 'Edit';

  @override
  String get unapprove => 'Unapprove';

  @override
  String get addTranslation => 'Add Translation';

  @override
  String get translatedTitle => 'Translated Title';

  @override
  String get translatedText => 'Translated Text';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get update => 'Update';

  @override
  String get khutbahAdded => 'Khutbah added successfully';

  @override
  String get khutbahUpdated => 'Khutbah updated successfully';

  @override
  String get translationAdded => 'Translation added successfully';

  @override
  String get indexRebuilt => 'Search index rebuilt successfully';

  @override
  String get failedToAdd => 'Failed to add khutbah';

  @override
  String get failedToUpdate => 'Failed to update khutbah';

  @override
  String get failedToRebuild => 'Failed to rebuild index';

  @override
  String get relevance => 'Relevance';

  @override
  String youHaveKhutbahs(int count) {
    return 'You have $count khutbahs saved for offline access.';
  }

  @override
  String get clearAll => 'Clear All';

  @override
  String get close => 'Close';

  @override
  String get thisWillRemove =>
      'This will remove all cached TTS audio files. You will need to download them again when playing.';

  @override
  String get audioCacheCleared => 'Audio cache cleared';

  @override
  String get offlineDataCleared => 'Offline data cleared';

  @override
  String get version => 'Khutbah Finder v1.0.0';

  @override
  String get loginFailed => 'Login failed';

  @override
  String get enterEmail => 'Please enter your email';

  @override
  String get enterValidEmail => 'Please enter a valid email';

  @override
  String get enterPassword => 'Please enter your password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get registrationFailed => 'Registration failed';

  @override
  String get confirmPasswordPrompt => 'Please confirm your password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get browseKhutbahs => 'Browse Khutbahs';

  @override
  String get downloadAudio => 'Download Audio';

  @override
  String get downloadingAudio => 'Downloading audio...';

  @override
  String get failedToDownloadAudio => 'Failed to download audio';

  @override
  String get savedKhutbahs => 'Saved Khutbahs';

  @override
  String get noSavedKhutbahs => 'No saved khutbahs';

  @override
  String get saveForOffline => 'Save for Offline';

  @override
  String get removeFromOffline => 'Remove from Offline';

  @override
  String get saved => 'Saved';

  @override
  String get savingForOffline => 'Saving for offline...';

  @override
  String get failedToGenerateSummary => 'Failed to generate summary';

  @override
  String get failedToPlayAudio => 'Failed to play audio';

  @override
  String get khutbahDetails => 'Khutbah Details';

  @override
  String get khutbahNotFound => 'Khutbah not found';

  @override
  String get pleaseSelectDate => 'Please select a date';

  @override
  String get khutbahAddedSuccessfully => 'Khutbah added successfully';

  @override
  String get failedToAddKhutbah => 'Failed to add khutbah';

  @override
  String get pleaseEnterTitle => 'Please enter a title';

  @override
  String get pleaseEnterKhutbahText => 'Please enter the khutbah text';

  @override
  String get pleaseEnterSpeakerName => 'Please enter the speaker name';

  @override
  String get pleaseEnterMosqueName => 'Please enter the mosque name';

  @override
  String get approveImmediatelySubtitle => 'Approve this khutbah immediately';

  @override
  String get searchIndexRebuiltSuccessfully =>
      'Search index rebuilt successfully';

  @override
  String get failedToRebuildIndex => 'Failed to rebuild index';

  @override
  String get khutbahUpdatedSuccessfully => 'Khutbah updated successfully';

  @override
  String get failedToUpdateKhutbah => 'Failed to update khutbah';

  @override
  String get approvedSubtitle => 'Is this khutbah approved?';

  @override
  String get updateKhutbah => 'Update Khutbah';

  @override
  String get approvedOnly => 'Approved Only';

  @override
  String get error => 'Error';

  @override
  String get noKhutbahsFound => 'No khutbahs found';

  @override
  String get status => 'Status';

  @override
  String get approve => 'Approve';

  @override
  String get khutbahUnapproved => 'Khutbah unapproved';

  @override
  String get khutbahApproved => 'Khutbah approved';

  @override
  String get translationAddedSuccessfully => 'Translation added successfully';

  @override
  String get play => 'Play';

  @override
  String get loginToViewBookmarks => 'Please login to view bookmarks';

  @override
  String get noBookmarks => 'No bookmarks yet';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get offline => 'Offline';
}
