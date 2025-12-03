// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Chercheur de Khutbah';

  @override
  String get login => 'Connexion';

  @override
  String get register => 'S\'inscrire';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get preferredLanguage => 'Langue préférée';

  @override
  String get dontHaveAccount => 'Pas de compte ? S\'inscrire';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ? Connexion';

  @override
  String get home => 'Accueil';

  @override
  String get browse => 'Parcourir';

  @override
  String get search => 'Rechercher';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get signOut => 'Déconnexion';

  @override
  String get account => 'Compte';

  @override
  String get about => 'À propos';

  @override
  String get offlineData => 'Données hors ligne';

  @override
  String get manageCachedKhutbahs => 'Gérer les khutbahs et audios en cache';

  @override
  String get clearAudioCache => 'Effacer le cache audio';

  @override
  String get removeCachedTTS => 'Supprimer les fichiers audio TTS en cache';

  @override
  String get speaker => 'Orateur';

  @override
  String get mosque => 'Mosquée';

  @override
  String get date => 'Date';

  @override
  String get title => 'Titre';

  @override
  String get text => 'Texte';

  @override
  String get arabicText => 'Texte arabe';

  @override
  String get translation => 'Traduction';

  @override
  String get availableTranslations => 'Traductions disponibles';

  @override
  String get playTTS => 'Lire TTS';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Reprendre';

  @override
  String get stop => 'Arrêter';

  @override
  String get generateSummary => 'Générer un résumé';

  @override
  String get aiSummary => 'Résumé IA';

  @override
  String get bookmark => 'Signet';

  @override
  String get share => 'Partager';

  @override
  String get noKhutbahsAvailable => 'Aucune khutbah disponible';

  @override
  String get noResultsFound => 'Aucun résultat trouvé';

  @override
  String get enterSearchQuery => 'Entrez une requête de recherche';

  @override
  String get searchByKeywords => 'Rechercher par mots-clés, orateur ou date...';

  @override
  String get allMosques => 'Toutes les mosquées';

  @override
  String get allSpeakers => 'Tous les orateurs';

  @override
  String get selectDate => 'Sélectionner la date';

  @override
  String get clearFilters => 'Effacer les filtres';

  @override
  String get adminPanel => 'Panneau d\'administration';

  @override
  String get addKhutbah => 'Ajouter une khutbah';

  @override
  String get uploadNewKhutbah => 'Télécharger une nouvelle khutbah';

  @override
  String get manageKhutbahs => 'Gérer les khutbahs';

  @override
  String get editAndApprove => 'Modifier et approuver';

  @override
  String get rebuildIndex => 'Reconstruire l\'index';

  @override
  String get updateSearchIndex => 'Mettre à jour l\'index de recherche';

  @override
  String get approveImmediately => 'Approuver immédiatement';

  @override
  String get ifEnabledVisible =>
      'Si activé, cette khutbah sera visible pour les utilisateurs';

  @override
  String get addKhutbahTitle => 'Ajouter une khutbah';

  @override
  String get editKhutbah => 'Modifier la khutbah';

  @override
  String get titleArabic => 'Titre (arabe)';

  @override
  String get textArabic => 'Texte (arabe)';

  @override
  String get approved => 'Approuvé';

  @override
  String get pending => 'En attente';

  @override
  String get view => 'Voir';

  @override
  String get edit => 'Modifier';

  @override
  String get unapprove => 'Désapprouver';

  @override
  String get addTranslation => 'Ajouter une traduction';

  @override
  String get translatedTitle => 'Titre traduit';

  @override
  String get translatedText => 'Texte traduit';

  @override
  String get cancel => 'Annuler';

  @override
  String get add => 'Ajouter';

  @override
  String get update => 'Mettre à jour';

  @override
  String get khutbahAdded => 'Khutbah ajoutée avec succès';

  @override
  String get khutbahUpdated => 'Khutbah mise à jour avec succès';

  @override
  String get translationAdded => 'Traduction ajoutée avec succès';

  @override
  String get indexRebuilt => 'Index de recherche reconstruit avec succès';

  @override
  String get failedToAdd => 'Échec de l\'ajout de la khutbah';

  @override
  String get failedToUpdate => 'Échec de la mise à jour de la khutbah';

  @override
  String get failedToRebuild => 'Échec de la reconstruction de l\'index';

  @override
  String get relevance => 'Pertinence';

  @override
  String youHaveKhutbahs(int count) {
    return 'Vous avez $count khutbahs enregistrées pour un accès hors ligne.';
  }

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get close => 'Fermer';

  @override
  String get thisWillRemove =>
      'Cela supprimera tous les fichiers audio TTS en cache. Vous devrez les télécharger à nouveau lors de la lecture.';

  @override
  String get audioCacheCleared => 'Cache audio effacé';

  @override
  String get offlineDataCleared => 'Données hors ligne effacées';

  @override
  String get version => 'Chercheur de Khutbah v1.0.0';

  @override
  String get loginFailed => 'Échec de la connexion';

  @override
  String get enterEmail => 'Veuillez entrer votre e-mail';

  @override
  String get enterValidEmail => 'Veuillez entrer un e-mail valide';

  @override
  String get enterPassword => 'Veuillez entrer votre mot de passe';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get registrationFailed => 'Échec de l\'inscription';

  @override
  String get confirmPasswordPrompt => 'Veuillez confirmer votre mot de passe';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get browseKhutbahs => 'Parcourir les khutbahs';

  @override
  String get downloadAudio => 'Télécharger l\'audio';

  @override
  String get downloadingAudio => 'Téléchargement de l\'audio...';

  @override
  String get failedToDownloadAudio => 'Échec du téléchargement de l\'audio';

  @override
  String get savedKhutbahs => 'Khutbahs sauvegardées';

  @override
  String get noSavedKhutbahs => 'Aucune khutbah sauvegardée';

  @override
  String get saveForOffline => 'Sauvegarder pour hors ligne';

  @override
  String get removeFromOffline => 'Supprimer du hors ligne';

  @override
  String get saved => 'Sauvegardé';

  @override
  String get savingForOffline => 'Sauvegarde pour hors ligne...';

  @override
  String get failedToGenerateSummary => 'Échec de la génération du résumé';

  @override
  String get failedToPlayAudio => 'Échec de la lecture audio';

  @override
  String get khutbahDetails => 'Détails de la khutbah';

  @override
  String get khutbahNotFound => 'Khutbah introuvable';

  @override
  String get pleaseSelectDate => 'Veuillez sélectionner une date';

  @override
  String get khutbahAddedSuccessfully => 'Khutbah ajoutée avec succès';

  @override
  String get failedToAddKhutbah => 'Échec de l\'ajout de la khutbah';

  @override
  String get pleaseEnterTitle => 'Veuillez entrer un titre';

  @override
  String get pleaseEnterKhutbahText => 'Veuillez entrer le texte de la khutbah';

  @override
  String get pleaseEnterSpeakerName => 'Veuillez entrer le nom de l\'orateur';

  @override
  String get pleaseEnterMosqueName => 'Veuillez entrer le nom de la mosquée';

  @override
  String get approveImmediatelySubtitle =>
      'Approuver cette khutbah immédiatement';

  @override
  String get searchIndexRebuiltSuccessfully =>
      'Index de recherche reconstruit avec succès';

  @override
  String get failedToRebuildIndex => 'Échec de la reconstruction de l\'index';

  @override
  String get khutbahUpdatedSuccessfully => 'Khutbah mise à jour avec succès';

  @override
  String get failedToUpdateKhutbah => 'Échec de la mise à jour de la khutbah';

  @override
  String get approvedSubtitle => 'Cette khutbah est-elle approuvée ?';

  @override
  String get updateKhutbah => 'Mettre à jour la khutbah';

  @override
  String get approvedOnly => 'Seulement approuvé';

  @override
  String get error => 'Erreur';

  @override
  String get noKhutbahsFound => 'Aucune khutbah trouvée';

  @override
  String get status => 'Statut';

  @override
  String get approve => 'Approuver';

  @override
  String get khutbahUnapproved => 'Khutbah non approuvée';

  @override
  String get khutbahApproved => 'Khutbah approuvée';

  @override
  String get translationAddedSuccessfully => 'Traduction ajoutée avec succès';

  @override
  String get play => 'Lire';

  @override
  String get loginToViewBookmarks =>
      'Veuillez vous connecter pour voir les favoris';

  @override
  String get noBookmarks => 'Aucun favori pour le moment';

  @override
  String get bookmarks => 'Favoris';

  @override
  String get offline => 'Hors ligne';
}
