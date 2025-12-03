// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Hutbe Bulucu';

  @override
  String get login => 'Giriş Yap';

  @override
  String get register => 'Kayıt Ol';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get confirmPassword => 'Şifreyi Onayla';

  @override
  String get preferredLanguage => 'Tercih Edilen Dil';

  @override
  String get dontHaveAccount => 'Hesabınız yok mu? Kayıt Ol';

  @override
  String get alreadyHaveAccount => 'Zaten hesabınız var mı? Giriş Yap';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get browse => 'Gözat';

  @override
  String get search => 'Ara';

  @override
  String get settings => 'Ayarlar';

  @override
  String get language => 'Dil';

  @override
  String get signOut => 'Çıkış Yap';

  @override
  String get account => 'Hesap';

  @override
  String get about => 'Hakkında';

  @override
  String get offlineData => 'Çevrimdışı Veri';

  @override
  String get manageCachedKhutbahs =>
      'Önbelleğe alınmış hutbeleri ve sesleri yönet';

  @override
  String get clearAudioCache => 'Ses Önbelleğini Temizle';

  @override
  String get removeCachedTTS => 'Önbelleğe alınmış TTS ses dosyalarını kaldır';

  @override
  String get speaker => 'Hatip';

  @override
  String get mosque => 'Cami';

  @override
  String get date => 'Tarih';

  @override
  String get title => 'Başlık';

  @override
  String get text => 'Metin';

  @override
  String get arabicText => 'Arapça Metin';

  @override
  String get translation => 'Çeviri';

  @override
  String get availableTranslations => 'Mevcut Çeviriler';

  @override
  String get playTTS => 'TTS Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get resume => 'Devam Et';

  @override
  String get stop => 'Durdur';

  @override
  String get generateSummary => 'Özet Oluştur';

  @override
  String get aiSummary => 'AI Özeti';

  @override
  String get bookmark => 'Yer İşareti';

  @override
  String get share => 'Paylaş';

  @override
  String get noKhutbahsAvailable => 'Hutbe mevcut değil';

  @override
  String get noResultsFound => 'Sonuç bulunamadı';

  @override
  String get enterSearchQuery => 'Arama sorgusu girin';

  @override
  String get searchByKeywords =>
      'Anahtar kelimeler, hatip veya tarihe göre ara...';

  @override
  String get allMosques => 'Tüm Camiler';

  @override
  String get allSpeakers => 'Tüm Hatipler';

  @override
  String get selectDate => 'Tarih Seç';

  @override
  String get clearFilters => 'Filtreleri Temizle';

  @override
  String get adminPanel => 'Yönetici Paneli';

  @override
  String get addKhutbah => 'Hutbe Ekle';

  @override
  String get uploadNewKhutbah => 'Yeni hutbe yükle';

  @override
  String get manageKhutbahs => 'Hutbeleri Yönet';

  @override
  String get editAndApprove => 'Düzenle ve onayla';

  @override
  String get rebuildIndex => 'Dizini Yeniden Oluştur';

  @override
  String get updateSearchIndex => 'Arama dizinini güncelle';

  @override
  String get approveImmediately => 'Hemen onayla';

  @override
  String get ifEnabledVisible =>
      'Etkinleştirilirse, bu hutbe kullanıcılara görünür olacaktır';

  @override
  String get addKhutbahTitle => 'Hutbe Ekle';

  @override
  String get editKhutbah => 'Hutbeyi Düzenle';

  @override
  String get titleArabic => 'Başlık (Arapça)';

  @override
  String get textArabic => 'Metin (Arapça)';

  @override
  String get approved => 'Onaylandı';

  @override
  String get pending => 'Beklemede';

  @override
  String get view => 'Görüntüle';

  @override
  String get edit => 'Düzenle';

  @override
  String get unapprove => 'Onayı Kaldır';

  @override
  String get addTranslation => 'Çeviri Ekle';

  @override
  String get translatedTitle => 'Çevrilmiş Başlık';

  @override
  String get translatedText => 'Çevrilmiş Metin';

  @override
  String get cancel => 'İptal';

  @override
  String get add => 'Ekle';

  @override
  String get update => 'Güncelle';

  @override
  String get khutbahAdded => 'Hutbe başarıyla eklendi';

  @override
  String get khutbahUpdated => 'Hutbe başarıyla güncellendi';

  @override
  String get translationAdded => 'Çeviri başarıyla eklendi';

  @override
  String get indexRebuilt => 'Arama dizini başarıyla yeniden oluşturuldu';

  @override
  String get failedToAdd => 'Hutbe eklenemedi';

  @override
  String get failedToUpdate => 'Hutbe güncellenemedi';

  @override
  String get failedToRebuild => 'Dizin yeniden oluşturulamadı';

  @override
  String get relevance => 'İlgililik';

  @override
  String youHaveKhutbahs(int count) {
    return 'Çevrimdışı erişim için $count hutbe kaydedilmiş.';
  }

  @override
  String get clearAll => 'Tümünü Temizle';

  @override
  String get close => 'Kapat';

  @override
  String get thisWillRemove =>
      'Bu, tüm önbelleğe alınmış TTS ses dosyalarını kaldıracaktır. Oynatırken bunları tekrar indirmeniz gerekecektir.';

  @override
  String get audioCacheCleared => 'Ses önbelleği temizlendi';

  @override
  String get offlineDataCleared => 'Çevrimdışı veri temizlendi';

  @override
  String get version => 'Hutbe Bulucu v1.0.0';

  @override
  String get loginFailed => 'Giriş başarısız';

  @override
  String get enterEmail => 'Lütfen e-posta adresinizi girin';

  @override
  String get enterValidEmail => 'Lütfen geçerli bir e-posta adresi girin';

  @override
  String get enterPassword => 'Lütfen şifrenizi girin';

  @override
  String get passwordMinLength => 'Şifre en az 6 karakter olmalıdır';

  @override
  String get registrationFailed => 'Kayıt başarısız';

  @override
  String get confirmPasswordPrompt => 'Lütfen şifrenizi onaylayın';

  @override
  String get passwordsDoNotMatch => 'Şifreler eşleşmiyor';

  @override
  String get browseKhutbahs => 'Hutbeleri Gözat';

  @override
  String get downloadAudio => 'Sesi İndir';

  @override
  String get downloadingAudio => 'Ses indiriliyor...';

  @override
  String get failedToDownloadAudio => 'Ses indirilemedi';

  @override
  String get savedKhutbahs => 'Kaydedilmiş Hutbeler';

  @override
  String get noSavedKhutbahs => 'Kaydedilmiş hutbe yok';

  @override
  String get saveForOffline => 'Çevrimdışı için kaydet';

  @override
  String get removeFromOffline => 'Çevrimdışından kaldır';

  @override
  String get saved => 'Kaydedildi';

  @override
  String get savingForOffline => 'Çevrimdışı için kaydediliyor...';

  @override
  String get failedToGenerateSummary => 'Özet oluşturulamadı';

  @override
  String get failedToPlayAudio => 'Ses çalınamadı';

  @override
  String get khutbahDetails => 'Hutbe Detayları';

  @override
  String get khutbahNotFound => 'Hutbe bulunamadı';

  @override
  String get pleaseSelectDate => 'Lütfen bir tarih seçin';

  @override
  String get khutbahAddedSuccessfully => 'Hutbe başarıyla eklendi';

  @override
  String get failedToAddKhutbah => 'Hutbe eklenemedi';

  @override
  String get pleaseEnterTitle => 'Lütfen bir başlık girin';

  @override
  String get pleaseEnterKhutbahText => 'Lütfen hutbe metnini girin';

  @override
  String get pleaseEnterSpeakerName => 'Lütfen hatip adını girin';

  @override
  String get pleaseEnterMosqueName => 'Lütfen cami adını girin';

  @override
  String get approveImmediatelySubtitle => 'Bu hutbeyi hemen onaylayın';

  @override
  String get searchIndexRebuiltSuccessfully =>
      'Arama dizini başarıyla yeniden oluşturuldu';

  @override
  String get failedToRebuildIndex => 'Dizin yeniden oluşturulamadı';

  @override
  String get khutbahUpdatedSuccessfully => 'Hutbe başarıyla güncellendi';

  @override
  String get failedToUpdateKhutbah => 'Hutbe güncellenemedi';

  @override
  String get approvedSubtitle => 'Bu hutbe onaylandı mı?';

  @override
  String get updateKhutbah => 'Hutbeyi Güncelle';

  @override
  String get approvedOnly => 'Sadece Onaylanmış';

  @override
  String get error => 'Hata';

  @override
  String get noKhutbahsFound => 'Hutbe bulunamadı';

  @override
  String get status => 'Durum';

  @override
  String get approve => 'Onayla';

  @override
  String get khutbahUnapproved => 'Hutbe onaylanmadı';

  @override
  String get khutbahApproved => 'Hutbe onaylandı';

  @override
  String get translationAddedSuccessfully => 'Çeviri başarıyla eklendi';

  @override
  String get play => 'Oynat';

  @override
  String get loginToViewBookmarks =>
      'Yer imlerini görmek için lütfen giriş yapın';

  @override
  String get noBookmarks => 'Henüz yer imi yok';

  @override
  String get bookmarks => 'Yer İmleri';

  @override
  String get offline => 'Çevrimdışı';
}
