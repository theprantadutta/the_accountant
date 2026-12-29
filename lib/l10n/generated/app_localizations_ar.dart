// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class L10nAr extends L10n {
  L10nAr([String locale = 'ar']) : super(locale);

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionConfirm => 'تأكيد';

  @override
  String get dateToday => 'اليوم';

  @override
  String get dateYesterday => 'أمس';

  @override
  String get dateTomorrow => 'غدًا';

  @override
  String get navTransactions => 'المعاملات';

  @override
  String get settingsRegionalTitle => 'الإعدادات الإقليمية';

  @override
  String get settingsSectionCurrency => 'العملة';

  @override
  String get settingsSectionDisplayFormat => 'تنسيق العرض';

  @override
  String get settingsSectionLanguage => 'اللغة';

  @override
  String get settingsDefaultCurrency => 'العملة الافتراضية';

  @override
  String get settingsExchangeRates => 'أسعار الصرف';

  @override
  String get settingsExchangeRatesSubtitle => 'إدارة أسعار تحويل العملات';

  @override
  String get settingsDateFormat => 'تنسيق التاريخ';

  @override
  String get settingsNumberFormat => 'تنسيق الأرقام';

  @override
  String get settingsCurrencySymbol => 'رمز العملة';

  @override
  String get settingsTimeFormat => 'تنسيق الوقت';

  @override
  String get settingsFirstDayOfWeek => 'أول أيام الأسبوع';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsPreview => 'معاينة';

  @override
  String get previewDate => 'التاريخ';

  @override
  String get previewTime => 'الوقت';

  @override
  String get previewAmount => 'المبلغ';

  @override
  String get previewWeekStarts => 'يبدأ هذا الأسبوع';

  @override
  String get choiceMatchMyPhone => 'حسب إعداد الهاتف';

  @override
  String get symbolBeforeAmount => 'قبل المبلغ';

  @override
  String get symbolAfterAmount => 'بعد المبلغ';

  @override
  String get time12Hour => '12 ساعة (1:30 م)';

  @override
  String get time24Hour => '24 ساعة (13:30)';

  @override
  String get weekdayMonday => 'الاثنين';

  @override
  String get weekdaySaturday => 'السبت';

  @override
  String get weekdaySunday => 'الأحد';

  @override
  String get selectDateFormat => 'اختيار تنسيق التاريخ';

  @override
  String get selectNumberFormat => 'اختيار تنسيق الأرقام';

  @override
  String get selectCurrency => 'اختيار العملة';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageSystem => 'حسب إعداد الهاتف';

  @override
  String get sectionAccount => 'الحساب';

  @override
  String get sectionDataManagement => 'إدارة البيانات';

  @override
  String get sectionHelpSupport => 'المساعدة والدعم';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsBackupRestore => 'النسخ الاحتياطي والاستعادة';

  @override
  String get settingsBackupRestoreSubtitle =>
      'ملف تحتفظ به، أو نسخ تلقائية في Google Drive';

  @override
  String get settingsImportStatement => 'استيراد كشف حساب';

  @override
  String get settingsImportStatementSubtitle =>
      'استورد ملف CSV من مصرفك، حدّد الأعمدة مرة واحدة ويتذكرها التطبيق';

  @override
  String get settingsExportData => 'تصدير البيانات';

  @override
  String get settingsRecentlyDeleted => 'المحذوفة مؤخرًا';

  @override
  String get settingsRecentlyDeletedSubtitle =>
      'استعد ما حذفته خلال آخر ثلاثين يومًا';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get dashCreditDebt => 'الديون والسلف';

  @override
  String get dashSubscriptions => 'الاشتراكات';

  @override
  String get moneyIncome => 'الدخل';

  @override
  String get dashExpenses => 'المصروفات';

  @override
  String get dashSpendingOverview => 'نظرة على المصروفات';

  @override
  String get dashBudgetProgress => 'تقدم الميزانيات';

  @override
  String get actionDelete => 'حذف';

  @override
  String txDeleteManyTitle(int count) {
    return 'حذف المعاملات المحددة ($count)؟';
  }

  @override
  String get txDeleteManyBody =>
      'سيُعاد حساب الأرصدة. وإذا كان بينها تحويل، فسيُحذف طرفه الآخر معه.';

  @override
  String get txMoveToAccount => 'نقل إلى حساب';

  @override
  String get txDeleted => 'تم حذف المعاملة';

  @override
  String txDeleteFailed(String error) {
    return 'تعذر حذف المعاملة: $error';
  }

  @override
  String txSelectedCount(int count) {
    return 'المحدد: $count';
  }

  @override
  String get txActions => 'إجراءات';

  @override
  String get txChangeCategory => 'تغيير الفئة';

  @override
  String get txChangeDate => 'تغيير التاريخ';

  @override
  String get txMarkAsPaid => 'تحديد كمدفوعة';

  @override
  String get txMarkAsCorrection => 'تحديد كتصحيح رصيد';

  @override
  String get txMarkAsCorrectionTitle => 'ليست دخلًا ولا مصروفًا؟';

  @override
  String get txMarkAsCorrectionBody =>
      'استخدم هذا الخيار لمبلغ لم تكسبه ولم تنفقه، مثل رفع حد البطاقة. يبقى الرصيد كما هو، لكن المبلغ لن يُحسب ضمن الدخل أو المصروفات.';

  @override
  String get txMarkedAsCorrection => 'أصبحت الآن تصحيح رصيد.';

  @override
  String get txMarkAsCorrectionFailed =>
      'لا يمكن تحويل هذه المعاملة إلى تصحيح.';

  @override
  String get txDuplicate => 'تكرار';

  @override
  String get filterTitle => 'تصفية';

  @override
  String get filterDirection => 'الاتجاه';

  @override
  String get filterState => 'الحالة';

  @override
  String get filterKind => 'النوع';

  @override
  String get filterTransfers => 'التحويلات';

  @override
  String get filterAccounts => 'الحسابات';

  @override
  String get filterCategories => 'الفئات';

  @override
  String get filterDates => 'التواريخ';

  @override
  String get filterBudget => 'الميزانية';

  @override
  String get filterGoal => 'الهدف';

  @override
  String get filterNone => 'لا شيء';

  @override
  String get filterThisMonth => 'هذا الشهر';

  @override
  String get filterLastMonth => 'الشهر الماضي';

  @override
  String get filterLast3Months => 'آخر 3 أشهر';

  @override
  String get filterThisYear => 'هذه السنة';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count معاملة',
      many: 'عرض $count معاملة',
      few: 'عرض $count معاملات',
      two: 'عرض معاملتين',
      one: 'عرض معاملة واحدة',
      zero: 'لا توجد معاملات مطابقة',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'مسح';

  @override
  String get filterNoMatches => 'لا توجد نتائج';

  @override
  String get filterAny => 'الكل';

  @override
  String get filterSpent => 'مصروفات';

  @override
  String get filterEarned => 'دخل';

  @override
  String get filterHidden => 'مخفية';

  @override
  String get filterIncluded => 'مشمولة';

  @override
  String get filterOnly => 'فقط';

  @override
  String get filterFrom => 'من';

  @override
  String get filterTo => 'إلى';

  @override
  String get actionApply => 'تطبيق';

  @override
  String get filterPaid => 'مدفوعة';

  @override
  String get filterNotYet => 'ليس بعد';

  @override
  String get filterSkipped => 'متخطاة';

  @override
  String get filterAmount => 'المبلغ';

  @override
  String get actionEdit => 'تعديل';

  @override
  String get entityBudget => 'الميزانية';

  @override
  String get budgetGone => 'لم تعد هذه الميزانية موجودة.';

  @override
  String get budgetEarlier => 'السابق';

  @override
  String get budgetLater => 'التالي';

  @override
  String get budgetWhereItWent => 'أين ذهب المال';

  @override
  String get budgetRecentPeriods => 'الفترات الأخيرة';

  @override
  String get budgetCaps => 'حدود الفئات';

  @override
  String get actionAdd => 'إضافة';

  @override
  String get budgetNoCategoriesToCap =>
      'لا توجد في هذه الميزانية فئات لوضع حد لها بعد.';

  @override
  String get budgetCapACategory => 'وضع حد لفئة';

  @override
  String get entityCategory => 'الفئة';

  @override
  String get budgetAsShare => 'كنسبة من الميزانية';

  @override
  String get budgetAsShareHint => 'يتغير الحد مع الميزانية عند تعديلها';

  @override
  String get actionSet => 'تعيين';

  @override
  String get budgetAcrossPeriod => 'على مدار الفترة';

  @override
  String get budgetPreviousPeriod => 'الفترة السابقة';

  @override
  String get budgetEvenPace => 'إنفاق منتظم';

  @override
  String get budgetNew => 'ميزانية جديدة';

  @override
  String get budgetCreate => 'إنشاء ميزانية';

  @override
  String budgetDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get entityAccount => 'الحساب';

  @override
  String get entityTransaction => 'المعاملة';

  @override
  String get walletGone => 'لم يعد هذا الحساب موجودًا.';

  @override
  String get walletCorrectBalance => 'تصحيح الرصيد';

  @override
  String get walletCorrectBalanceSubtitle => 'تسجيل الفرق عن الرصيد الفعلي';

  @override
  String get walletMergeInto => 'دمج في حساب آخر';

  @override
  String get walletInThisMonth => 'الوارد هذا الشهر';

  @override
  String get walletOutThisMonth => 'الصادر هذا الشهر';

  @override
  String get walletRecentActivity => 'آخر الحركات';

  @override
  String get walletNoOtherAccount => 'لا يوجد حساب آخر للدمج فيه.';

  @override
  String get walletMergeIntoTitle => 'الدمج في';

  @override
  String get walletMergeAction => 'دمج';

  @override
  String walletMerged(int count, String target) {
    return 'تم نقل المعاملات ($count) إلى $target.';
  }

  @override
  String walletMergedWithTransfersRemoved(
    int count,
    String target,
    int removed,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      removed,
      locale: localeName,
      other: 'وحُذف $removed تحويل بين الحسابين',
      many: 'وحُذف $removed تحويلًا بين الحسابين',
      few: 'وحُذفت $removed تحويلات بين الحسابين',
      two: 'وحُذف تحويلان بين الحسابين',
      one: 'وحُذف تحويل واحد بين الحسابين',
      zero: 'وحُذف $removed تحويل بين الحسابين',
    );
    return 'تم نقل المعاملات ($count) إلى $target. $_temp0، إذ لم يعد للتحويل طرفان.';
  }

  @override
  String get walletRealBalance => 'الرصيد الفعلي';

  @override
  String get walletCorrectAction => 'تصحيح';

  @override
  String get txGone => 'لم تعد هذه المعاملة موجودة.';

  @override
  String get txKind => 'النوع';

  @override
  String get txState => 'الحالة';

  @override
  String get txWasDue => 'كانت مستحقة';

  @override
  String get txNotes => 'ملاحظات';

  @override
  String get txDeleteOneTitle => 'حذف هذه المعاملة؟';

  @override
  String get rulesTitle => 'قواعد التسمية';

  @override
  String get rulesAdd => 'إضافة قاعدة';

  @override
  String rulesRemoved(String title) {
    return 'تم حذف قاعدة $title';
  }

  @override
  String get rulesWhenTitleSays => 'عندما يكون العنوان';

  @override
  String get rulesMatchExactly => 'تطابق تام';

  @override
  String get rulesChooseCategory => 'اختيار الفئة';

  @override
  String get actionSave => 'حفظ';

  @override
  String get goalNew => 'هدف جديد';

  @override
  String get goalLoadFailed => 'تعذر تحميل أهدافك.';

  @override
  String get goalCreate => 'إنشاء هدف';

  @override
  String get trashTitle => 'المحذوفة مؤخرًا';

  @override
  String get trashRestore => 'استعادة';

  @override
  String get trashRestored => 'تمت الاستعادة.';

  @override
  String get payTitle => 'طرق الدفع';

  @override
  String get payDefault => 'افتراضية';

  @override
  String get payAddOne => 'إضافة طريقة';

  @override
  String payDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get payName => 'الاسم';

  @override
  String get payNameHint => 'بطاقة الصراف اليومية';

  @override
  String get payKind => 'النوع';

  @override
  String get payBankOrIssuer => 'البنك أو جهة الإصدار';

  @override
  String get payLastFour => 'آخر أربعة أرقام';

  @override
  String get payUseByDefault => 'استخدام افتراضي';

  @override
  String get backupChecking => 'جارٍ التحقق…';

  @override
  String get backupLoading => 'جارٍ التحميل…';

  @override
  String get backupSaveACopy => 'حفظ نسخة';

  @override
  String get backupAutomaticBackups => 'النسخ الاحتياطي التلقائي';

  @override
  String get backupHowManyBackupsToKeep => 'عدد النسخ التي يُحتفظ بها';

  @override
  String get backupSaveABackupFile => 'حفظ ملف نسخة احتياطية';

  @override
  String get backupShareItToFilesEmail =>
      'شاركه عبر الملفات أو البريد أو أي مكان تريده';

  @override
  String get backupRestoreFromAFile => 'استعادة من ملف';

  @override
  String get backupReplacesEverythingCurrentlyOnThis =>
      'يحل محل كل ما على هذا الجهاز حاليًا';

  @override
  String get backupRestoreThisBackup => 'استعادة هذه النسخة؟';

  @override
  String get backupEraseRestore => 'مسح واستعادة';

  @override
  String get backupGoogleDriveIsUnavailable => 'خدمة Google Drive غير متاحة';

  @override
  String get backupConnectGoogleDrive => 'ربط Google Drive';

  @override
  String get backupBackUpNow => 'نسخ احتياطي الآن';

  @override
  String get backupKeep => 'الاحتفاظ بـ';

  @override
  String get backupTheLastAutomaticBackupDid =>
      'لم يكتمل آخر نسخ احتياطي تلقائي';

  @override
  String get backupDisconnectGoogleDrive => 'فصل Google Drive';

  @override
  String get backupDisconnectGoogleDrive2 => 'فصل Google Drive؟';

  @override
  String get backupDisconnect => 'فصل';

  @override
  String get backupDeleteThisBackup => 'حذف هذه النسخة؟';

  @override
  String get importChooseACsvFile => 'اختيار ملف CSV';

  @override
  String get importRememberTheseSettingsForThis =>
      'تذكّر هذه الإعدادات لهذا البنك';

  @override
  String get importChange => 'تغيير';

  @override
  String get importAuto => 'تلقائي';

  @override
  String get importDone => 'تم';

  @override
  String get importRememberThisBank => 'تذكّر هذا البنك';

  @override
  String get importForget => 'نسيان';

  @override
  String get importImport => 'استيراد';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get settingsPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get settingsTermsOfService => 'شروط الخدمة';

  @override
  String get settingsRefundPolicy => 'سياسة الاسترداد';

  @override
  String get settingsOpenSourceLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get settingsMeetTheDeveloper => 'تعرّف على المطوّر';

  @override
  String get settingsContactSupport => 'التواصل مع الدعم';

  @override
  String get settingsSubject => 'الموضوع';

  @override
  String get settingsMessage => 'الرسالة';

  @override
  String get settingsSendMessage => 'إرسال الرسالة';

  @override
  String get settingsUseApiRate => 'استخدام السعر التلقائي';

  @override
  String get settingsRefreshRates => 'تحديث الأسعار';

  @override
  String get settingsSearchCurrencies => 'البحث عن عملة...';

  @override
  String get settingsCustomRate => 'سعر مخصص';

  @override
  String get settingsSetCustomRate => 'تعيين سعر مخصص';

  @override
  String get settingsNotNow => 'ليس الآن';

  @override
  String get settingsGoPremium => 'الترقية إلى بريميوم';

  @override
  String get settingsCsv => 'CSV';

  @override
  String get settingsSpreadsheetFormatForExcelGoogle =>
      'جدول بيانات لبرنامجي Excel و Google Sheets';

  @override
  String get settingsPdfReport => 'تقرير PDF';

  @override
  String get settingsFormattedSummaryWithBreakdowns => 'ملخص منسق مع التفاصيل';

  @override
  String get settingsAllIncomeAndExpenseRecords => 'كل سجلات الدخل والمصروفات';

  @override
  String get settingsCategories => 'الفئات';

  @override
  String get settingsCategoryBreakdownAndTotals => 'تفاصيل الفئات وإجمالياتها';

  @override
  String get settingsWallets => 'المحافظ';

  @override
  String get settingsWalletBalancesAndHistory => 'أرصدة المحافظ وسجلها';

  @override
  String get settingsHelpFaq => 'المساعدة والأسئلة';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsLargeTransactionThreshold => 'حد المعاملة الكبيرة';

  @override
  String get settingsRemindMeBeforeDueDate => 'التذكير قبل تاريخ الاستحقاق';

  @override
  String get settingsDailyReminders => 'التذكيرات اليومية';

  @override
  String get settingsDailyReminders2 => 'التذكيرات اليومية';

  @override
  String get settingsGetRemindedToTrackYour => 'تذكير بتسجيل مصروفاتك';

  @override
  String get settingsBudgetAlerts => 'تنبيهات الميزانية';

  @override
  String get settingsBudgetAlerts2 => 'تنبيهات الميزانية';

  @override
  String get settingsNotifyWhenApproachingBudgetLimit =>
      'تنبيه عند الاقتراب من حد الميزانية';

  @override
  String get settingsWarningThreshold => 'حد التنبيه';

  @override
  String get settingsTransactionAlerts => 'تنبيهات المعاملات';

  @override
  String get settingsLargeTransactionAlerts => 'تنبيهات المعاملات الكبيرة';

  @override
  String get settingsNotifyForTransactionsAboveThreshold =>
      'تنبيه بالمعاملات التي تتجاوز الحد';

  @override
  String get settingsRecurringTransactionReminders =>
      'تذكيرات المعاملات المتكررة';

  @override
  String get settingsRemindAboutUpcomingRecurringPayments =>
      'تذكير بالدفعات المتكررة القادمة';

  @override
  String get settingsOtherNotifications => 'إشعارات أخرى';

  @override
  String get settingsSubscriptionExpiryAlerts => 'تنبيهات انتهاء الاشتراك';

  @override
  String get settingsGetNotifiedBeforeYourPremium =>
      'تنبيه قبل انتهاء اشتراك بريميوم';

  @override
  String get settingsPromotionalNotifications => 'الإشعارات الترويجية';

  @override
  String get settingsReceiveOffersAndFeatureUpdates =>
      'العروض وأخبار الميزات الجديدة';

  @override
  String get settingsTurnOnDailyReminders => 'تفعيل التذكيرات اليومية؟';

  @override
  String get settingsEnterAmount => 'أدخل المبلغ';

  @override
  String get settingsReminderTime => 'وقت التذكير';

  @override
  String get settingsPrivacySecurity => 'الخصوصية والأمان';

  @override
  String get settingsSecurity => 'الأمان';

  @override
  String get settingsBiometricLock => 'القفل بالبصمة أو الوجه';

  @override
  String get settingsUseFingerprintOrFaceTo =>
      'فتح القفل ببصمة الإصبع أو الوجه';

  @override
  String get settingsAutoLock => 'القفل التلقائي';

  @override
  String get settingsDataPrivacy => 'خصوصية البيانات';

  @override
  String get settingsClearCache => 'مسح الذاكرة المؤقتة';

  @override
  String get settingsClearCachedDataAndForce =>
      'مسح البيانات المؤقتة وإعادة المزامنة';

  @override
  String get settingsClearAllData => 'مسح كل البيانات';

  @override
  String get settingsDeleteAllTransactionsBudgetsAnd =>
      'حذف كل المعاملات والميزانيات والإعدادات';

  @override
  String get settingsDangerZone => 'منطقة الخطر';

  @override
  String get settingsDeleteAccount => 'حذف الحساب';

  @override
  String get settingsPermanentlyDeleteYourAccountAnd =>
      'حذف حسابك وكل بياناتك نهائيًا';

  @override
  String get settingsAutoLockTimeout => 'مهلة القفل التلقائي';

  @override
  String get settingsDeleteEverything => 'حذف كل شيء';

  @override
  String get settingsAreYouAbsolutelySure => 'هل أنت متأكد تمامًا؟';

  @override
  String get settingsYesDeleteAll => 'نعم، حذف الكل';

  @override
  String get settingsContinue => 'متابعة';

  @override
  String get settingsEditProfile => 'تعديل الملف الشخصي';

  @override
  String get settingsDisplayName => 'الاسم الظاهر';

  @override
  String get settingsEmailAddress => 'البريد الإلكتروني';

  @override
  String get settingsUnsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get settingsStay => 'البقاء';

  @override
  String get settingsLeave => 'مغادرة';

  @override
  String get settingsSearchByCodeOrName => 'البحث بالرمز أو الاسم...';

  @override
  String get settingsSearchSettings => 'البحث في الإعدادات...';

  @override
  String get settingsSubscription => 'الاشتراك';

  @override
  String get settingsSignOut => 'تسجيل الخروج';

  @override
  String get settingsGoals => 'الأهداف';

  @override
  String get settingsCardsInNetWorth =>
      'احتساب البطاقات الائتمانية في صافي الثروة';

  @override
  String get settingsCardsInNetWorthSub =>
      'عند الإيقاف: يُحسب المال الذي تملكه فقط، دون أرصدة البطاقات.';

  @override
  String get settingsSaveTowardSomethingAndTrack =>
      'ادخر لشيء تريده وتابع كم اقتربت منه';

  @override
  String get settingsBudgets => 'الميزانيات';

  @override
  String get settingsSetLimitsAndSeeHow => 'ضع حدودًا وتابع سير الفترة';

  @override
  String get settingsUpcomingAndOverdue => 'القادمة والمتأخرة';

  @override
  String get settingsWhatIsDueAndWhat => 'ما هو مستحق وما فات موعده';

  @override
  String get settingsAddReorderAndEditYour => 'إضافة حساباتك وترتيبها وتعديلها';

  @override
  String get settingsTheCardsAndAccountsYou =>
      'البطاقات والحسابات التي تدفع بها';

  @override
  String get settingsWhereSomethingGoesBasedOn =>
      'تحديد الفئة تلقائيًا حسب الاسم';

  @override
  String get settingsNotificationSettings => 'إعدادات الإشعارات';

  @override
  String get settingsCloudSync => 'المزامنة السحابية';

  @override
  String get settingsSyncYourDataAcrossDevices => 'مزامنة بياناتك بين أجهزتك';

  @override
  String get settingsCsvIsFreePdfReport =>
      'ملف CSV مجاني · تقرير PDF ضمن بريميوم';

  @override
  String get settingsQuestionsComplaintsOrFeedback =>
      'أسئلة أو شكاوى أو ملاحظات';

  @override
  String get settingsRateTheApp => 'تقييم التطبيق';

  @override
  String get settingsShareWithFriends => 'مشاركة مع الأصدقاء';

  @override
  String get settingsReplayAppTour => 'إعادة جولة التطبيق';

  @override
  String get settingsSeeTheFeatureWalkthroughAgain =>
      'مشاهدة شرح الميزات من جديد';

  @override
  String get settingsAboutTheAccountant => 'حول The Accountant';

  @override
  String get settingsVersionLicensesAndMore => 'الإصدار والتراخيص والمزيد';

  @override
  String get settingsTestCrash => 'اختبار التعطل';

  @override
  String get settingsTriggerATestExceptionFor =>
      'إطلاق خطأ تجريبي لخدمة Crashlytics';

  @override
  String get settingsDeveloper => 'المطوّر';

  @override
  String get settingsRestoreFromCloud => 'استعادة من السحابة؟';

  @override
  String get settingsSyncing => 'جارٍ المزامنة...';

  @override
  String get settingsSynced => 'تمت المزامنة';

  @override
  String get settingsSyncError => 'خطأ في المزامنة';

  @override
  String get syncBackgroundFailed =>
      'تعذرت المزامنة. تغييراتك محفوظة على هذا الجهاز وستتم مزامنتها لاحقًا.';

  @override
  String get settingsOffline => 'غير متصل';

  @override
  String get settingsReady => 'جاهز';

  @override
  String get settingsYesUseThis => 'نعم، استخدم هذه';

  @override
  String get settingsKeepThemSeparate => 'إبقاؤها منفصلة؟';

  @override
  String get settingsCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get settingsNewPassword => 'كلمة المرور الجديدة';

  @override
  String get settingsConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get walletEGPersonalSavingsBusiness => 'مثل: شخصي، ادخار، عمل';

  @override
  String get walletEnterCreditLimit => 'أدخل الحد الائتماني';

  @override
  String get walletSelectBillingDay => 'اختيار يوم الفوترة';

  @override
  String get walletCreateAccount => 'إنشاء حساب';

  @override
  String get walletWalletCreatedSuccessfully => 'تم إنشاء المحفظة';

  @override
  String get walletAccountUpdatedSuccessfully => 'تم تحديث الحساب';

  @override
  String get walletEditAccount => 'تعديل الحساب';

  @override
  String get walletSetAsDefault => 'تعيين كافتراضي';

  @override
  String get walletUseDecimals => 'استخدام الكسور العشرية';

  @override
  String get walletEnterWalletName => 'أدخل اسم المحفظة';

  @override
  String get walletCurrency => 'العملة';

  @override
  String get walletIcon => 'الأيقونة';

  @override
  String get walletColor => 'اللون';

  @override
  String get walletWalletName => 'اسم المحفظة';

  @override
  String get walletInitialBalance => 'الرصيد الافتتاحي';

  @override
  String get txAddATransferFee => 'إضافة رسوم تحويل';

  @override
  String get txRemove => 'إزالة';

  @override
  String get txPaymentMethod => 'طريقة الدفع';

  @override
  String get txObjective => 'الهدف';

  @override
  String get txTitle => 'العنوان';

  @override
  String get txTesco => 'بقالة الحي';

  @override
  String get txAll => 'الكل';

  @override
  String get txSkip => 'تخطٍّ';

  @override
  String get txMarkAsPaid2 => 'تحديد كمدفوعة';

  @override
  String get txConfirmPayment => 'تأكيد الدفع';

  @override
  String get txAmountCharged => 'المبلغ المخصوم';

  @override
  String get txUndo => 'تراجع';

  @override
  String get txNoLoan => 'بلا دين';

  @override
  String get txLentMoney => 'مال أقرضته';

  @override
  String get txBorrowedMoney => 'مال اقترضته';

  @override
  String get goalShowOnTheHomeScreen => 'إظهار في الشاشة الرئيسية';

  @override
  String get goalWhatAreYouSavingFor => 'لأي شيء تدخر؟';

  @override
  String get goalNewLaptop => 'حاسوب محمول جديد';

  @override
  String get goalTarget => 'المبلغ المستهدف';

  @override
  String get goalColour => 'اللون';

  @override
  String get goalClear => 'مسح';

  @override
  String get goalGoal => 'الهدف';

  @override
  String get goalThisGoalNoLongerExists => 'لم يعد هذا الهدف موجودًا.';

  @override
  String get goalAddToGoal => 'إضافة إلى الهدف';

  @override
  String get goalUnlink => 'إلغاء الربط';

  @override
  String get reportUpgrade => 'ترقية';

  @override
  String get budgetSpending => 'المصروفات';

  @override
  String get budgetEarnings => 'الدخل';

  @override
  String get budgetEvery => 'كل';

  @override
  String get budgetCarryOverWhatIsLeft => 'ترحيل المتبقي';

  @override
  String get budgetGroceries => 'البقالة';

  @override
  String get authLinkYourAccount => 'ربط حسابك';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authLinkAccount => 'ربط الحساب';

  @override
  String get authEmailAddress => 'البريد الإلكتروني';

  @override
  String get authSendResetCode => 'إرسال رمز إعادة التعيين';

  @override
  String get authResetCode => 'رمز إعادة التعيين';

  @override
  String get authResetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get authWelcomeBack => 'أهلًا بعودتك';

  @override
  String get authSignInToContinueYour => 'سجّل الدخول لمتابعة رحلتك المالية';

  @override
  String get authSignIn => 'تسجيل الدخول';

  @override
  String get authJoinUsToStartYour => 'انضم إلينا وابدأ رحلتك المالية';

  @override
  String get authFullName => 'الاسم الكامل';

  @override
  String get premiumPremium => 'بريميوم';

  @override
  String get premiumMonthly => 'شهري';

  @override
  String get premiumYearly => 'سنوي';

  @override
  String get premiumLifetime => 'مدى الحياة';

  @override
  String get premiumNotNow => 'ليس الآن';

  @override
  String get aiRename => 'إعادة تسمية';

  @override
  String get aiRenameChat => 'إعادة تسمية المحادثة';

  @override
  String get aiDeleteChat => 'حذف المحادثة؟';

  @override
  String get aiChatName => 'اسم المحادثة';

  @override
  String get aiScanReceipt => 'مسح إيصال';

  @override
  String get aiCamera => 'الكاميرا';

  @override
  String get aiGallery => 'معرض الصور';

  @override
  String get aiMerchantTitle => 'المتجر / العنوان';

  @override
  String get aiSaveAsTransaction => 'حفظ كمعاملة';

  @override
  String get onboardBrowseThemes => 'تصفح السمات';

  @override
  String get onboardBack => 'رجوع';

  @override
  String get onboardGetStarted => 'ابدأ الآن';

  @override
  String get onboardMainAccount => 'الحساب الرئيسي';

  @override
  String get creditRecordPayment => 'تسجيل دفعة';

  @override
  String get creditPleaseEnterAValidAmount => 'يرجى إدخال مبلغ صحيح';

  @override
  String get creditAmountExceedsRemainingBalance => 'المبلغ أكبر من المتبقي';

  @override
  String get creditPaymentAmount => 'مبلغ الدفعة';

  @override
  String get creditPaidOn => 'تاريخ الدفع';

  @override
  String get creditFullAmount => 'المبلغ كاملًا';

  @override
  String get subSubscriptionName => 'اسم الاشتراك';

  @override
  String get subAskBeforeEachPayment => 'السؤال قبل تسجيل كل دفعة';

  @override
  String get subAskBeforeEachPaymentHint =>
      'تنتظر كل دفعة في «القادمة» حتى تؤكد المبلغ المخصوم أو تتخطاها. مناسب للمبالغ المتغيرة، مثل بطاقة تُسدد بعملة أخرى.';

  @override
  String get subChangesApplyFromNext =>
      'يسري المبلغ أو الحساب الجديد من الدفعة القادمة. أما الدفعات السابقة فتبقى كما هي.';

  @override
  String get catPleaseEnterACategoryName => 'يرجى إدخال اسم الفئة';

  @override
  String get catEnterCategoryName => 'أدخل اسم الفئة';

  @override
  String get catSearch => 'البحث في الفئات';

  @override
  String get catNoMatch => 'لا توجد فئة مطابقة.';

  @override
  String get catUseEmoji => 'استخدام رمز تعبيري';

  @override
  String get catEmojiHint => 'اكتب أو اختر رمزًا تعبيريًا واحدًا';

  @override
  String get catArchive => 'أرشفة';

  @override
  String get catMergeInto => 'دمج في…';

  @override
  String catMergeIntoTitle(String name) {
    return 'دمج $name في';
  }

  @override
  String get catMergeBuiltIn => 'مدمجة';

  @override
  String get catMergeNoTargets => 'لا توجد فئة أخرى من النوع نفسه للدمج فيها.';

  @override
  String catMergeConfirmTitle(String from, String to) {
    return 'دمج $from في $to؟';
  }

  @override
  String catMergeConfirmBody(String from, String to) {
    return 'ستنتقل كل المعاملات والميزانيات والفئات الفرعية من $from إلى $to، وستُحذف $from. تتم مزامنة ذلك مع أجهزتك الأخرى.';
  }

  @override
  String get catMergeAction => 'دمج';

  @override
  String catMerged(String from, String to) {
    return 'تم دمج $from في $to.';
  }

  @override
  String get catExpenseSection => 'فئات المصروفات';

  @override
  String get catIncomeSection => 'فئات الدخل';

  @override
  String get catSectionEmpty => 'لا شيء بعد';

  @override
  String catSubcategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فئة فرعية',
      many: '$count فئة فرعية',
      few: '$count فئات فرعية',
      two: 'فئتان فرعيتان',
      one: 'فئة فرعية واحدة',
      zero: '$count فئة فرعية',
    );
    return '$_temp0';
  }

  @override
  String catTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا توجد معاملات',
    );
    return '$_temp0';
  }

  @override
  String catInParent(String name) {
    return 'ضمن $name';
  }

  @override
  String get catAddSubcategory => 'إضافة فئة فرعية';

  @override
  String get catNoSubcategoriesYet => 'لا توجد فئات فرعية بعد. أضف واحدة';

  @override
  String get catMoveTo => 'نقل إلى…';

  @override
  String catMoveToTitle(String name) {
    return 'نقل $name إلى';
  }

  @override
  String get catTopLevel => 'المستوى الرئيسي';

  @override
  String get catTopLevelHint => 'ليست داخل أي فئة';

  @override
  String catMovedInto(String name, String parent) {
    return 'أصبحت $name الآن ضمن $parent.';
  }

  @override
  String catMovedToTop(String name) {
    return 'أصبحت $name الآن فئة رئيسية.';
  }

  @override
  String get catMoveNoParents => 'لا توجد فئة يمكن وضعها داخلها.';

  @override
  String get catMoveTransactions => 'نقل المعاملات…';

  @override
  String catMoveTransactionsTitle(String name) {
    return 'نقل معاملات $name إلى';
  }

  @override
  String catMoveTransactionsConfirmTitle(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نقل $count معاملة إلى $to؟',
      many: 'نقل $count معاملة إلى $to؟',
      few: 'نقل $count معاملات إلى $to؟',
      two: 'نقل معاملتين إلى $to؟',
      one: 'نقل معاملة واحدة إلى $to؟',
      zero: 'نقل $count معاملة إلى $to؟',
    );
    return '$_temp0';
  }

  @override
  String catMoveTransactionsConfirmBody(String from, String to) {
    return 'تنتقل المعاملات فقط، وتبقى $from بميزانياتها وفئاتها الفرعية. تتم مزامنة ذلك مع أجهزتك الأخرى.';
  }

  @override
  String get catMoveAction => 'نقل';

  @override
  String catMovedTransactions(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نقل $count معاملة إلى $to.',
      many: 'تم نقل $count معاملة إلى $to.',
      few: 'تم نقل $count معاملات إلى $to.',
      two: 'تم نقل معاملتين إلى $to.',
      one: 'تم نقل معاملة واحدة إلى $to.',
      zero: 'تم نقل $count معاملة إلى $to.',
    );
    return '$_temp0';
  }

  @override
  String catNoTransactionsToMove(String name) {
    return 'لا توجد معاملات في $name لنقلها.';
  }

  @override
  String get catNoMoveTargets => 'لا توجد فئة أخرى من النوع نفسه لنقلها إليها.';

  @override
  String catDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get catDeleteEmptyBody =>
      'لا تحتوي على معاملات، لذا لن يتغير أي شيء آخر.';

  @override
  String get catDeleteChildrenNote =>
      'ستنتقل فئاتها الفرعية إلى المستوى الرئيسي.';

  @override
  String catDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توجد $count معاملة في هذه الفئة. ماذا تريد أن تفعل بها؟',
      many: 'توجد $count معاملة في هذه الفئة. ماذا تريد أن تفعل بها؟',
      few: 'توجد $count معاملات في هذه الفئة. ماذا تريد أن تفعل بها؟',
      two: 'توجد معاملتان في هذه الفئة. ماذا تريد أن تفعل بهما؟',
      one: 'توجد معاملة واحدة في هذه الفئة. ماذا تريد أن تفعل بها؟',
      zero: 'توجد $count معاملة في هذه الفئة. ماذا تريد أن تفعل بها؟',
    );
    return '$_temp0';
  }

  @override
  String get catDeleteMoveThem => 'نقلها إلى فئة أخرى';

  @override
  String catDeleteMoveThemHint(String name) {
    return 'ثم تُحذف $name. وتنتقل معها الميزانيات التي كانت تستخدمها.';
  }

  @override
  String get catDeleteThemToo => 'حذف المعاملات أيضًا';

  @override
  String get catDeleteThemTooHint =>
      'تنتقل إلى «المحذوفة مؤخرًا»، ويمكنك استعادتها خلال 30 يومًا.';

  @override
  String catDeleted(String name) {
    return 'تم حذف $name.';
  }

  @override
  String get catActionFailed => 'تعذر تنفيذ ذلك. حاول مرة أخرى.';

  @override
  String get catStaysTopLevel =>
      'لهذه الفئة فئات فرعية، لذا تبقى في المستوى الرئيسي.';

  @override
  String get catUnarchive => 'إلغاء الأرشفة';

  @override
  String get catArchivedSection => 'المؤرشفة';

  @override
  String get catArchivedHint =>
      'محفوظة من أجل سجلها، لكنها لا تظهر عند إضافة معاملة.';

  @override
  String get catNothingItsOwnCategory => 'لا شيء، فئة مستقلة';

  @override
  String get notifEnableNotifications => 'تفعيل الإشعارات';

  @override
  String get startupContinueWithoutChecking => 'المتابعة دون تحقق؟';

  @override
  String get startupContinueOffline => 'المتابعة دون اتصال';

  @override
  String get startupViewSubscriptionOptions => 'عرض خيارات الاشتراك';

  @override
  String get sharedWelcomeBack => 'أهلًا بعودتك';

  @override
  String get sharedRestoringYourDataFromThe =>
      'جارٍ استعادة بياناتك من السحابة…';

  @override
  String walletMergeConfirmTitle(String source, String target) {
    return 'دمج $source في $target؟';
  }

  @override
  String get backupNothingHereYet => 'لا شيء هنا بعد.';

  @override
  String get importAppliedAutomaticallyWhenAFile =>
      'تُطبق تلقائيًا عندما يحتوي الملف على هذه الأعمدة';

  @override
  String get importDateFormat => 'تنسيق التاريخ';

  @override
  String get importChooseOne => 'اختر واحدًا';

  @override
  String get importDecimalPoint => 'الفاصلة العشرية';

  @override
  String get importFlipTheSigns => 'عكس الإشارات';

  @override
  String get importForExportsThatWriteA =>
      'للملفات التي تكتب المصروف كرقم موجب';

  @override
  String get importWhereRowsGoWhenThe =>
      'وجهة الصفوف عندما لا يذكر الملف أحد حساباتك';

  @override
  String get importSkipWhatIsAlreadyHere => 'تخطي الموجود مسبقًا';

  @override
  String get importCreateCategoriesTheFileNames =>
      'إنشاء الفئات المذكورة في الملف';

  @override
  String get importOtherwiseThoseRowsArriveUncategorised =>
      'وإلا فستُضاف تلك الصفوف دون فئة';

  @override
  String get importCategoriesInThisFile => 'الفئات في هذا الملف';

  @override
  String get settingsMadeWithLoveForPersonal => 'صُنع بحب لإدارة أموالك';

  @override
  String get settingsTheAccountant => 'The Accountant';

  @override
  String get settingsDevelopedMaintainedBy => 'تطوير وصيانة:';

  @override
  String get settingsPrantaDutta => 'Pranta Dutta';

  @override
  String get settingsClose => 'إغلاق';

  @override
  String get settingsGetInTouch => 'تواصل معنا';

  @override
  String get settingsAsAPremiumMemberYour =>
      'بصفتك مشتركًا في بريميوم، يحظى طلبك بالأولوية.';

  @override
  String get settingsWhatToInclude => 'ما الذي تذكره';

  @override
  String get settingsNoCurrenciesFound => 'لم يُعثر على عملات';

  @override
  String get settingsExportYourFinancialDataTo =>
      'صدّر بياناتك المالية لتحليلها في تطبيقات أخرى أو للاحتفاظ بها كنسخة احتياطية.';

  @override
  String get settingsDateRange => 'الفترة الزمنية';

  @override
  String get settingsPremium => 'بريميوم';

  @override
  String get settingsPdfReports => 'تقارير PDF';

  @override
  String get settingsGettingStarted => 'البداية';

  @override
  String get settingsStillNeedHelp => 'ما زلت بحاجة إلى مساعدة؟';

  @override
  String get settingsOurSupportTeamIsHere => 'فريق الدعم هنا لمساعدتك';

  @override
  String get settingsAppLocked => 'التطبيق مقفل';

  @override
  String get settingsUnlockToAccessTheAccountant =>
      'افتح القفل للدخول إلى The Accountant';

  @override
  String get settingsConfigureWhenAndHowThe =>
      'حدّد متى وكيف يذكّرك The Accountant بتسجيل مصروفاتك.';

  @override
  String get settingsYourEmailIsUsedTo =>
      'يُستخدم بريدك الإلكتروني لتسجيل الدخول ولا يمكن تغييره هنا.';

  @override
  String get settingsYourDataIsOnThis => 'بياناتك على هذا الجهاز فقط';

  @override
  String get settingsUpgradeForCloudSync => 'الترقية للمزامنة السحابية';

  @override
  String get settingsNoSettingsFound => 'لم يُعثر على إعدادات';

  @override
  String get settingsTryADifferentSearchTerm => 'جرّب كلمة بحث أخرى';

  @override
  String get settingsSyncStatus => 'حالة المزامنة';

  @override
  String get settingsSyncNow => 'مزامنة الآن';

  @override
  String get settingsRestoreFromCloud2 => 'استعادة من السحابة';

  @override
  String get settingsPro => 'PRO';

  @override
  String get settingsNeedsYourConfirmation => 'بانتظار تأكيدك';

  @override
  String get walletCreateYourFirstAccount => 'أنشئ حسابك الأول';

  @override
  String get walletYouNeedAtLeastOne =>
      'تحتاج إلى حساب واحد على الأقل لبدء متابعة أموالك';

  @override
  String get walletAccountType => 'نوع الحساب';

  @override
  String get walletAccountName => 'اسم الحساب';

  @override
  String get walletCreditLimit => 'الحد الائتماني';

  @override
  String get walletCreditLimitHelp =>
      'ارتفع الحد؟ غيّره هنا. الحد الجديد ليس دخلًا.';

  @override
  String get walletAmountOwed => 'المبلغ المستحق عليك';

  @override
  String get walletAmountOwedHelp =>
      'ما عليك للبطاقة الآن. اكتب 0 إذا كانت مسددة.';

  @override
  String get walletCurrentBalance => 'الرصيد الحالي';

  @override
  String get walletCurrentBalanceHelp =>
      'يُحفظ أي تغيير كتصحيح رصيد، فيبقى سجلك متطابقًا مع الرصيد.';

  @override
  String walletCardBalanceQuestion(String amount) {
    return 'ماذا يمثل مبلغ $amount في هذه البطاقة؟';
  }

  @override
  String get walletCardBalanceCreditLeft => 'الائتمان المتبقي لي';

  @override
  String get walletCardBalanceOwed => 'المبلغ المستحق عليّ';

  @override
  String get walletCardBalanceChoose =>
      'حدّد ما يمثله هذا المبلغ ليُحسب الدين بشكل صحيح.';

  @override
  String get walletBillingCycleDayOptional => 'يوم دورة الفوترة (اختياري)';

  @override
  String get walletThisWillBeYourDefault => 'سيكون هذا حسابك الافتراضي';

  @override
  String get walletNothingRecordedAgainstThisAccount =>
      'لا توجد حركات مسجلة في هذا الحساب بعد.';

  @override
  String get walletAddAccount => 'إضافة حساب';

  @override
  String get walletYourAccounts => 'حساباتك';

  @override
  String get walletNoAccountsYet => 'لا توجد حسابات بعد';

  @override
  String get walletOutstanding => 'المستحق';

  @override
  String get walletAvailable => 'المتاح';

  @override
  String get walletLimit => 'الحد';

  @override
  String get walletBalance => 'الرصيد';

  @override
  String get walletUseThisWalletForNew =>
      'استخدام هذه المحفظة للمعاملات الجديدة';

  @override
  String get walletSelectIcon => 'اختيار أيقونة';

  @override
  String get walletSelectColor => 'اختيار لون';

  @override
  String get txYouNeedAtLeast2 => 'تحتاج إلى حسابين على الأقل لإجراء تحويل';

  @override
  String get txNoAccountTitle => 'لا يوجد حساب لتسجيل المعاملة فيه';

  @override
  String get txNoAccountBody =>
      'أضف حسابًا أو أعد فتح حساب مغلق، وسيصبح هذا النموذج جاهزًا.';

  @override
  String get txNoAccountAction => 'إدارة الحسابات';

  @override
  String get txDeleteTransaction => 'حذف المعاملة';

  @override
  String get txAreYouSureYouWant => 'هل تريد فعلًا حذف هذه المعاملة؟';

  @override
  String get txTransactionType => 'نوع المعاملة';

  @override
  String get txTransferFee => 'رسوم التحويل';

  @override
  String get txChargedSeparatelySoTheTransfer =>
      'تُسجل منفصلة ليبقى مبلغ التحويل متطابقًا.';

  @override
  String get txDeductedFrom => 'تُخصم من';

  @override
  String get txNoPaymentMethods => 'لا توجد طرق دفع';

  @override
  String get txNothingDeletedRecently => 'لم تحذف شيئًا مؤخرًا';

  @override
  String get txAnythingYouDeleteShowsUp =>
      'كل ما تحذفه يظهر هنا لمدة ثلاثين يومًا.';

  @override
  String get txNoRulesYet => 'لا توجد قواعد بعد';

  @override
  String get txClearAll => 'مسح الكل';

  @override
  String get txApplyFilters => 'تطبيق التصفية';

  @override
  String get txUpcomingOverdue => 'القادمة والمتأخرة';

  @override
  String get txnScheduledSection => 'المجدولة';

  @override
  String get txnScheduledHint => 'من دفعاتك المتكررة، وتُسجل في يومها';

  @override
  String get txNew => 'جديدة';

  @override
  String get txLoan => 'دين';

  @override
  String get goalStarted => 'تاريخ البدء';

  @override
  String get goalTargetDate => 'التاريخ المستهدف';

  @override
  String get goalWithADateTheGoal =>
      'عند تحديد تاريخ، يحسب الهدف كم تدخر كل يوم.';

  @override
  String get goalCountedTowardThisGoal => 'محسوبة ضمن هذا الهدف';

  @override
  String get goalGettingThere => 'تقترب من هدفك';

  @override
  String get goalSetATargetDateAnd =>
      'حدّد تاريخًا مستهدفًا ليُحسب لك كم تدخر.';

  @override
  String get reportSpendingInsights => 'تحليل المصروفات';

  @override
  String get reportNoSpendingDataForThis => 'لا توجد مصروفات في هذه الفترة';

  @override
  String get reportNoCategorySpendingData => 'لا توجد مصروفات حسب الفئة';

  @override
  String get reportNoSpendingDataAvailable => 'لا توجد بيانات مصروفات';

  @override
  String get reportBudgetVsActual => 'الميزانية مقابل الفعلي';

  @override
  String get reportNoActiveBudgets => 'لا توجد ميزانيات نشطة';

  @override
  String get reportCreateABudgetToTrack => 'أنشئ ميزانية لمتابعة مصروفاتك';

  @override
  String get budgetSpendingFasterThanThePeriod => 'إنفاقك أسرع من مرور الفترة.';

  @override
  String get budgetNothingRecordedInThisPeriod => 'لا شيء مسجل في هذه الفترة.';

  @override
  String budgetCardSemantics(String name, String spent, String limit) {
    return '$name، المستخدم $spent من $limit';
  }

  @override
  String budgetAmountLeft(String amount) {
    return 'متبقٍ $amount';
  }

  @override
  String budgetAmountOver(String amount) {
    return 'تجاوز بمقدار $amount';
  }

  @override
  String budgetDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متبقٍ $days يوم',
      many: 'متبقٍ $days يومًا',
      few: 'متبقٍ $days أيام',
      two: 'متبقٍ يومان',
      one: 'متبقٍ يوم واحد',
      zero: 'متبقٍ $days يوم',
    );
    return '$_temp0';
  }

  @override
  String get authPasswordResetSuccessfullyPleaseSign =>
      'تمت إعادة تعيين كلمة المرور. يرجى تسجيل الدخول.';

  @override
  String get authResendCode => 'إعادة إرسال الرمز';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authOrContinueWith => 'أو المتابعة باستخدام';

  @override
  String get authContinueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get authContinueWithApple => 'المتابعة باستخدام Apple';

  @override
  String get authSignUp => 'إنشاء حساب';

  @override
  String get authPleaseAcceptTheTermsAnd => 'يرجى الموافقة على الشروط والأحكام';

  @override
  String get authPasswordStrength => 'قوة كلمة المرور';

  @override
  String get authAlreadyHaveAnAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get authPersonalInformation => 'المعلومات الشخصية';

  @override
  String get authUpgradeToPremium => 'الترقية إلى بريميوم';

  @override
  String get authUnlockUnlimitedBudgetsAdvancedAnalytics =>
      'ميزانيات بلا حدود وتحليلات متقدمة والمزيد!';

  @override
  String get authUpgradeNow => 'الترقية الآن';

  @override
  String get authPremiumMember => 'مشترك بريميوم';

  @override
  String get authEnjoyingAllPremiumFeatures => 'تستمتع بكل ميزات بريميوم';

  @override
  String get authSaveChanges => 'حفظ التغييرات';

  @override
  String get authAreYouSureYouWant => 'هل تريد فعلًا تسجيل الخروج من حسابك؟';

  @override
  String get authChangeProfilePhoto => 'تغيير صورة الملف الشخصي';

  @override
  String get authTakePhoto => 'التقاط صورة';

  @override
  String get authUseYourCamera => 'باستخدام الكاميرا';

  @override
  String get authChooseFromGallery => 'اختيار من المعرض';

  @override
  String get authSelectAnExistingPhoto => 'اختيار صورة موجودة';

  @override
  String get authPhotoSelectedUploadFeatureComing =>
      'تم اختيار الصورة! ميزة الرفع قادمة قريبًا.';

  @override
  String get authNameCannotBeEmpty => 'لا يمكن ترك الاسم فارغًا';

  @override
  String get authProfileUpdatedSuccessfully => 'تم تحديث الملف الشخصي!';

  @override
  String get authTheAccountant => 'The Accountant';

  @override
  String get legalPrivacyTerms => 'الخصوصية والشروط';

  @override
  String get legalReviewTheseBeforeYouContinue => 'راجع ما يلي قبل المتابعة.';

  @override
  String get premiumLimitReached => 'بلغت الحد';

  @override
  String get aiChats => 'المحادثات';

  @override
  String get aiNewChat => 'محادثة جديدة';

  @override
  String get aiNoConversationsYet => 'لا توجد محادثات بعد';

  @override
  String get aiStartChattingAndYourThreads =>
      'ابدأ محادثة وستظهر محادثاتك هنا.';

  @override
  String get aiScanAReceipt => 'مسح إيصال';

  @override
  String get aiReadingYourReceipt => 'جارٍ قراءة الإيصال…';

  @override
  String get aiReviewSave => 'مراجعة وحفظ';

  @override
  String get aiWeReadThisFromYour =>
      'قرأنا هذه البيانات من إيصالك. راجعها وعدّل ما يلزم قبل الحفظ.';

  @override
  String get dashErrorLoadingFinancialData => 'خطأ في تحميل البيانات المالية';

  @override
  String get dashNoSpendingDataYet => 'لا توجد مصروفات بعد';

  @override
  String get dashManage => 'إدارة';

  @override
  String get dashAvailable => 'المتاح: ****';

  @override
  String get onboardWelcome => 'أهلًا بك!';

  @override
  String get onboardSelectYourDefaultCurrency => 'اختر عملتك الافتراضية';

  @override
  String get onboardLoadingCurrencies => 'جارٍ تحميل العملات...';

  @override
  String get onboardSetUpYourPrimaryWallet => 'جهّز محفظتك الرئيسية';

  @override
  String get onboardInitialBalanceOptional => 'الرصيد الافتتاحي (اختياري)';

  @override
  String get onboardYourAccountIsReadyTo => 'حسابك جاهز للاستخدام';

  @override
  String get onboardTipYouCanAddMore =>
      'نصيحة: يمكنك إضافة حسابات أخرى بعملات مختلفة في أي وقت من قسم المحافظ.';

  @override
  String get creditSettled => 'مسدد';

  @override
  String get creditOverdue => 'متأخر';

  @override
  String creditTabCredit(int count) {
    return 'لي ($count)';
  }

  @override
  String creditTabDebt(int count) {
    return 'عليّ ($count)';
  }

  @override
  String get creditNetOutstanding => 'صافي الديون';

  @override
  String get creditAllSettled => 'كل الديون مسددة';

  @override
  String get creditOthersOweYou => 'لك عند الآخرين';

  @override
  String get creditYouOweOthers => 'عليك للآخرين';

  @override
  String creditOverdueCount(int count) {
    return 'المتأخرة: $count';
  }

  @override
  String get creditEmptyAll => 'لا توجد ديون لك أو عليك';

  @override
  String get creditEmptyLent => 'لم تقرض أحدًا';

  @override
  String get creditEmptyBorrowed => 'لم تقترض من أحد';

  @override
  String get creditEmptyAllSettled => 'كل شيء مسدد.';

  @override
  String get creditEmptyHint =>
      'أضف المال الذي أقرضته أو اقترضته لتعرف ما لك وما عليك.';

  @override
  String get creditShowAll => 'عرض الكل';

  @override
  String get creditShowUnpaid => 'عرض غير المسدد فقط';

  @override
  String get creditMoneyLent => 'مال أقرضته';

  @override
  String get creditMoneyBorrowed => 'مال اقترضته';

  @override
  String get creditTheyOweYou => 'لك';

  @override
  String get creditYouOwe => 'عليك';

  @override
  String get creditMarkCollected => 'تسجيل السداد لي';

  @override
  String creditPaidOf(String paid, String total) {
    return 'تم سداد $paid من $total';
  }

  @override
  String get creditRecord => 'تسجيل';

  @override
  String get subRecurring => 'متكررة';

  @override
  String get subPaused => 'متوقفة';

  @override
  String get subAsksFirst => 'بعد تأكيدك';

  @override
  String get subFrequency => 'التكرار';

  @override
  String get notifMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notifTryAgain => 'إعادة المحاولة';

  @override
  String get notifStayOnTopOfYour => 'تابع أموالك أولًا بأول';

  @override
  String get notifNoNotificationsYet => 'لا توجد إشعارات بعد';

  @override
  String get notifWhenYouReceiveNotificationsThey =>
      'عندما تصلك إشعارات، ستظهر هنا.';

  @override
  String get startupNothingHasBeenChangedOr => 'لم يتغير أو يُحذف أي شيء.';

  @override
  String get sharedIncludeCryptoCurrencies => 'تضمين العملات الرقمية';

  @override
  String get sharedTotalBalance => 'إجمالي الرصيد';

  @override
  String get heatmapTitle => 'إيقاع الأيام';

  @override
  String get heatmapSpentMore => 'مصروف أكثر';

  @override
  String get heatmapEarnedMore => 'دخل أكثر';

  @override
  String amountsLeftOutNoRate(int count, String currency) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count معاملة غير معروضة: لا يتوفر سعر صرف بين عملات حساباتها و$currency',
      many:
          '$count معاملة غير معروضة: لا يتوفر سعر صرف بين عملات حساباتها و$currency',
      few:
          '$count معاملات غير معروضة: لا يتوفر سعر صرف بين عملات حساباتها و$currency',
      two:
          'معاملتان غير معروضتين: لا يتوفر سعر صرف بين عملات حساباتهما و$currency',
      one:
          'معاملة واحدة غير معروضة: لا يتوفر سعر صرف بين عملة حسابها و$currency',
      zero:
          '$count معاملة غير معروضة: لا يتوفر سعر صرف بين عملات حساباتها و$currency',
    );
    return '$_temp0.';
  }

  @override
  String get heatmapNothingYet => 'لا شيء مسجل في هذه الفترة بعد.';

  @override
  String get heatmapNetForRange => 'الصافي خلال هذه الفترة';

  @override
  String get layoutTitle => 'ترتيب الرئيسية';

  @override
  String get layoutSubtitle =>
      'أعد ترتيب الشاشة الرئيسية أو أخفِ ما لا تستخدمه';

  @override
  String get layoutExplain =>
      'اسحب لإعادة الترتيب. ما توقفه يحتفظ بمكانه، فيعود إليه عند تشغيله من جديد.';

  @override
  String get layoutReset => 'استعادة الترتيب الافتراضي';

  @override
  String get layoutAllHidden =>
      'كل الأقسام مخفية. ستكون الشاشة الرئيسية فارغة.';

  @override
  String get layoutSectionGreeting => 'التحية';

  @override
  String get layoutSectionAccounts => 'الحسابات';

  @override
  String get layoutSectionQuickStats => 'الدخل والمصروفات';

  @override
  String get layoutSectionQuickLinks => 'الاختصارات';

  @override
  String get layoutSectionSpendingChart => 'نظرة على المصروفات';

  @override
  String get layoutSectionRecent => 'آخر المعاملات';

  @override
  String get layoutSectionBudgets => 'تقدم الميزانيات';

  @override
  String get layoutSectionGoals => 'الأهداف المثبتة';

  @override
  String get shortcutAddExpense => 'إضافة مصروف';

  @override
  String get shortcutAddIncome => 'إضافة دخل';

  @override
  String get shortcutScanReceipt => 'مسح إيصال';

  @override
  String get shortcutTransactions => 'المعاملات';

  @override
  String get backupBusySyncing =>
      'المزامنة جارية. انتظر حتى تنتهي قبل الاستعادة.';

  @override
  String get appearanceTitle => 'المظهر';

  @override
  String get themeSunriseLight => 'الشروق الفاتح';

  @override
  String get themeSunriseDark => 'الشروق الداكن';

  @override
  String get themeUnlockAll => 'فتح كل السمات';

  @override
  String get themeAccentSunrise => 'الشروق';

  @override
  String get themeAccentSapphire => 'ياقوت أزرق';

  @override
  String get themeAccentEmerald => 'الزمرد';

  @override
  String get themeAccentRuby => 'ياقوت أحمر';

  @override
  String get themeAccentAmethyst => 'الجمشت';

  @override
  String get themeAccentGraphite => 'الجرافيت';

  @override
  String themeAppearanceValue(String accent, String mode) {
    return '$accent، $mode';
  }

  @override
  String get navToday => 'اليوم';

  @override
  String get navAdd => 'إضافة';

  @override
  String get navStats => 'إحصاءات';

  @override
  String get navMore => 'المزيد';

  @override
  String get walkthroughAddTitle => 'أضف في ثوانٍ';

  @override
  String get walkthroughAddBody => 'اضغط «إضافة» لتسجيل مصروف أو دخل أو تحويل.';

  @override
  String get walkthroughStatsTitle => 'اعرف أين يذهب مالك';

  @override
  String get walkthroughStatsBody =>
      'رسوم بيانية بالأسبوع والشهر والسنة، وحسب الفئة.';

  @override
  String get walkthroughMoreTitle => 'الباقي في «المزيد»';

  @override
  String get walkthroughMoreBody =>
      'الميزانيات والأهداف والديون والاشتراكات ومدربك المالي والإعدادات. أنت جاهز!';

  @override
  String get walkthroughBalanceTitle => 'صافي الثروة والمحافظ';

  @override
  String get walkthroughBalanceBody =>
      'اضغط البطاقة لترى الصورة كاملة، أو «المحافظ» لترى كل حساب ورصيده.';

  @override
  String get txTransfer => 'تحويل';

  @override
  String get txUncategorized => 'بلا فئة';

  @override
  String todayGoodMorning(String name) {
    return 'صباح الخير، $name';
  }

  @override
  String todayGoodAfternoon(String name) {
    return 'نهارك سعيد، $name';
  }

  @override
  String todayGoodEvening(String name) {
    return 'مساء الخير، $name';
  }

  @override
  String get todayGoodMorningPlain => 'صباح الخير';

  @override
  String get todayGoodAfternoonPlain => 'نهارك سعيد';

  @override
  String get todayGoodEveningPlain => 'مساء الخير';

  @override
  String get todayNetWorth => 'صافي الثروة';

  @override
  String todayThisMonthDelta(String amount) {
    return '$amount هذا الشهر';
  }

  @override
  String get todayEarned => 'الدخل';

  @override
  String get todaySpent => 'المصروفات';

  @override
  String get todayTitle => 'اليوم';

  @override
  String get todayRecent => 'الأخيرة';

  @override
  String get todayAllActivity => 'كل الحركات';

  @override
  String get todayNothingYet => 'لا شيء بعد اليوم';

  @override
  String get todayNothingYetBody => 'اضغط «إضافة» لتسجيل أول معاملة.';

  @override
  String get todayCoachTitle => 'اسأل مدربك المالي';

  @override
  String get todayCoachBody => 'إجابات وتنبيهات من واقع مصروفاتك';

  @override
  String get todayNotifications => 'الإشعارات';

  @override
  String get todayWithinBudget => 'ضمن الميزانية';

  @override
  String get todayOverBudget => 'تجاوزت الميزانية';

  @override
  String get todayNetCredit => 'صافي ما لك';

  @override
  String get todayNetDebt => 'صافي ما عليك';

  @override
  String get todayMonthly => 'شهريًا';

  @override
  String get walletsTitle => 'المحافظ';

  @override
  String get walletsAddHint => 'إضافة بنك، نقد، ادخار…';

  @override
  String get walletsPlanning => 'التخطيط';

  @override
  String get walletsUpcoming => 'القادمة';

  @override
  String walletsUpcomingSub(int count, String amount) {
    return 'المستحق: $count · $amount';
  }

  @override
  String get walletsUpcomingNone => 'لا شيء مستحق قريبًا';

  @override
  String get walletsLendBorrow => 'الديون والسلف';

  @override
  String get splitTitle => 'تقسيم فاتورة';

  @override
  String get splitSubtitle =>
      'قسّم فاتورة مع أصدقائك، وما عليهم يُضاف إلى «الديون والسلف»';

  @override
  String get splitWhatFor => 'لأي شيء كانت';

  @override
  String get splitTotal => 'الإجمالي';

  @override
  String get splitPeople => 'الأشخاص';

  @override
  String get splitYou => 'أنت';

  @override
  String get splitIncludeMe => 'لي حصة فيها';

  @override
  String get splitIncludeMeSub => 'أوقفه إذا دفعت عن الآخرين فقط';

  @override
  String get splitAddPerson => 'إضافة شخص';

  @override
  String get splitPersonName => 'الاسم';

  @override
  String get splitKnownPeople => 'من «الديون والسلف»';

  @override
  String get splitRemove => 'إزالة';

  @override
  String get splitPaidBy => 'من دفع';

  @override
  String get splitHow => 'طريقة التقسيم';

  @override
  String get splitEqual => 'بالتساوي';

  @override
  String get splitExact => 'بالمبالغ';

  @override
  String get splitPercent => 'بالنسبة';

  @override
  String get splitShares => 'بالحصص';

  @override
  String get splitYourShare => 'حصتك';

  @override
  String get splitOwesYou => 'عليه لك';

  @override
  String splitYouOwe(String name) {
    return 'عليك لـ $name';
  }

  @override
  String get splitPaidTheBill => 'دفع الفاتورة';

  @override
  String splitSettlesWith(String name) {
    return 'يسوّي الحساب مع $name';
  }

  @override
  String splitSummaryIPaid(String total, String owed) {
    return 'يُخصم $total من حسابك، ولك منها $owed عند الآخرين';
  }

  @override
  String splitSummaryTheyPaid(String name, String amount) {
    return 'لا يُخصم شيء من حسابك الآن، وعليك $amount لـ $name';
  }

  @override
  String get splitPercentLabel => 'النسبة من الفاتورة';

  @override
  String get splitSave => 'تقسيم';

  @override
  String get splitSaved => 'تم تسجيل التقسيم';

  @override
  String get splitNeedCategory => 'اختر فئة أولًا.';

  @override
  String get splitThisBill => 'تقسيم هذه الفاتورة';

  @override
  String get splitThisBillSub =>
      'مع الأصدقاء، وما عليهم يُضاف إلى «الديون والسلف»';

  @override
  String get splitPartOf => 'فاتورة مقسمة';

  @override
  String walletsOwedToYou(String amount) {
    return 'لك $amount';
  }

  @override
  String walletsYouOwe(String amount) {
    return 'عليك $amount';
  }

  @override
  String get walletsAllSettled => 'كل الديون مسددة';

  @override
  String get walletsGoals => 'الأهداف';

  @override
  String walletsGoalsSub(int count) {
    return 'النشطة: $count';
  }

  @override
  String get walletsBudgets => 'الميزانيات';

  @override
  String get walletsSubscriptions => 'الاشتراكات';

  @override
  String get walletsTransfer => 'تحويل بين المحافظ';

  @override
  String get walletsArchived => 'المؤرشفة';

  @override
  String walletsDeleteMessage(String name) {
    return 'حذف «$name»؟ ستُحذف معه كل المعاملات في هذا الحساب.';
  }

  @override
  String walletsDeleted(String name) {
    return 'تم حذف $name';
  }

  @override
  String walletsSetDefaultDone(String name) {
    return 'أصبح $name حسابك الافتراضي';
  }

  @override
  String get walletsCreateFailed => 'تعذر إنشاء الحساب. حاول مرة أخرى.';

  @override
  String get walletsEmptyBody => 'أنشئ حسابك الأول لتبدأ المتابعة.';

  @override
  String get walletsTypeBank => 'حساب بنكي';

  @override
  String get walletsTypeCard => 'بطاقة ائتمانية';

  @override
  String get walletsTypeCash => 'نقد';

  @override
  String get walletsTypeOther => 'حساب';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get moreGoPremium => 'الترقية إلى بريميوم';

  @override
  String get moreGoPremiumBody => 'مساعد ذكي ومزامنة سحابية وسمات';

  @override
  String get moreUnlock => 'فتح';

  @override
  String get morePremiumActive => 'اشتراك بريميوم فعال';

  @override
  String get sectionPreferences => 'التفضيلات';

  @override
  String get sectionTools => 'أدوات المال';

  @override
  String get moreAiAssistant => 'المساعد الذكي';

  @override
  String get moreAiAssistantSub => 'اسأل عن أموالك';

  @override
  String get moreSignOutConfirm => 'تسجيل الخروج من حسابك على هذا الجهاز؟';

  @override
  String get moreSignOutFailed => 'تعذر تسجيل الخروج. حاول مرة أخرى.';

  @override
  String get moreDeviceOnlyBody =>
      'لا تُنسخ بيانات الحسابات المجانية إلى السحابة، لذا قد تفقدها عند إعادة التثبيت أو تغيير الهاتف. اشترك للحصول على المزامنة السحابية، أو صدّر نسخة احتياطية بانتظام.';

  @override
  String get moreUpgradeToPremium => 'الترقية إلى بريميوم';

  @override
  String get moreUser => 'أنت';

  @override
  String get statsTitle => 'إحصاءات';

  @override
  String get statsWeek => 'أسبوع';

  @override
  String get statsMonth => 'شهر';

  @override
  String get statsYear => 'سنة';

  @override
  String get statsSpending => 'المصروفات';

  @override
  String get statsIncome => 'الدخل';

  @override
  String get statsCategories => 'الفئات';

  @override
  String get statsSpent => 'المصروفات';

  @override
  String get statsEarned => 'الدخل';

  @override
  String get statsNet => 'الصافي';

  @override
  String get statsThisMonth => 'هذا الشهر';

  @override
  String statsVsLastMonth(String change) {
    return '$change عن الشهر الماضي';
  }

  @override
  String get statsInsightsSub => 'ملخص هذا الشهر واتجاهاته ونصائح';

  @override
  String get statsAskCoach => 'اسأل المدرب الذكي عن هذا';

  @override
  String statsOverBy(String amount) {
    return 'تجاوز بمقدار $amount';
  }

  @override
  String statsRemaining(String percent) {
    return 'متبقٍ $percent%';
  }

  @override
  String get activityAll => 'الكل';

  @override
  String get activitySpent => 'المصروفات';

  @override
  String get activityEarned => 'الدخل';

  @override
  String get activityTransfers => 'التحويلات';

  @override
  String activitySoFar(String month) {
    return '$month حتى الآن';
  }

  @override
  String activityNet(String amount) {
    return 'الصافي $amount';
  }

  @override
  String activitySearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة في كل الأشهر',
      many: '$count نتيجة في كل الأشهر',
      few: '$count نتائج في كل الأشهر',
      two: 'نتيجتان في كل الأشهر',
      one: 'نتيجة واحدة في كل الأشهر',
      zero: '$count نتيجة في كل الأشهر',
    );
    return '$_temp0';
  }

  @override
  String get statsPeriodLast7Days => 'آخر 7 أيام';

  @override
  String get statsPeriodThisMonth => 'هذا الشهر';

  @override
  String get statsPeriodThisYear => 'هذه السنة';

  @override
  String statsCategoryCount(String period, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: '$count معاملة',
    );
    return '$period · $_temp0';
  }

  @override
  String activitySearchNothingTitle(String query) {
    return 'لا توجد نتائج لـ «$query»';
  }

  @override
  String get activitySearchNothingBody =>
      'بحثنا في كل الأشهر. جرّب كلمات أقل أو كتابة أخرى، أو أزل أحد عوامل التصفية.';

  @override
  String get activityIn => 'وارد';

  @override
  String get activityOut => 'صادر';

  @override
  String get activityToday => 'اليوم';

  @override
  String get activityYesterday => 'أمس';

  @override
  String get activityTomorrow => 'غدًا';

  @override
  String get activityEmptyFutureTitle => 'لا توجد معاملات مخطط لها';

  @override
  String activityEmptyFutureBody(String month) {
    return 'أضف دفعات قادمة لشهر $month';
  }

  @override
  String get activityEmptyNowTitle => 'لا توجد معاملات بعد';

  @override
  String get activityEmptyNowBody => 'ابدأ تسجيل مصروفاتك هذا الشهر';

  @override
  String get activityEmptyPastTitle => 'لا توجد معاملات';

  @override
  String activityEmptyPastBody(String month) {
    return 'لا توجد سجلات لشهر $month';
  }

  @override
  String activityDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة واحدة',
      zero: '$count معاملة',
    );
    return 'تم حذف $_temp0';
  }

  @override
  String activityMovedToCategory(int count, String name) {
    return 'تم نقل المحدد ($count) إلى $name';
  }

  @override
  String get activityMixedCurrencies =>
      'هذه المعاملات بعملات مختلفة، فلا يوجد حساب واحد يمكن نقلها كلها إليه. حدّد معاملات بعملة واحدة.';

  @override
  String activityMovedPartial(int count) {
    return 'تم النقل ($count)، وبقيت التحويلات في مكانها';
  }

  @override
  String activityMoved(int count) {
    return 'تم النقل إلى حساب آخر ($count)';
  }

  @override
  String activityRedated(int count) {
    return 'تم تغيير التاريخ ($count)';
  }

  @override
  String get activityNothingToPay => 'لا شيء بانتظار الدفع';

  @override
  String activityMarkedPaid(int count) {
    return 'تم التحديد كمدفوعة ($count)';
  }

  @override
  String activityCopiedPartial(int count) {
    return 'تم النسخ ($count)، ولا يمكن نسخ التحويلات وحدها';
  }

  @override
  String activityCopied(int count) {
    return 'تم النسخ ($count)';
  }

  @override
  String get activityDeleteOneBody => 'ستُحذف من سجلاتك ويُعاد حساب رصيدك.';

  @override
  String get activitySearch => 'بحث';

  @override
  String get addNewExpense => 'مصروف جديد';

  @override
  String get addNewIncome => 'دخل جديد';

  @override
  String get addNewTransfer => 'تحويل جديد';

  @override
  String get addEditTitle => 'تعديل المعاملة';

  @override
  String get addAmount => 'المبلغ';

  @override
  String get addCategory => 'الفئة';

  @override
  String get addMore => 'المزيد';

  @override
  String get addWallet => 'المحفظة';

  @override
  String addChangeDate(String date) {
    return 'تغيير التاريخ، $date';
  }

  @override
  String addChangeTime(String time) {
    return 'تغيير الوقت، $time';
  }

  @override
  String get addSwapAccounts => 'تبديل الحسابين';

  @override
  String get notifCheckTitle => 'فحص الإشعارات';

  @override
  String get notifAllowed => 'الإشعارات مسموح بها';

  @override
  String get notifAllowedHint => 'يمكن أن تصل التذكيرات إلى هذا الهاتف';

  @override
  String get notifBlocked => 'الإشعارات متوقفة';

  @override
  String get notifBlockedHint => 'اضغط للسماح بها، وإلا فلن يصلك شيء';

  @override
  String get notifSendTest => 'إرسال إشعار تجريبي';

  @override
  String get notifSendTestHint =>
      'يُرسل من خادمنا، بالطريقة التي تصل بها التذكيرات';

  @override
  String get notifSending => 'جارٍ الإرسال…';

  @override
  String get notifTestSent =>
      'تم الإرسال. سيظهر خلال ثوانٍ، وفي صندوق إشعاراتك.';

  @override
  String notifTestFailed(String reason) {
    return 'تعذر الإرسال: $reason';
  }

  @override
  String get notifTestOffline => 'لا يوجد اتصال بالخادم';

  @override
  String get notifDailyPrimerBody =>
      'سيرسل لك The Accountant تذكيرًا يوميًا لطيفًا لتسجيل مصروفاتك في الوقت الذي تختاره. ويحتاج إلى إذن لعرض الإشعارات.';

  @override
  String get notifPrimerShow => 'عرض إشعارات التذكير';

  @override
  String get notifPrimerTime => 'تصل في الوقت الذي تختاره';

  @override
  String get notifPrimerOff => 'يمكنك إيقافها في أي وقت';

  @override
  String get notifPrimerAllow => 'سماح';

  @override
  String get cardBillsTitle => 'فواتير البطاقات';

  @override
  String get cardBillsSubtitle =>
      'كشوف البطاقات الائتمانية ومواعيد السداد والتذكيرات';

  @override
  String get cardBillsEmptyTitle => 'لا توجد بطاقات ائتمانية بعد';

  @override
  String get cardBillsEmptyBody =>
      'أضف حسابًا من نوع «بطاقة ائتمانية»، وحدّد يوم الكشف ويوم السداد، وستظهر فواتيره هنا.';

  @override
  String get cardBillsAddCard => 'إضافة بطاقة';

  @override
  String get cardStatementDay => 'يوم الكشف';

  @override
  String get cardStatementDayHint =>
      'اليوم الذي تصدر فيه الفاتورة كل شهر، وتشمل كل ما سُجل حتى نهايته.';

  @override
  String get cardDueDay => 'آخر يوم للسداد';

  @override
  String get cardDueDayHint =>
      'آخر يوم لسداد الفاتورة، عند أول حلول له بعد صدور الكشف.';

  @override
  String get cardRemindTitle => 'تذكيري';

  @override
  String get cardRemindHint =>
      'قبل موعد السداد، إذا بقي جزء من الفاتورة غير مدفوع. يصل نحو 9 صباحًا.';

  @override
  String get cardRemindOff => 'إيقاف';

  @override
  String cardRemindDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'قبلها بـ $days يوم',
      many: 'قبلها بـ $days يومًا',
      few: 'قبلها بـ $days أيام',
      two: 'قبلها بيومين',
      one: 'قبلها بيوم',
      zero: 'قبل $days يوم',
    );
    return '$_temp0';
  }

  @override
  String get cardNotSet => 'غير محدد';

  @override
  String cardDayOfMonth(int day) {
    return 'يوم $day';
  }

  @override
  String get cardSetUpBody =>
      'حدّد يوم الكشف ويوم السداد لترى فواتير هذه البطاقة ويصلك تذكير قبل موعدها.';

  @override
  String get cardSetUp => 'تحديد التواريخ';

  @override
  String cardDueBy(String date) {
    return 'المتبقي للسداد قبل $date';
  }

  @override
  String get cardLeftToPay => 'المتبقي للسداد';

  @override
  String cardStatementClosed(String date) {
    return 'كشف $date';
  }

  @override
  String get cardPaidSince => 'المدفوع بعده';

  @override
  String cardThisCycle(String date) {
    return 'المصروف بعده، والكشف القادم $date';
  }

  @override
  String cardPaymentTitle(String card) {
    return 'سداد فاتورة $card';
  }

  @override
  String get cardEdit => 'تعديل البطاقة';

  @override
  String get cardEarlierStatements => 'كشوف سابقة';

  @override
  String get cardPaidShort => 'مدفوعة';

  @override
  String cardUnpaidShort(String amount) {
    return 'غير مدفوع $amount';
  }

  @override
  String get cardStatusNotSetUp => 'التواريخ غير محددة';

  @override
  String get cardStatusNothingDue => 'لا شيء مستحق';

  @override
  String get cardStatusPaid => 'مدفوعة';

  @override
  String cardStatusDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مستحقة خلال $days يوم',
      many: 'مستحقة خلال $days يومًا',
      few: 'مستحقة خلال $days أيام',
      two: 'مستحقة خلال يومين',
      one: 'مستحقة غدًا',
      zero: 'مستحقة خلال $days يوم',
    );
    return '$_temp0';
  }

  @override
  String get cardStatusDueToday => 'مستحقة اليوم';

  @override
  String get cardStatusOverdue => 'متأخرة';

  @override
  String cardPaidOf(String paid, String owed) {
    return 'تم سداد $paid من $owed';
  }

  @override
  String get cardPayBill => 'سداد الفاتورة';

  @override
  String cardPayTitle(String card) {
    return 'سداد $card';
  }

  @override
  String get cardPayHint =>
      'سدّدها كاملة أو سدّد جزءًا منها. كل ما تدفعه يُحسب من هذه الفاتورة، ويبقى الباقي مستحقًا.';

  @override
  String cardPayFull(String amount) {
    return 'سداد كامل، $amount';
  }

  @override
  String get cardPayFullHint => 'كل المتبقي من هذه الفاتورة';

  @override
  String get cardPayOther => 'سداد مبلغ آخر';

  @override
  String get cardPayOtherHint => 'دفعة جزئية أو أكثر من الفاتورة';

  @override
  String get addNoteHint => 'إضافة ملاحظة';

  @override
  String get addRepeatMonthly => 'تكرار شهري';

  @override
  String get addMoreOptions => 'خيارات أخرى';

  @override
  String get addMoreOptionsHint => 'تكرار، دين، تقسيم، طريقة دفع، ميزانية، هدف';

  @override
  String get addForeign => 'عملة أخرى';

  @override
  String get addForeignHint => 'مال استلمته أو دفعته بالدولار أو بعملة أخرى';

  @override
  String get addForeignIntro =>
      'المبلغ أعلاه هو ما وصل إلى هذا الحساب. أدخل قيمته بالعملة الأخرى.';

  @override
  String get addForeignCurrency => 'العملة';

  @override
  String addForeignAmount(String currency) {
    return 'المبلغ بعملة $currency';
  }

  @override
  String get addForeignFee => 'رسوم خُصمت منفصلة';

  @override
  String get addForeignFeeHelp =>
      'اتركه فارغًا إذا لم تكن هناك رسوم، أو إذا خُصمت قبل وصول المال.';

  @override
  String get addForeignFeeAccount => 'خُصمت الرسوم من';

  @override
  String get addForeignRemove => 'إزالة';

  @override
  String get txnConversion => 'التحويل بين العملات';

  @override
  String txnRateLine(String from, String rate, String to) {
    return '1 $from يساوي $rate $to';
  }

  @override
  String txnFeeLine(String amount) {
    return 'الرسوم $amount';
  }

  @override
  String get addScanReceipt => 'مسح إيصال';

  @override
  String get addDelete => 'حذف المعاملة';

  @override
  String get addTypeExpense => 'مصروف';

  @override
  String get addTypeIncome => 'دخل';

  @override
  String get addTypeTransfer => 'تحويل';

  @override
  String get gatePremium => 'بريميوم';

  @override
  String get gateUnlock => 'افتحها مع بريميوم';

  @override
  String get gateFootnote => 'مدى الحياة أو اشتراك · استعادة في أي وقت';

  @override
  String get aiCoachTitle => 'تعرّف على مدربك المالي';

  @override
  String get aiCoachBody =>
      'اسأل بكلمات بسيطة، واحصل على إجابات وتنبيهات وخطط من واقع مصروفاتك.';

  @override
  String get aiAssistantTitle => 'المساعد الذكي';

  @override
  String get aiAskAnything => 'اسأل عن أموالك…';

  @override
  String get aiSend => 'إرسال';

  @override
  String get aiCopy => 'نسخ';

  @override
  String get aiCopied => 'تم النسخ';

  @override
  String get aiRetry => 'إعادة المحاولة';

  @override
  String get aiDismiss => 'إغلاق';

  @override
  String get aiTyping => 'المدرب يكتب';

  @override
  String aiStarterCategory(String category) {
    return 'أين ذهبت مصروفات $category؟';
  }

  @override
  String get aiStarterBudgets => 'هل أسير وفق ميزانياتي؟';

  @override
  String get aiStarterUpcoming => 'ما الفواتير القادمة؟';

  @override
  String get aiStarterAnalyze => 'حلّل نمط مصروفاتي الأخيرة';

  @override
  String get aiStarterBudgetTips => 'أعطني نصائح لميزانية أفضل';

  @override
  String get aiStarterSave => 'كيف أدخر مالًا أكثر؟';

  @override
  String aiDeleteChatBody(String title) {
    return 'سيتم حذف «$title» نهائيًا.';
  }

  @override
  String get aiJustNow => 'الآن';

  @override
  String get aiErrorTitle => 'تعذر على المدرب الإجابة';

  @override
  String get paywallActiveTagline => 'شكرًا لدعمك!';

  @override
  String get paywallProcessing => 'جارٍ المعالجة…';

  @override
  String paywallTriggered(String feature) {
    return '$feature: ميزة ضمن بريميوم';
  }

  @override
  String paywallDaysRemaining(int days) {
    return 'الأيام المتبقية: $days';
  }

  @override
  String get paywallFeatSync => 'مزامنة سحابية';

  @override
  String get paywallFeatSyncSub => 'كل الأجهزة';

  @override
  String get paywallFeatAi => 'المساعد الذكي';

  @override
  String get paywallFeatAiSub => 'بلا حدود ولا إعلانات';

  @override
  String get paywallFeatOcr => 'مسح الإيصالات';

  @override
  String get paywallFeatOcrSub => 'قراءة ذكية';

  @override
  String get paywallFeatInsights => 'تحليل المصروفات';

  @override
  String get paywallFeatInsightsSub => 'اتجاهات شهرية';

  @override
  String get paywallFeatThemes => '5 سمات';

  @override
  String get paywallFeatThemesSub => 'حصرية';

  @override
  String get paywallFeatPdf => 'تقارير PDF';

  @override
  String get paywallFeatPdfSub => 'يبقى CSV مجانيًا';

  @override
  String get paywallFeatUnlimited => 'بلا حدود';

  @override
  String get paywallFeatUnlimitedSub => 'محافظ وميزانيات';

  @override
  String get paywallFeatSupport => 'دعم بأولوية';

  @override
  String get paywallFeatSupportSub => 'ردود أسرع';

  @override
  String get paywallPerMonth => '/شهر';

  @override
  String get paywallPerYear => '/سنة';

  @override
  String get paywallOnce => 'مرة واحدة';

  @override
  String get paywallMonthlyDesc => 'يُدفع شهريًا';

  @override
  String get paywallYearlyDesc => 'يُدفع سنويًا';

  @override
  String paywallTrial(String trial, String rest) {
    return '$trial مجانًا، ثم $rest';
  }

  @override
  String get paywallCtaLifetime => 'احصل عليه مدى الحياة';

  @override
  String get paywallCtaYearly => 'بدء الخطة السنوية';

  @override
  String get paywallCtaMonthly => 'بدء الخطة الشهرية';

  @override
  String get paywallFootLifetime => 'شراء لمرة واحدة · بلا اشتراك';

  @override
  String get paywallFootSubscription =>
      'يتجدد تلقائيًا · يمكن الإلغاء من المتجر في أي وقت';

  @override
  String get paywallTerms =>
      'تُحصَّل قيمة الاشتراك من حسابك في App Store أو Google Play، ويتجدد تلقائيًا ما لم يُلغَ قبل 24 ساعة على الأقل من نهاية الفترة الحالية.';

  @override
  String get paywallIapUnavailable =>
      'عمليات الشراء داخل التطبيق غير متاحة على هذا الجهاز. تأكد من تثبيت خدمات Google Play ومن أن التطبيق مثبت من متجر Play.';

  @override
  String get paywallLoadingPlans => 'جارٍ تحميل الخطط…';

  @override
  String get paywallPlansFailed =>
      'تعذر تحميل الخطط. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get paywallTryAgain => 'إعادة المحاولة';

  @override
  String get paywallRestored => 'تمت استعادة المشتريات';

  @override
  String get paywallPurchased => 'أهلًا بك في بريميوم!';

  @override
  String get paywallLifetimeNever => 'الاشتراك مدى الحياة لا ينتهي أبدًا';

  @override
  String get helpSearchQuestions => 'البحث في الأسئلة';

  @override
  String get helpStepWallets => 'أضف محافظ';

  @override
  String get helpStepCategories => 'اختر الفئات';

  @override
  String get helpStepTrack => 'سجّل يوميًا';

  @override
  String get splashTagline => 'أموالك أوضح.';

  @override
  String get introStep1 => 'نعدّ نقودك…';

  @override
  String get introStep2 => 'نوقظ محافظك…';

  @override
  String get introStep3 => 'نلمّع الرسوم البيانية…';

  @override
  String get introStep4 => 'أوشكنا على الانتهاء…';

  @override
  String get introTipLabel => 'نصيحة مالية';

  @override
  String get introTip1 => 'ادفع لنفسك أولًا: انقل مدخراتك يوم نزول الراتب.';

  @override
  String get introTip2 =>
      'المصروفات اليومية الصغيرة تتراكم. وتسجيلها نصف الطريق.';

  @override
  String get introTip3 =>
      'صندوق طوارئ يكفي 3 أشهر يحوّل المفاجآت إلى إزعاج بسيط.';

  @override
  String get introTip4 => 'راجع اشتراكاتك كل شهر، وألغِ ما لم تستخدمه.';

  @override
  String get introTip5 => 'حدّد مهمة لكل مبلغ قبل أن يبدأ الشهر.';

  @override
  String get introTip6 => 'انتظر 24 ساعة قبل أي شراء لم تخطط له.';

  @override
  String get introTip7 => 'الميزانية ليست قيدًا، بل إذن بالإنفاق على ما يهمك.';

  @override
  String get introTip8 => 'احتفل بالخطوات الصغيرة: كل هدف يبدأ بأول إيداع.';

  @override
  String get adConfirmTitleAiCall => 'احصل على طلب ذكاء اصطناعي إضافي';

  @override
  String get adConfirmTitleTheme => 'جرّب سمات بريميوم لمدة 24 ساعة';

  @override
  String get adConfirmTitlePdf => 'تصدير تقرير PDF واحد';

  @override
  String get adConfirmBodyAiCall =>
      'استخدمت طلبات الذكاء الاصطناعي المجانية لهذا الشهر. شاهد إعلانًا قصيرًا لتحصل على طلب إضافي.';

  @override
  String get adConfirmBodyTheme =>
      'شاهد إعلانًا قصيرًا لتحصل على كل سمات بريميوم خلال الـ 24 ساعة القادمة.';

  @override
  String get adConfirmBodyPdf => 'شاهد إعلانًا قصيرًا لتصدير تقرير PDF واحد.';

  @override
  String get adConfirmWarning => 'ستشاهد إعلانًا الآن. هل تريد المتابعة؟';

  @override
  String adConfirmLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count إعلان متاح هذا الشهر',
      many: 'بقي $count إعلانًا متاحًا هذا الشهر',
      few: 'بقي $count إعلانات متاحة هذا الشهر',
      two: 'بقي إعلانان متاحان هذا الشهر',
      one: 'بقي إعلان واحد متاح هذا الشهر',
      zero: 'لا إعلانات أخرى متاحة هذا الشهر ($count)',
    );
    return '$_temp0';
  }

  @override
  String get adPremiumPitch =>
      'يحصل مشتركو بريميوم على ذكاء اصطناعي بلا حدود وكل السمات وتقارير PDF، دون أي إعلانات.';

  @override
  String get adWatch => 'مشاهدة الإعلان';

  @override
  String get adGetPremium => 'اشترك في بريميوم';

  @override
  String get adNotNow => 'ليس الآن';

  @override
  String get adLoading => 'جارٍ تحميل الإعلان…';

  @override
  String get adVerifying => 'جارٍ تأكيد مكافأتك…';

  @override
  String get adUnavailable =>
      'لا يوجد إعلان متاح الآن. حاول مرة أخرى بعد قليل.';

  @override
  String get adSkipped => 'أُغلق الإعلان قبل نهايته، لذا لم يُفتح شيء.';

  @override
  String get adRewardAiCall => 'تم! لديك طلب ذكاء اصطناعي إضافي.';

  @override
  String get adRewardTheme => 'فُتحت سمات بريميوم لمدة 24 ساعة.';

  @override
  String get adRewardPdf => 'أصبح بإمكانك تصدير تقرير PDF واحد.';

  @override
  String get adMonthlyCapReached =>
      'انتهت إعلانات هذا الشهر. تعود طلباتك المجانية في اليوم الأول من الشهر، أو اشترك في بريميوم لاستخدام بلا حدود.';

  @override
  String get adRewardPending => 'شكرًا! ستظهر مكافأتك بعد لحظات.';

  @override
  String aiQuotaLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي لك $count طلب ذكاء اصطناعي مجاني هذا الشهر',
      many: 'بقي لك $count طلب ذكاء اصطناعي مجانيًا هذا الشهر',
      few: 'بقي لك $count طلبات ذكاء اصطناعي مجانية هذا الشهر',
      two: 'بقي لك طلبا ذكاء اصطناعي مجانيان هذا الشهر',
      one: 'بقي لك طلب ذكاء اصطناعي مجاني واحد هذا الشهر',
      zero: 'لم يبقَ لك طلبات ذكاء اصطناعي مجانية هذا الشهر',
    );
    return '$_temp0';
  }

  @override
  String get aiQuotaPremiumUnlimited => 'بريميوم: بلا حدود';

  @override
  String get aiToolSearching => 'جارٍ البحث في معاملاتك…';

  @override
  String get aiToolSummarizing => 'جارٍ جمع الأرقام…';

  @override
  String get aiToolAccounts => 'جارٍ مراجعة حساباتك…';

  @override
  String get aiToolCategories => 'جارٍ مراجعة فئاتك…';

  @override
  String get aiToolCards => 'جارٍ مراجعة فواتير البطاقات…';

  @override
  String get aiToolPlans => 'جارٍ مراجعة الأقساط والمدخرات…';

  @override
  String get aiToolSaving => 'جارٍ الحفظ…';

  @override
  String get aiActionAddTitle => 'إضافة هذه المعاملة؟';

  @override
  String get aiActionUpdateTitle => 'تغيير هذه المعاملة؟';

  @override
  String get aiActionDeleteTitle => 'حذف هذه المعاملة؟';

  @override
  String get aiActionPayCardTitle => 'سداد فاتورة بطاقة';

  @override
  String get aiActionCardSettingsTitle => 'تغيير تواريخ البطاقة';

  @override
  String get aiActionCreatePlanTitle => 'بدء خطة';

  @override
  String get aiActionPayPlanTitle => 'تسجيل دفعة لخطة';

  @override
  String get aiActionClosePlanTitle => 'إنهاء خطة مبكرًا';

  @override
  String get aiActionUpdatePlanTitle => 'تغيير خطة';

  @override
  String get aiActionCreateInvestmentTitle => 'إضافة استثمار';

  @override
  String get aiActionTradeInvestmentTitle => 'تسجيل صفقة';

  @override
  String get aiActionUpdateInvestmentTitle => 'تحديث سعر';

  @override
  String get aiActionConfirm => 'تأكيد';

  @override
  String get aiActionClosePlan => 'إنهاء';

  @override
  String get aiActionFrom => 'من';

  @override
  String get aiActionTo => 'إلى';

  @override
  String get aiActionBill => 'الفاتورة';

  @override
  String get aiActionLeftAfter => 'المتبقي بعدها';

  @override
  String get aiActionRemindDays => 'التذكير قبل (أيام)';

  @override
  String get aiActionPay => 'دفع';

  @override
  String get plansTitle => 'أقساط EMI وقروض وادخار';

  @override
  String get investmentsTitle => 'الاستثمارات';

  @override
  String get investmentsSubtitle =>
      'صناديق استثمار وأسهم وخطط SIP، مقيّمة بآخر سعر';

  @override
  String get forecastTitle => 'توقعات التدفق النقدي';

  @override
  String get forecastSubtitle =>
      'إلى أين يتجه مالك في النقد والبنك، وأي يوم قد ينقص فيه';

  @override
  String forecastRangeDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$days يوم',
    );
    return '$_temp0';
  }

  @override
  String get forecastNow => 'النقد والبنك الآن';

  @override
  String get forecastMoneyIn => 'الوارد';

  @override
  String get forecastMoneyOut => 'الصادر';

  @override
  String get forecastLowest => 'الأدنى';

  @override
  String forecastLowestOn(String date) {
    return 'في $date';
  }

  @override
  String get forecastChartTitle => 'الرصيد المتوقع';

  @override
  String forecastShortfallTitle(String date, String amount) {
    return 'في $date سينقصك $amount';
  }

  @override
  String get forecastShortfallCause => 'المدفوعات في ذلك اليوم:';

  @override
  String get forecastAlreadyShort => 'رصيد النقد والبنك لديك تحت الصفر بالفعل.';

  @override
  String forecastAllCoveredTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$days يوم',
    );
    return 'لا نقص في الفترة القادمة ($_temp0)';
  }

  @override
  String get forecastAllCoveredBody =>
      'مالك في النقد والبنك يغطي كل ما هو مجدول.';

  @override
  String get forecastScheduledOnly =>
      'يشمل المجدول فقط: الخطط وفواتير البطاقات والاشتراكات والدفعات المتكررة والقادمة والديون التي لها موعد. ولا يشمل المصروفات اليومية.';

  @override
  String get forecastEventsTitle => 'القادم';

  @override
  String forecastDayBalance(String amount) {
    return 'الرصيد $amount';
  }

  @override
  String get forecastEmptyTitle => 'لا شيء مجدول';

  @override
  String get forecastEmptyBody =>
      'تظهر هنا الخطط وفواتير البطاقات والاشتراكات والدفعات القادمة في هذه الفترة.';

  @override
  String get forecastOverdue => 'متأخر';

  @override
  String get forecastExpected => 'متوقع';

  @override
  String get forecastEventWhen => 'الموعد';

  @override
  String get forecastEventKind => 'النوع';

  @override
  String get forecastEventAccount => 'الحساب';

  @override
  String get forecastEventOpen => 'فتح';

  @override
  String get forecastEventOverdueNote =>
      'مضى موعده ولم يُسدد بعد، لذا يُحسب كأنه مستحق اليوم.';

  @override
  String get forecastKindInstallment => 'قسط';

  @override
  String get forecastKindPremium => 'قسط تأمين';

  @override
  String get forecastKindDeposit => 'إيداع';

  @override
  String get forecastKindSipBuy => 'شراء SIP';

  @override
  String get forecastKindProfit => 'ربح';

  @override
  String get forecastKindMaturity => 'استحقاق';

  @override
  String get forecastKindCardBill => 'فاتورة بطاقة';

  @override
  String get forecastKindCardBillNext => 'فاتورة البطاقة القادمة حتى الآن';

  @override
  String get forecastKindSubscription => 'اشتراك';

  @override
  String get forecastKindRecurringBill => 'دفعة متكررة';

  @override
  String get forecastKindRecurringIncome => 'دخل متكرر';

  @override
  String get forecastKindUpcoming => 'قادمة';

  @override
  String get forecastKindBorrowed => 'دين عليك';

  @override
  String get forecastKindLent => 'دين لك';

  @override
  String forecastHomeWarning(String date, String amount) {
    return 'قد ينقصك $amount في $date';
  }

  @override
  String get forecastHomeWarningBody => 'اطّلع على ما هو قادم';

  @override
  String get forecastDismiss => 'إغلاق';

  @override
  String forecastNotifTitle(String day) {
    return 'قد ينقصك المال يوم $day';
  }

  @override
  String get settingsBillReminders => 'تذكيرات الفواتير والأقساط';

  @override
  String get settingsBillRemindersSub =>
      'فواتير البطاقات المستحقة وأقساط EMI أو الادخار القادمة';

  @override
  String get settingsBillRemindersNote =>
      'يحسب التطبيق فواتير البطاقات وأقساط الخطط على هاتفك، فتبقى مبالغك خاصة. إذا لم تفتح التطبيق لعدة أيام، فقد يتأخر التذكير أو لا يصل.';

  @override
  String get forecastNotifNowTitle => 'ينقصك المال اليوم';

  @override
  String forecastNotifNowBody(String amount) {
    return 'المستحق الآن يزيد بمقدار $amount على ما في حساباتك. اضغط لترى ما هو قادم.';
  }

  @override
  String forecastNotifBody(String amount) {
    return 'ستجعلك الدفعات المجدولة بحاجة إلى $amount. اضغط لترى ما هو قادم.';
  }

  @override
  String get investmentsEmptyTitle => 'لا توجد استثمارات بعد';

  @override
  String get investmentsEmptyBody =>
      'تابع صندوقًا استثماريًا أو أسهمًا أو ذهبًا: ما دفعته، وقيمته الآن، والربح.';

  @override
  String get investmentsSold => 'مبيعة';

  @override
  String get investmentsWorth => 'القيمة الآن';

  @override
  String get investmentNew => 'استثمار جديد';

  @override
  String get investmentNewHint =>
      'وحدات في صندوق، أو أسهم شركة، أو أي شيء يُشترى بالوحدة، مثل الذهب بالجرام.';

  @override
  String get investmentKindFund => 'صندوق';

  @override
  String get investmentKindStock => 'أسهم';

  @override
  String get investmentKindOther => 'أخرى';

  @override
  String get investmentNameHintFund => 'مثل: صندوق أسهم محلي';

  @override
  String get investmentNameHintStock => 'مثل: أسهم شركة اتصالات';

  @override
  String get investmentNameHintOther => 'مثل: ذهب عيار 22';

  @override
  String get investmentSymbol => 'الرمز (اختياري)';

  @override
  String get investmentFirstBuy => 'ما اشتريته';

  @override
  String get investmentFirstBuyHint =>
      'اترك المبلغ فارغًا لإضافته دون شراء أي شيء بعد.';

  @override
  String get investmentPaid => 'المدفوع';

  @override
  String get investmentReceived => 'المستلم';

  @override
  String get investmentPaidInto => 'أُودع في';

  @override
  String get investmentFee => 'الرسوم أو العمولة';

  @override
  String get investmentUnits => 'الوحدات';

  @override
  String get investmentUnitsSold => 'الوحدات المبيعة';

  @override
  String investmentUnitsShort(String units) {
    return 'الوحدات: $units';
  }

  @override
  String investmentPerUnit(String price) {
    return '$price للوحدة';
  }

  @override
  String get investmentNeedUnits => 'أدخل عدد الوحدات المشتراة.';

  @override
  String get investmentSave => 'إضافة الاستثمار';

  @override
  String get investmentAdded => 'تمت إضافة الاستثمار';

  @override
  String get investmentGone => 'تم حذف هذا الاستثمار.';

  @override
  String get netWorthSubtitle =>
      'كل ما تملكه ناقص ما عليك، وكيف تغيّر مع الوقت';

  @override
  String get netWorthToday => 'صافي ثروتك';

  @override
  String netWorthSinceLastMonth(String amount) {
    return '$amount منذ الشهر الماضي';
  }

  @override
  String get netWorthBreakdown => 'مم تتكون';

  @override
  String get netWorthCash => 'النقد والبنك';

  @override
  String get netWorthCards => 'البطاقات الائتمانية';

  @override
  String get netWorthDeposits => 'ودائع الادخار';

  @override
  String get netWorthAssets => 'الأصول';

  @override
  String get netWorthLent => 'ديون لك';

  @override
  String get netWorthBorrowed => 'ديون عليك';

  @override
  String get netWorthLoansNote =>
      'المال الذي أقرضته يُحسب لك حتى يُسدد، والمال الذي اقترضته يُحسب عليك حتى تسدده.';

  @override
  String get netWorthCardsLeftOut =>
      'البطاقات الائتمانية غير محسوبة، ويمكنك تغيير ذلك من الإعدادات.';

  @override
  String get netWorthHistory => 'في نهاية كل شهر';

  @override
  String get netWorthSixMonths => '6 أشهر';

  @override
  String get netWorthOneYear => 'سنة';

  @override
  String get netWorthAllTime => 'الكل';

  @override
  String get netWorthHistoryEmpty => 'يبدأ الخط بعد انتهاء أول شهر فيه سجلاتك.';

  @override
  String get assetNew => 'إضافة أصل';

  @override
  String get assetNewHint =>
      'أرض أو شقة أو منزل أو سيارة أو ذهب أو أي شيء آخر تملكه. تُحسب قيمته ضمن صافي ثروتك.';

  @override
  String get assetKind => 'ما هو';

  @override
  String get assetKindLand => 'أرض';

  @override
  String get assetKindHome => 'شقة أو منزل';

  @override
  String get assetKindCar => 'مركبة';

  @override
  String get assetKindGold => 'ذهب ومجوهرات';

  @override
  String get assetKindOther => 'شيء آخر';

  @override
  String get assetNameHintLand => 'مثل: أرض في الرياض';

  @override
  String get assetNameHintHome => 'مثل: شقة في القاهرة';

  @override
  String get assetNameHintCar => 'مثل: سيارة العائلة';

  @override
  String get assetNameHintGold => 'مثل: ذهب الزواج';

  @override
  String get assetNameHintOther => 'مثل: كاميرا';

  @override
  String get assetWorthNow => 'القيمة الآن';

  @override
  String get assetBoughtNow => 'دُفع ثمنه من حساب';

  @override
  String get assetBoughtNowHint =>
      'عند الإيقاف: أنت تملكه بالفعل، ولا ينتقل أي مال.';

  @override
  String get assetSave => 'إضافة الأصل';

  @override
  String get assetAdded => 'تمت إضافة الأصل';

  @override
  String get assetsEmptyTitle => 'لا توجد أصول بعد';

  @override
  String get assetsEmptyBody =>
      'أضف أرضًا أو منزلًا أو سيارة أو ذهبًا لترى كل ثروتك.';

  @override
  String get assetsSold => 'مبيعة';

  @override
  String assetCostLine(String amount) {
    return 'التكلفة $amount';
  }

  @override
  String get assetUpdateValue => 'تحديث القيمة';

  @override
  String get assetSell => 'بيع';

  @override
  String get assetDelete => 'إزالة';

  @override
  String get assetValueUpdated => 'تم تحديث القيمة';

  @override
  String get assetSold => 'تم البيع وتسجيل المبلغ';

  @override
  String assetDeleteTitle(String name) {
    return 'إزالة $name؟';
  }

  @override
  String get assetDeleteBody => 'لن يُحسب بعد الآن، ويبقى تاريخه في سجلاتك.';

  @override
  String get assetDeleted => 'تمت إزالة الأصل';

  @override
  String get aiActionCreateAssetTitle => 'إضافة أصل';

  @override
  String get aiActionUpdateAssetTitle => 'تحديث قيمة أصل';

  @override
  String get aiActionSellAssetTitle => 'بيع أصل';

  @override
  String get investmentWorthNow => 'القيمة الآن';

  @override
  String investmentGainLine(String gain) {
    return '$gain إجمالًا';
  }

  @override
  String get investmentPrice => 'السعر';

  @override
  String get investmentPutIn => 'المدفوع';

  @override
  String get investmentTakenOut => 'المسحوب';

  @override
  String get investmentBuy => 'شراء';

  @override
  String get investmentSell => 'بيع';

  @override
  String investmentBuyTitle(String name) {
    return 'شراء $name';
  }

  @override
  String investmentSellTitle(String name) {
    return 'بيع $name';
  }

  @override
  String investmentDividendTitle(String name) {
    return 'توزيعات أرباح من $name';
  }

  @override
  String get investmentDividend => 'توزيعات أرباح';

  @override
  String get investmentRecordDividend => 'تسجيل توزيعات أرباح';

  @override
  String investmentHeldNow(String units) {
    return 'الوحدات المملوكة الآن: $units.';
  }

  @override
  String get investmentRecorded => 'تم التسجيل';

  @override
  String get investmentUpdatePrice => 'تحديث السعر';

  @override
  String get investmentUpdatePriceHint =>
      'سعر الوحدة أو السهم اليوم، لوحدة واحدة';

  @override
  String get investmentPriceUpdated => 'تم تحديث السعر';

  @override
  String get investmentStartSip => 'بدء خطة SIP';

  @override
  String get investmentStartSipHint => 'شراء بمبلغ ثابت كل شهر تلقائيًا';

  @override
  String get investmentHistory => 'السجل';

  @override
  String investmentBought(String units) {
    return 'شراء وحدات: $units';
  }

  @override
  String investmentSold(String units) {
    return 'بيع وحدات: $units';
  }

  @override
  String get investmentPriceRose => 'ارتفع السعر';

  @override
  String get investmentPriceFell => 'انخفض السعر';

  @override
  String get investmentUnitsUnknown =>
      'عدد الوحدات غير معروف بعد، اضغط لإضافته';

  @override
  String get investmentCorrectUnits => 'وحدات هذه الصفقة';

  @override
  String get investmentCorrectUnitsHint => 'كما تظهر في كشف الصندوق أو الوسيط.';

  @override
  String get investmentUnitsCorrected => 'تم تصحيح الوحدات';

  @override
  String get investmentDelete => 'حذف هذا الاستثمار';

  @override
  String investmentDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get investmentDeleteBody =>
      'تبقى صفقاته في سجلك. ولا يمكن الحذف إلا بعد بيع كل شيء.';

  @override
  String get investmentDeleted => 'تم حذف الاستثمار';

  @override
  String get plansSubtitle =>
      'أقساط EMI والقروض وDPS وFDR والتأمين والسندات وSIP، تُدفع وتُحصّل في موعدها';

  @override
  String get planNew => 'بدء خطة';

  @override
  String get planNewTitle => 'ما الذي تبدؤه؟';

  @override
  String get plansEmptyTitle => 'لا توجد أقساط أو قروض أو مدخرات بعد';

  @override
  String get plansEmptyBody =>
      'تابع شيئًا اشتريته بالتقسيط، أو قرضًا، أو DPS أو FDR. تُسجل الأقساط في يومها ويصلك تذكير قبل كل منها.';

  @override
  String get plansEnded => 'المنتهية';

  @override
  String get planKindEmi => 'أقساط EMI';

  @override
  String get planKindLoan => 'قرض';

  @override
  String get planKindDps => 'DPS';

  @override
  String get planKindFdr => 'FDR';

  @override
  String get planKindInsurance => 'تأمين';

  @override
  String get planKindBond => 'سند أو شهادة';

  @override
  String get planKindSip => 'SIP';

  @override
  String get planKindEmiHint =>
      'شيء تشتريه بالتقسيط وتدفعه نقدًا أو من حساب بنكي أو بطاقة';

  @override
  String get planKindLoanHint => 'مال تقترضه وتسدده على أقساط مع فائدة';

  @override
  String get planKindDpsHint =>
      'ادخر مبلغًا ثابتًا كل شهر لمدة محددة، ثم استرده مع الربح';

  @override
  String get planKindFdrHint =>
      'أودع مبلغًا في بنك لمدة محددة، بربح شهري أو كل ثلاثة أشهر أو في النهاية';

  @override
  String get planKindInsuranceHint =>
      'وثيقة بقسط شهري أو ربع سنوي أو سنوي، مع مبلغ يُصرف في النهاية إن وُجد';

  @override
  String get planKindBondHint =>
      'سند أو شهادة ادخار: مبلغ واحد يُحتفظ به سنوات، بربح شهري أو كل ثلاثة أشهر أو في النهاية، بعد الضريبة';

  @override
  String get planKindSipHint =>
      'مبلغ ثابت في صندوق أو أسهم كل شهر، يُشترى بآخر سعر';

  @override
  String get planWeekly => 'أسبوعي';

  @override
  String get planMonthly => 'شهري';

  @override
  String get planQuarterly => 'ربع سنوي';

  @override
  String get planHalfYearly => 'نصف سنوي';

  @override
  String get planYearly => 'سنوي';

  @override
  String get planMonths => 'أشهر';

  @override
  String get planYears => 'سنوات';

  @override
  String planFdrLine(String amount, String date) {
    return '$amount حتى $date';
  }

  @override
  String planSavedLine(String saved, String total) {
    return 'تم ادخار $saved من $total';
  }

  @override
  String planPaidLine(String paid, String total) {
    return 'تم دفع $paid من $total';
  }

  @override
  String planNextLine(String amount, String date) {
    return 'التالي: $amount في $date';
  }

  @override
  String get planStatusCompleted => 'مكتملة';

  @override
  String get planStatusClosed => 'مغلقة';

  @override
  String get planStatusOverdue => 'متأخرة';

  @override
  String get planStatusRunning => 'جارية';

  @override
  String planInstallmentsDone(int done, int total) {
    return '$done من $total';
  }

  @override
  String get planGone => 'تم حذف هذه الخطة.';

  @override
  String get planAccount => 'الحساب';

  @override
  String get planAccountEmi => 'الدفع من';

  @override
  String get planAccountLoan => 'حساب الاستلام والسداد';

  @override
  String get planAccountSaving => 'من حساب';

  @override
  String get planPrice => 'السعر';

  @override
  String get planBorrowed => 'المبلغ المقترض';

  @override
  String get planDeposited => 'المبلغ المودع';

  @override
  String get planDeposit => 'كل إيداع';

  @override
  String get planInstallment => 'كل قسط';

  @override
  String get planWorkedOut => 'محسوب من السعر والنسبة والمدة';

  @override
  String get planProgress => 'المنجز';

  @override
  String get planSavedSoFar => 'المدخر حتى الآن';

  @override
  String get planPaidSoFar => 'المدفوع حتى الآن';

  @override
  String get planLeft => 'المتبقي';

  @override
  String get planTotal => 'الإجمالي';

  @override
  String get planInterestCharges => 'الفوائد والرسوم';

  @override
  String get planRate => 'النسبة';

  @override
  String get planRateLabel => 'النسبة السنوية %';

  @override
  String get planRateOptional => 'اختياري';

  @override
  String get planPayout => 'صرف الربح';

  @override
  String get planPayoutMonthly => 'كل شهر';

  @override
  String get planPayoutQuarterly => 'كل 3 أشهر';

  @override
  String get planPayoutAtMaturity => 'في النهاية';

  @override
  String get planMaturesOn => 'تاريخ الاستحقاق';

  @override
  String get planMaturity => 'يُسترد في النهاية';

  @override
  String get planEstimated => 'تقدير حسب النسبة، اضغط لإدخال رقم البنك';

  @override
  String get planHolding => 'في الوديعة الآن';

  @override
  String get planEnds => 'آخر قسط';

  @override
  String planTakeMaturity(String amount) {
    return 'استلام مبلغ الاستحقاق، $amount';
  }

  @override
  String planRecordProfit(String amount) {
    return 'تسجيل الربح، $amount';
  }

  @override
  String planPayNow(int number, String amount) {
    return 'دفع القسط $number الآن، $amount';
  }

  @override
  String planPayPremiumNow(int number, String amount) {
    return 'دفع قسط التأمين $number الآن، $amount';
  }

  @override
  String planDepositNow(int number, String amount) {
    return 'الإيداع رقم $number الآن، $amount';
  }

  @override
  String get planRecorded => 'تم التسجيل.';

  @override
  String get planSaved => 'تم الحفظ.';

  @override
  String get planPayOff => 'سداد مبكر';

  @override
  String get planEncash => 'صرف مبكر';

  @override
  String get planSurrender => 'تصفية الوثيقة';

  @override
  String planSurrenderTitle(String name) {
    return 'تصفية $name؟';
  }

  @override
  String get planSurrenderBody =>
      'تتوقف الأقساط، ويُسجل ما تعيده شركة التأمين كدخل.';

  @override
  String get planSurrenderNothing => 'لم يُسترد شيء';

  @override
  String get planSurrenderValue => 'إدخال قيمة التصفية';

  @override
  String get planSurrenderValueLabel => 'قيمة التصفية';

  @override
  String get planStopSip => 'إيقاف SIP';

  @override
  String planStopSipTitle(String name) {
    return 'إيقاف $name؟';
  }

  @override
  String get planStopSipBody =>
      'لا مزيد من عمليات الشراء. وما تم شراؤه يبقى في الاستثمار.';

  @override
  String get planSipStopped => 'تم إيقاف SIP';

  @override
  String get planSave => 'حفظ';

  @override
  String get planSurrendered => 'تمت تصفية الوثيقة';

  @override
  String planPayOffTitle(String name) {
    return 'سداد $name؟';
  }

  @override
  String get planPayOffHint => 'دفعة واحدة للمتبقي، ثم تنتهي الخطة.';

  @override
  String planPayOffLeft(String amount) {
    return 'دفع المتبقي، $amount';
  }

  @override
  String get planPayOffOther => 'حدّد المُقرض مبلغًا مختلفًا';

  @override
  String planEncashTitle(String name) {
    return 'صرف $name؟';
  }

  @override
  String get planEncashBody => 'يعود ما في الوديعة إلى حسابه وتنتهي الخطة.';

  @override
  String get planEncashNoProfit => 'صرف دون ربح';

  @override
  String get planEncashWithProfit => 'صرف مع الربح الذي دفعه البنك';

  @override
  String get planEncashed => 'تم الصرف، وعاد المال إلى حسابه.';

  @override
  String get planPaidOff => 'تم السداد بالكامل.';

  @override
  String get planAutoCollect => 'التسجيل التلقائي';

  @override
  String get planAutoCollectHint => 'يُسجل كل قسط وربح واستحقاق في يومه';

  @override
  String get planSchedule => 'الجدول';

  @override
  String get planDelete => 'حذف هذه الخطة';

  @override
  String planDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get planDeleteBody =>
      'يبقى ما سجلته ضمن معاملاتك، ولن يُسجل شيء جديد أو يصلك تذكير.';

  @override
  String get planDeleted => 'تم الحذف.';

  @override
  String planEventInstallment(int number, int total) {
    return 'القسط $number من $total';
  }

  @override
  String planEventPremium(int number, int total) {
    return 'قسط التأمين $number من $total';
  }

  @override
  String get planEventPayout => 'صرف مبلغ الوثيقة';

  @override
  String planEventProfit(int number) {
    return 'ربح الشهر $number';
  }

  @override
  String get planEventMaturity => 'الاستحقاق';

  @override
  String get planEventDone => 'تم';

  @override
  String get planEventLate => 'متأخر';

  @override
  String get planEventUpcoming => 'قادم';

  @override
  String get planNeedAccount => 'اختر حسابًا أولًا.';

  @override
  String get planCreated => 'بدأت الخطة، وتم تسجيل كل ما حلّ موعده.';

  @override
  String planSummaryInstallments(
    int count,
    String installment,
    String total,
    String interest,
  ) {
    return '$count × $installment = $total، منها $interest فوائد ورسوم.';
  }

  @override
  String planSummaryNoInterest(int count, String installment, String total) {
    return '$count × $installment = $total، دون فوائد.';
  }

  @override
  String planSummaryDps(String deposited, String maturity, String date) {
    return 'تدفع $deposited وتسترد نحو $maturity في $date.';
  }

  @override
  String planSummaryFdr(String principal, String maturity, String date) {
    return 'ينمو $principal إلى نحو $maturity بحلول $date.';
  }

  @override
  String planSummaryFdrMonthly(String profit, String principal, String date) {
    return 'ربح $profit كل شهر، ثم تسترد $principal في $date.';
  }

  @override
  String planSummaryInsurance(int count, String premium, String total) {
    return 'عدد الأقساط $count بقيمة $premium لكل قسط، والإجمالي $total.';
  }

  @override
  String planSummaryInsurancePayout(
    int count,
    String premium,
    String total,
    String payout,
    String date,
  ) {
    return 'عدد الأقساط $count بقيمة $premium لكل قسط، والإجمالي $total، وتسترد $payout في $date.';
  }

  @override
  String planSummaryQuarterly(String profit, String principal, String date) {
    return 'ربح $profit كل ثلاثة أشهر، ثم تسترد $principal في $date.';
  }

  @override
  String planSummarySip(int count, String amount, String total, String fund) {
    return '$count × $amount في $fund، والإجمالي $total.';
  }

  @override
  String planNewKind(String kind) {
    return 'جديد: $kind';
  }

  @override
  String get planName => 'الاسم';

  @override
  String get planNameHintEmi => 'مثل: هاتف بالتقسيط';

  @override
  String get planNameHintLoan => 'مثل: قرض سيارة';

  @override
  String get planNameHintDps => 'مثل: DPS البنك';

  @override
  String get planNameHintFdr => 'مثل: وديعة FDR في البنك';

  @override
  String get planNameHintInsurance => 'مثل: تأمين على الحياة';

  @override
  String get planNameHintBond => 'مثل: شهادة ادخار 5 سنوات';

  @override
  String get planNameHintSip => 'مثل: SIP شهري في صندوق';

  @override
  String get planSipFund => 'يشتري';

  @override
  String get planSipAmount => 'مبلغ كل SIP';

  @override
  String get planSipNoFund => 'أضف الصندوق أو الأسهم في «الاستثمارات» أولًا.';

  @override
  String get planProvider => 'البنك أو الشركة';

  @override
  String get planReference => 'رقم الوثيقة أو الحساب';

  @override
  String get planSumAssured => 'مبلغ التأمين';

  @override
  String get planPremium => 'قسط التأمين';

  @override
  String get planPremiums => 'أقساط التأمين';

  @override
  String get planTaxLabel => 'ضريبة المنبع %';

  @override
  String get planTax => 'ضريبة المنبع';

  @override
  String get planFirstPremium => 'أول قسط';

  @override
  String get planLastPremium => 'آخر قسط';

  @override
  String get planInsurancePayout => 'يُسترد في النهاية';

  @override
  String get planNone => 'لا شيء';

  @override
  String get planHowMany => 'العدد';

  @override
  String get planTerm => 'المدة';

  @override
  String get planOpenedOn => 'تاريخ الفتح';

  @override
  String get planFirstDue => 'أول قسط';

  @override
  String get planCategory => 'الفئة';

  @override
  String get planCategoryDefault => 'سداد قرض';

  @override
  String get planCategoryInsurance => 'تأمين';

  @override
  String get planLoanReceived => 'وصل المال إلى هذا الحساب';

  @override
  String get planLoanReceivedHint => 'أوقفه إذا ذهب المال مباشرة إلى البائع';

  @override
  String get planStart => 'بدء';

  @override
  String get aiActionDeleteNote =>
      'تنتقل إلى «المحذوفة مؤخرًا»، ويمكنك استعادتها خلال 30 يومًا.';

  @override
  String get aiActionAdd => 'إضافة';

  @override
  String get aiActionSave => 'حفظ التغيير';

  @override
  String get aiActionDelete => 'حذف';

  @override
  String get aiActionCancel => 'لا، اتركها';

  @override
  String get aiActionAmount => 'المبلغ';

  @override
  String get aiActionKind => 'النوع';

  @override
  String get aiActionTitle => 'العنوان';

  @override
  String get aiActionCategory => 'الفئة';

  @override
  String get aiActionAccount => 'الحساب';

  @override
  String get aiActionDate => 'التاريخ';

  @override
  String get aiActionNotes => 'ملاحظات';

  @override
  String get aiReport => 'الإبلاغ عن مشكلة';

  @override
  String get aiReportWrongAnswer => 'أخطأ المدرب في شيء';

  @override
  String get aiReportWrongAnswerHint =>
      'رقم خاطئ أو معلومة مختلقة أو تغيير لم تطلبه';

  @override
  String get aiReportWrongAnswerSubject => 'المدرب المالي: إجابة خاطئة';

  @override
  String get aiReportBug => 'الإبلاغ عن خلل';

  @override
  String get aiReportBugHint => 'شيء تعطل أو تجمّد أو لم يُحمّل';

  @override
  String get aiReportBugSubject => 'المدرب المالي: بلاغ عن خلل';

  @override
  String get aiAboutCoach => 'كيف يعمل المدرب';

  @override
  String get aiDisclaimerTitle => 'قبل أن تسأل المدرب';

  @override
  String get aiDisclaimerMistakes =>
      'المدرب ذكاء اصطناعي. قد يخطئ في رقم أو يسيء فهم سؤال أو يذكر شيئًا غير صحيح، لذا راجع كل ما هو مهم بمقارنته بمعاملاتك.';

  @override
  String get aiDisclaimerData =>
      'تُقرأ أرقامك على هاتفك. وللإجابة، يرسل التطبيق سؤالك والأرقام اللازمة إلى خادمنا ونموذج الذكاء الاصطناعي.';

  @override
  String get aiDisclaimerChanges =>
      'لا يغيّر أموالك من تلقاء نفسه أبدًا. تُعرض عليك كل إضافة أو تعديل أو حذف أولًا، ولا يتم شيء إلا بعد تأكيدك.';

  @override
  String get aiDisclaimerReport =>
      'إذا بدت لك إجابة خاطئة، فاضغط على العلَم في الأعلى لإبلاغنا.';

  @override
  String get aiDisclaimerAccept => 'فهمت';

  @override
  String get aiOutOfRequestsTitle => 'استخدمت طلباتك المجانية لهذا الشهر';

  @override
  String get aiOutOfRequestsBody =>
      'شاهد إعلانًا قصيرًا لتطرح هذا السؤال، أو اشترك في بريميوم لإجابات بلا حدود ودون إعلانات. تعود الطلبات المجانية في اليوم الأول من الشهر.';

  @override
  String get ocrNoCamera => 'تعذر فتح الكاميرا.';

  @override
  String get ocrNoGallery => 'تعذر فتح معرض الصور.';

  @override
  String get ocrScanTitle => 'مسح إيصال';

  @override
  String get ocrScanAnother => 'مسح إيصال آخر';

  @override
  String get ocrScanBody =>
      'التقط صورة أو اختر واحدة. يقرأها التطبيق ويملأ الذكاء الاصطناعي التفاصيل.';

  @override
  String get ocrReadingWithAi => 'يقرأ الذكاء الاصطناعي إيصالك…';

  @override
  String get ocrNothingRead =>
      'لم نتمكن من قراءة نص في هذه الصورة. حاول في إضاءة أفضل مع ظهور الإيصال كاملًا.';

  @override
  String get ocrAiOfferTitle => 'دع الذكاء الاصطناعي يقرؤه بدقة';

  @override
  String get ocrAiOfferBody =>
      'يجد الإجمالي الصحيح والتاريخ وكل صنف والفئة المناسبة، حتى في إيصال غير مرتب.';

  @override
  String get ocrReadWithAi => 'قراءة بالذكاء الاصطناعي';

  @override
  String get ocrReadByAi => 'قرأه الذكاء الاصطناعي. راجعه قبل الحفظ.';

  @override
  String get ocrItems => 'الأصناف';

  @override
  String get quickAddTitle => 'صِفها بكلماتك';

  @override
  String get quickAddSubtitle =>
      'اكتبها كما تقولها، ويملأ الذكاء الاصطناعي النموذج لتراجعه.';

  @override
  String get quickAddHint => 'مثل: غداء 25 أمس من البنك';

  @override
  String get quickAddFill => 'ملء النموذج';

  @override
  String get summaryTitle => 'الملخص الشهري';

  @override
  String get summarySpent => 'مصروفات هذا الشهر';

  @override
  String summaryEarned(String amount) {
    return 'الدخل $amount';
  }

  @override
  String summaryLessThanLast(int percent) {
    return 'أقل من الشهر الماضي بنسبة $percent%';
  }

  @override
  String summaryMoreThanLast(int percent) {
    return 'أكثر من الشهر الماضي بنسبة $percent%';
  }

  @override
  String get summaryAiTitle => 'شهرك باختصار';

  @override
  String get summaryAiBody =>
      'يقارن الذكاء الاصطناعي شهرك بالشهر الماضي ويبرز أهم ما فيه، مع اقتراح واحد لتجربه.';

  @override
  String get summaryWrite => 'كتابة ملخصي';

  @override
  String get summaryOutdated => 'تغيّرت معاملاتك منذ كتابة هذا الملخص.';

  @override
  String get summaryUpdate => 'تحديث ملخصي';

  @override
  String get summaryWriting => 'جارٍ كتابة ملخصك…';

  @override
  String get summaryByCategory => 'حسب الفئة';

  @override
  String get summaryNoSpending => 'لا توجد مصروفات مسجلة هذا الشهر بعد.';

  @override
  String themeTrialUntil(String time) {
    return 'سمات بريميوم مفتوحة حتى $time';
  }

  @override
  String get zakatTitle => 'الزكاة';

  @override
  String get zakatSubtitle => 'احسب ما يجب في مالك من زكاة، وسجّل ما تدفعه';

  @override
  String get zakatSubtitleOff => 'لا تدفع الزكاة. اضغط للاطلاع عليها';

  @override
  String get zakatAskTitle => 'هل تدفع الزكاة؟';

  @override
  String get zakatAskBody =>
      'ليس الجميع يدفعها. إن كنت لا تدفعها، فسيبعدها التطبيق عن طريقك: لا مستحقات ولا تذكيرات.';

  @override
  String get zakatIPay => 'أدفع الزكاة';

  @override
  String get zakatIDontPay => 'لا أدفع الزكاة';

  @override
  String get zakatOffTitle => 'لا تدفع الزكاة';

  @override
  String get zakatOffBody =>
      'لذلك لن تظهر أي زكاة مستحقة ولن تصلك تذكيرات بها. يمكنك في أي وقت معرفة كم كانت ستبلغ، والاطلاع لا يغيّر إجابتك.';

  @override
  String get zakatOffPeek => 'كم كانت ستبلغ؟';

  @override
  String get zakatPeekBanner => 'مجرد اطلاع. ذكرت أنك لا تدفع الزكاة.';

  @override
  String get zakatOptOutTitle => 'إيقاف متابعة الزكاة؟';

  @override
  String get zakatOptOutBody =>
      'لن يظهر شيء كمستحق ولن تصلك تذكيرات بالزكاة. تبقى أرقامك محفوظة، ويمكنك مراجعتها هنا في أي وقت.';

  @override
  String get zakatDue => 'الزكاة المستحقة';

  @override
  String zakatAboveNisab(String amount) {
    return 'بلغ مالك النصاب: 2.5% من صافي المال $amount';
  }

  @override
  String zakatBelowNisab(String amount) {
    return 'مالك دون النصاب بمقدار $amount، فلا زكاة فيه';
  }

  @override
  String get zakatNeedPrice => 'أدخل سعر الجرام لحساب النصاب';

  @override
  String get zakatPaidSoFar => 'المدفوع هذا الحول';

  @override
  String get zakatLeftToPay => 'المتبقي للدفع';

  @override
  String zakatNextDate(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'موعد زكاتك $date، بعد $days يوم',
      many: 'موعد زكاتك $date، بعد $days يومًا',
      few: 'موعد زكاتك $date، بعد $days أيام',
      two: 'موعد زكاتك $date، بعد يومين',
      one: 'موعد زكاتك غدًا، $date',
      zero: 'موعد زكاتك اليوم',
    );
    return '$_temp0';
  }

  @override
  String get zakatNoDate => 'حدّد موعد زكاتك لمتابعة الحول وتلقي تذكير';

  @override
  String get zakatPay => 'دفع الزكاة';

  @override
  String get zakatNisab => 'النصاب';

  @override
  String get zakatBasisGold => 'الذهب';

  @override
  String get zakatBasisSilver => 'الفضة';

  @override
  String get zakatBasisHint =>
      'نصاب الفضة أقل، وهو الخيار الأحوط إذا كان معظم مالك نقدًا. أدخل سعر الجرام اليوم في بلدك.';

  @override
  String zakatPricePerGram(String metal) {
    return 'سعر الجرام ($metal)';
  }

  @override
  String zakatNisabWeight(String grams) {
    return '$grams جرام بهذا السعر';
  }

  @override
  String get zakatGroupCash => 'النقد والبنك';

  @override
  String get zakatGroupDeposits => 'ودائع الادخار';

  @override
  String get zakatGroupInvestments => 'الاستثمارات';

  @override
  String get zakatGroupMetals => 'الذهب والفضة';

  @override
  String get zakatGroupLent => 'ديون لك على الآخرين';

  @override
  String get zakatGroupOtherAssets => 'أصول أخرى';

  @override
  String get zakatGroupPaid => 'الزكاة المدفوعة هذا الحول';

  @override
  String get zakatGroupManual => 'ما أضفته بنفسك';

  @override
  String get zakatGroupBorrowed => 'يُخصم: ديون عليك';

  @override
  String get zakatGroupCards => 'يُخصم: مستحقات البطاقات الائتمانية';

  @override
  String get zakatOtherAssetsNote =>
      'لا زكاة في الأرض أو المنزل أو السيارة التي تستخدمها. فعّل أحدها فقط إذا كان معدًا للتجارة.';

  @override
  String get zakatPaidNote =>
      'أُضيفت مجددًا لأنها خرجت من حساباتك بعد حساب مال الحول.';

  @override
  String get zakatNoMetals =>
      'لا يوجد ذهب أو فضة مسجل. أضفه كأصل، أو أضف قيمته أدناه.';

  @override
  String get zakatAddAmount => 'إضافة مبلغ';

  @override
  String get zakatAmountLabel => 'ما هو؟';

  @override
  String get zakatAmountHint => 'بضاعة تجارية، نقد في المنزل…';

  @override
  String get zakatAmountDeduct => 'هو دين مستحق الآن';

  @override
  String get zakatWealth => 'المال الخاضع للزكاة';

  @override
  String get zakatDeductions => 'ديون مستحقة الآن';

  @override
  String get zakatNet => 'صافي المال';

  @override
  String get zakatRate => '2.5% من صافي المال';

  @override
  String get zakatYear => 'الحول';

  @override
  String get zakatDate => 'موعد الزكاة';

  @override
  String get zakatDateHint =>
      'اليوم الذي يكتمل فيه الحول. يتكرر كل سنة قمرية، أي 354 يومًا.';

  @override
  String get zakatRemind => 'تذكيري';

  @override
  String get zakatRemindHint => 'قبله بـ 3 أيام وفي اليوم نفسه';

  @override
  String get zakatDisclaimer =>
      'هذا دليل يساعدك على حساب الزكاة وليس فتوى شرعية. يختلف العلماء في بعض التفاصيل، فاسأل أهل العلم في بلدك عند الشك.';

  @override
  String get zakatPayNote => 'تُسجل كمصروف ضمن فئة الزكاة، وتُحسب لهذا الحول.';

  @override
  String get zakatPayRecord => 'تسجيل الدفع';

  @override
  String get zakatPaidSnack => 'تم تسجيل الزكاة';

  @override
  String get aiToolZakat => 'جارٍ حساب الزكاة…';

  @override
  String get voiceButton => 'إضافة معاملة بالصوت';

  @override
  String get voiceTitle => 'بالصوت';

  @override
  String get voiceUnlimited => 'بلا حدود';

  @override
  String get voiceTapToTalk => 'اضغط الدائرة وقل ماذا أنفقت';

  @override
  String get voiceListening => 'أستمع إليك…';

  @override
  String get voiceStop => 'إيقاف الاستماع';

  @override
  String get voiceTypeInstead => 'كتابة';

  @override
  String get voiceSpeakInstead => 'تحدث';

  @override
  String get voiceSend => 'تم';

  @override
  String get voiceTrySaying => 'جرّب أن تقول';

  @override
  String get voiceExample1 => 'غداء 25، تاكسي 15';

  @override
  String get voiceExample2 => 'استلمت راتبي، 8,000';

  @override
  String get voiceExample3 => 'قهوة أمس كانت 12 وليست 15';

  @override
  String get voiceExample4 => 'احذف غداء اليوم';

  @override
  String get voiceTypeHint => 'غداء 25 وتاكسي 15 من البنك';

  @override
  String get voiceThinking => 'جارٍ الفهم…';

  @override
  String get voiceTryAgain => 'مجددًا';

  @override
  String get voiceSaving => 'جارٍ الحفظ…';

  @override
  String get voiceEdit => 'تعديل';

  @override
  String get voiceNeedsYou => 'بانتظارك';

  @override
  String get voiceNew => 'جديدة';

  @override
  String get voiceChange => 'تغيير';

  @override
  String get voiceRemove => 'إزالة';

  @override
  String get voiceNeedsAmount => 'لم يُذكر مبلغ. أدخله لإضافة هذه المعاملة.';

  @override
  String get voiceAdjust => 'ضبط';

  @override
  String get voiceFillIn => 'إكمال';

  @override
  String get voiceTime => 'الوقت';

  @override
  String get voiceUndo => 'تراجع';

  @override
  String get voiceUndone => 'عاد كما كان';

  @override
  String get voiceNoSpeech => 'لم أسمع ذلك جيدًا. حاول مرة أخرى أو اكتبه.';

  @override
  String get voiceNeedsConnection =>
      'يحتاج الصوت إلى اتصال بالإنترنت. يمكنك الكتابة بدلًا منه.';

  @override
  String get voiceMicOff =>
      'إذن الميكروفون متوقف. اسمح به من الإعدادات أو اكتب بدلًا منه.';

  @override
  String get voiceUnavailable =>
      'الصوت غير متاح على هذا الهاتف. يمكنك الكتابة بدلًا منه.';

  @override
  String get voiceSomethingWrong => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get voiceFabSetting => 'ميكروفون عائم في «اليوم»';

  @override
  String get amountHidden => 'مبلغ مخفي';

  @override
  String get privacyShowAmounts => 'إظهار المبالغ';

  @override
  String get privacyHideAmounts => 'إخفاء المبالغ';

  @override
  String get privacyAmounts => 'المبالغ على الشاشة';

  @override
  String get privacyAmountsFooter =>
      'تُموَّه الأرصدة والإجماليات حتى لا يقرأها من حولك. وتبقى المعاملات المفردة ظاهرة. ويمكنك أيضًا إظهارها أو إخفاؤها بزر العين في «اليوم».';

  @override
  String get privacyHideTitle => 'إخفاء الأرصدة والإجماليات';

  @override
  String get privacyHideSub => 'تمويهها حتى تختار إظهارها';

  @override
  String get privacyTapTitle => 'اضغط على المبلغ المخفي لإظهاره';

  @override
  String get privacyTapSub => 'وإلا فلا يظهرها إلا زر العين في «اليوم»';

  @override
  String get privacyStartTitle => 'عند فتح التطبيق';

  @override
  String get privacyStartHidden => 'مخفية';

  @override
  String get privacyStartHiddenSub => 'يُفتح دائمًا والأرصدة والإجماليات مخفية';

  @override
  String get privacyStartShown => 'ظاهرة';

  @override
  String get privacyStartShownSub => 'يُفتح دائمًا والأرصدة والإجماليات ظاهرة';

  @override
  String get privacyStartRemember => 'كما تركتها';

  @override
  String get privacyStartRememberSub => 'يُفتح على آخر وضع تركت عليه زر العين';

  @override
  String get privacyIntroTitle => 'جديد: إخفاء أرصدتك';

  @override
  String get privacyIntroBody =>
      'الأرصدة والإجماليات مخفية الآن حتى لا يقرأها من حولك. اضغط زر العين في «اليوم» لإظهارها أو إخفائها، ويتذكر التطبيق آخر اختيار لك. ويمكنك تحديد حالتها عند فتح التطبيق من الإعدادات.';

  @override
  String get privacyIntroOk => 'فهمت';

  @override
  String get privacyIntroSettings => 'الاختيار من الإعدادات';

  @override
  String get ppTitle => 'الحماية بعبارة المرور';

  @override
  String get ppRowOn => 'مفعّلة';

  @override
  String get ppRowOff => 'متوقفة';

  @override
  String get ppRowLocked => 'مقفلة على هذا الهاتف';

  @override
  String get ppIntro =>
      'بياناتك مشفرة بالفعل على هذا الهاتف وفي نسخك الاحتياطية. تضيف عبارة المرور قفلًا آخر، فلا يفتح بياناتك المتزامنة ونسخك الاحتياطية أحد سواك، ولا حتى نحن.';

  @override
  String get ppWithoutTitle => 'دون عبارة مرور (الوضع الحالي)';

  @override
  String get ppWithout1 => 'كل شيء على هذا الهاتف مشفر.';

  @override
  String get ppWithout2 =>
      'النسخ الاحتياطية والبيانات المتزامنة مشفرة بمفتاح مرتبط بحسابك.';

  @override
  String get ppWithout3 =>
      'سجّل الدخول على هاتف جديد فيعود كل شيء، دون أن تتذكر أي عبارة.';

  @override
  String get ppWithout4 =>
      'خادمنا يحتفظ بهذا المفتاح، لذا يمكننا من حيث المبدأ فتح بياناتك المتزامنة.';

  @override
  String get ppWithTitle => 'مع عبارة مرور';

  @override
  String get ppWith1 =>
      'لا يفتح بياناتك المتزامنة ونسخك الاحتياطية إلا عبارة المرور أو رمز الاسترداد.';

  @override
  String get ppWith2 =>
      'لا يحتفظ خادمنا إلا بنسخ مقفلة من مفتاحك. لا يمكننا قراءة بياناتك، ولا يمكن ذلك لأي شخص يخترق خوادمنا.';

  @override
  String get ppWith3 =>
      'على هاتف جديد أو بعد إعادة التثبيت، تكتب عبارة المرور مرة واحدة.';

  @override
  String get ppWith4 =>
      'يستمر هذا الهاتف في العمل كما هو الآن تمامًا، حتى دون اتصال.';

  @override
  String get ppCatchTitle => 'ما يجب أن تعرفه';

  @override
  String get ppCatchBody =>
      'إذا نسيت عبارة المرور وفقدت رمز الاسترداد أيضًا، فلن يتمكن أحد من استرداد بياناتك المتزامنة أو نسخك الاحتياطية، لا نحن ولا غيرنا. وما على هذا الهاتف يبقى مقروءًا هنا.';

  @override
  String get ppAiNote =>
      'ما زالت ميزات الذكاء الاصطناعي ترسل ملخصًا لأموالك لتتمكن من إجابتك. ولا تغيّر عبارة المرور ذلك.';

  @override
  String get ppSetButton => 'تعيين عبارة مرور';

  @override
  String get ppSetTitle => 'اختر عبارة مرور';

  @override
  String get ppSetHint =>
      'استخدم 10 أحرف على الأقل. بضع كلمات غير مترابطة يسهل تذكرها ويصعب تخمينها.';

  @override
  String get ppPassphraseLabel => 'عبارة المرور';

  @override
  String get ppConfirmLabel => 'اكتبها مرة أخرى';

  @override
  String get ppTooShort => 'استخدم 10 أحرف على الأقل.';

  @override
  String get ppMismatch => 'عبارتا المرور غير متطابقتين.';

  @override
  String get ppUnderstand =>
      'أفهم أنه إذا فقدت عبارة المرور ورمز الاسترداد معًا، فلن يمكن استرداد بياناتي المتزامنة ونسخي الاحتياطية.';

  @override
  String get ppTurnOn => 'تفعيل الحماية';

  @override
  String get ppWorking => 'جارٍ قفل مفتاحك. يستغرق ذلك بضع ثوانٍ…';

  @override
  String get ppMaybeSaved =>
      'انقطع الاتصال، وربما حفظ الخادم هذا بالفعل. أعد المحاولة حتى يظهر لك رمز استرداد، واحتفظ بذلك الرمز.';

  @override
  String get ppRecoveryTitle => 'رمز الاسترداد';

  @override
  String get ppRecoveryBody =>
      'هذه هي الطريقة الأخرى الوحيدة للوصول إلى بياناتك إذا نسيت عبارة المرور. اكتبه على ورقة أو احفظه في مدير كلمات مرور، في مكان غير هذا الهاتف.';

  @override
  String get ppCopy => 'نسخ';

  @override
  String get ppCopied => 'تم نسخ رمز الاسترداد';

  @override
  String get ppSavedIt => 'حفظت رمز الاسترداد في مكان آمن';

  @override
  String get ppDone => 'تم';

  @override
  String get ppOnTitle => 'الحماية مفعّلة';

  @override
  String get ppOnBody =>
      'لا يفتح بياناتك المتزامنة ونسخك الاحتياطية إلا عبارة المرور أو رمز الاسترداد.';

  @override
  String get ppChange => 'تغيير عبارة المرور';

  @override
  String get ppNewCode => 'الحصول على رمز استرداد جديد';

  @override
  String get ppNewCodeWarn =>
      'سيتوقف رمز الاسترداد الحالي عن العمل. احرص على حفظ الرمز الجديد.';

  @override
  String get ppTurnOff => 'إيقاف الحماية';

  @override
  String get ppTurnOffBody =>
      'سيحتفظ خادمنا بمفتاحك مجددًا كما كان من قبل. تبقى بياناتك مشفرة، لكن يمكننا من حيث المبدأ فتح بياناتك المتزامنة.';

  @override
  String get ppLockedTitle => 'فتح قفل بياناتك';

  @override
  String get ppLockedBody =>
      'بياناتك محمية بعبارة مرور. أدخلها مرة واحدة على هذا الهاتف لفتح بياناتك المتزامنة ونسخك الاحتياطية.';

  @override
  String get ppUnlock => 'فتح القفل';

  @override
  String get ppUseRecovery => 'استخدام رمز الاسترداد بدلًا منها';

  @override
  String get ppUsePassphrase => 'استخدام عبارة المرور بدلًا منه';

  @override
  String get ppRecoveryLabel => 'رمز الاسترداد';

  @override
  String get ppWrongPassphrase => 'عبارة المرور غير صحيحة.';

  @override
  String get ppWrongRecovery => 'رمز الاسترداد غير صحيح.';

  @override
  String get ppUnlocked => 'فُتح القفل على هذا الهاتف';

  @override
  String get ppChanged => 'تم تغيير عبارة المرور';

  @override
  String get ppTurnedOn => 'الحماية مفعّلة';

  @override
  String get ppTurnedOff => 'تم إيقاف الحماية';

  @override
  String get encIntroTitle => 'بياناتك الآن مشفرة';

  @override
  String get encIntroBody =>
      'كل ما على هذا الهاتف محفوظ بشكل مشفر، ونسخك الاحتياطية وبياناتك المتزامنة تُشفَّر قبل أن تغادره. لا تحتاج إلى فعل أي شيء.';

  @override
  String get encIntroPassphrase =>
      'تريد قفلًا إضافيًا؟ عيّن عبارة مرور فلا يفتح بياناتك المتزامنة ونسخك الاحتياطية أحد سواك، ولا حتى نحن. هذا اختياري، وإذا فقدت عبارة المرور ورمز استردادها معًا فلا يمكن استرداد تلك البيانات.';

  @override
  String get encIntroSetUp => 'تعيين عبارة مرور';

  @override
  String get encIntroNotNow => 'ليس الآن';

  @override
  String get voiceFabSettingSub =>
      'ميكروفون يطفو فوق شاشة «اليوم» لإضافة معاملة بصوتك';

  @override
  String get voiceFabAskTitle => 'إضافة ميكروفون إلى شاشة «اليوم»؟';

  @override
  String get voiceFabAskBody =>
      'اضغطه وقل ماذا أنفقت، مثل «غداء 25 وتاكسي 15». تراجع كل شيء قبل حفظه. واسحبه إلى أي مكان تريده.';

  @override
  String get voiceFabAskYes => 'نعم، أضفه';

  @override
  String get voiceFabAskNo => 'ليس الآن';

  @override
  String get voiceFabAskLater =>
      'يمكنك تشغيله أو إيقافه في أي وقت من «المزيد».';

  @override
  String get voiceFabHideTitle => 'إخفاء الميكروفون العائم؟';

  @override
  String get voiceFabHideBody =>
      'يبقى الميكروفون في أعلى شاشة «اليوم». ويمكنك إعادة هذا من «المزيد».';

  @override
  String get voiceFabHide => 'إخفاء';

  @override
  String voiceReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة جاهزة للحفظ',
      many: '$count معاملة جاهزة للحفظ',
      few: '$count معاملات جاهزة للحفظ',
      two: 'معاملتان جاهزتان للحفظ',
      one: 'معاملة جاهزة للحفظ',
      zero: 'لا شيء جاهز',
    );
    return '$_temp0';
  }

  @override
  String voiceSaveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حفظ $count معاملة',
      many: 'حفظ $count معاملة',
      few: 'حفظ $count معاملات',
      two: 'حفظ معاملتين',
      one: 'حفظ معاملة',
      zero: 'لم يُحدد شيء',
    );
    return '$_temp0';
  }

  @override
  String voiceSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة واحدة',
      zero: '$count معاملة',
    );
    return 'تم حفظ $_temp0';
  }

  @override
  String get ppNeedsConnection =>
      'تحتاج إعدادات عبارة المرور إلى اتصال بالإنترنت. اتصل بشبكة ثم افتحها مرة أخرى.';

  @override
  String get offlineToast =>
      'أنت غير متصل. كل ما تضيفه يُحفظ على هذا الهاتف وتتم مزامنته عند عودة الاتصال.';

  @override
  String get backupLockedTitle => 'فتح قفل هذه النسخة';

  @override
  String get backupLockedBody =>
      'هذه النسخة الاحتياطية محمية بعبارة مرور. أدخلها أو أدخل رمز الاسترداد لفتحها. يعمل ذلك دون اتصال بالإنترنت.';

  @override
  String get settingsSupportDescribeFirst => 'يرجى وصف المشكلة أولًا';

  @override
  String get settingsSupportSent => 'شكرًا! تم إرسال رسالتك.';

  @override
  String get settingsSupportSendFailed =>
      'تعذر الإرسال الآن. حاول مرة أخرى أو راسلنا بالبريد مباشرة.';

  @override
  String get settingsSupportSubjectHint => 'ما موضوع رسالتك؟';

  @override
  String get settingsSupportMessageHint => 'اكتب سؤالك أو مشكلتك أو ملاحظتك…';

  @override
  String get settingsSupportHeroBody =>
      'أسئلة أو أخطاء أو ملاحظات: أرسلها إلينا وسنرد عليك.';

  @override
  String get settingsSupportTipDescription => 'وصف واضح للمشكلة';

  @override
  String get settingsSupportTipSteps => 'خطوات تكرار المشكلة (إن كانت خللًا)';

  @override
  String get settingsSupportTipDevice => 'طراز جهازك وإصدار Android';

  @override
  String settingsSupportPreferEmail(String email) {
    return 'تفضّل البريد؟ $email';
  }

  @override
  String get settingsSupportEmailCopied => 'تم نسخ البريد الإلكتروني';

  @override
  String get settingsAboutTagline => 'رفيقك في إدارة أموالك';

  @override
  String settingsAboutVersion(String version) {
    return 'الإصدار: $version';
  }

  @override
  String get settingsAboutDescription =>
      'تطبيق لإدارة الأموال الشخصية\nيهتم بخصوصيتك وجمال التصميم.';

  @override
  String settingsBaseCurrencyLabel(String currency) {
    return 'العملة الأساسية: $currency';
  }

  @override
  String settingsRatesLastUpdated(String when) {
    return 'آخر تحديث: $when';
  }

  @override
  String settingsEditRateTitle(String base, String target) {
    return 'تعديل السعر: من $base إلى $target';
  }

  @override
  String settingsCurrentApiRate(String rate) {
    return 'السعر التلقائي الحالي: $rate';
  }

  @override
  String settingsMinutesAgo(int count) {
    return 'قبل $count د';
  }

  @override
  String settingsHoursAgo(int count) {
    return 'قبل $count س';
  }

  @override
  String settingsDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return 'قبل $_temp0';
  }

  @override
  String get settingsExportSectionDateRange => 'الفترة الزمنية';

  @override
  String get settingsExportSectionFormat => 'التنسيق';

  @override
  String get settingsExportSectionInclude => 'المحتوى';

  @override
  String get settingsExportAllTime => 'كل الفترات';

  @override
  String get settingsExportThisMonth => 'هذا الشهر';

  @override
  String get settingsExportLastMonth => 'الشهر الماضي';

  @override
  String get settingsExportLast3Months => 'آخر 3 أشهر';

  @override
  String get settingsExportThisYear => 'هذه السنة';

  @override
  String get settingsExportPdfPremiumBody =>
      'تصدير CSV مجاني، فبياناتك ملكك دائمًا. أما تقرير PDF المنسق، بملخصاته وتفاصيل الفئات والمحافظ، فهو ميزة ضمن بريميوم.';

  @override
  String settingsExportButton(String format) {
    return 'تصدير $format';
  }

  @override
  String settingsExportFailed(String error) {
    return 'فشل التصدير: $error';
  }

  @override
  String get settingsExportShareSubject => 'The Accountant - تصدير';

  @override
  String settingsExportedCount(int count) {
    return 'تم تصدير المعاملات ($count)';
  }

  @override
  String get settingsExportPdfShareSubject => 'The Accountant - التقرير المالي';

  @override
  String settingsExportPdfGenerated(int count) {
    return 'تم إنشاء تقرير PDF، عدد المعاملات: $count';
  }

  @override
  String get settingsNumberFormatCommaThousands => 'فاصلة للآلاف';

  @override
  String get settingsNumberFormatDotThousands => 'نقطة للآلاف';

  @override
  String get settingsNumberFormatSpaceThousands => 'مسافة للآلاف';

  @override
  String get settingsNumberFormatNoSeparator => 'دون فاصل';

  @override
  String get settingsAutoLockImmediately => 'فورًا';

  @override
  String settingsAutoLockMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '$count دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoLockNever => 'أبدًا';

  @override
  String get settingsBiometricUnavailable =>
      'التحقق بالبصمة أو الوجه غير متاح على هذا الجهاز';

  @override
  String get settingsSetPassword => 'تعيين كلمة مرور';

  @override
  String get settingsChangePassword => 'تغيير كلمة المرور';

  @override
  String get settingsAddPasswordSubtitle => 'إضافة كلمة مرور إلى حسابك';

  @override
  String get settingsPasswordChanged => 'تم تغيير كلمة المرور';

  @override
  String get settingsPasswordSet => 'تم تعيين كلمة المرور';

  @override
  String get settingsClearCacheBody =>
      'سيؤدي هذا إلى مسح البيانات المؤقتة وإعادة المزامنة عند فتح التطبيق في المرة القادمة. لن تُحذف بياناتك.';

  @override
  String get settingsClearingCache => 'جارٍ مسح الذاكرة المؤقتة...';

  @override
  String get settingsCacheCleared => 'تم مسح الذاكرة المؤقتة وبدأت المزامنة';

  @override
  String get settingsClearCacheFailed => 'تعذر مسح الذاكرة المؤقتة';

  @override
  String get settingsClearAllDataBody =>
      'سيؤدي هذا إلى حذف كل معاملاتك وميزانياتك ومحافظك وفئاتك وإعداداتك نهائيًا. لا يمكن التراجع عن هذا الإجراء!';

  @override
  String get settingsClearAllDataConfirmBody =>
      'ستُمحى كل بياناتك المالية نهائيًا.';

  @override
  String get settingsClearingAllData => 'جارٍ مسح كل البيانات...';

  @override
  String get settingsAllDataCleared => 'تم مسح كل البيانات';

  @override
  String settingsClearDataFailed(String error) {
    return 'تعذر مسح البيانات: $error';
  }

  @override
  String get settingsDeleteAccountBody =>
      'ستنتقل إلى نموذج لطلب حذف الحساب. يستغرق الإجراء بضعة أيام. وبعد اكتماله، تُحذف كل البيانات على الخادم نهائيًا.';

  @override
  String get settingsLockAuthFailed => 'فشل التحقق. حاول مرة أخرى.';

  @override
  String get settingsLockError => 'حدث خطأ. حاول مرة أخرى.';

  @override
  String get settingsLockAuthenticating => 'جارٍ التحقق...';

  @override
  String get settingsProfileNameEmpty => 'لا يمكن ترك الاسم فارغًا';

  @override
  String get settingsProfileUpdated => 'تم تحديث الملف الشخصي';

  @override
  String get settingsProfileUpdateFailed => 'تعذر تحديث الملف الشخصي';

  @override
  String get settingsProfileSaveChanges => 'حفظ التغييرات';

  @override
  String get settingsProfileSaved => 'تم الحفظ';

  @override
  String get settingsProfilePhotoSoon => 'رفع الصور قادم قريبًا';

  @override
  String get settingsProfileAccountInformation => 'معلومات الحساب';

  @override
  String get settingsProfileMemberSince => 'عضو منذ';

  @override
  String get settingsProfileUnknown => 'غير معروف';

  @override
  String get settingsProfileFree => 'مجاني';

  @override
  String get settingsProfileUserId => 'معرّف المستخدم';

  @override
  String get settingsProfileUserIdCopied => 'تم نسخ معرّف المستخدم';

  @override
  String get settingsPremiumMonthly => 'بريميوم شهري';

  @override
  String get settingsPremiumYearly => 'بريميوم سنوي';

  @override
  String get settingsPremiumLifetime => 'بريميوم مدى الحياة';

  @override
  String get settingsUnsavedChangesBody =>
      'لديك تغييرات غير محفوظة. هل تريد فعلًا المغادرة؟';

  @override
  String settingsShareAppText(String url) {
    return 'جرّب The Accountant، تطبيق جميل لإدارة أموالك الشخصية!\n\n$url';
  }

  @override
  String get settingsShareAppSubject =>
      'The Accountant - تطبيق إدارة الأموال الشخصية';

  @override
  String get settingsCloudSyncGateBody =>
      'حافظ على تزامن بياناتك المالية بين كل أجهزتك، ولا تفقد بياناتك بعد اليوم.';

  @override
  String settingsSyncPushed(int count) {
    return 'المرسل: $count';
  }

  @override
  String settingsSyncPulled(int count) {
    return 'المستلم: $count';
  }

  @override
  String settingsSyncConflicts(int count) {
    return 'التعارضات: $count';
  }

  @override
  String get settingsSyncNowSubtitle => 'إرسال كل التغييرات واستلامها';

  @override
  String settingsSyncComplete(int pushed, int pulled) {
    return 'اكتملت المزامنة. المرسل: $pushed، المستلم: $pulled';
  }

  @override
  String settingsSyncIncomplete(int count, String details) {
    return 'لم تكتمل المزامنة. سجلات تعذر حفظها وستُعاد محاولتها: $count. $details';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'فشلت المزامنة: $error';
  }

  @override
  String get settingsRestoreFromCloudSubtitle =>
      'استبدال بيانات هذا الجهاز ببياناتك السحابية';

  @override
  String get settingsRestoreFromCloudBody =>
      'سيمحو هذا كل البيانات على هذا الجهاز ويستبدلها ببياناتك السحابية. وستُفقد أي تغييرات على هذا الجهاز لم تتم مزامنتها بعد. لا يمكن التراجع عن ذلك.';

  @override
  String settingsRestoredFromCloud(int count) {
    return 'تمت الاستعادة من السحابة، عدد العناصر: $count';
  }

  @override
  String settingsRestoreCancelled(String details) {
    return 'أُلغيت الاستعادة، وبقيت بياناتك المحلية كما هي. $details';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'فشلت الاستعادة: $error';
  }

  @override
  String get settingsSyncInfoBody =>
      'تتم مزامنة بياناتك تلقائيًا كل 15 دقيقة وعند فتح التطبيق. وتُشفَّر المبالغ والأسماء والملاحظات على هذا الهاتف قبل المزامنة، فلا يستطيع خادمنا قراءتها.';

  @override
  String settingsSyncCompletedSeconds(int seconds) {
    return 'اكتملت خلال $seconds ث';
  }

  @override
  String settingsSyncCompletedMinutes(int minutes, int seconds) {
    return 'اكتملت خلال $minutes د $seconds ث';
  }

  @override
  String settingsReconcileQuestion(String name) {
    return 'هل هذه فئة «$name» لديك؟';
  }

  @override
  String get settingsReconcileSavedPending =>
      'تم الحفظ. سيُطبق ذلك في المزامنة القادمة.';

  @override
  String settingsReconcileBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'توجد في حسابك بالفعل $count فئة باسم «$name». أخبرنا هل نستخدم إحداها كالفئة المدمجة أم نبقيها منفصلة. لا يتغير شيء حتى تختار.',
      many:
          'توجد في حسابك بالفعل $count فئة باسم «$name». أخبرنا هل نستخدم إحداها كالفئة المدمجة أم نبقيها منفصلة. لا يتغير شيء حتى تختار.',
      few:
          'توجد في حسابك بالفعل $count فئات باسم «$name». أخبرنا هل نستخدم إحداها كالفئة المدمجة أم نبقيها منفصلة. لا يتغير شيء حتى تختار.',
      two:
          'توجد في حسابك بالفعل فئتان باسم «$name». أخبرنا هل نستخدم إحداهما كالفئة المدمجة أم نبقيها منفصلة. لا يتغير شيء حتى تختار.',
      one:
          'توجد في حسابك بالفعل فئة باسم «$name». أخبرنا هل نستخدمها كالفئة المدمجة أم نبقيها منفصلة. لا يتغير شيء حتى تختار.',
      zero:
          'لا توجد في حسابك فئة باسم «$name» ($count). لا يتغير شيء حتى تختار.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepMine => 'لا، أبقِ فئتي وأضف فئة منفصلة';

  @override
  String get settingsReconcileNoneOfThese => 'لا شيء منها، أضف فئة منفصلة';

  @override
  String settingsReconcileKeepSeparateBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تبقى فئات «$name» الحالية كما هي تمامًا بكل معاملاتها، وتُضاف إلى جانبها فئة «$name» مدمجة جديدة.',
      many:
          'تبقى فئات «$name» الحالية كما هي تمامًا بكل معاملاتها، وتُضاف إلى جانبها فئة «$name» مدمجة جديدة.',
      few:
          'تبقى فئات «$name» الحالية كما هي تمامًا بكل معاملاتها، وتُضاف إلى جانبها فئة «$name» مدمجة جديدة.',
      two:
          'تبقى فئتا «$name» الحاليتان كما هما تمامًا بكل معاملاتهما، وتُضاف إلى جانبهما فئة «$name» مدمجة جديدة.',
      one:
          'تبقى فئة «$name» الحالية كما هي تمامًا بكل معاملاتها، وتُضاف إلى جانبها فئة «$name» مدمجة جديدة.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepSeparate => 'إبقاؤها منفصلة';

  @override
  String settingsReconcileTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا توجد معاملات',
    );
    return '$_temp0';
  }

  @override
  String settingsReconcileUseTitle(String name) {
    return 'استخدام «$name»؟';
  }

  @override
  String settingsReconcileUseBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تصبح هي فئة «$name» المدمجة وتحتفظ بكل معاملاتها ($count) وبفئاتها الفرعية. لا يُحذف شيء.',
      many:
          'تصبح هي فئة «$name» المدمجة وتحتفظ بكل معاملاتها ($count) وبفئاتها الفرعية. لا يُحذف شيء.',
      few:
          'تصبح هي فئة «$name» المدمجة وتحتفظ بكل معاملاتها ($count) وبفئاتها الفرعية. لا يُحذف شيء.',
      two:
          'تصبح هي فئة «$name» المدمجة وتحتفظ بمعاملتيها وبفئاتها الفرعية. لا يُحذف شيء.',
      one:
          'تصبح هي فئة «$name» المدمجة وتحتفظ بمعاملتها الوحيدة وبفئاتها الفرعية. لا يُحذف شيء.',
      zero:
          'تصبح هي فئة «$name» المدمجة وتحتفظ بكل ما فيها وبفئاتها الفرعية. لا يُحذف شيء.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileUseThisOne => 'استخدام هذه';

  @override
  String settingsReconcileWillUse(String name) {
    return 'ستُستخدم «$name».';
  }

  @override
  String settingsReconcileWillAdd(String name) {
    return 'ستُضاف فئة «$name» منفصلة.';
  }

  @override
  String get settingsChangePasswordSubtitle =>
      'أدخل كلمة المرور الحالية واختر كلمة جديدة';

  @override
  String get settingsSetPasswordSubtitle =>
      'أضف كلمة مرور إلى حسابك لمزيد من الأمان';

  @override
  String get settingsEnterCurrentPassword => 'يرجى إدخال كلمة المرور الحالية';

  @override
  String get settingsEnterNewPassword => 'يرجى إدخال كلمة مرور جديدة';

  @override
  String get settingsPasswordMinLength =>
      'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل';

  @override
  String get settingsConfirmYourPassword => 'يرجى تأكيد كلمة المرور';

  @override
  String get settingsPasswordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get settingsPleaseWait => 'يرجى الانتظار...';

  @override
  String settingsTypeToConfirm(String word) {
    return 'اكتب \"$word\" للتأكيد';
  }

  @override
  String settingsPercentOfBudget(int percent) {
    return '$percent% من الميزانية';
  }

  @override
  String get authTooManyAttempts =>
      'محاولات كثيرة. انتظر دقيقة ثم حاول مرة أخرى.';

  @override
  String get authServerDown =>
      'تعذر الوصول إلى خوادمنا. المشكلة من جهتنا، حاول مرة أخرى بعد بضع دقائق.';

  @override
  String get authInitFailed => 'تعذر بدء خدمة تسجيل الدخول';

  @override
  String get authSignInError => 'حدث خطأ أثناء تسجيل الدخول';

  @override
  String get authSignUpError => 'حدث خطأ أثناء إنشاء الحساب';

  @override
  String get authGoogleCancelled =>
      'أُلغي تسجيل الدخول باستخدام Google أو لم ينجح';

  @override
  String get authFirebaseTokenFailed =>
      'تعذر الحصول على رمز الدخول من Firebase';

  @override
  String get authGoogleSignInError =>
      'حدث خطأ أثناء تسجيل الدخول باستخدام Google';

  @override
  String get authAccountExistsDifferentCredential =>
      'يوجد حساب بهذا البريد الإلكتروني لكن بطريقة تسجيل دخول مختلفة.';

  @override
  String get authInvalidCredential =>
      'بيانات الدخول غير صالحة أو انتهت صلاحيتها.';

  @override
  String get authGoogleDisabled => 'تسجيل الدخول باستخدام Google معطّل.';

  @override
  String get authUserDisabled => 'تم تعطيل هذا الحساب.';

  @override
  String get authAppleSignInError =>
      'حدث خطأ أثناء تسجيل الدخول باستخدام Apple';

  @override
  String get authAppleDisabled => 'تسجيل الدخول باستخدام Apple معطّل.';

  @override
  String get authNoPendingLink => 'لا يوجد حساب بانتظار الربط';

  @override
  String get authLinkFailed => 'تعذر ربط الحساب';

  @override
  String get authIncorrectPassword => 'كلمة المرور غير صحيحة. حاول مرة أخرى.';

  @override
  String get authSignOutError => 'حدث خطأ أثناء تسجيل الخروج';

  @override
  String get authLinkSubtitle =>
      'يوجد حساب بهذا البريد الإلكتروني. أدخل كلمة المرور لربط حسابك في Google.';

  @override
  String get authEnterYourPasswordHint => 'أدخل كلمة المرور';

  @override
  String get authEnterYourPassword => 'يرجى إدخال كلمة المرور';

  @override
  String get authLinkInfo =>
      'بعد الربط، يمكنك تسجيل الدخول بالبريد وكلمة المرور أو باستخدام Google.';

  @override
  String get authEnterYourEmail => 'يرجى إدخال بريدك الإلكتروني';

  @override
  String get authEnterValidEmail => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get authPasswordMin6 => 'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل';

  @override
  String get authNoAccountPrompt => 'ليس لديك حساب؟ ';

  @override
  String get authForgotPasswordTitle => 'نسيت كلمة المرور';

  @override
  String get authCheckYourEmail => 'تحقق من بريدك';

  @override
  String get authForgotPasswordSubtitle =>
      'أدخل بريدك الإلكتروني وسنرسل لك رمزًا لإعادة تعيين كلمة المرور.';

  @override
  String authCodeSentSubtitle(String email) {
    return 'أرسلنا رمزًا من 6 أرقام إلى $email. أدخله أدناه مع كلمة المرور الجديدة.';
  }

  @override
  String get authEnterYourEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get authSixDigitCodeHint => 'رمز من 6 أرقام';

  @override
  String get authEnterTheCode => 'يرجى إدخال الرمز';

  @override
  String get authCodeIsSixDigits => 'الرمز مكوّن من 6 أرقام';

  @override
  String get authCreateNewPasswordHint => 'أنشئ كلمة مرور جديدة';

  @override
  String get authReenterNewPasswordHint => 'أعد إدخال كلمة المرور الجديدة';

  @override
  String get authEnterYourNameHint => 'أدخل اسمك';

  @override
  String get authEnterFullName => 'يرجى إدخال اسمك الكامل';

  @override
  String get authNameMin2 => 'يجب أن يتكون الاسم من حرفين على الأقل';

  @override
  String get authCreatePasswordHint => 'أنشئ كلمة مرور';

  @override
  String get authPasswordComplexity =>
      'يجب أن تحتوي على حرف كبير وحرف صغير ورقم';

  @override
  String get authReenterPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get authStrengthWeak => 'ضعيفة';

  @override
  String get authStrengthFair => 'مقبولة';

  @override
  String get authStrengthGood => 'جيدة';

  @override
  String get authStrengthStrong => 'قوية';

  @override
  String authAgreeToTerms(String terms, String privacy) {
    return 'أوافق على $terms و$privacy';
  }

  @override
  String get authDefaultUserName => 'مستخدم';

  @override
  String authMemberSince(String date) {
    return 'عضو منذ $date';
  }

  @override
  String get authFieldRequired => 'هذا الحقل مطلوب';

  @override
  String authSignOutFailed(String error) {
    return 'تعذر تسجيل الخروج: $error';
  }

  @override
  String authPickImageFailed(String error) {
    return 'تعذر اختيار الصورة: $error';
  }

  @override
  String authUpdateProfileFailed(String error) {
    return 'تعذر تحديث الملف الشخصي: $error';
  }

  @override
  String get premiumSaveAbout44 => 'وفّر نحو 44%';

  @override
  String get premiumBestValue => 'أفضل قيمة';

  @override
  String get premiumIapUnavailable => 'الشراء داخل التطبيق غير متاح';

  @override
  String get premiumProductNotFound => 'لم يُعثر على المنتج';

  @override
  String get premiumPlanUnavailable => 'هذه الخطة غير متاحة لحسابك الآن';

  @override
  String get premiumRestoreFailed => 'تعذرت استعادة المشتريات';

  @override
  String get premiumPurchaseFailed => 'فشل الشراء';

  @override
  String get premiumVerificationFailed => 'فشل التحقق';

  @override
  String premiumPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
      zero: '$count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهر',
      many: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: '$count شهر',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      many: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
      zero: '$count سنة',
    );
    return '$_temp0';
  }

  @override
  String premiumLimitUsed(int count, int limit, String items) {
    return 'استخدمت $count من $limit مجانًا ($items).';
  }

  @override
  String premiumLimitUpgrade(String items) {
    return 'اشترك في بريميوم للحصول على $items بلا حدود والمزيد!';
  }

  @override
  String premiumFreeLimitMessage(int limit, String items) {
    return 'بلغت حد النسخة المجانية ($items: $limit). اشترك في بريميوم للحصول على $items بلا حدود.';
  }

  @override
  String get premiumLimitWallets => 'محافظ';

  @override
  String get premiumLimitCategories => 'فئات مخصصة';

  @override
  String get premiumLimitBudgets => 'ميزانيات نشطة';

  @override
  String get premiumLimitObjectives => 'أهداف نشطة';

  @override
  String get premiumLimitPaymentMethods => 'طرق دفع';

  @override
  String get backupErrNotJson =>
      'هذا الملف ليس نسخة احتياطية، فقد تعذرت قراءته بصيغة JSON.';

  @override
  String get backupErrNotOurs =>
      'هذا الملف ليس نسخة احتياطية من The Accountant.';

  @override
  String get backupErrNewerVersion =>
      'أُنشئت هذه النسخة بإصدار أحدث من التطبيق. حدّث The Accountant وحاول مرة أخرى.';

  @override
  String backupErrTooOld(int version, int oldest) {
    return 'هذه النسخة من إصدار أقدم مما يمكن لهذا الإصدار قراءته (قاعدة البيانات $version، أقدم إصدار مدعوم $oldest).';
  }

  @override
  String get backupErrNoData => 'لا توجد بيانات في هذه النسخة.';

  @override
  String backupErrSectionDamaged(String section) {
    return 'قسم \"$section\" في هذه النسخة تالف.';
  }

  @override
  String get backupErrNoHeader =>
      'تنقص هذه النسخة البيانات التعريفية التي توضح محتواها.';

  @override
  String get backupErrNoSchemaVersion =>
      'لا توضح هذه النسخة إصدار قاعدة البيانات التي أُخذت منها، لذا لا يمكن استعادتها بأمان.';

  @override
  String get backupErrNoDate => 'لا توضح هذه النسخة متى أُخذت.';

  @override
  String get backupErrDamaged => 'ملف النسخة الاحتياطية تالف.';

  @override
  String get backupErrWrongKey =>
      'هذه النسخة تخص حسابًا آخر، أو أن الملف قد تغيّر. سجّل الدخول بالحساب الذي أنشأها لاستعادتها.';

  @override
  String get backupErrNoPassphraseLock => 'لا يمكن فتح هذه النسخة بعبارة مرور.';

  @override
  String get backupErrNeedsSecret =>
      'هذه النسخة محمية بعبارة مرور. أدخلها أو أدخل رمز الاسترداد لاستعادتها.';

  @override
  String get backupErrWrongSecret =>
      'عبارة المرور أو رمز الاسترداد لا يفتح هذه النسخة.';

  @override
  String backupErrNewerSchema(int version, int supported) {
    return 'أُنشئت هذه النسخة بإصدار أحدث من التطبيق (قاعدة البيانات $version، وهذا الإصدار يقرأ حتى $supported). حدّث The Accountant وحاول مرة أخرى.';
  }

  @override
  String backupDriveUnreachable(String error) {
    return 'تعذر الوصول إلى Google Drive: $error';
  }

  @override
  String get backupDriveNotAllowed =>
      'لم يُسمح بعد لتطبيق The Accountant باستخدام Google Drive.';

  @override
  String get backupDriveNoFolder =>
      'تعذر إنشاء مجلد للنسخ الاحتياطية في Google Drive.';

  @override
  String get backupDriveNoFileId =>
      'قبل Google Drive النسخة لكنه لم يوضح أين حفظها.';

  @override
  String get backupDriveTimeout =>
      'يستغرق Google Drive وقتًا طويلًا للرد. حاول لاحقًا.';

  @override
  String get backupDriveOffline =>
      'لا يوجد اتصال بخدمة Google Drive. حاول مرة أخرى عند عودة الاتصال.';

  @override
  String get backupDriveDenied =>
      'رفض Google Drive الطلب. امنح الإذن من جديد وأعد المحاولة.';

  @override
  String get backupDriveFileGone => 'لم تعد هذه النسخة موجودة في Google Drive.';

  @override
  String backupDriveHttpError(int status, String reason) {
    return 'ردّ Google Drive بالرمز $status. $reason';
  }

  @override
  String get backupDriveTryAgainSoon => 'حاول مرة أخرى بعد لحظات.';

  @override
  String backupTakeFailed(String error) {
    return 'تعذر إنشاء النسخة الاحتياطية: $error';
  }

  @override
  String get backupUnrestorableNewer => 'أُنشئت بإصدار أحدث من التطبيق.';

  @override
  String get backupUnrestorableOlder => 'أقدم مما يمكن لهذا الإصدار قراءته.';

  @override
  String get backupKeyUnusable =>
      'أرسل الخادم مفتاح تشفير غير صالح. حاول لاحقًا.';

  @override
  String get backupKeyNeedsSignIn =>
      'سجّل الدخول لإنشاء نسخة احتياطية أو استعادتها، فالنسخ مشفرة بحسابك.';

  @override
  String get backupKeyNeedsInternet =>
      'اتصل بالإنترنت مرة واحدة ليتم تشفير بياناتك، ثم حاول مرة أخرى.';

  @override
  String get backupKeyLocked =>
      'بياناتك محمية بعبارة مرور. افتح قفلها على هذا الجهاز أولًا.';

  @override
  String get backupFrequencyManual => 'عندما أطلب فقط';

  @override
  String get backupFrequencyDaily => 'كل يوم';

  @override
  String get backupFrequencyWeekly => 'كل أسبوع';

  @override
  String get backupFrequencyMonthly => 'كل شهر';

  @override
  String get backupIntro =>
      'النسخة الاحتياطية ملف واحد يضم كل ما على هذا الجهاز: كل معاملة وحساب وميزانية وهدف. احتفظ بنسخة في مكان آمن ولن تفقد شيئًا نهائيًا.';

  @override
  String get backupSectionOnDevice => 'على هذا الجهاز';

  @override
  String get backupSectionGoogleDrive => 'Google Drive';

  @override
  String get backupSectionInDrive => 'النسخ في Drive';

  @override
  String backupBackedUpCount(int count) {
    return 'تم نسخ السجلات احتياطيًا ($count).';
  }

  @override
  String get backupSaveDialogTitle => 'حفظ النسخة الاحتياطية';

  @override
  String get backupChooseFileTitle => 'اختيار ملف نسخة احتياطية';

  @override
  String backupFileUnreadable(String error) {
    return 'تعذرت قراءة الملف: $error';
  }

  @override
  String backupTakenOn(String date) {
    return 'أُخذت في $date.';
  }

  @override
  String backupTakenOnDevice(String date, String device) {
    return 'أُخذت في $date على $device.';
  }

  @override
  String backupBelongedTo(String email) {
    return 'كانت تخص $email.';
  }

  @override
  String get backupDifferentAccountWarning =>
      'هذا ليس الحساب المسجل هنا. ستضع الاستعادة سجلات شخص آخر على هذا الجهاز.';

  @override
  String get backupRestoreEraseWarning =>
      'سيُمحى كل ما على هذا الجهاز حاليًا ويُستبدل. وسيُفقد كل ما لم تتم مزامنته بعد. لا يمكن التراجع عن ذلك.';

  @override
  String backupRestoredCount(int count) {
    return 'تمت استعادة السجلات ($count).';
  }

  @override
  String backupRestoredPartial(int count) {
    return 'تمت استعادة السجلات ($count). بعض محتوى الملف لا يناسب هذا الإصدار فلم يُستعد.';
  }

  @override
  String backupRestoreFailed(String error) {
    return 'لم يتغير شيء، فقد فشلت الاستعادة: $error';
  }

  @override
  String get backupConnectDriveSubtitle =>
      'تُحفظ النسخ في مجلد خاص لا يفتحه إلا هذا التطبيق. ولا تُقرأ ملفاتك الأخرى أبدًا.';

  @override
  String get backupDriveConnectedTitle => 'تم ربط Google Drive';

  @override
  String backupDriveFolderFirst(String folder) {
    return 'ستُحفظ النسخ من هذا الجهاز في مجلد باسم «$folder» في Drive الخاص بك.';
  }

  @override
  String backupDriveFolder(String folder) {
    return 'تُحفظ النسخ في «$folder» في Drive الخاص بك.';
  }

  @override
  String get backupNoneYet => 'لم تُرفع أي نسخة من هذا الجهاز بعد';

  @override
  String backupLastBackedUp(String date) {
    return 'آخر نسخة $date';
  }

  @override
  String backupKeepSubtitle(int count) {
    return 'عدد النسخ $count، وتُحذف الأقدم بعد وصول نسخة جديدة';
  }

  @override
  String get backupDisconnectSubtitle =>
      'يوقف النسخ التلقائي، ولا يحذف أي نسخة محفوظة.';

  @override
  String backupListFailed(String error) {
    return 'تعذر عرض نسخك الاحتياطية: $error';
  }

  @override
  String get backupDriveNotGranted => 'لم يُمنح إذن الوصول إلى Google Drive.';

  @override
  String get backupDriveConnected => 'تم ربط Google Drive.';

  @override
  String backupDriveConnectFailed(String error) {
    return 'تعذر ربط Google Drive: $error';
  }

  @override
  String get backupDisconnectBody =>
      'يتوقف النسخ الاحتياطي التلقائي. تبقى النسخ الموجودة في Drive مكانها، ويمكنك إعادة الربط في أي وقت.';

  @override
  String backupSavedToDrive(String name) {
    return 'تم حفظ $name في Google Drive.';
  }

  @override
  String backupCopyFailed(String error) {
    return 'تعذر حفظ هذه النسخة: $error';
  }

  @override
  String get backupDeleteBody => 'ستُحذف من Google Drive نهائيًا.';

  @override
  String get backupRefresh => 'تحديث';

  @override
  String get ppErrKdfParams => 'إعدادات اشتقاق المفتاح غير مقبولة.';

  @override
  String get ppErrKdfAlgorithm => 'خوارزمية اشتقاق المفتاح غير معروفة.';

  @override
  String get onboardingIntroAccountsTitle => 'كل حساباتك، رصيد واحد';

  @override
  String get onboardingIntroAccountsBody =>
      'اجمع النقد والبطاقات والمدخرات جنبًا إلى جنب، واعرف كم بقي معك فعلًا.';

  @override
  String get onboardingIntroBudgetsTitle => 'ميزانيات تنبهك مبكرًا';

  @override
  String get onboardingIntroBudgetsBody =>
      'ضع حدًا لكل فئة. يراقب التطبيق الإجمالي وينبهك قبل أن تتجاوزه، لا بعد ذلك.';

  @override
  String get onboardingIntroAskTitle => 'اسأل عن مصروفاتك';

  @override
  String get onboardingIntroAskBody =>
      'امسح إيصالًا، أو اسأل أين ذهب المال الشهر الماضي، واحصل على إجابة من سجلاتك.';

  @override
  String get onboardingIntroThemeTitle => 'اجعله على ذوقك';

  @override
  String get onboardingIntroThemeBody =>
      'اختر سمة الآن، أو غيّرها متى شئت من الإعدادات.';

  @override
  String get onboardingCreateYourAccount => 'إنشاء حسابك';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingCurrencyInfo =>
      'ستكون هذه عملتك الأساسية. يمكنك إضافة حسابات بعملات أخرى لاحقًا.';

  @override
  String get onboardingTypeCash => 'نقد';

  @override
  String get onboardingTypeBank => 'حساب بنكي';

  @override
  String get onboardingTypeCard => 'بطاقة ائتمانية';

  @override
  String get onboardingTypeDeposit => 'وديعة';

  @override
  String get onboardingTypeInvestment => 'استثمار';

  @override
  String get onboardingTypeAsset => 'أصل';

  @override
  String onboardingDayN(int day) {
    return 'يوم $day';
  }

  @override
  String get onboardingAllSet => 'كل شيء جاهز!';

  @override
  String onboardingCompleteFailed(String error) {
    return 'تعذر إكمال الإعداد: $error';
  }

  @override
  String get onboardingSkipFailed => 'تعذر تخطي الإعداد';

  @override
  String get startupOfflineConfirmBody =>
      'تبقى بياناتك في مكانها تمامًا، ولن يُحذف شيء من هذا الجهاز أو من السحابة.\n\nلكن إذا كانت للحساب بيانات محفوظة، فسيبقى ما تضيفه الآن إلى جانبها بعد استعادتها، وقد تجد سجلات مكررة تحتاج إلى ترتيب.';

  @override
  String get startupDataInCloudTitle => 'بياناتك بانتظارك في السحابة';

  @override
  String get startupLoadFailedTitle => 'لم نتمكن من إكمال تحميل حسابك';

  @override
  String get startupGenericReason => 'حدث خطأ ما أثناء التحقق من هذا الحساب.';

  @override
  String get startupUseWithoutRestoring => 'استخدام التطبيق دون استعادة';

  @override
  String get legalTermsTab => 'الشروط';

  @override
  String get legalConsent =>
      'قرأت سياسة الخصوصية والشروط والأحكام وأوافق عليها';

  @override
  String get walkthroughGotIt => 'فهمت!';

  @override
  String get settingsFaqSectionGettingStarted => 'البداية';

  @override
  String get settingsFaq01Question => 'كيف أضيف معاملة؟';

  @override
  String get settingsFaq01Answer =>
      'اضغط زر + أسفل الشاشة الرئيسية. أدخل المبلغ واختر الفئة والمحفظة، وأضف ملاحظات إن أردت. ثم اضغط «حفظ» لتسجيل المعاملة.';

  @override
  String get settingsFaq02Question => 'ما الفرق بين المحافظ والفئات؟';

  @override
  String get settingsFaq02Answer =>
      'المحافظ هي أماكن وجود مالك (مثل: نقد، حساب بنكي، بطاقة ائتمانية). أما الفئات فتوضح على ماذا أُنفق المال أو من أين جاء (مثل: طعام، راتب، ترفيه).';

  @override
  String get settingsFaq03Question => 'كيف أخصص تنسيق التاريخ والأرقام؟';

  @override
  String get settingsFaq03Answer =>
      'افتح الإعدادات ثم «الإعدادات الإقليمية». يمكنك تغيير العملة الافتراضية وتنسيق التاريخ (مثل DD/MM/YYYY أو MM/DD/YYYY) وتنسيق الأرقام (مثل 1,234.56 أو 1.234,56). وتوضح لك معاينة مباشرة كيف ستبدو إعداداتك.';

  @override
  String get settingsFaqSectionTransactions => 'المعاملات';

  @override
  String get settingsFaq04Question => 'هل يمكنني متابعة المعاملات المتكررة؟';

  @override
  String get settingsFaq04Answer =>
      'نعم! عند إضافة معاملة، فعّل خيار «متكررة». يمكنك ضبطها لتتكرر يوميًا أو أسبوعيًا أو شهريًا أو سنويًا، وسينشئ التطبيق هذه المعاملات لك تلقائيًا.';

  @override
  String get settingsFaq05Question => 'كيف أحوّل المال بين المحافظ؟';

  @override
  String get settingsFaq05Answer =>
      'عند إضافة معاملة، اختر النوع «تحويل». حدّد المحفظة المصدر والمحفظة الوجهة وأدخل المبلغ. سيخصم التطبيق من الأولى ويضيف إلى الثانية تلقائيًا.';

  @override
  String get settingsFaq06Question => 'ما المعاملات القادمة؟';

  @override
  String get settingsFaq06Answer =>
      'المعاملات القادمة هي مصروفات أو دخل تتوقعه مستقبلًا ولم يُدفع بعد. لا تؤثر في رصيد محفظتك حتى تحددها كمدفوعة. وتجد المتأخرة والقادمة في قسم المعاملات.';

  @override
  String get settingsFaq07Question => 'كيف أتابع الاشتراكات؟';

  @override
  String get settingsFaq07Answer =>
      'عند إضافة معاملة، اختر النوع الخاص «اشتراك»، فتُسجل كدفعة متكررة لخدمة. يمكنك رؤية كل اشتراكاتك في مكان واحد ومتابعة ما تنفقه عليها شهريًا.';

  @override
  String get settingsFaq08Question => 'كيف تعمل متابعة الديون والسلف؟';

  @override
  String get settingsFaq08Answer =>
      'استخدم «إقراض» لمتابعة المال الذي أقرضته لأحد، و«اقتراض» لمتابعة المال الذي اقترضته. يوضح كل سجل المبلغ، ومن عليه الدين ولمن، وما تم سداده. يمكنك تسجيل دفعات جزئية وتحديد الدين كمسدد عند سداده بالكامل.';

  @override
  String get settingsFaq09Question =>
      'هل يمكنني إضافة ملاحظات أو إيصالات إلى المعاملات؟';

  @override
  String get settingsFaq09Answer =>
      'نعم! عند إضافة معاملة أو تعديلها يمكنك الكتابة في خانة الملاحظات. ويمكنك أيضًا مسح إيصال ضوئيًا، فيُملأ المبلغ والتاريخ والمتجر وما عليك إلا المراجعة.';

  @override
  String get settingsFaqSectionWalletsCurrencies => 'المحافظ والعملات';

  @override
  String get settingsFaq10Question => 'كيف أدير عدة محافظ؟';

  @override
  String get settingsFaq10Answer =>
      'افتح المزيد ثم المحافظ، أو اضغط على المحافظ في بطاقة صافي الثروة في صفحة اليوم. أضف ما تشاء: نقد، حسابات بنكية، بطاقات ائتمان وغيرها. لكل منها اسم وأيقونة ولون وعملة. ولبطاقات الائتمان حد ائتماني ويوم فاتورة أيضًا لترى المتاح لك.';

  @override
  String get settingsFaq11Question => 'هل يمكنني استخدام عملات متعددة؟';

  @override
  String get settingsFaq11Answer =>
      'نعم! يمكن أن تكون لكل محفظة عملتها. يدعم التطبيق تحويل العملات تلقائيًا بأسعار صرف مباشرة. ويمكنك أيضًا تعيين أسعار صرف مخصصة من الإعدادات ثم «الإعدادات الإقليمية».';

  @override
  String get settingsFaq12Question => 'كيف يعمل تحويل العملات؟';

  @override
  String get settingsFaq12Answer =>
      'يمكن أن تكون لكل محفظة عملة مختلفة، ويحوّل التطبيق المبالغ تلقائيًا بأسعار صرف مباشرة تُحدَّث كل بضع ساعات. ويمكنك أيضًا تعيين سعر مخصص لأي عملتين من الإعدادات ثم «الإعدادات الإقليمية». يدعم التطبيق أكثر من 150 عملة مع جلب الأسعار تلقائيًا.';

  @override
  String get settingsFaq13Question => 'ماذا يحدث إذا حذفت فئة فيها معاملات؟';

  @override
  String get settingsFaq13Answer =>
      'تنتقل تلك المعاملات إلى «بلا فئة». ويمكنك بعدها نقلها إلى فئة أخرى أو تركها دون فئة.';

  @override
  String get settingsFaq14Question => 'ما الفئات الفرعية وكيف أستخدمها؟';

  @override
  String get settingsFaq14Answer =>
      'يمكنك إنشاء فئات فرعية ضمن أي فئة رئيسية لمتابعة أدق. مثلًا، ضمن «الطعام» يمكن أن تضع «البقالة» و«المطاعم» و«القهوة». تساعدك الفئات الفرعية على معرفة أين يذهب مالك بالضبط.';

  @override
  String get settingsFaq15Question => 'ما تصحيح الرصيد؟';

  @override
  String get settingsFaq15Answer =>
      'يتيح لك تصحيح الرصيد ضبط رصيد المحفظة عندما لا يطابق المبلغ الفعلي. ينشئ ذلك معاملة خاصة تجعل الرصيد المسجل مطابقًا للواقع، دون إضافة دخل أو مصروف يدويًا.';

  @override
  String get settingsFaqSectionBudgetsGoals => 'الميزانيات والأهداف';

  @override
  String get settingsFaq16Question => 'كيف أنشئ ميزانية؟';

  @override
  String get settingsFaq16Answer =>
      'اذهب إلى المزيد ثم الميزانيات وأنشئ ميزانية. اختر الاسم والحد والفترة (يومية أو أسبوعية أو شهرية أو سنوية أو مخصصة) والفئات. يصلك تنبيه عند الاقتراب من الحد، وآخر إذا تجاوزته.';

  @override
  String get settingsFaq17Question => 'ما أهداف الادخار؟';

  @override
  String get settingsFaq17Answer =>
      'تتيح لك أهداف الادخار تحديد مبلغ تريد ادخاره. أنشئ هدفًا في قسم «الأهداف»، وحدّد المبلغ المستهدف، واربط به المعاملات لمتابعة تقدمك. يعرض التطبيق شريط تقدم ونسبة مئوية نحو هدفك.';

  @override
  String get settingsFaq18Question => 'كيف أتابع قرضًا؟';

  @override
  String get settingsFaq18Answer =>
      'أنشئ هدف قرض في قسم «الأهداف» بإجمالي المبلغ المستحق. ومع كل دفعة، اربط المعاملة بالقرض لمتابعة السداد. يعرض التطبيق كم دفعت وكم بقي.';

  @override
  String get settingsFaqSectionDataSync => 'البيانات والمزامنة';

  @override
  String get settingsFaq19Question => 'كيف تعمل المزامنة السحابية؟';

  @override
  String get settingsFaq19Answer =>
      'تحافظ المزامنة السحابية على تزامن بياناتك بين أجهزتك. لتفعيلها، افتح الإعدادات ثم «إدارة البيانات» ثم «المزامنة السحابية». تعمل المزامنة تلقائيًا كل 15 دقيقة وعند فتح التطبيق، ويمكنك أيضًا الضغط على «مزامنة الآن» للمزامنة فورًا. هذه ميزة ضمن بريميوم.';

  @override
  String get settingsFaq20Question => 'كيف أصدّر بياناتي؟';

  @override
  String get settingsFaq20Answer =>
      'اذهب إلى المزيد ثم تصدير البيانات. اختر التواريخ ثم اضغط على تصدير. ملف CSV لجداول البيانات مجاني. أما تقرير PDF فهو ضمن بريميوم، أو يمكنك فتح تقرير واحد بمشاهدة إعلان قصير.';

  @override
  String get settingsFaq21Question => 'ماذا يحدث إذا مسحت بياناتي؟';

  @override
  String get settingsFaq21Answer =>
      'افتح الإعدادات ثم «الخصوصية والأمان». يزيل «مسح الذاكرة المؤقتة» البيانات المؤقتة ويعيد المزامنة دون حذف معاملاتك. أما «مسح كل البيانات» فيحذف كل شيء نهائيًا، وسيُطلب منك كتابة DELETE للتأكيد. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get settingsFaqSectionPremiumAiFeatures =>
      'ميزات بريميوم والذكاء الاصطناعي';

  @override
  String get settingsFaq22Question => 'ما الميزات التي يشملها بريميوم؟';

  @override
  String get settingsFaq22Answer =>
      'يمنحك بريميوم ذكاءً اصطناعيًا بلا حدود (المدرب، الملخصات الشهرية، قراءة الإيصالات والإضافة بالوصف)، ومزامنة سحابية بين أجهزتك، وتقارير PDF، وكل السمات المميزة، دون إعلانات.';

  @override
  String get settingsFaq23Question => 'ما حدود النسخة المجانية؟';

  @override
  String get settingsFaq23Answer =>
      'لا حدود لعدد المحافظ أو الفئات أو الميزانيات أو الأهداف أو طرق الدفع. والنسخ الاحتياطي وتصدير CSV مجانيان أيضًا. تشمل النسخة المجانية 10 طلبات ذكاء اصطناعي شهريًا، ويمكنك الحصول على المزيد بمشاهدة إعلان قصير.';

  @override
  String get settingsFaq24Question => 'ماذا يمكن للمساعد الذكي أن يفعل؟';

  @override
  String get settingsFaq24Answer =>
      'يجيب المدرب المالي عن أسئلتك حول أموالك: أين ذهبت، وهل تسير وفق ميزانياتك وأهدافك، وما الفواتير القادمة، وكيف تنفق أقل أو تدخر أكثر. يطّلع على ملخص لأرقامك (الإجماليات والفئات والميزانيات والأهداف والفواتير وآخر المعاملات) فتعتمد إجاباته على أرقامك الحقيقية، ويقترح أسئلة للمتابعة بعد كل رد. يقدم إرشادًا عامًا وليس استشارة مالية متخصصة. تُحفظ محادثاتك لتكمل من حيث توقفت، ويمكنك حذفها في أي وقت.';

  @override
  String get settingsFaq25Question => 'كيف يعمل التحليل بالذكاء الاصطناعي؟';

  @override
  String get settingsFaq25Answer =>
      'يقارن الملخص الشهري (إحصاءات ثم «تحليل المصروفات») هذا الشهر بالشهر الماضي: دخلك ومصروفاتك وكيف تغيّرت كل فئة. اضغط «كتابة ملخصي» فيختار الذكاء الاصطناعي أهم ما برز ويقترح شيئًا واحدًا لتجربه. الأرقام مجانية للجميع، أما الملخص المكتوب بالذكاء الاصطناعي فيستخدم طلبًا واحدًا.';

  @override
  String get settingsFaq26Question => 'ما التصنيف الذكي؟';

  @override
  String get settingsFaq26Answer =>
      'عندما تضع معاملة في فئة بنفسك، يتذكر التطبيق فئة ذلك العنوان ويختارها لك في المرة القادمة (يمكنك رؤيتها وتعديلها في «قواعد التسمية»). ولشيء جديد، اضغط زر النجمة في شاشة الإضافة ثم «صِفها بكلماتك»: اكتب مثلًا «غداء 25 أمس من البنك» فيملأ الذكاء الاصطناعي المبلغ والتاريخ والفئة والحساب لتراجعها.';

  @override
  String get settingsFaq27Question =>
      'كيف يعمل مسح الإيصالات بالذكاء الاصطناعي؟';

  @override
  String get settingsFaq27Answer =>
      'التقط صورة لإيصال أو اختر واحدة. يقرأ هاتفك النص على الجهاز نفسه ويقترح المتجر والإجمالي. اضغط «قراءة بالذكاء الاصطناعي» فيستخرج الإجمالي الصحيح والتاريخ وكل صنف والفئة المناسبة، حتى في إيصال غير مرتب. يُرسل النص فقط ولا تُرسل الصورة أبدًا. يمكنك المراجعة والتعديل قبل الحفظ. تستخدم القراءة بالذكاء الاصطناعي طلبًا واحدًا.';

  @override
  String get settingsFaq28Question =>
      'كم طلب ذكاء اصطناعي أحصل عليه، وما الغرض من الإعلانات؟';

  @override
  String get settingsFaq28Answer =>
      'يحصل الجميع على 10 طلبات ذكاء اصطناعي مجانية كل شهر، وتتجدد في اليوم الأول منه. إذا أردت المزيد، يمكنك مشاهدة إعلان قصير مقابل طلب إضافي، حتى 10 طلبات أخرى في الشهر. ويمكن للإعلانات أيضًا فتح تجربة سمات بريميوم لمدة 24 ساعة أو تصدير تقرير PDF. لا يُعرض أي إعلان إلا بعد أن تضغط زرًا وتؤكد، فلا توجد إعلانات شريطية ولا شيء يظهر من تلقاء نفسه. ويحصل مشتركو بريميوم على ذكاء اصطناعي بلا حدود وكل ما عداه دون أي إعلانات.';

  @override
  String get settingsFaq29Question => 'كيف أدير اشتراك بريميوم؟';

  @override
  String get settingsFaq29Answer =>
      'تُحصَّل قيمة خطتك عبر المتجر الذي حمّلت منه التطبيق. افتح إعدادات الاشتراكات في ذلك المتجر لعرضها أو تغييرها أو إلغائها. يتوفر بريميوم شهريًا أو سنويًا أو مدى الحياة بدفعة واحدة.';

  @override
  String get settingsFaqSectionPrivacySecurity => 'الخصوصية والأمان';

  @override
  String get settingsFaq30Question => 'كيف أفعّل القفل بالبصمة أو الوجه؟';

  @override
  String get settingsFaq30Answer =>
      'افتح الإعدادات ثم «الخصوصية والأمان» وفعّل «القفل بالبصمة أو الوجه». بعدها ستحتاج إلى بصمتك أو وجهك لفتح التطبيق. ويمكنك أيضًا ضبط مهلة القفل التلقائي ليُقفل التطبيق بعد فترة من عدم الاستخدام.';

  @override
  String get settingsFaq31Question => 'هل بياناتي المالية آمنة؟';

  @override
  String get settingsFaq31Answer =>
      'نعم. تُحفظ كل بياناتك محليًا على جهازك. وإذا فعّلت المزامنة السحابية، تُشفَّر بياناتك أثناء النقل. لا نشارك بياناتك المالية مع أي طرف ثالث أبدًا. يمكنك مراجعة سياسة الخصوصية من الإعدادات ثم «حول التطبيق».';

  @override
  String get txnLoadPaymentMethodsFailed => 'تعذر تحميل طرق الدفع';

  @override
  String get txnAddPaymentMethodFailed => 'تعذرت إضافة طريقة الدفع';

  @override
  String get txnPaymentMethodNotFound => 'لم يُعثر على طريقة الدفع';

  @override
  String get txnUpdatePaymentMethodFailed => 'تعذر تحديث طريقة الدفع';

  @override
  String get txnDeletePaymentMethodFailed => 'تعذر حذف طريقة الدفع';

  @override
  String txnLoadFailed(String error) {
    return 'تعذر تحميل المعاملات: $error';
  }

  @override
  String get txnAddFailed => 'تعذرت إضافة المعاملة';

  @override
  String txnAddFailedWithError(String error) {
    return 'تعذرت إضافة المعاملة: $error';
  }

  @override
  String get txnNotFound => 'لم يُعثر على المعاملة';

  @override
  String get txnUpdateFailed => 'تعذر تحديث المعاملة';

  @override
  String txnNotATransfer(String id) {
    return 'المعاملة $id ليست تحويلًا';
  }

  @override
  String txnUpdateTransferFailed(String error) {
    return 'تعذر تحديث التحويل: $error';
  }

  @override
  String get txnDeleteFailed => 'تعذر حذف المعاملة';

  @override
  String txnLoadTransfersFailed(String error) {
    return 'تعذر تحميل التحويلات: $error';
  }

  @override
  String txnCreateTransferFailed(String error) {
    return 'تعذر إنشاء التحويل: $error';
  }

  @override
  String txnDeleteTransferFailed(String error) {
    return 'تعذر حذف التحويل: $error';
  }

  @override
  String txnLoadDataFailed(String error) {
    return 'تعذر تحميل البيانات: $error';
  }

  @override
  String txnMarkPaidFailed(String error) {
    return 'تعذر التحديد كمدفوعة: $error';
  }

  @override
  String txnMarkUnpaidFailed(String error) {
    return 'تعذر التحديد كغير مدفوعة: $error';
  }

  @override
  String txnSkipFailed(String error) {
    return 'تعذر تخطي المعاملة: $error';
  }

  @override
  String creditReceivedTitle(String title) {
    return 'استلام: $title';
  }

  @override
  String creditPaidTitle(String title) {
    return 'سداد: $title';
  }

  @override
  String creditReversedTitle(String title) {
    return 'إلغاء سداد: $title';
  }

  @override
  String creditMarkSettledFailed(String error) {
    return 'تعذر التحديد كمسدد: $error';
  }

  @override
  String get creditPaymentMustBePositive =>
      'يجب أن يكون مبلغ الدفعة أكبر من صفر';

  @override
  String creditRecordPaymentFailed(String error) {
    return 'تعذر تسجيل الدفعة: $error';
  }

  @override
  String creditMarkPendingFailed(String error) {
    return 'تعذر التحديد كغير مسدد: $error';
  }

  @override
  String creditRemaining(String amount) {
    return 'المتبقي: $amount';
  }

  @override
  String creditPaymentRecorded(String amount) {
    return 'تم تسجيل دفعة بقيمة $amount';
  }

  @override
  String creditMarkedCollected(String title) {
    return 'تم تسجيل السداد لك من «$title»';
  }

  @override
  String get importFieldDescription => 'الوصف';

  @override
  String get importFieldDirection => 'النوع (دائن/مدين)';

  @override
  String get importMissingDate => 'عمود التاريخ';

  @override
  String get importMissingAmount => 'عمود المبلغ';

  @override
  String importColumnN(int index) {
    return 'العمود $index';
  }

  @override
  String get importNoDate => 'لا يوجد تاريخ';

  @override
  String importDateMismatch(String date, String format) {
    return 'التاريخ «$date» لا يطابق $format';
  }

  @override
  String get importAnyKnownFormat => 'أي تنسيق معروف';

  @override
  String get importNoAmount => 'لا يوجد مبلغ';

  @override
  String get importIntro =>
      'صدّر ملف CSV من بنكك وافتحه هنا. يتعرف التطبيق على الأعمدة، ولا يُضاف شيء حتى ترى بالضبط ما سيُضاف.';

  @override
  String get importSavedBanks => 'البنوك المحفوظة';

  @override
  String get importChooseStatement => 'اختيار كشف حساب';

  @override
  String get importNoRows => 'لا توجد صفوف في هذا الملف.';

  @override
  String importUsingSavedMapping(String name) {
    return 'تُستخدم إعداداتك المحفوظة لـ $name.';
  }

  @override
  String importCouldNotRead(String error) {
    return 'تعذرت قراءة الملف: $error';
  }

  @override
  String importForgetTitle(String name) {
    return 'نسيان $name؟';
  }

  @override
  String get importForgetBody =>
      'سيُطلب منك تحديد الأعمدة من جديد في المرة القادمة.';

  @override
  String get importColumnsHeader => 'الأعمدة';

  @override
  String get importHowToRead => 'كيفية قراءة القيم';

  @override
  String get importWhereItGoes => 'الوجهة';

  @override
  String get importWhatWillBeAdded => 'ما سيُضاف';

  @override
  String importRowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف',
      many: '$count صفًا',
      few: '$count صفوف',
      two: 'صفان',
      one: 'صف واحد',
      zero: '$count صف',
    );
    return '$_temp0';
  }

  @override
  String importColumnsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عمود',
      many: '$count عمودًا',
      few: '$count أعمدة',
      two: 'عمودان',
      one: 'عمود واحد',
      zero: '$count عمود',
    );
    return '$_temp0';
  }

  @override
  String importSeparatedBy(String separator) {
    return 'الفاصل: $separator';
  }

  @override
  String importMappedAs(String name) {
    return 'بإعدادات $name';
  }

  @override
  String get importDelimCommas => 'فواصل';

  @override
  String get importDelimSemicolons => 'فواصل منقوطة';

  @override
  String get importDelimTabs => 'علامات جدولة';

  @override
  String get importDelimPipes => 'خطوط عمودية';

  @override
  String get importRequired => 'مطلوب';

  @override
  String get importNotImported => 'لن يُستورد';

  @override
  String get importEmptySample => 'فارغ';

  @override
  String get importPickDateColumnFirst => 'اختر عمود التاريخ أولًا.';

  @override
  String importDateDoesNotFit(String sample) {
    return 'القيمة «$sample» لا تناسب هذا التنسيق.';
  }

  @override
  String importDateReadsAs(String sample, String date) {
    return 'تُقرأ «$sample» على أنها $date';
  }

  @override
  String get importDecimalAuto => 'حسب الملف';

  @override
  String get importDecimalFullStop => 'نقطة، كما في 1,234.56';

  @override
  String get importDecimalComma => 'فاصلة، كما في 1.234,56';

  @override
  String get importDuplicatesHint =>
      'تتم المطابقة باليوم والمبلغ والوصف، فلا يتكرر شيء عند استيراد كشف متداخل مرة أخرى';

  @override
  String importStillNeeds(String item) {
    return 'ما زال ينقص $item.';
  }

  @override
  String importStillNeedsBoth(String first, String second) {
    return 'ما زال ينقص $first و$second.';
  }

  @override
  String get importNothingReadable =>
      'لا يمكن قراءة أي شيء في هذا الملف بهذه الإعدادات. تحقق من تنسيق التاريخ ومن عمود المبلغ.';

  @override
  String importTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: '$count معاملة',
    );
    return '$_temp0';
  }

  @override
  String importAmountIn(String amount) {
    return 'وارد $amount';
  }

  @override
  String importAmountOut(String amount) {
    return 'صادر $amount';
  }

  @override
  String importAndMore(int count) {
    return 'وغيرها ($count)';
  }

  @override
  String importLinesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سطر',
      many: '$count سطرًا',
      few: '$count أسطر',
      two: 'سطرين',
      one: 'سطر واحد',
      zero: '$count سطر',
    );
    return 'سيتم تخطي $_temp0';
  }

  @override
  String importLinesSkippedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سطر',
      many: '$count سطرًا',
      few: '$count أسطر',
      two: 'سطرين',
      one: 'سطر واحد',
      zero: '$count سطر',
    );
    return 'سيتم تخطي $_temp0.';
  }

  @override
  String importLineProblem(int line, String problem) {
    return 'السطر $line: $problem';
  }

  @override
  String get importAddAccountFirst => 'أضف حسابًا أولًا';

  @override
  String importImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة واحدة',
      zero: '$count معاملة',
    );
    return 'استيراد $_temp0';
  }

  @override
  String importConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة واحدة',
      zero: '$count معاملة',
    );
    return 'استيراد $_temp0؟';
  }

  @override
  String get importConfirmBody =>
      'تُضاف إلى سجلاتك وتُرفع في المزامنة القادمة.';

  @override
  String get importConfirmDuplicates =>
      'كل ما هو موجود هنا بالفعل باليوم والمبلغ والوصف نفسه يبقى كما هو.';

  @override
  String importFailed(String error) {
    return 'فشل الاستيراد: $error';
  }

  @override
  String importImportedTitle(int count) {
    return 'تم الاستيراد: $count';
  }

  @override
  String importSkippedDuplicates(int count) {
    return 'موجودة مسبقًا وتُركت كما هي: $count.';
  }

  @override
  String importUnreadableLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سطر',
      many: '$count سطرًا',
      few: '$count أسطر',
      two: 'سطرين',
      one: 'سطر واحد',
      zero: '$count سطر',
    );
    return 'تعذرت قراءة $_temp0.';
  }

  @override
  String importNewCategories(String names) {
    return 'فئات جديدة: $names.';
  }

  @override
  String importUnmatchedAccounts(String names) {
    return 'لم نجد هنا ما يطابق أسماء الحسابات هذه، فذهبت صفوفها إلى الحساب الذي اخترته: $names.';
  }

  @override
  String get importRememberBody =>
      'سيُقرأ الملف التالي الذي يحمل الأعمدة نفسها بهذه الطريقة دون سؤال.';

  @override
  String get importNoHeaderCannotSave =>
      'لا يمكن التعرف مجددًا على ملف بلا عناوين أعمدة، فلا يوجد ما نطابقه.';

  @override
  String get importTemplateSaved =>
      'تم الحفظ. ستستخدمه الملفات التي تحمل هذه الأعمدة من الآن فصاعدًا.';

  @override
  String get txnTransferSameWallet =>
      'يجب أن تختلف المحفظة المصدر عن المحفظة الوجهة';

  @override
  String get txnTransferAmountPositive =>
      'يجب أن يكون مبلغ التحويل أكبر من صفر';

  @override
  String get txnTransferFeeNegative => 'لا يمكن أن تكون رسوم التحويل سالبة';

  @override
  String txnSourceWalletNotFound(String id) {
    return 'لم يُعثر على المحفظة المصدر: $id';
  }

  @override
  String txnDestinationWalletNotFound(String id) {
    return 'لم يُعثر على المحفظة الوجهة: $id';
  }

  @override
  String txnTransferTitle(String from, String to) {
    return 'تحويل: من $from إلى $to';
  }

  @override
  String txnTransferWalletsMissing(String source, String destination) {
    return 'يجب أن تكون المحفظتان موجودتين للتحويل بينهما (المصدر: $source، الوجهة: $destination).';
  }

  @override
  String txnTransferSameCurrencyReceived(
    String source,
    String destination,
    String currency,
  ) {
    return 'التحويل بالعملة نفسها ينقل مبلغًا واحدًا: $source و$destination كلاهما بعملة $currency، لذا لا يمكن أن يختلف المبلغ المستلم.';
  }

  @override
  String txnTransferNoRate(String from, String to, String destination) {
    return 'لا يتوفر سعر صرف بين $from و$to، لذا أدخل المبلغ الذي وصل فعلًا إلى $destination.';
  }

  @override
  String txnTransferReceivedPositive(String destination) {
    return 'يجب أن يكون المبلغ المستلم أكبر من صفر. أدخل المبلغ الذي وصل فعلًا إلى $destination.';
  }

  @override
  String txnFeeTitle(String title) {
    return 'رسوم: $title';
  }

  @override
  String txnNotFoundWithId(String id) {
    return 'لم يُعثر على المعاملة: $id';
  }

  @override
  String get txnNotATransferNoPair =>
      'المعاملة ليست تحويلًا (لا توجد معاملة مقابلة)';

  @override
  String txnPairedNotFound(String id) {
    return 'لم يُعثر على المعاملة المقابلة $id، ولا يمكن تعديل نصف تحويل.';
  }

  @override
  String walletNoSuchAccount(String id) {
    return 'لا يوجد حساب كهذا: $id';
  }

  @override
  String get walletCorrectionTitle => 'تصحيح رصيد';

  @override
  String walletCorrectionNote(String name) {
    return 'تم ضبط $name ليطابق رصيده الفعلي.';
  }

  @override
  String get walletMergeIntoItself => 'لا يمكن دمج حساب في نفسه.';

  @override
  String get walletMergeBothMustExist =>
      'يجب أن يكون الحسابان موجودين لدمجهما.';

  @override
  String walletMergeNoRate(String from, String to) {
    return 'لا يتوفر سعر صرف بين $from و$to، لذا لا يمكن دمج هذين الحسابين بعد.';
  }

  @override
  String get walletMergeAdjustmentTitle => 'تسوية الدمج';

  @override
  String walletMergeAdjustmentNote(String name) {
    return 'يختلف سعر الصرف في أحد التحويلات بين هذين الحسابين عن السعر الذي دُمج به $name. يسجل هذا الفرق ليبقى الإجمالي كما هو.';
  }

  @override
  String get splitErrNoTotal => 'أدخل مبلغ الفاتورة.';

  @override
  String get splitErrNoPeople => 'أضف شخصًا لتقسيمها معه.';

  @override
  String splitErrPayerNotOnBill(String name) {
    return '$name ليس ضمن المشاركين في الفاتورة.';
  }

  @override
  String get splitErrNothingToRecord =>
      'دفعها شخص آخر وليست لك حصة فيها، فلا شيء لتسجيله.';

  @override
  String get splitErrGiveOwnShare => 'أدخل حصتك.';

  @override
  String splitErrGiveShare(String name) {
    return 'أدخل حصة $name.';
  }

  @override
  String get splitErrNegativeShare => 'لا يمكن أن تكون الحصة سالبة.';

  @override
  String splitErrSharesSum(String sum, String total) {
    return 'مجموع الحصص $sum وليس $total.';
  }

  @override
  String splitErrPercentSum(String sum) {
    return 'مجموع النسب $sum% وليس 100%.';
  }

  @override
  String get splitErrNameTooLong => 'يجب أن يقل الاسم عن 100 حرف.';

  @override
  String splitErrDuplicateName(String name) {
    return 'الاسم $name مكرر في الفاتورة.';
  }

  @override
  String get splitErrTitleTooLong => 'يجب أن يقل العنوان عن 200 حرف.';

  @override
  String get splitErrChooseAccount => 'اختر الحساب الذي دُفعت منه.';

  @override
  String get splitErrOrdinaryAccount => 'اختر حسابًا عاديًا.';

  @override
  String get splitErrYourShareNothing => 'حصتك صفر، فلا شيء عليك.';

  @override
  String get splitErrEveryShareNothing => 'كل الحصص صفر.';

  @override
  String get recurringDaily => 'يوميًا';

  @override
  String recurringEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count يوم',
      many: 'كل $count يومًا',
      few: 'كل $count أيام',
      two: 'كل يومين',
      one: 'كل يوم',
      zero: 'كل $count يوم',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count أسبوع',
      many: 'كل $count أسبوعًا',
      few: 'كل $count أسابيع',
      two: 'كل أسبوعين',
      one: 'كل أسبوع',
      zero: 'كل $count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count شهر',
      many: 'كل $count شهرًا',
      few: 'كل $count أشهر',
      two: 'كل شهرين',
      one: 'كل شهر',
      zero: 'كل $count شهر',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count سنة',
      many: 'كل $count سنة',
      few: 'كل $count سنوات',
      two: 'كل سنتين',
      one: 'كل سنة',
      zero: 'كل $count سنة',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryOther(int count, String unit) {
    return 'كل $count $unit';
  }

  @override
  String get recurringUntitled => 'معاملة متكررة';

  @override
  String recurringInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return 'خلال $_temp0';
  }

  @override
  String get recurringNextWeek => 'الأسبوع القادم';

  @override
  String recurringInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعين',
      one: 'أسبوع واحد',
      zero: '$count أسبوع',
    );
    return 'خلال $_temp0';
  }

  @override
  String get txnPmKindCard => 'بطاقة';

  @override
  String get txnPmKindDigitalWallet => 'محفظة رقمية';

  @override
  String get txnPmEmptyHint =>
      'أضف البطاقات والحسابات التي تدفع بها لتختار إحداها عند تسجيل معاملة.';

  @override
  String get txnPmDeleteBody =>
      'تبقى المعاملات المسجلة بها كما هي، لكنها لن تذكر طريقة دفع بعد الآن.';

  @override
  String get txnPmNew => 'طريقة دفع جديدة';

  @override
  String get txnPmEdit => 'تعديل طريقة الدفع';

  @override
  String get txnRecentlyDeletedFooter =>
      'تُحفظ المعاملات المحذوفة ثلاثين يومًا، ثم تُحذف نهائيًا.';

  @override
  String get txnUnknownCategory => 'غير معروفة';

  @override
  String txnRuleSubtitle(String match, String category) {
    return '$match، الفئة: $category';
  }

  @override
  String get txnRuleExactly => 'هذا بالضبط';

  @override
  String get txnRuleContaining => 'كل ما يحتوي على هذا';

  @override
  String get txnRulesFooter =>
      'تطابق القاعدة أي جزء من العنوان ما لم تجعلها تامة. ويضيف التطبيق قاعدة لك كلما صنّفت شيئًا بنفسك.';

  @override
  String get txnRulesEmptyHint =>
      'علّم التطبيق مرة واحدة أين يوضع الشيء، وسيضعه هناك من بعدها.';

  @override
  String get txnRuleNew => 'قاعدة جديدة';

  @override
  String get txnRuleEdit => 'تعديل القاعدة';

  @override
  String get txnRuleExactHint => 'العناوين المطابقة لهذا تمامًا فقط';

  @override
  String get txnRuleContainingHint => 'أي عنوان يحتوي عليه';

  @override
  String get txnKindTransfer => 'تحويل بين الحسابات';

  @override
  String get txnKindRecurring => 'من معاملة متكررة';

  @override
  String get txnMoneyIn => 'مال وارد';

  @override
  String get txnMoneyOut => 'مال صادر';

  @override
  String get txnNotYetPaid => 'لم تُدفع بعد';

  @override
  String get txnLentOut => 'مال أقرضته';

  @override
  String get txnSettledInFull => 'تم السداد بالكامل.';

  @override
  String txnLoanProgress(String paid, String owed) {
    return 'تم سداد $paid، والمتبقي $owed.';
  }

  @override
  String get txnUncategorised => 'بلا فئة';

  @override
  String get txnUnknownAccount => 'غير معروف';

  @override
  String get txnTransferCannotCopy => 'لا يمكن نسخ التحويل وحده.';

  @override
  String get txnCopied => 'تم النسخ.';

  @override
  String get txnDeleteOneBody =>
      'سيُعاد حساب رصيد الحساب. وإذا كانت هذه أحد طرفي تحويل، فسيُحذف الطرف الآخر معها.';

  @override
  String txnUpcomingTab(int count) {
    return 'القادمة ($count)';
  }

  @override
  String txnOverdueTab(int count) {
    return 'المتأخرة ($count)';
  }

  @override
  String get txnNoOverdue => 'لا توجد معاملات متأخرة';

  @override
  String get txnNoUpcoming => 'لا توجد معاملات قادمة';

  @override
  String get txnNoOverdueBody => 'كل دفعاتك في موعدها!';

  @override
  String get txnNoUpcomingBody => 'ليست لديك دفعات مجدولة';

  @override
  String get txnTotalOverdue => 'إجمالي المتأخر';

  @override
  String get txnTotalUpcoming => 'إجمالي القادم';

  @override
  String txnItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: '$count عنصر',
    );
    return '$_temp0';
  }

  @override
  String txnDaysOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخرة $count يوم',
      many: 'متأخرة $count يومًا',
      few: 'متأخرة $count أيام',
      two: 'متأخرة يومين',
      one: 'متأخرة يومًا واحدًا',
      zero: 'متأخرة $count يوم',
    );
    return '$_temp0';
  }

  @override
  String txnMarkedPaid(String title) {
    return 'تم تحديد «$title» كمدفوعة';
  }

  @override
  String txnSkippedTitle(String title) {
    return 'تم تخطي «$title»';
  }

  @override
  String txnDateHeaderToday(String date) {
    return 'اليوم، $date';
  }

  @override
  String txnDateHeaderYesterday(String date) {
    return 'أمس، $date';
  }

  @override
  String txnDateHeaderTomorrow(String date) {
    return 'غدًا، $date';
  }

  @override
  String txnDeleteError(String error) {
    return 'خطأ في حذف المعاملة: $error';
  }

  @override
  String txnFilterTitle(String title) {
    return 'تصفية $title';
  }

  @override
  String get txnMonthlyIncome => 'الدخل الشهري';

  @override
  String get txnMonthlyExpenses => 'المصروفات الشهرية';

  @override
  String txnStatTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'معاملة',
      many: 'معاملة',
      few: 'معاملات',
      two: 'معاملات',
      one: 'معاملة',
    );
    return '$_temp0';
  }

  @override
  String get txnAvgPerTransaction => 'متوسط المعاملة';

  @override
  String get txnNoPlannedIncome => 'لا يوجد دخل مخطط له';

  @override
  String get txnNoPlannedExpenses => 'لا توجد مصروفات مخطط لها';

  @override
  String txnAddFutureIncome(String month) {
    return 'أضف دخلًا قادمًا لشهر $month';
  }

  @override
  String txnAddFutureExpenses(String month) {
    return 'أضف مصروفات قادمة لشهر $month';
  }

  @override
  String get txnNoIncomeYet => 'لا يوجد دخل هذا الشهر بعد';

  @override
  String get txnNoExpensesYet => 'لا توجد مصروفات هذا الشهر بعد';

  @override
  String get txnStartTrackingIncome => 'ابدأ تسجيل دخلك هذا الشهر';

  @override
  String get txnStartTrackingExpenses => 'ابدأ تسجيل مصروفاتك هذا الشهر';

  @override
  String txnNoIncomeIn(String month) {
    return 'لا يوجد دخل في $month';
  }

  @override
  String txnNoExpensesIn(String month) {
    return 'لا توجد مصروفات في $month';
  }

  @override
  String txnNoRecordsFor(String month) {
    return 'لا توجد سجلات لشهر $month';
  }

  @override
  String get txnOtherCategory => 'أخرى';

  @override
  String get txnSearchIncome => 'البحث في الدخل';

  @override
  String get txnSearchExpenses => 'البحث في المصروفات';

  @override
  String txnErrorWith(String error) {
    return 'خطأ: $error';
  }

  @override
  String get txnTapToEditAmount => 'اضغط لتعديل المبلغ';

  @override
  String get txnTapToEnterAmount => 'اضغط لإدخال المبلغ';

  @override
  String get txnSpecialDefault => 'عادية';

  @override
  String get txnSpecialRepetitive => 'متكررة';

  @override
  String get txnRepeatSettings => 'إعدادات التكرار';

  @override
  String get txnSubscriptionSettings => 'إعدادات الاشتراك';

  @override
  String txnEndsOn(String date) {
    return 'ينتهي: $date';
  }

  @override
  String get txnNoEndDate => 'بلا تاريخ انتهاء';

  @override
  String get txnEditTransaction => 'تعديل المعاملة';

  @override
  String get txnNewTransaction => 'معاملة جديدة';

  @override
  String get txnFromAccount => 'من حساب';

  @override
  String get txnToAccount => 'إلى حساب';

  @override
  String get txnAmountReceived => 'المبلغ المستلم';

  @override
  String txnAmountReceivedHint(String account) {
    return 'عملتا هذين الحسابين مختلفتان. أدخل المبلغ الذي وصل فعلًا إلى $account، أو اتركه فارغًا لاستخدام سعر التطبيق.';
  }

  @override
  String txnInCurrency(String currency) {
    return 'بعملة $currency';
  }

  @override
  String get txnTransferTitleHint => 'مثل: نقل إلى الادخار (اختياري)';

  @override
  String get txnTitleHint => 'لأي شيء كانت؟';

  @override
  String get txnUpdate => 'تحديث';

  @override
  String get txnSelectCategory => 'اختيار الفئة';

  @override
  String get txnSearchTransactions => 'البحث في المعاملات';

  @override
  String get txnSpecialRegular => 'عادية';

  @override
  String get txnSpecialLend => 'إقراض';

  @override
  String get txnSpecialBorrow => 'اقتراض';

  @override
  String get txnSpecialRegularDesc => 'معاملة عادية';

  @override
  String get txnSpecialUpcomingDesc => 'دفعة قادمة لمتابعتها';

  @override
  String get txnSpecialSubscriptionDesc => 'دفعة متكررة لخدمة';

  @override
  String get txnSpecialRepetitiveDesc => 'معاملة تتكرر';

  @override
  String get txnSpecialLendDesc => 'مال أقرضته (لك عند غيرك)';

  @override
  String get txnSpecialBorrowDesc => 'مال اقترضته (عليك لغيرك)';

  @override
  String txnFilterBoundsInverted(String min, String max) {
    return 'الحد الأدنى أكبر من الحد الأعلى، فلن تظهر أي نتيجة. من $min إلى $max.';
  }

  @override
  String get walletMyWallet => 'محفظتي';

  @override
  String walletCreateFailed(String error) {
    return 'تعذر إنشاء المحفظة: $error';
  }

  @override
  String get walletTypeBankAccount => 'حساب بنكي';

  @override
  String get walletTypeCreditCard => 'بطاقة ائتمانية';

  @override
  String get walletTypeSubscription => 'اشتراك';

  @override
  String get walletTypeDeposit => 'وديعة';

  @override
  String get walletTypeInvestment => 'استثمار';

  @override
  String get walletTypeAsset => 'أصل';

  @override
  String get walletEnterAccountName => 'يرجى إدخال اسم الحساب';

  @override
  String get walletCreditLimitRequired => 'الحد الائتماني مطلوب';

  @override
  String get walletEnterValidCreditLimit => 'يرجى إدخال حد ائتماني صحيح';

  @override
  String get walletEnterValidCreditLimitAboveZero =>
      'يرجى إدخال حد ائتماني صحيح أكبر من 0';

  @override
  String get walletEditWallet => 'تعديل المحفظة';

  @override
  String get walletAddNewWallet => 'إضافة محفظة جديدة';

  @override
  String get walletEnterWalletNameError => 'يرجى إدخال اسم المحفظة';

  @override
  String get walletEnterValidNumber => 'يرجى إدخال رقم صحيح';

  @override
  String get walletShowCents => 'إظهار الكسور (مثل 1,234.56)';

  @override
  String get walletWholeNumbersOnly => 'أرقام صحيحة فقط (مثل 1,235)';

  @override
  String get walletCreateWallet => 'إنشاء المحفظة';

  @override
  String get walletClosedPill => 'مغلق. سجله محفوظ، لكنه لا يُعرض ولا يُحسب.';

  @override
  String get walletExcludedPill => 'مستبعد من إجمالي الحسابات.';

  @override
  String get walletReopen => 'إعادة فتح';

  @override
  String get walletCloseAccount => 'إغلاق الحساب';

  @override
  String get walletReopenSubtitle => 'عرضه واحتسابه من جديد';

  @override
  String get walletCloseAccountSubtitle => 'الاحتفاظ بسجله وإيقاف احتسابه';

  @override
  String get walletIncludeInTotal => 'تضمين في الإجمالي';

  @override
  String get walletLeaveOutOfTotal => 'استبعاد من الإجمالي';

  @override
  String get walletAlreadyTheBalance => 'هذا هو الرصيد بالفعل.';

  @override
  String get walletCorrectionRecorded => 'تم تسجيل الفرق كتصحيح.';

  @override
  String walletMergeConfirmBody(String name) {
    return 'ينتقل كل ما سُجل في $name، ثم يُغلق $name. لا يُحذف شيء.';
  }

  @override
  String walletMergeConfirmBodyConverted(String name, String from, String to) {
    return 'تُحوَّل المبالغ من $from إلى $to عند نقلها. لا يُحذف شيء، ويُغلق $name بدلًا من إزالته.';
  }

  @override
  String walletCardInCredit(String amount, String available) {
    return 'رصيد لك $amount · المتاح $available';
  }

  @override
  String walletCardOwed(String amount, String available) {
    return 'مستحق $amount · المتاح $available';
  }

  @override
  String walletCorrectBalanceBody(String name) {
    return 'أدخل الرصيد الفعلي في $name. يُسجل الفرق كمعاملة، فيبقى الحساب متطابقًا مع سجله.';
  }

  @override
  String get apiUpdateRequired =>
      'حدّث The Accountant لتستمر المزامنة. يبقى كل شيء على هذا الهاتف حتى ذلك الحين.';

  @override
  String get apiAccountExistsLink =>
      'يوجد حساب بهذا البريد الإلكتروني. يرجى ربط حسابيك.';

  @override
  String get apiServerTrouble =>
      'يواجه خادمنا مشكلة الآن. كل شيء آمن على هذا الهاتف، حاول مرة أخرى بعد بضع دقائق.';

  @override
  String apiRequestFailedHttp(String status) {
    return 'فشل الطلب (HTTP $status).';
  }

  @override
  String get apiServerTimeout =>
      'استغرق خادمنا وقتًا طويلًا للرد. تحقق من الاتصال أو حاول مرة أخرى بعد بضع دقائق.';

  @override
  String get apiCannotReachServer =>
      'تعذر الوصول إلى خادمنا. تحقق من الاتصال، وإن كنت متصلًا فحاول مرة أخرى بعد بضع دقائق.';

  @override
  String get apiSomethingWentWrong =>
      'حدث خطأ ما أثناء الاتصال بخادمنا. حاول مرة أخرى.';

  @override
  String get syncAlreadyInProgress => 'المزامنة جارية بالفعل';

  @override
  String get syncRequiresPremium => 'تتطلب المزامنة السحابية اشتراك بريميوم';

  @override
  String get syncNoInternet => 'لا يوجد اتصال بالإنترنت';

  @override
  String get syncNotAuthenticated => 'لم تسجل الدخول';

  @override
  String get syncCouldNotFetchCloud =>
      'تعذر جلب بياناتك السحابية. لم تتغير بياناتك المحلية.';

  @override
  String get syncAccountUnknown =>
      'تعذر تحديد الحساب المسجل، فأُلغيت المزامنة.';

  @override
  String get syncStoreOtherAccount =>
      'بيانات هذا الجهاز تخص حسابًا آخر. سجّل الدخول بذلك الحساب أو امسح البيانات المحلية قبل المزامنة.';

  @override
  String syncRecordsNotSaved(String record) {
    return 'تعذر حفظ بعض السجلات السحابية على هذا الجهاز: $record. ستُعاد المحاولة في المزامنة القادمة.';
  }

  @override
  String syncRecordsNotSavedMore(String record, int count) {
    return 'تعذر حفظ بعض السجلات السحابية على هذا الجهاز: $record (وغيرها: $count). ستُعاد المحاولة في المزامنة القادمة.';
  }

  @override
  String notifCardStatementReady(String name) {
    return 'كشف $name جاهز';
  }

  @override
  String notifCardStatementPaid(String amount) {
    return 'بلغ $amount وتم سداده. لا شيء آخر مستحق.';
  }

  @override
  String notifCardDueBy(String amount, String date) {
    return 'مبلغ $amount مستحق قبل $date.';
  }

  @override
  String notifCardPaidSoFar(String paid, String owed) {
    return 'تم سداد $paid من $owed.';
  }

  @override
  String notifCardDueTomorrow(String name) {
    return 'فاتورة $name مستحقة غدًا';
  }

  @override
  String notifCardDueInDays(String name, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$days يوم',
    );
    return 'فاتورة $name مستحقة خلال $_temp0';
  }

  @override
  String notifPayBy(String amount, String date) {
    return 'ادفع $amount قبل $date.';
  }

  @override
  String notifCardDueToday(String name) {
    return 'فاتورة $name مستحقة اليوم';
  }

  @override
  String notifCardStillUnpaid(String amount, String paidSoFar) {
    return 'لم يُسدد $amount بعد.$paidSoFar السداد اليوم يجنبك رسوم التأخير.';
  }

  @override
  String get notifWhenToday => 'اليوم';

  @override
  String get notifWhenTomorrow => 'غدًا';

  @override
  String notifWhenInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$days يوم',
    );
    return 'خلال $_temp0';
  }

  @override
  String notifPlanPaysOut(String name, String when) {
    return 'صرف مبلغ $name $when';
  }

  @override
  String notifPlanPayoutBody(String amount, String account, String date) {
    return 'سيصل $amount إلى $account في $date.';
  }

  @override
  String notifPlanMatures(String name, String when) {
    return 'استحقاق $name $when';
  }

  @override
  String notifPlanMaturityBody(String amount, String account, String date) {
    return 'سيعود $amount إلى $account في $date.';
  }

  @override
  String notifPlanInstallmentDue(
    String name,
    String kind,
    int number,
    int total,
    String when,
  ) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'dps': 'الإيداع',
      'insurance': 'قسط التأمين',
      'sip': 'دفعة SIP',
      'other': 'القسط',
    });
    return '$name: $_temp0 $number من $total $when';
  }

  @override
  String notifInvestBy(String amount, String date) {
    return 'استثمر $amount قبل $date.';
  }

  @override
  String notifWillBeInvested(String amount, String account, String date) {
    return 'سيُستثمر $amount من $account في $date.';
  }

  @override
  String notifWillBeRecorded(String amount, String account, String date) {
    return 'سيُسجل $amount من $account في $date.';
  }

  @override
  String get notifYourAccount => 'حسابك';

  @override
  String get notifPlansUpdatedTitle => 'تم تحديث أقساط EMI والمدخرات';

  @override
  String notifPlansUpdatedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تسجيل $count دفعة من خططك في يومها.',
      many: 'تم تسجيل $count دفعة من خططك في يومها.',
      few: 'تم تسجيل $count دفعات من خططك في يومها.',
      two: 'تم تسجيل دفعتين من خططك في يومهما.',
      one: 'تم تسجيل دفعة واحدة من خططك في يومها.',
      zero: 'تم تسجيل $count دفعة من خططك في يومها.',
    );
    return '$_temp0';
  }

  @override
  String get notifRecurringRecordedTitle => 'تم تسجيل المعاملات المتكررة';

  @override
  String notifRecurringRecordedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تسجيل $count معاملة متكررة.',
      many: 'تم تسجيل $count معاملة متكررة.',
      few: 'تم تسجيل $count معاملات متكررة.',
      two: 'تم تسجيل معاملتين متكررتين.',
      one: 'تم تسجيل معاملة متكررة واحدة.',
      zero: 'تم تسجيل $count معاملة متكررة.',
    );
    return '$_temp0';
  }

  @override
  String notifPaymentsToConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة',
      many: '$count دفعة',
      few: '$count دفعات',
      two: 'دفعتان',
      one: 'دفعة واحدة',
      zero: '$count دفعة',
    );
    return '$_temp0 بانتظار تأكيدك';
  }

  @override
  String get notifPaymentsToConfirmBody =>
      'أكّد المبلغ المخصوم أو تخطَّ الدفعة في «القادمة».';

  @override
  String notifPaymentsToConfirmBodyNames(String names) {
    return '$names: أكّد المبلغ المخصوم أو تخطَّ الدفعة في «القادمة».';
  }

  @override
  String get notifUpcomingFallbackTitle => 'معاملة قادمة';

  @override
  String notifUpcomingTitle(String title) {
    return 'قادمة: $title';
  }

  @override
  String notifUpcomingIncomeBody(String amount) {
    return 'دخل بقيمة $amount يحل موعده قريبًا.';
  }

  @override
  String notifUpcomingExpenseBody(String amount) {
    return 'مصروف بقيمة $amount يحل موعده قريبًا.';
  }

  @override
  String get notifCreditFallback => 'دين لك';

  @override
  String get notifDebtFallback => 'دين عليك';

  @override
  String notifOverdueCreditTitle(String title) {
    return 'دين لك متأخر: $title';
  }

  @override
  String notifOverdueDebtTitle(String title) {
    return 'دين عليك متأخر: $title';
  }

  @override
  String notifOutstandingBody(String amount) {
    return 'لم يُسدد $amount بعد. اضغط للمراجعة.';
  }

  @override
  String get notifRecurringFallbackTitle => 'معاملة متكررة';

  @override
  String notifUpcomingRecurringTitle(String title) {
    return 'دفعة متكررة قادمة: $title';
  }

  @override
  String notifDueOnBody(String amount, String date) {
    return 'مبلغ $amount مستحق في $date.';
  }

  @override
  String notifCreditDueTitle(String title) {
    return 'دين لك مستحق: $title';
  }

  @override
  String notifDebtDueTitle(String title) {
    return 'دين عليك مستحق: $title';
  }

  @override
  String notifSubscriptionDueTitle(String title) {
    return 'اشتراك مستحق: $title';
  }

  @override
  String notifBillDueTitle(String title) {
    return 'فاتورة مستحقة: $title';
  }

  @override
  String notifDueSoonTitle(String title) {
    return 'مستحق قريبًا: $title';
  }

  @override
  String get notifRepetitiveBillFallback => 'فاتورة متكررة';

  @override
  String notifDueSoonBody(String amount) {
    return 'مبلغ $amount مستحق قريبًا. اضغط للمراجعة.';
  }

  @override
  String get notifChannelRecurring => 'المعاملات المتكررة';

  @override
  String get notifChannelRecurringDesc =>
      'إشعارات المعاملات المتكررة التي تُنشأ تلقائيًا';

  @override
  String get notifChannelUpcoming => 'تذكيرات المعاملات القادمة';

  @override
  String get notifChannelUpcomingDesc => 'تذكيرات بالمعاملات القادمة';

  @override
  String get notifChannelLoan => 'تذكيرات الديون';

  @override
  String get notifChannelLoanDesc => 'تذكيرات بالديون المتأخرة التي لك أو عليك';

  @override
  String get notifChannelDueDate => 'تذكيرات تاريخ الاستحقاق';

  @override
  String get notifChannelDueDateDesc =>
      'تذكيرات لمرة واحدة بموعد استحقاق معاملات محددة';

  @override
  String get notifChannelBillsDesc =>
      'فواتير البطاقات الائتمانية وأقساط الخطط التي يقترب موعدها';

  @override
  String get notifOffset1Hour => 'قبل ساعة';

  @override
  String get notifOffset1Day => 'قبل يوم';

  @override
  String get notifOffset3Days => 'قبل 3 أيام';

  @override
  String get notifOffset1Week => 'قبل أسبوع';

  @override
  String notifOffsetMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتين',
      one: 'دقيقة واحدة',
      zero: '$minutes دقيقة',
    );
    return 'قبل $_temp0';
  }

  @override
  String get notifChannelGeneral => 'عام';

  @override
  String get notifChannelGeneralDesc => 'إشعارات الحساب والتطبيق';

  @override
  String get notifChannelReminders => 'التذكيرات اليومية';

  @override
  String get notifChannelRemindersDesc => 'تذكير بتسجيل مصروفات اليوم';

  @override
  String get notifChannelBillsStatementsDesc =>
      'كشوف البطاقات الائتمانية ومواعيد سدادها';

  @override
  String get notifChannelBudgets => 'تنبيهات الميزانية';

  @override
  String get notifChannelBudgetsDesc => 'عندما توشك ميزانية على النفاد أو تنفد';

  @override
  String notifOverBudgetTitle(String name) {
    return 'تجاوزت ميزانية $name';
  }

  @override
  String notifBudgetAlertTitle(String name) {
    return 'تنبيه ميزانية $name';
  }

  @override
  String notifOverBudgetBody(String percent, String name) {
    return 'أنفقت $percent% من ميزانية $name لهذه الفترة.';
  }

  @override
  String notifBudgetAlertBody(String percent, String name) {
    return 'استخدمت $percent% من ميزانية $name.';
  }

  @override
  String get notifPremiumEndingTitle => 'ينتهي بريميوم قريبًا';

  @override
  String get notifPremiumEndsTomorrow =>
      'ينتهي اشتراكك في بريميوم غدًا. جدّده لتحتفظ بميزاته.';

  @override
  String notifPremiumEndsInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$days يوم',
    );
    return 'ينتهي اشتراكك في بريميوم خلال $_temp0. جدّده لتحتفظ بميزاته.';
  }

  @override
  String get notifLargeIncomeTitle => 'تنبيه بدخل كبير';

  @override
  String get notifLargeExpenseTitle => 'تنبيه بمصروف كبير';

  @override
  String notifLargeIncomeBodyTitled(String amount, String title) {
    return 'تم تسجيل دخل بقيمة $amount: $title';
  }

  @override
  String notifLargeIncomeBody(String amount) {
    return 'تم تسجيل دخل بقيمة $amount';
  }

  @override
  String notifLargeExpenseBodyTitled(String amount, String title) {
    return 'تم تسجيل مصروف بقيمة $amount: $title';
  }

  @override
  String notifLargeExpenseBody(String amount) {
    return 'تم تسجيل مصروف بقيمة $amount';
  }

  @override
  String get notifChannelDailyRemindersDesc =>
      'إشعارات التذكير اليومي بالمصروفات';

  @override
  String get notifDailyReminderTitle => 'تذكير المصروفات اليومية';

  @override
  String get notifDailyReminderBody =>
      'لا تنسَ تسجيل مصروفات اليوم! تابع أين يذهب مالك.';

  @override
  String get notifTestTitle => 'إشعار تجريبي';

  @override
  String get notifTestBody => 'إذا رأيت هذا، فالإشعارات تعمل!';

  @override
  String get notifActionSnooze1Day => 'تأجيل يوم';

  @override
  String get notifActionSnooze1Week => 'تأجيل أسبوع';

  @override
  String get notifGroupThisWeek => 'هذا الأسبوع';

  @override
  String get notifGroupThisMonth => 'هذا الشهر';

  @override
  String notifDateAtTime(String date, String time) {
    return '$date، الساعة $time';
  }

  @override
  String notifMinutesAgo(int count) {
    return 'قبل $count د';
  }

  @override
  String notifHoursAgo(int count) {
    return 'قبل $count س';
  }

  @override
  String notifDaysAgo(int count) {
    return 'قبل $count ي';
  }

  @override
  String get notifPrimerSheetBody => 'فعّل الإشعارات وسننبهك إلى ما يهمك.';

  @override
  String get notifPrimerBudgetsBody => 'اعرف قبل أن تتجاوز ميزانيتك.';

  @override
  String get notifPrimerBillsTitle => 'تذكيرات الفواتير والاشتراكات';

  @override
  String get notifPrimerBillsBody => 'لا تفوّت أي دفعة متكررة.';

  @override
  String get notifPrimerLargeTitle => 'المعاملات الكبيرة';

  @override
  String get notifPrimerLargeBody => 'تنبيه عند أي نشاط غير معتاد.';

  @override
  String get notifLoadFailed => 'تعذر تحميل الإشعارات';

  @override
  String get startupReasonSomethingWrong =>
      'حدث خطأ ما أثناء بدء التشغيل. بياناتك آمنة على هذا الجهاز.';

  @override
  String get startupReasonCouldNotOpenLocal =>
      'تعذر فتح البيانات المحلية لهذا الحساب.';

  @override
  String get startupReasonSetupFailed =>
      'لم نتمكن من إكمال إعداد هذا الحساب على هذا الجهاز. لم يُحذف أي شيء.';

  @override
  String get startupReasonOffline =>
      'تعذر الوصول إلى حسابك، ولا توجد بياناته على هذا الجهاز بعد. إذا سبق أن استخدمت The Accountant، فاتصل بالإنترنت وسنعيد بياناتك. جديد هنا؟ يمكنك البدء على هذا الجهاز الآن.';

  @override
  String get startupReasonNeedsSubscription =>
      'لهذا الحساب بيانات محفوظة في السحابة. وتتطلب استعادتها اشتراكًا فعالًا. لم يُحذف أي شيء.';

  @override
  String get startupReasonConfirmingSubscription =>
      'لهذا الحساب بيانات في السحابة. ما زلنا نتحقق من اشتراكك لتتم استعادتها.';

  @override
  String startupReasonRestoreFailed(String error) {
    return 'فشلت الاستعادة: $error';
  }

  @override
  String get startupReasonNotRestoredYet =>
      'لهذا الحساب بيانات في السحابة، لكن تعذرت استعادتها حتى الآن.';

  @override
  String get commonBiometricReason => 'تحقق من هويتك لفتح The Accountant';

  @override
  String get commonLoadCurrenciesFailed => 'تعذر تحميل العملات';

  @override
  String get commonLoadRatesFailed => 'تعذر تحميل أسعار الصرف';

  @override
  String get commonRefreshRatesFailed => 'تعذر تحديث أسعار الصرف';

  @override
  String get commonAllCategories => 'كل الفئات';

  @override
  String commonCategoryCount(int count) {
    return 'الفئات: $count';
  }

  @override
  String get commonTierFree => 'مجاني';

  @override
  String get commonTierMonthly => 'بريميوم شهري';

  @override
  String get commonTierYearly => 'بريميوم سنوي';

  @override
  String get commonTierLifetime => 'بريميوم مدى الحياة';

  @override
  String get commonCategoryMergeSelf => 'لا يمكن دمج فئة في نفسها.';

  @override
  String get commonCategoryMergeMissing =>
      'يجب أن تكون الفئتان موجودتين لدمجهما.';

  @override
  String get commonCategoryMergeSystem => 'لا يمكن دمج فئات التطبيق نفسه.';

  @override
  String get commonCategoryMergeKinds =>
      'لا يمكن دمج فئات الدخل مع فئات المصروفات.';

  @override
  String get commonCategoryOneLevel =>
      'هذه الفئة داخل فئة أخرى، والفئات الفرعية من مستوى واحد فقط.';

  @override
  String get commonCategoryMoveSame => 'اختر فئة مختلفة لنقلها إليها.';

  @override
  String get commonCategoryMoveMissing =>
      'يجب أن تكون الفئتان موجودتين للنقل بينهما.';

  @override
  String get commonCategoryMoveSystem => 'لا يمكن النقل بين فئات التطبيق نفسه.';

  @override
  String get commonCategoryMoveKinds =>
      'لا يمكن تبادل الفئات بين معاملات الدخل والمصروفات.';

  @override
  String get commonCategoryGone => 'لم تعد هذه الفئة موجودة.';

  @override
  String get commonCategoryParentSystem => 'لا يمكن نقل فئات التطبيق نفسه.';

  @override
  String get commonCategoryParentSelf => 'لا يمكن وضع فئة داخل نفسها.';

  @override
  String get commonCategoryParentIntoSystem =>
      'لا يمكن وضع شيء داخل فئات التطبيق نفسه.';

  @override
  String get commonCategoryParentKinds =>
      'لا يمكن وضع فئة دخل وفئة مصروفات إحداهما داخل الأخرى.';

  @override
  String get commonCategoryHasChildren =>
      'لهذه الفئة فئات فرعية، لذا تبقى في المستوى الرئيسي.';

  @override
  String get commonTapToChange => 'اضغط للتغيير';

  @override
  String get commonSelectColor => 'اختيار لون';

  @override
  String get commonShowPalette => 'عرض لوحة الألوان';

  @override
  String get commonCustomColor => 'لون مخصص';

  @override
  String get commonSelectCurrency => 'اختيار العملة';

  @override
  String get commonEnableCryptoHint =>
      'فعّل «تضمين العملات الرقمية» للبحث عن العملات الرقمية.';

  @override
  String get commonSearchHint => 'بحث...';

  @override
  String get aiLoadConversationsFailed => 'تعذر تحميل المحادثات.';

  @override
  String get aiLoadHistoryFailed => 'تعذر تحميل سجل المحادثة.';

  @override
  String get aiPremiumRequired => 'يتطلب المساعد الذكي اشتراك بريميوم';

  @override
  String get aiUnexpectedError => 'حدث خطأ غير متوقع. حاول مرة أخرى.';

  @override
  String get aiResponseFailed =>
      'تعذر الحصول على رد من الذكاء الاصطناعي. حاول مرة أخرى.';

  @override
  String get aiServiceNotAnswering => 'خدمة الذكاء الاصطناعي لا تستجيب.';

  @override
  String get aiReplyCutOff => 'انقطع الرد. حاول مرة أخرى.';

  @override
  String get aiCouldNotReachServer =>
      'تعذر الوصول إلى الخادم. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get aiSomethingWentWrong => 'حدث خطأ ما.';

  @override
  String get aiOpenConversationFailed => 'تعذر فتح المحادثة.';

  @override
  String aiChangesSavedReplyLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تم حفظ $count تغيير، لكن المدرب لم يكمل رده. راجعها في سجلاتك قبل أن تسأل مجددًا.',
      many:
          'تم حفظ $count تغييرًا، لكن المدرب لم يكمل رده. راجعها في سجلاتك قبل أن تسأل مجددًا.',
      few:
          'تم حفظ $count تغييرات، لكن المدرب لم يكمل رده. راجعها في سجلاتك قبل أن تسأل مجددًا.',
      two:
          'تم حفظ تغييرين، لكن المدرب لم يكمل رده. راجعهما في سجلاتك قبل أن تسأل مجددًا.',
      one:
          'تم حفظ تغييرك، لكن المدرب لم يكمل رده. راجعه في سجلاتك قبل أن تسأل مجددًا.',
      zero:
          'تم حفظ تغييراتك ($count)، لكن المدرب لم يكمل رده. راجعها في سجلاتك قبل أن تسأل مجددًا.',
    );
    return '$_temp0';
  }

  @override
  String get aiServiceNotAnsweringNow =>
      'خدمة الذكاء الاصطناعي لا تستجيب الآن. حاول مرة أخرى.';

  @override
  String aiMinutesShort(int count) {
    return '$count د';
  }

  @override
  String aiHoursShort(int count) {
    return '$count س';
  }

  @override
  String aiDaysShort(int count) {
    return '$count ي';
  }

  @override
  String get aiOcrTextFailed => 'تعذر استخراج النص من الصورة';

  @override
  String get aiOcrReceiptFailed => 'تعذر استخراج بيانات الإيصال من الصورة';

  @override
  String get coachYes => 'نعم';

  @override
  String get coachNo => 'لا';

  @override
  String get coachTradeBuy => 'شراء';

  @override
  String get coachTradeSell => 'بيع';

  @override
  String get coachTradeDividend => 'توزيعات أرباح';

  @override
  String get planAccountGone => 'لم يعد هذا الحساب موجودًا.';

  @override
  String get planPaidFromOrdinary => 'تُدفع الخطة من حساب عادي، لا من وديعة.';

  @override
  String get planSipChooseHolding =>
      'اختر الصندوق أو السهم الذي تشتريه خطة SIP.';

  @override
  String get planSipPayFromOther => 'ادفع لخطة SIP من حساب آخر.';

  @override
  String get planNeedNameError => 'أدخل اسمًا للخطة.';

  @override
  String get planInstallmentCountRange =>
      'يجب أن يكون عدد الأقساط بين 1 و1200.';

  @override
  String get planIntervalMin => 'يجب ألا تقل الفترة عن 1.';

  @override
  String get planRateRange => 'يجب أن تكون النسبة بين 0 و100 بالمئة.';

  @override
  String get planTaxRange => 'يجب أن تكون الضريبة بين 0 و100 بالمئة.';

  @override
  String get planProviderTooLong => 'يجب أن يقل اسم الشركة والرقم عن 100 حرف.';

  @override
  String get planNeedPremium => 'أدخل قسط التأمين.';

  @override
  String get planNeedInstallmentAmount => 'أدخل مبلغ كل قسط.';

  @override
  String get planNeedDeposited => 'أدخل المبلغ المودع.';

  @override
  String get planTermMonthsOrYears => 'تكون المدة بالأشهر أو السنوات.';

  @override
  String get planAmountNotNegative => 'لا يمكن أن يكون المبلغ سالبًا.';

  @override
  String planMaturesOnCloseEarly(String name, String date) {
    return 'موعد استحقاق $name هو $date. لسحب المال قبل ذلك، أغلقها مبكرًا.';
  }

  @override
  String get planNoLongerExists => 'لم تعد هذه الخطة موجودة.';

  @override
  String get planReminderDaysRange =>
      'يمكن أن يكون التذكير من 0 (إيقاف) إلى 30 يومًا قبل الموعد.';

  @override
  String planStillHoldsMoney(String name, String account) {
    return 'ما زال في $name مال. أغلقها أولًا ليعود المال إلى $account.';
  }

  @override
  String get planItsAccount => 'حسابها';

  @override
  String planAlreadyEnded(String name) {
    return 'انتهت $name بالفعل.';
  }

  @override
  String get investNeedName => 'أدخل اسمًا للاستثمار.';

  @override
  String get investNameTooLong => 'يجب أن يقل الاسم عن 100 حرف.';

  @override
  String get investSymbolTooLong => 'يجب أن يقل الرمز عن 20 حرفًا.';

  @override
  String get investPriceNotNegative => 'لا يمكن أن يكون السعر سالبًا.';

  @override
  String investAlreadyTracked(String name) {
    return '$name مسجل بالفعل.';
  }

  @override
  String get investNeedPaid => 'أدخل المبلغ المدفوع.';

  @override
  String get investUnitsBoughtPositive =>
      'يجب أن تكون الوحدات المشتراة أكثر من صفر.';

  @override
  String get investPayFromOther => 'ادفع ثمنه من حساب آخر.';

  @override
  String get investNeedSaleAmount => 'أدخل المبلغ الذي جاء من البيع.';

  @override
  String get investUnitsSoldPositive =>
      'يجب أن تكون الوحدات المبيعة أكثر من صفر.';

  @override
  String get investSellIntoOther => 'اختر حسابًا آخر لاستلام مبلغ البيع.';

  @override
  String investOnlyUnitsHeld(String units, String name) {
    return 'الوحدات المملوكة من $name هي $units فقط.';
  }

  @override
  String get investNeedDividend => 'أدخل توزيعات الأرباح المستلمة.';

  @override
  String get investReceiveIntoOrdinary => 'استلمها في حساب عادي.';

  @override
  String get investPricePositive => 'يجب أن يكون السعر أكبر من صفر.';

  @override
  String get investUnitsPositive => 'يجب أن تكون الوحدات أكثر من صفر.';

  @override
  String get investNotATrade => 'هذه ليست صفقة استثمار.';

  @override
  String investStillHoldsUnits(String name) {
    return 'ما زالت في $name وحدات. بعها أولًا.';
  }

  @override
  String get investNoLongerExists => 'لم يعد هذا الاستثمار موجودًا.';

  @override
  String get networthNeedAssetName => 'أدخل اسمًا للأصل.';

  @override
  String get networthValueNotNegative => 'لا يمكن أن تكون القيمة سالبة.';

  @override
  String get networthNeedPaidFor => 'أدخل المبلغ المدفوع ثمنًا له.';

  @override
  String get networthPayFromOrdinary => 'ادفع ثمنه من حساب عادي.';

  @override
  String get networthNeedWorth => 'أدخل قيمته.';

  @override
  String get networthNeedSoldFor => 'أدخل سعر بيعه.';

  @override
  String get networthReceiveIntoOrdinary => 'استلم المال في حساب عادي.';

  @override
  String networthStillWorth(String name) {
    return 'ما زالت لـ $name قيمة. بعه أو اجعل قيمته صفرًا أولًا.';
  }

  @override
  String get networthAssetGone => 'لم يعد هذا الأصل ضمن المتابعة.';

  @override
  String get zakatNeedAmountPaid => 'أدخل المبلغ المدفوع.';

  @override
  String get zakatPayFromOrdinary => 'ادفعها من حساب عادي.';

  @override
  String get zakatReminderTitleToday => 'موعد زكاتك اليوم';

  @override
  String zakatReminderTitleIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return 'موعد زكاتك بعد $_temp0';
  }

  @override
  String get zakatReminderBodyToday =>
      'يكتمل الحول اليوم. اضغط لترى الزكاة المستحقة.';

  @override
  String zakatReminderBodyOn(String date) {
    return 'يكتمل الحول في $date. اضغط لترى الزكاة المستحقة.';
  }

  @override
  String get budgetLoadFailed => 'تعذر تحميل الميزانيات';

  @override
  String get budgetAddFailed => 'تعذرت إضافة الميزانية';

  @override
  String get budgetNotFound => 'لم يُعثر على الميزانية';

  @override
  String get budgetUpdateFailed => 'تعذر تحديث الميزانية';

  @override
  String get budgetDeleteFailed => 'تعذر حذف الميزانية';

  @override
  String get budgetEdit => 'تعديل الميزانية';

  @override
  String get budgetNeedName => 'أدخل اسمًا للميزانية';

  @override
  String get budgetEnterAmount => 'أدخل مبلغًا';

  @override
  String get budgetAmountMoreThanZero => 'يجب أن يكون المبلغ أكبر من صفر';

  @override
  String get budgetTrackingEarnings => 'متابعة الدخل';

  @override
  String get budgetTrackingSpending => 'متابعة المصروفات';

  @override
  String get budgetRepeats => 'التكرار';

  @override
  String get budgetTooBig => 'كبير جدًا';

  @override
  String get budgetStarts => 'تبدأ';

  @override
  String get budgetEnds => 'تنتهي';

  @override
  String get budgetStopsRepeating => 'يتوقف التكرار';

  @override
  String get budgetNever => 'أبدًا';

  @override
  String get budgetCategoriesAll => 'الفئات: كلها';

  @override
  String budgetCategoriesSelected(int count) {
    return 'الفئات المحددة: $count';
  }

  @override
  String get budgetNoIncomeCategories => 'لا توجد فئات دخل بعد.';

  @override
  String get budgetNoExpenseCategories => 'لا توجد فئات مصروفات بعد.';

  @override
  String get budgetCategoriesHint =>
      'اتركها فارغة لمتابعة كل الفئات. ويُحسب أيضًا كل ما يندرج ضمن الفئة المختارة.';

  @override
  String get budgetAccountsAll => 'الحسابات: كلها';

  @override
  String budgetAccountsSelected(int count) {
    return 'الحسابات المحددة: $count';
  }

  @override
  String get budgetRolloverHint =>
      'يُضاف ما لم تنفقه إلى الفترة التالية. أما التجاوز فلا يُرحَّل كدين.';

  @override
  String get budgetPeriodDaily => 'يومي';

  @override
  String get budgetPeriodFortnightly => 'كل أسبوعين';

  @override
  String get budgetPeriodOneOff => 'لمرة واحدة';

  @override
  String get budgetUnitDays => 'أيام';

  @override
  String get budgetUnitWeeks => 'أسابيع';

  @override
  String get budgetUnitFortnights => 'أسبوعين';

  @override
  String get budgetUnitMonths => 'أشهر';

  @override
  String get budgetUnitYears => 'سنوات';

  @override
  String get budgetOneOffNeedsEnd =>
      'تحتاج الميزانية لمرة واحدة إلى تاريخ انتهاء.';

  @override
  String get budgetEndAfterStart =>
      'يجب أن يكون تاريخ الانتهاء بعد تاريخ البدء.';

  @override
  String get budgetSaveFailed => 'تعذر حفظ الميزانية.';

  @override
  String get budgetThisPeriod => 'هذه الفترة';

  @override
  String budgetPeriodsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count فترة',
      many: 'قبل $count فترة',
      few: 'قبل $count فترات',
      two: 'قبل فترتين',
      one: 'قبل فترة واحدة',
      zero: 'قبل $count فترة',
    );
    return '$_temp0';
  }

  @override
  String budgetDateRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String budgetOfLimit(String limit) {
    return 'من $limit';
  }

  @override
  String budgetOfLimitCarried(String limit, String carried) {
    return 'من $limit، منها $carried مرحّلة';
  }

  @override
  String get budgetUncategorised => 'بلا فئة';

  @override
  String budgetOverTheLimit(String amount) {
    return 'تجاوزت الحد بمقدار $amount.';
  }

  @override
  String budgetLeftPerDay(String left, String daily) {
    return 'متبقٍ $left، نحو $daily في اليوم.';
  }

  @override
  String budgetLeftPlain(String left) {
    return 'متبقٍ $left.';
  }

  @override
  String budgetAveraging(String amount) {
    return 'بمتوسط $amount لكل فترة.';
  }

  @override
  String budgetHeadingOver(String amount) {
    return 'تتجه لتجاوز $amount';
  }

  @override
  String budgetForecastScheduled(String scheduled) {
    return 'بهذا المعدل، مع احتساب $scheduled مجدولة قبل نهاية الفترة.';
  }

  @override
  String get budgetForecastPlain => 'بهذا المعدل، بحلول نهاية الفترة.';

  @override
  String get budgetCapsExplain =>
      'توضح الميزانية هل تجاوزت الإنفاق في الفترة، ويوضح حد الفئة أين حدث ذلك: قد تسير ميزانية الطعام جيدًا بينما يذهب معظمها إلى الوجبات الجاهزة.';

  @override
  String get budgetPercentOfBudget => 'النسبة من الميزانية';

  @override
  String get budgetArchivedTitle => 'الميزانيات المؤرشفة';

  @override
  String get budgetShowActive => 'عرض النشطة';

  @override
  String get budgetShowArchived => 'عرض المؤرشفة';

  @override
  String get budgetUnpin => 'إلغاء التثبيت';

  @override
  String get budgetPinToTop => 'تثبيت في الأعلى';

  @override
  String get budgetStartCounting => 'احتسابها من جديد';

  @override
  String get budgetStopCounting => 'الاحتفاظ بسجلها وإيقاف احتسابها';

  @override
  String get budgetDeleteBody =>
      'تُحذف الميزانية وتبقى معاملاتك. لا يُزال شيء مما سجلته.';

  @override
  String get budgetNothingArchived => 'لا شيء مؤرشف';

  @override
  String get budgetNoneYet => 'لا توجد ميزانيات بعد';

  @override
  String get budgetArchivedEmptyHint => 'تُحفظ هنا الميزانيات التي تؤرشفها.';

  @override
  String get budgetEmptyHint => 'ضع حدًا لفئة وتابع كيف يسير الشهر.';

  @override
  String dashLoadFailed(String error) {
    return 'تعذر تحميل البيانات المالية: $error';
  }

  @override
  String get categoryUnknown => 'غير معروفة';

  @override
  String dashCardAvailable(String amount) {
    return 'المتاح: $amount';
  }

  @override
  String dashCardInCreditAvailable(String amount) {
    return 'رصيد لك · المتاح: $amount';
  }

  @override
  String get dashTypeBank => 'بنك';

  @override
  String get dashTypeCredit => 'ائتمان';

  @override
  String get dashTypeSubs => 'اشتراك';

  @override
  String get dashTypeDeposit => 'وديعة';

  @override
  String get dashTypeInvest => 'استثمار';

  @override
  String get dashTypeAsset => 'أصل';

  @override
  String get dashAddAccountTile => 'إضافة\nحساب';

  @override
  String get categoryLoadFailed => 'تعذر تحميل الفئات';

  @override
  String get categoryAddFailed => 'تعذرت إضافة الفئة';

  @override
  String get categoryNotFound => 'لم يُعثر على الفئة';

  @override
  String get categoryUpdateFailed => 'تعذر تحديث الفئة';

  @override
  String get categoryCannotDeleteSystem => 'لا يمكن حذف فئات التطبيق نفسه';

  @override
  String get categoryCannotDeleteWithTransactions =>
      'لا يمكن حذف فئة فيها معاملات، انقلها أو احذفها أولًا';

  @override
  String get categoryDeleteFailed => 'تعذر حذف الفئة';

  @override
  String categorySaveFailed(String error) {
    return 'تعذر حفظ الفئة: $error';
  }

  @override
  String get categoryEditTitle => 'تعديل الفئة';

  @override
  String get categoryNewTitle => 'فئة جديدة';

  @override
  String get categoryPartOf => 'ضمن';

  @override
  String get categoryNamePlaceholder => 'اسم الفئة';

  @override
  String get categoryUpdate => 'تحديث الفئة';

  @override
  String get categoryCreate => 'إنشاء الفئة';

  @override
  String reportLoadFailed(String error) {
    return 'تعذر تحميل التقارير: $error';
  }

  @override
  String get goalEdit => 'تعديل الهدف';

  @override
  String get goalNeedName => 'أدخل اسمًا للهدف';

  @override
  String get goalTargetMoreThanZero =>
      'يجب أن يكون المبلغ المستهدف أكبر من صفر';

  @override
  String get goalNoDeadline => 'بلا موعد نهائي';

  @override
  String get goalTargetDateAfterStart =>
      'يجب أن يكون التاريخ المستهدف بعد تاريخ البدء.';

  @override
  String get goalSaveFailed => 'تعذر حفظ الهدف.';

  @override
  String get goalArchivedTitle => 'الأهداف المؤرشفة';

  @override
  String get goalHideFromHome => 'إخفاء من الرئيسية';

  @override
  String get goalShowOnHome => 'إظهار في الرئيسية';

  @override
  String get goalReached => 'تحقق';

  @override
  String goalToGo(String amount) {
    return 'باقٍ $amount';
  }

  @override
  String get goalNoneYet => 'لا توجد أهداف بعد';

  @override
  String get goalArchivedEmptyHint => 'تُحفظ هنا الأهداف التي تؤرشفها.';

  @override
  String get goalEmptyHint =>
      'سمِّ شيئًا تدخر له، ثم اربط به المعاملات التي تقربك منه.';

  @override
  String goalSavedOfTarget(String saved, String target) {
    return '$saved من $target';
  }

  @override
  String goalOfTarget(String target) {
    return 'من $target';
  }

  @override
  String get goalReachedNicelyDone => 'تحقق الهدف. أحسنت!';

  @override
  String goalStillToGo(String amount) {
    return 'ما زال باقيًا $amount.';
  }

  @override
  String goalDailyToArrive(String amount) {
    return '$amount في اليوم لتصل في الموعد.';
  }

  @override
  String get goalNothingLinked =>
      'لا شيء مرتبط بعد. اختر هذا الهدف في معاملة وستظهر هنا.';

  @override
  String get goalDeleteBody =>
      'يُحذف الهدف وتبقى معاملاتك، لكنها لن تُحسب ضمنه بعد الآن.';

  @override
  String goalPaymentsOf(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة بقيمة $amount لكل منها',
      many: '$count دفعة بقيمة $amount لكل منها',
      few: '$count دفعات بقيمة $amount لكل منها',
      two: 'دفعتان بقيمة $amount لكل منهما',
      one: 'دفعة واحدة بقيمة $amount',
      zero: '$count دفعة بقيمة $amount',
    );
    return '$_temp0';
  }

  @override
  String goalFinishingAround(String date) {
    return 'يكتمل نحو $date.';
  }

  @override
  String goalNotFound(String id) {
    return 'لم يُعثر على الهدف: $id';
  }

  @override
  String get goalPaidOff => 'تم السداد بالكامل!';

  @override
  String get goalCompleted => 'اكتمل!';

  @override
  String goalPercentComplete(String percent) {
    return 'اكتمل $percent%';
  }

  @override
  String goalWeeksLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باقٍ $count أسبوع',
      many: 'باقٍ $count أسبوعًا',
      few: 'باقٍ $count أسابيع',
      two: 'باقٍ أسبوعان',
      one: 'باقٍ أسبوع واحد',
      zero: 'باقٍ $count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String goalMonthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باقٍ $count شهر',
      many: 'باقٍ $count شهرًا',
      few: 'باقٍ $count أشهر',
      two: 'باقٍ شهران',
      one: 'باقٍ شهر واحد',
      zero: 'باقٍ $count شهر',
    );
    return '$_temp0';
  }

  @override
  String goalYearsLeft(String years) {
    return 'السنوات المتبقية: $years';
  }

  @override
  String get subRecurringBill => 'فاتورة متكررة';

  @override
  String subEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count يوم',
      many: 'كل $count يومًا',
      few: 'كل $count أيام',
      two: 'كل يومين',
      one: 'كل يوم',
      zero: 'كل $count يوم',
    );
    return '$_temp0';
  }

  @override
  String subEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count أسبوع',
      many: 'كل $count أسبوعًا',
      few: 'كل $count أسابيع',
      two: 'كل أسبوعين',
      one: 'كل أسبوع',
      zero: 'كل $count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String subEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count شهر',
      many: 'كل $count شهرًا',
      few: 'كل $count أشهر',
      two: 'كل شهرين',
      one: 'كل شهر',
      zero: 'كل $count شهر',
    );
    return '$_temp0';
  }

  @override
  String subEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count سنة',
      many: 'كل $count سنة',
      few: 'كل $count سنوات',
      two: 'كل سنتين',
      one: 'كل سنة',
      zero: 'كل $count سنة',
    );
    return '$_temp0';
  }

  @override
  String subEveryOther(int count, String unit) {
    return 'كل $count $unit';
  }

  @override
  String subLoadFailed(String error) {
    return 'تعذر تحميل الاشتراكات: $error';
  }

  @override
  String subPauseFailed(String error) {
    return 'تعذر إيقاف الاشتراك مؤقتًا: $error';
  }

  @override
  String subResumeFailed(String error) {
    return 'تعذر استئناف الاشتراك: $error';
  }

  @override
  String subUpdateFailed(String error) {
    return 'تعذر تحديث الاشتراك: $error';
  }

  @override
  String subCancelFailed(String error) {
    return 'تعذر إلغاء الاشتراك: $error';
  }

  @override
  String subActiveCount(int count) {
    return 'النشطة ($count)';
  }

  @override
  String subPausedCount(int count) {
    return 'المتوقفة ($count)';
  }

  @override
  String get subEmptyTitle => 'لا توجد اشتراكات أو فواتير';

  @override
  String get subEmptyBody => 'أضف اشتراكاتك أو فواتيرك المتكررة لتتابعها هنا';

  @override
  String get subRecurringCost => 'التكلفة المتكررة';

  @override
  String subPerYear(String amount) {
    return '$amount / سنة';
  }

  @override
  String get subActive => 'نشطة';

  @override
  String subNext(String date) {
    return 'التالي $date';
  }

  @override
  String get subResume => 'استئناف';

  @override
  String get subPause => 'إيقاف مؤقت';

  @override
  String get subCancelBillTitle => 'إلغاء الفاتورة المتكررة';

  @override
  String get subCancelSubTitle => 'إلغاء الاشتراك';

  @override
  String subCancelConfirm(String name) {
    return 'هل تريد فعلًا إلغاء «$name»؟ سيوقف ذلك كل الدفعات المتكررة القادمة.';
  }

  @override
  String subCancelled(String name) {
    return 'تم إلغاء «$name»';
  }

  @override
  String subSaveError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get subEditBill => 'تعديل الفاتورة المتكررة';

  @override
  String get subEditSub => 'تعديل الاشتراك';

  @override
  String subUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'أيام',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String subUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أسبوع',
      many: 'أسبوعًا',
      few: 'أسابيع',
      two: 'أسابيع',
      one: 'أسبوع',
    );
    return '$_temp0';
  }

  @override
  String subUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'شهر',
      many: 'شهرًا',
      few: 'أشهر',
      two: 'أشهر',
      one: 'شهر',
    );
    return '$_temp0';
  }

  @override
  String subUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سنة',
      many: 'سنة',
      few: 'سنوات',
      two: 'سنوات',
      one: 'سنة',
    );
    return '$_temp0';
  }

  @override
  String subEndsOn(String date) {
    return 'ينتهي: $date';
  }

  @override
  String get subNoEndDate => 'بلا تاريخ انتهاء';

  @override
  String get themeAccentAlpine => 'جبال الألب';

  @override
  String get themeDisplayMode => 'وضع العرض';

  @override
  String get themeColorTheme => 'سمة الألوان';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeDefaultLabel => 'افتراضي';

  @override
  String get themeReset => 'إعادة ضبط';

  @override
  String get themeAllIncluded => 'كل السمات مشمولة في بريميوم';

  @override
  String get themeNetWorthPreview => 'معاينة السمة في شاشة «اليوم»';

  @override
  String get walkthroughTransactionsTitle => 'معاملاتك';

  @override
  String get walkthroughTransactionsBody =>
      'كل معاملة، شهرًا بشهر. استخدم البحث والتصفية للعثور على أي شيء.';

  @override
  String get paywallHeadline => 'اعرف أين يذهب مالك كل شهر.';

  @override
  String get paywallHeadlineMember => 'بريميوم لك.';

  @override
  String get paywallRestorePurchases => 'استعادة المشتريات';

  @override
  String get paywallChoosePlan => 'اختر خطة';

  @override
  String paywallMonthlyEquivalent(Object price) {
    return '$price/شهر، يُدفع سنويًا';
  }

  @override
  String paywallSavePercent(Object percent) {
    return 'وفّر $percent%';
  }

  @override
  String get paywallWhatElse => 'ماذا يشمل أيضًا؟';

  @override
  String get paywallYourBenefits => 'مزاياك';

  @override
  String get paywallFaqSaveQ => 'كم أوفر مع الخطة السنوية؟';

  @override
  String paywallFaqSaveA(Object monthlyTotal, Object saved, Object yearly) {
    return 'تبلغ اثنتا عشرة دفعة شهرية $monthlyTotal. والخطة السنوية $yearly، فتوفر $saved في السنة.';
  }

  @override
  String get paywallFaqCancelQ => 'هل يمكنني الإلغاء في أي وقت؟';

  @override
  String get paywallFaqCancelA =>
      'نعم. أوقف التجديد من إعدادات الاشتراكات في متجر التطبيقات، وتبقى الميزات متاحة لك حتى نهاية الفترة التي دفعت ثمنها. أما الاشتراك مدى الحياة فلا يتجدد أبدًا.';

  @override
  String get holdToConfirm => 'اضغط مطولًا للتأكيد';
}
