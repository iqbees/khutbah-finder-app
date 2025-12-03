import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_ps.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('fa'),
    Locale('fr'),
    Locale('ha'),
    Locale('id'),
    Locale('ms'),
    Locale('ps'),
    Locale('tr'),
    Locale('ur'),
  ];

  /// The application title
  ///
  /// In en, this message translates to:
  /// **'Khutbah Finder'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @preferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred Language'**
  String get preferredLanguage;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get alreadyHaveAccount;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @browse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @offlineData.
  ///
  /// In en, this message translates to:
  /// **'Offline Data'**
  String get offlineData;

  /// No description provided for @manageCachedKhutbahs.
  ///
  /// In en, this message translates to:
  /// **'Manage cached khutbahs and audio'**
  String get manageCachedKhutbahs;

  /// No description provided for @clearAudioCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Audio Cache'**
  String get clearAudioCache;

  /// No description provided for @removeCachedTTS.
  ///
  /// In en, this message translates to:
  /// **'Remove cached TTS audio files'**
  String get removeCachedTTS;

  /// No description provided for @speaker.
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get speaker;

  /// No description provided for @mosque.
  ///
  /// In en, this message translates to:
  /// **'Mosque'**
  String get mosque;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get text;

  /// No description provided for @arabicText.
  ///
  /// In en, this message translates to:
  /// **'Arabic Text'**
  String get arabicText;

  /// No description provided for @translation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translation;

  /// No description provided for @availableTranslations.
  ///
  /// In en, this message translates to:
  /// **'Available Translations'**
  String get availableTranslations;

  /// No description provided for @playTTS.
  ///
  /// In en, this message translates to:
  /// **'Play TTS'**
  String get playTTS;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @generateSummary.
  ///
  /// In en, this message translates to:
  /// **'Generate Summary'**
  String get generateSummary;

  /// No description provided for @aiSummary.
  ///
  /// In en, this message translates to:
  /// **'AI Summary'**
  String get aiSummary;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @noKhutbahsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No khutbahs available'**
  String get noKhutbahsAvailable;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @enterSearchQuery.
  ///
  /// In en, this message translates to:
  /// **'Enter a search query'**
  String get enterSearchQuery;

  /// No description provided for @searchByKeywords.
  ///
  /// In en, this message translates to:
  /// **'Search by keywords, speaker, or date...'**
  String get searchByKeywords;

  /// No description provided for @allMosques.
  ///
  /// In en, this message translates to:
  /// **'All Mosques'**
  String get allMosques;

  /// No description provided for @allSpeakers.
  ///
  /// In en, this message translates to:
  /// **'All Speakers'**
  String get allSpeakers;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @adminPanel.
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get adminPanel;

  /// No description provided for @addKhutbah.
  ///
  /// In en, this message translates to:
  /// **'Add Khutbah'**
  String get addKhutbah;

  /// No description provided for @uploadNewKhutbah.
  ///
  /// In en, this message translates to:
  /// **'Upload new khutbah'**
  String get uploadNewKhutbah;

  /// No description provided for @manageKhutbahs.
  ///
  /// In en, this message translates to:
  /// **'Manage Khutbahs'**
  String get manageKhutbahs;

  /// No description provided for @editAndApprove.
  ///
  /// In en, this message translates to:
  /// **'Edit and approve'**
  String get editAndApprove;

  /// No description provided for @rebuildIndex.
  ///
  /// In en, this message translates to:
  /// **'Rebuild Index'**
  String get rebuildIndex;

  /// No description provided for @updateSearchIndex.
  ///
  /// In en, this message translates to:
  /// **'Update search index'**
  String get updateSearchIndex;

  /// No description provided for @approveImmediately.
  ///
  /// In en, this message translates to:
  /// **'Approve immediately'**
  String get approveImmediately;

  /// No description provided for @ifEnabledVisible.
  ///
  /// In en, this message translates to:
  /// **'If enabled, this khutbah will be visible to users'**
  String get ifEnabledVisible;

  /// No description provided for @addKhutbahTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Khutbah'**
  String get addKhutbahTitle;

  /// No description provided for @editKhutbah.
  ///
  /// In en, this message translates to:
  /// **'Edit Khutbah'**
  String get editKhutbah;

  /// No description provided for @titleArabic.
  ///
  /// In en, this message translates to:
  /// **'Title (Arabic)'**
  String get titleArabic;

  /// No description provided for @textArabic.
  ///
  /// In en, this message translates to:
  /// **'Text (Arabic)'**
  String get textArabic;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @unapprove.
  ///
  /// In en, this message translates to:
  /// **'Unapprove'**
  String get unapprove;

  /// No description provided for @addTranslation.
  ///
  /// In en, this message translates to:
  /// **'Add Translation'**
  String get addTranslation;

  /// No description provided for @translatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Translated Title'**
  String get translatedTitle;

  /// No description provided for @translatedText.
  ///
  /// In en, this message translates to:
  /// **'Translated Text'**
  String get translatedText;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @khutbahAdded.
  ///
  /// In en, this message translates to:
  /// **'Khutbah added successfully'**
  String get khutbahAdded;

  /// No description provided for @khutbahUpdated.
  ///
  /// In en, this message translates to:
  /// **'Khutbah updated successfully'**
  String get khutbahUpdated;

  /// No description provided for @translationAdded.
  ///
  /// In en, this message translates to:
  /// **'Translation added successfully'**
  String get translationAdded;

  /// No description provided for @indexRebuilt.
  ///
  /// In en, this message translates to:
  /// **'Search index rebuilt successfully'**
  String get indexRebuilt;

  /// No description provided for @failedToAdd.
  ///
  /// In en, this message translates to:
  /// **'Failed to add khutbah'**
  String get failedToAdd;

  /// No description provided for @failedToUpdate.
  ///
  /// In en, this message translates to:
  /// **'Failed to update khutbah'**
  String get failedToUpdate;

  /// No description provided for @failedToRebuild.
  ///
  /// In en, this message translates to:
  /// **'Failed to rebuild index'**
  String get failedToRebuild;

  /// No description provided for @relevance.
  ///
  /// In en, this message translates to:
  /// **'Relevance'**
  String get relevance;

  /// No description provided for @youHaveKhutbahs.
  ///
  /// In en, this message translates to:
  /// **'You have {count} khutbahs saved for offline access.'**
  String youHaveKhutbahs(int count);

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @thisWillRemove.
  ///
  /// In en, this message translates to:
  /// **'This will remove all cached TTS audio files. You will need to download them again when playing.'**
  String get thisWillRemove;

  /// No description provided for @audioCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Audio cache cleared'**
  String get audioCacheCleared;

  /// No description provided for @offlineDataCleared.
  ///
  /// In en, this message translates to:
  /// **'Offline data cleared'**
  String get offlineDataCleared;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Khutbah Finder v1.0.0'**
  String get version;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get enterEmail;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get enterValidEmail;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get enterPassword;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed'**
  String get registrationFailed;

  /// No description provided for @confirmPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get confirmPasswordPrompt;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @browseKhutbahs.
  ///
  /// In en, this message translates to:
  /// **'Browse Khutbahs'**
  String get browseKhutbahs;

  /// No description provided for @downloadAudio.
  ///
  /// In en, this message translates to:
  /// **'Download Audio'**
  String get downloadAudio;

  /// No description provided for @downloadingAudio.
  ///
  /// In en, this message translates to:
  /// **'Downloading audio...'**
  String get downloadingAudio;

  /// No description provided for @failedToDownloadAudio.
  ///
  /// In en, this message translates to:
  /// **'Failed to download audio'**
  String get failedToDownloadAudio;

  /// No description provided for @savedKhutbahs.
  ///
  /// In en, this message translates to:
  /// **'Saved Khutbahs'**
  String get savedKhutbahs;

  /// No description provided for @noSavedKhutbahs.
  ///
  /// In en, this message translates to:
  /// **'No saved khutbahs'**
  String get noSavedKhutbahs;

  /// No description provided for @saveForOffline.
  ///
  /// In en, this message translates to:
  /// **'Save for Offline'**
  String get saveForOffline;

  /// No description provided for @removeFromOffline.
  ///
  /// In en, this message translates to:
  /// **'Remove from Offline'**
  String get removeFromOffline;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savingForOffline.
  ///
  /// In en, this message translates to:
  /// **'Saving for offline...'**
  String get savingForOffline;

  /// No description provided for @failedToGenerateSummary.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate summary'**
  String get failedToGenerateSummary;

  /// No description provided for @failedToPlayAudio.
  ///
  /// In en, this message translates to:
  /// **'Failed to play audio'**
  String get failedToPlayAudio;

  /// No description provided for @khutbahDetails.
  ///
  /// In en, this message translates to:
  /// **'Khutbah Details'**
  String get khutbahDetails;

  /// No description provided for @khutbahNotFound.
  ///
  /// In en, this message translates to:
  /// **'Khutbah not found'**
  String get khutbahNotFound;

  /// No description provided for @pleaseSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Please select a date'**
  String get pleaseSelectDate;

  /// No description provided for @khutbahAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Khutbah added successfully'**
  String get khutbahAddedSuccessfully;

  /// No description provided for @failedToAddKhutbah.
  ///
  /// In en, this message translates to:
  /// **'Failed to add khutbah'**
  String get failedToAddKhutbah;

  /// No description provided for @pleaseEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get pleaseEnterTitle;

  /// No description provided for @pleaseEnterKhutbahText.
  ///
  /// In en, this message translates to:
  /// **'Please enter the khutbah text'**
  String get pleaseEnterKhutbahText;

  /// No description provided for @pleaseEnterSpeakerName.
  ///
  /// In en, this message translates to:
  /// **'Please enter the speaker name'**
  String get pleaseEnterSpeakerName;

  /// No description provided for @pleaseEnterMosqueName.
  ///
  /// In en, this message translates to:
  /// **'Please enter the mosque name'**
  String get pleaseEnterMosqueName;

  /// No description provided for @approveImmediatelySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Approve this khutbah immediately'**
  String get approveImmediatelySubtitle;

  /// No description provided for @searchIndexRebuiltSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Search index rebuilt successfully'**
  String get searchIndexRebuiltSuccessfully;

  /// No description provided for @failedToRebuildIndex.
  ///
  /// In en, this message translates to:
  /// **'Failed to rebuild index'**
  String get failedToRebuildIndex;

  /// No description provided for @khutbahUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Khutbah updated successfully'**
  String get khutbahUpdatedSuccessfully;

  /// No description provided for @failedToUpdateKhutbah.
  ///
  /// In en, this message translates to:
  /// **'Failed to update khutbah'**
  String get failedToUpdateKhutbah;

  /// No description provided for @approvedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Is this khutbah approved?'**
  String get approvedSubtitle;

  /// No description provided for @updateKhutbah.
  ///
  /// In en, this message translates to:
  /// **'Update Khutbah'**
  String get updateKhutbah;

  /// No description provided for @approvedOnly.
  ///
  /// In en, this message translates to:
  /// **'Approved Only'**
  String get approvedOnly;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @noKhutbahsFound.
  ///
  /// In en, this message translates to:
  /// **'No khutbahs found'**
  String get noKhutbahsFound;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @khutbahUnapproved.
  ///
  /// In en, this message translates to:
  /// **'Khutbah unapproved'**
  String get khutbahUnapproved;

  /// No description provided for @khutbahApproved.
  ///
  /// In en, this message translates to:
  /// **'Khutbah approved'**
  String get khutbahApproved;

  /// No description provided for @translationAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Translation added successfully'**
  String get translationAddedSuccessfully;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @loginToViewBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Please login to view bookmarks'**
  String get loginToViewBookmarks;

  /// No description provided for @noBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get noBookmarks;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'fa',
    'fr',
    'ha',
    'id',
    'ms',
    'ps',
    'tr',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'ha':
      return AppLocalizationsHa();
    case 'id':
      return AppLocalizationsId();
    case 'ms':
      return AppLocalizationsMs();
    case 'ps':
      return AppLocalizationsPs();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
