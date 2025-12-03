// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'باحث الخطبة';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'التسجيل';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get preferredLanguage => 'اللغة المفضلة';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟ سجل';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟ تسجيل الدخول';

  @override
  String get home => 'الرئيسية';

  @override
  String get browse => 'تصفح';

  @override
  String get search => 'بحث';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get account => 'الحساب';

  @override
  String get about => 'حول';

  @override
  String get offlineData => 'البيانات غير المتصلة';

  @override
  String get manageCachedKhutbahs => 'إدارة الخطب والملفات الصوتية المخزنة';

  @override
  String get clearAudioCache => 'مسح ذاكرة التخزين المؤقت للصوت';

  @override
  String get removeCachedTTS => 'إزالة ملفات TTS المخزنة مؤقتاً';

  @override
  String get speaker => 'الخطيب';

  @override
  String get mosque => 'المسجد';

  @override
  String get date => 'التاريخ';

  @override
  String get title => 'العنوان';

  @override
  String get text => 'النص';

  @override
  String get arabicText => 'النص العربي';

  @override
  String get translation => 'الترجمة';

  @override
  String get availableTranslations => 'الترجمات المتاحة';

  @override
  String get playTTS => 'تشغيل TTS';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get resume => 'استئناف';

  @override
  String get stop => 'إيقاف';

  @override
  String get generateSummary => 'إنشاء ملخص';

  @override
  String get aiSummary => 'ملخص الذكاء الاصطناعي';

  @override
  String get bookmark => 'إشارة مرجعية';

  @override
  String get share => 'مشاركة';

  @override
  String get noKhutbahsAvailable => 'لا توجد خطب متاحة';

  @override
  String get noResultsFound => 'لم يتم العثور على نتائج';

  @override
  String get enterSearchQuery => 'أدخل استعلام البحث';

  @override
  String get searchByKeywords =>
      'ابحث بالكلمات الرئيسية أو الخطيب أو التاريخ...';

  @override
  String get allMosques => 'جميع المساجد';

  @override
  String get allSpeakers => 'جميع الخطباء';

  @override
  String get selectDate => 'اختر التاريخ';

  @override
  String get clearFilters => 'مسح المرشحات';

  @override
  String get adminPanel => 'لوحة الإدارة';

  @override
  String get addKhutbah => 'إضافة خطبة';

  @override
  String get uploadNewKhutbah => 'رفع خطبة جديدة';

  @override
  String get manageKhutbahs => 'إدارة الخطب';

  @override
  String get editAndApprove => 'تعديل والموافقة';

  @override
  String get rebuildIndex => 'إعادة بناء الفهرس';

  @override
  String get updateSearchIndex => 'تحديث فهرس البحث';

  @override
  String get approveImmediately => 'الموافقة فوراً';

  @override
  String get ifEnabledVisible =>
      'إذا تم التمكين، ستكون هذه الخطبة مرئية للمستخدمين';

  @override
  String get addKhutbahTitle => 'إضافة خطبة';

  @override
  String get editKhutbah => 'تعديل الخطبة';

  @override
  String get titleArabic => 'العنوان (عربي)';

  @override
  String get textArabic => 'النص (عربي)';

  @override
  String get approved => 'موافق عليه';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get view => 'عرض';

  @override
  String get edit => 'تعديل';

  @override
  String get unapprove => 'إلغاء الموافقة';

  @override
  String get addTranslation => 'إضافة ترجمة';

  @override
  String get translatedTitle => 'العنوان المترجم';

  @override
  String get translatedText => 'النص المترجم';

  @override
  String get cancel => 'إلغاء';

  @override
  String get add => 'إضافة';

  @override
  String get update => 'تحديث';

  @override
  String get khutbahAdded => 'تمت إضافة الخطبة بنجاح';

  @override
  String get khutbahUpdated => 'تم تحديث الخطبة بنجاح';

  @override
  String get translationAdded => 'تمت إضافة الترجمة بنجاح';

  @override
  String get indexRebuilt => 'تمت إعادة بناء فهرس البحث بنجاح';

  @override
  String get failedToAdd => 'فشل في إضافة الخطبة';

  @override
  String get failedToUpdate => 'فشل في تحديث الخطبة';

  @override
  String get failedToRebuild => 'فشل في إعادة بناء الفهرس';

  @override
  String get relevance => 'الصلة';

  @override
  String youHaveKhutbahs(int count) {
    return 'لديك $count خطبة محفوظة للوصول دون اتصال.';
  }

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get close => 'إغلاق';

  @override
  String get thisWillRemove =>
      'سيؤدي هذا إلى إزالة جميع ملفات TTS المخزنة مؤقتاً. ستحتاج إلى تنزيلها مرة أخرى عند التشغيل.';

  @override
  String get audioCacheCleared => 'تم مسح ذاكرة التخزين المؤقت للصوت';

  @override
  String get offlineDataCleared => 'تم مسح البيانات غير المتصلة';

  @override
  String get version => 'باحث الخطبة الإصدار 1.0.0';

  @override
  String get loginFailed => 'فشل تسجيل الدخول';

  @override
  String get enterEmail => 'الرجاء إدخال البريد الإلكتروني';

  @override
  String get enterValidEmail => 'الرجاء إدخال بريد إلكتروني صالح';

  @override
  String get enterPassword => 'الرجاء إدخال كلمة المرور';

  @override
  String get passwordMinLength => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get registrationFailed => 'فشل التسجيل';

  @override
  String get confirmPasswordPrompt => 'الرجاء تأكيد كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get browseKhutbahs => 'تصفح الخطب';

  @override
  String get downloadAudio => 'تحميل الصوت';

  @override
  String get downloadingAudio => 'جاري تحميل الصوت...';

  @override
  String get failedToDownloadAudio => 'فشل في تحميل الصوت';

  @override
  String get savedKhutbahs => 'الخطب المحفوظة';

  @override
  String get noSavedKhutbahs => 'لا توجد خطب محفوظة';

  @override
  String get saveForOffline => 'حفظ للوصول دون اتصال';

  @override
  String get removeFromOffline => 'إزالة من الوضع غير المتصل';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get savingForOffline => 'جاري الحفظ للوصول دون اتصال...';

  @override
  String get failedToGenerateSummary => 'فشل في إنشاء الملخص';

  @override
  String get failedToPlayAudio => 'فشل في تشغيل الصوت';

  @override
  String get khutbahDetails => 'تفاصيل الخطبة';

  @override
  String get khutbahNotFound => 'الخطبة غير موجودة';

  @override
  String get pleaseSelectDate => 'الرجاء اختيار التاريخ';

  @override
  String get khutbahAddedSuccessfully => 'تمت إضافة الخطبة بنجاح';

  @override
  String get failedToAddKhutbah => 'فشل في إضافة الخطبة';

  @override
  String get pleaseEnterTitle => 'الرجاء إدخال العنوان';

  @override
  String get pleaseEnterKhutbahText => 'الرجاء إدخال نص الخطبة';

  @override
  String get pleaseEnterSpeakerName => 'الرجاء إدخال اسم الخطيب';

  @override
  String get pleaseEnterMosqueName => 'الرجاء إدخال اسم المسجد';

  @override
  String get approveImmediatelySubtitle => 'اعتماد هذه الخطبة فوراً';

  @override
  String get searchIndexRebuiltSuccessfully =>
      'تمت إعادة بناء فهرس البحث بنجاح';

  @override
  String get failedToRebuildIndex => 'فشل في إعادة بناء الفهرس';

  @override
  String get khutbahUpdatedSuccessfully => 'تم تحديث الخطبة بنجاح';

  @override
  String get failedToUpdateKhutbah => 'فشل في تحديث الخطبة';

  @override
  String get approvedSubtitle => 'هل هذه الخطبة معتمدة؟';

  @override
  String get updateKhutbah => 'تحديث الخطبة';

  @override
  String get approvedOnly => 'المعتمدة فقط';

  @override
  String get error => 'خطأ';

  @override
  String get noKhutbahsFound => 'لم يتم العثور على خطب';

  @override
  String get status => 'الحالة';

  @override
  String get approve => 'اعتماد';

  @override
  String get khutbahUnapproved => 'تم إلغاء اعتماد الخطبة';

  @override
  String get khutbahApproved => 'تم اعتماد الخطبة';

  @override
  String get translationAddedSuccessfully => 'تمت إضافة الترجمة بنجاح';

  @override
  String get play => 'تشغيل';

  @override
  String get loginToViewBookmarks =>
      'الرجاء تسجيل الدخول لعرض العلامات المفضلة';

  @override
  String get noBookmarks => 'لا توجد علامات مفضلة';

  @override
  String get bookmarks => 'علامات مفضلة';

  @override
  String get offline => 'غير متصل';
}
