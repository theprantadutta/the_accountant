// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class L10nTh extends L10n {
  L10nTh([String locale = 'th']) : super(locale);

  @override
  String get actionCancel => 'ยกเลิก';

  @override
  String get actionConfirm => 'ยืนยัน';

  @override
  String get dateToday => 'วันนี้';

  @override
  String get dateYesterday => 'เมื่อวาน';

  @override
  String get dateTomorrow => 'พรุ่งนี้';

  @override
  String get navTransactions => 'รายการ';

  @override
  String get settingsRegionalTitle => 'ภาษาและภูมิภาค';

  @override
  String get settingsSectionCurrency => 'สกุลเงิน';

  @override
  String get settingsSectionDisplayFormat => 'รูปแบบการแสดงผล';

  @override
  String get settingsSectionLanguage => 'ภาษา';

  @override
  String get settingsDefaultCurrency => 'สกุลเงินหลัก';

  @override
  String get settingsExchangeRates => 'อัตราแลกเปลี่ยน';

  @override
  String get settingsExchangeRatesSubtitle => 'จัดการอัตราแปลงสกุลเงิน';

  @override
  String get settingsDateFormat => 'รูปแบบวันที่';

  @override
  String get settingsNumberFormat => 'รูปแบบตัวเลข';

  @override
  String get settingsCurrencySymbol => 'สัญลักษณ์สกุลเงิน';

  @override
  String get settingsTimeFormat => 'รูปแบบเวลา';

  @override
  String get settingsFirstDayOfWeek => 'วันแรกของสัปดาห์';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsPreview => 'ตัวอย่าง';

  @override
  String get previewDate => 'วันที่';

  @override
  String get previewTime => 'เวลา';

  @override
  String get previewAmount => 'จำนวนเงิน';

  @override
  String get previewWeekStarts => 'สัปดาห์นี้เริ่ม';

  @override
  String get choiceMatchMyPhone => 'ตามโทรศัพท์';

  @override
  String get symbolBeforeAmount => 'หน้าจำนวนเงิน';

  @override
  String get symbolAfterAmount => 'หลังจำนวนเงิน';

  @override
  String get time12Hour => '12 ชั่วโมง (1:30 PM)';

  @override
  String get time24Hour => '24 ชั่วโมง (13:30)';

  @override
  String get weekdayMonday => 'วันจันทร์';

  @override
  String get weekdaySaturday => 'วันเสาร์';

  @override
  String get weekdaySunday => 'วันอาทิตย์';

  @override
  String get selectDateFormat => 'เลือกรูปแบบวันที่';

  @override
  String get selectNumberFormat => 'เลือกรูปแบบตัวเลข';

  @override
  String get selectCurrency => 'เลือกสกุลเงิน';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get languageSystem => 'ตามโทรศัพท์';

  @override
  String get sectionAccount => 'บัญชี';

  @override
  String get sectionDataManagement => 'จัดการข้อมูล';

  @override
  String get sectionHelpSupport => 'ความช่วยเหลือ';

  @override
  String get settingsAppearance => 'หน้าตาแอป';

  @override
  String get settingsBackupRestore => 'สำรองและกู้คืน';

  @override
  String get settingsBackupRestoreSubtitle =>
      'เก็บเป็นไฟล์ไว้เอง หรือให้สำรองลง Google Drive อัตโนมัติ';

  @override
  String get settingsImportStatement => 'นำเข้ารายการเดินบัญชี';

  @override
  String get settingsImportStatementSubtitle =>
      'นำเข้า CSV จากธนาคาร จับคู่ครั้งเดียว แอปจำให้';

  @override
  String get settingsExportData => 'ส่งออกข้อมูล';

  @override
  String get settingsRecentlyDeleted => 'ลบล่าสุด';

  @override
  String get settingsRecentlyDeletedSubtitle =>
      'กู้คืนสิ่งที่ลบไปในสามสิบวันที่ผ่านมา';

  @override
  String get actionRetry => 'ลองใหม่';

  @override
  String get dashCreditDebt => 'ให้ยืมและหนี้สิน';

  @override
  String get dashSubscriptions => 'ค่าสมาชิก';

  @override
  String get moneyIncome => 'รายรับ';

  @override
  String get dashExpenses => 'รายจ่าย';

  @override
  String get dashSpendingOverview => 'ภาพรวมการใช้จ่าย';

  @override
  String get dashBudgetProgress => 'ความคืบหน้างบ';

  @override
  String get actionDelete => 'ลบ';

  @override
  String txDeleteManyTitle(int count) {
    return 'ลบ $count รายการไหม';
  }

  @override
  String get txDeleteManyBody =>
      'ยอดคงเหลือจะถูกคำนวณใหม่ ถ้ามีรายการโอน อีกฝั่งจะถูกลบไปด้วย';

  @override
  String get txMoveToAccount => 'ย้ายไปบัญชี';

  @override
  String get txDeleted => 'ลบรายการแล้ว';

  @override
  String txDeleteFailed(String error) {
    return 'ลบรายการนี้ไม่ได้: $error';
  }

  @override
  String txSelectedCount(int count) {
    return 'เลือกแล้ว $count';
  }

  @override
  String get txActions => 'การทำงาน';

  @override
  String get txChangeCategory => 'เปลี่ยนหมวดหมู่';

  @override
  String get txChangeDate => 'เปลี่ยนวันที่';

  @override
  String get txMarkAsPaid => 'ทำเครื่องหมายว่าจ่ายแล้ว';

  @override
  String get txMarkAsCorrection => 'ทำเครื่องหมายเป็นการปรับยอด';

  @override
  String get txMarkAsCorrectionTitle => 'ไม่ใช่รายรับหรือรายจ่ายใช่ไหม';

  @override
  String get txMarkAsCorrectionBody =>
      'ใช้กับเงินที่ไม่ได้หามาหรือใช้ไป เช่น วงเงินบัตรที่เพิ่มขึ้น ยอดคงเหลือยังเท่าเดิม แค่ไม่นับเป็นรายรับหรือรายจ่ายอีก';

  @override
  String get txMarkedAsCorrection => 'เปลี่ยนเป็นการปรับยอดแล้ว';

  @override
  String get txMarkAsCorrectionFailed => 'รายการนี้เป็นการปรับยอดไม่ได้';

  @override
  String get txDuplicate => 'ทำสำเนา';

  @override
  String get filterTitle => 'ตัวกรอง';

  @override
  String get filterDirection => 'เงินเข้า/ออก';

  @override
  String get filterState => 'สถานะ';

  @override
  String get filterKind => 'ประเภท';

  @override
  String get filterTransfers => 'การโอน';

  @override
  String get filterAccounts => 'บัญชี';

  @override
  String get filterCategories => 'หมวดหมู่';

  @override
  String get filterDates => 'วันที่';

  @override
  String get filterBudget => 'งบประมาณ';

  @override
  String get filterGoal => 'เป้าหมาย';

  @override
  String get filterNone => 'ไม่มี';

  @override
  String get filterThisMonth => 'เดือนนี้';

  @override
  String get filterLastMonth => 'เดือนที่แล้ว';

  @override
  String get filterLast3Months => '3 เดือนล่าสุด';

  @override
  String get filterThisYear => 'ปีนี้';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แสดง $count รายการ',
      one: 'แสดง 1 รายการ',
      zero: 'ไม่มีรายการที่ตรงกัน',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'ล้าง';

  @override
  String get filterNoMatches => 'ไม่พบรายการ';

  @override
  String get filterAny => 'ทั้งหมด';

  @override
  String get filterSpent => 'ใช้ไป';

  @override
  String get filterEarned => 'ได้รับ';

  @override
  String get filterHidden => 'ซ่อน';

  @override
  String get filterIncluded => 'รวมด้วย';

  @override
  String get filterOnly => 'เฉพาะ';

  @override
  String get filterFrom => 'จาก';

  @override
  String get filterTo => 'ถึง';

  @override
  String get actionApply => 'ใช้';

  @override
  String get filterPaid => 'จ่ายแล้ว';

  @override
  String get filterNotYet => 'ยังไม่จ่าย';

  @override
  String get filterSkipped => 'ข้ามแล้ว';

  @override
  String get filterAmount => 'จำนวนเงิน';

  @override
  String get actionEdit => 'แก้ไข';

  @override
  String get entityBudget => 'งบประมาณ';

  @override
  String get budgetGone => 'ไม่มีงบประมาณนี้แล้ว';

  @override
  String get budgetEarlier => 'ก่อนหน้า';

  @override
  String get budgetLater => 'ถัดไป';

  @override
  String get budgetWhereItWent => 'เงินไปไหน';

  @override
  String get budgetRecentPeriods => 'รอบที่ผ่านมา';

  @override
  String get budgetCaps => 'เพดาน';

  @override
  String get actionAdd => 'เพิ่ม';

  @override
  String get budgetNoCategoriesToCap => 'งบนี้ยังไม่มีหมวดหมู่ให้ตั้งเพดาน';

  @override
  String get budgetCapACategory => 'ตั้งเพดานหมวดหมู่';

  @override
  String get entityCategory => 'หมวดหมู่';

  @override
  String get budgetAsShare => 'เป็นสัดส่วนของงบ';

  @override
  String get budgetAsShareHint => 'ปรับตามงบเมื่อคุณเปลี่ยนงบ';

  @override
  String get actionSet => 'ตั้งค่า';

  @override
  String get budgetAcrossPeriod => 'ตลอดรอบ';

  @override
  String get budgetPreviousPeriod => 'รอบก่อน';

  @override
  String get budgetEvenPace => 'จังหวะเฉลี่ย';

  @override
  String get budgetNew => 'งบใหม่';

  @override
  String get budgetCreate => 'สร้างงบประมาณ';

  @override
  String budgetDeleteTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get entityAccount => 'บัญชี';

  @override
  String get entityTransaction => 'รายการ';

  @override
  String get walletGone => 'ไม่มีบัญชีนี้แล้ว';

  @override
  String get walletCorrectBalance => 'ปรับยอดให้ถูกต้อง';

  @override
  String get walletCorrectBalanceSubtitle => 'บันทึกส่วนต่างจากยอดจริง';

  @override
  String get walletMergeInto => 'รวมเข้ากับบัญชีอื่น';

  @override
  String get walletInThisMonth => 'เข้าเดือนนี้';

  @override
  String get walletOutThisMonth => 'ออกเดือนนี้';

  @override
  String get walletRecentActivity => 'ความเคลื่อนไหวล่าสุด';

  @override
  String get walletNoOtherAccount => 'ไม่มีบัญชีอื่นให้รวม';

  @override
  String get walletMergeIntoTitle => 'รวมเข้ากับ';

  @override
  String get walletMergeAction => 'รวม';

  @override
  String walletMerged(int count, String target) {
    return 'ย้าย $count รายการไปที่ $target แล้ว';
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
      other: 'ลบรายการโอนระหว่างสองบัญชีนี้ $removed รายการ',
      one: 'ลบรายการโอนระหว่างสองบัญชีนี้ 1 รายการ',
    );
    return 'ย้าย $count รายการไปที่ $target แล้ว $_temp0 เพราะไม่มีต้นทางกับปลายทางแล้ว';
  }

  @override
  String get walletRealBalance => 'ยอดจริง';

  @override
  String get walletCorrectAction => 'ปรับยอด';

  @override
  String get txGone => 'ไม่มีรายการนี้แล้ว';

  @override
  String get txKind => 'ประเภท';

  @override
  String get txState => 'สถานะ';

  @override
  String get txWasDue => 'ครบกำหนดเมื่อ';

  @override
  String get txNotes => 'โน้ต';

  @override
  String get txDeleteOneTitle => 'ลบรายการนี้ไหม';

  @override
  String get rulesTitle => 'กฎตามชื่อรายการ';

  @override
  String get rulesAdd => 'เพิ่มกฎ';

  @override
  String rulesRemoved(String title) {
    return 'ลบกฎของ $title แล้ว';
  }

  @override
  String get rulesWhenTitleSays => 'เมื่อชื่อรายการมีคำว่า';

  @override
  String get rulesMatchExactly => 'ต้องตรงกันทุกตัว';

  @override
  String get rulesChooseCategory => 'เลือกหมวดหมู่';

  @override
  String get actionSave => 'บันทึก';

  @override
  String get goalNew => 'เป้าหมายใหม่';

  @override
  String get goalLoadFailed => 'โหลดเป้าหมายไม่ได้';

  @override
  String get goalCreate => 'สร้างเป้าหมาย';

  @override
  String get trashTitle => 'ลบล่าสุด';

  @override
  String get trashRestore => 'กู้คืน';

  @override
  String get trashRestored => 'กู้คืนแล้ว';

  @override
  String get payTitle => 'วิธีชำระเงิน';

  @override
  String get payDefault => 'ค่าเริ่มต้น';

  @override
  String get payAddOne => 'เพิ่ม';

  @override
  String payDeleteTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get payName => 'ชื่อ';

  @override
  String get payNameHint => 'บัตรเดบิตใช้ประจำ';

  @override
  String get payKind => 'ประเภท';

  @override
  String get payBankOrIssuer => 'ธนาคารหรือผู้ออกบัตร';

  @override
  String get payLastFour => 'เลขสี่ตัวท้าย';

  @override
  String get payUseByDefault => 'ใช้เป็นค่าเริ่มต้น';

  @override
  String get backupChecking => 'กำลังตรวจสอบ…';

  @override
  String get backupLoading => 'กำลังโหลด…';

  @override
  String get backupSaveACopy => 'บันทึกสำเนา';

  @override
  String get backupAutomaticBackups => 'สำรองข้อมูลอัตโนมัติ';

  @override
  String get backupHowManyBackupsToKeep => 'จำนวนข้อมูลสำรองที่จะเก็บไว้';

  @override
  String get backupSaveABackupFile => 'บันทึกไฟล์สำรอง';

  @override
  String get backupShareItToFilesEmail =>
      'แชร์ไปที่แอปไฟล์ อีเมล หรือที่ไหนก็ได้';

  @override
  String get backupRestoreFromAFile => 'กู้คืนจากไฟล์';

  @override
  String get backupReplacesEverythingCurrentlyOnThis =>
      'แทนที่ข้อมูลทั้งหมดในเครื่องนี้';

  @override
  String get backupRestoreThisBackup => 'กู้คืนข้อมูลสำรองนี้ไหม';

  @override
  String get backupEraseRestore => 'ลบแล้วกู้คืน';

  @override
  String get backupGoogleDriveIsUnavailable => 'ใช้ Google Drive ไม่ได้';

  @override
  String get backupConnectGoogleDrive => 'เชื่อมต่อ Google Drive';

  @override
  String get backupBackUpNow => 'สำรองตอนนี้';

  @override
  String get backupKeep => 'เก็บไว้';

  @override
  String get backupTheLastAutomaticBackupDid =>
      'การสำรองอัตโนมัติครั้งล่าสุดไม่สำเร็จ';

  @override
  String get backupDisconnectGoogleDrive => 'ยกเลิกการเชื่อมต่อ Google Drive';

  @override
  String get backupDisconnectGoogleDrive2 =>
      'ยกเลิกการเชื่อมต่อ Google Drive ไหม';

  @override
  String get backupDisconnect => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get backupDeleteThisBackup => 'ลบข้อมูลสำรองนี้ไหม';

  @override
  String get importChooseACsvFile => 'เลือกไฟล์ CSV';

  @override
  String get importRememberTheseSettingsForThis =>
      'จำการตั้งค่านี้ไว้สำหรับธนาคารนี้';

  @override
  String get importChange => 'เปลี่ยน';

  @override
  String get importAuto => 'อัตโนมัติ';

  @override
  String get importDone => 'เสร็จสิ้น';

  @override
  String get importRememberThisBank => 'จำธนาคารนี้';

  @override
  String get importForget => 'เลิกจำ';

  @override
  String get importImport => 'นำเข้า';

  @override
  String get settingsAbout => 'เกี่ยวกับ';

  @override
  String get settingsPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get settingsTermsOfService => 'ข้อกำหนดการใช้งาน';

  @override
  String get settingsRefundPolicy => 'นโยบายการคืนเงิน';

  @override
  String get settingsOpenSourceLicenses => 'ใบอนุญาตโอเพนซอร์ส';

  @override
  String get settingsMeetTheDeveloper => 'รู้จักผู้พัฒนา';

  @override
  String get settingsContactSupport => 'ติดต่อฝ่ายช่วยเหลือ';

  @override
  String get settingsSubject => 'หัวข้อ';

  @override
  String get settingsMessage => 'ข้อความ';

  @override
  String get settingsSendMessage => 'ส่งข้อความ';

  @override
  String get settingsUseApiRate => 'ใช้อัตราจาก API';

  @override
  String get settingsRefreshRates => 'อัปเดตอัตรา';

  @override
  String get settingsSearchCurrencies => 'ค้นหาสกุลเงิน...';

  @override
  String get settingsCustomRate => 'อัตราที่กำหนดเอง';

  @override
  String get settingsSetCustomRate => 'กำหนดอัตราเอง';

  @override
  String get settingsNotNow => 'ไว้ทีหลัง';

  @override
  String get settingsGoPremium => 'สมัคร Premium';

  @override
  String get settingsCsv => 'CSV';

  @override
  String get settingsSpreadsheetFormatForExcelGoogle =>
      'ไฟล์ตารางสำหรับ Excel และ Google Sheets';

  @override
  String get settingsPdfReport => 'รายงาน PDF';

  @override
  String get settingsFormattedSummaryWithBreakdowns =>
      'สรุปสวยงามพร้อมแยกรายละเอียด';

  @override
  String get settingsAllIncomeAndExpenseRecords => 'รายรับรายจ่ายทั้งหมด';

  @override
  String get settingsCategories => 'หมวดหมู่';

  @override
  String get settingsCategoryBreakdownAndTotals => 'ยอดรวมแยกตามหมวดหมู่';

  @override
  String get settingsWallets => 'กระเป๋าเงิน';

  @override
  String get settingsWalletBalancesAndHistory =>
      'ยอดคงเหลือและประวัติของกระเป๋าเงิน';

  @override
  String get settingsHelpFaq => 'ช่วยเหลือและคำถามพบบ่อย';

  @override
  String get settingsNotifications => 'การแจ้งเตือน';

  @override
  String get settingsLargeTransactionThreshold => 'เกณฑ์รายการก้อนใหญ่';

  @override
  String get settingsRemindMeBeforeDueDate => 'เตือนก่อนถึงกำหนด';

  @override
  String get settingsDailyReminders => 'เตือนรายวัน';

  @override
  String get settingsDailyReminders2 => 'เตือนรายวัน';

  @override
  String get settingsGetRemindedToTrackYour => 'เตือนให้บันทึกรายจ่าย';

  @override
  String get settingsBudgetAlerts => 'แจ้งเตือนงบ';

  @override
  String get settingsBudgetAlerts2 => 'แจ้งเตือนงบ';

  @override
  String get settingsNotifyWhenApproachingBudgetLimit => 'แจ้งเมื่อใกล้เต็มงบ';

  @override
  String get settingsWarningThreshold => 'เตือนเมื่อใช้ถึง';

  @override
  String get settingsTransactionAlerts => 'แจ้งเตือนรายการ';

  @override
  String get settingsLargeTransactionAlerts => 'แจ้งเตือนรายการก้อนใหญ่';

  @override
  String get settingsNotifyForTransactionsAboveThreshold =>
      'แจ้งเมื่อรายการเกินเกณฑ์ที่ตั้งไว้';

  @override
  String get settingsRecurringTransactionReminders => 'เตือนรายการประจำ';

  @override
  String get settingsRemindAboutUpcomingRecurringPayments =>
      'เตือนรายการประจำที่กำลังจะถึง';

  @override
  String get settingsOtherNotifications => 'การแจ้งเตือนอื่นๆ';

  @override
  String get settingsSubscriptionExpiryAlerts => 'แจ้งเตือนสมาชิกหมดอายุ';

  @override
  String get settingsGetNotifiedBeforeYourPremium =>
      'แจ้งก่อน Premium ของคุณหมดอายุ';

  @override
  String get settingsPromotionalNotifications => 'ข่าวสารและโปรโมชัน';

  @override
  String get settingsReceiveOffersAndFeatureUpdates =>
      'รับข้อเสนอและข่าวฟีเจอร์ใหม่';

  @override
  String get settingsTurnOnDailyReminders => 'เปิดเตือนรายวันไหม';

  @override
  String get settingsEnterAmount => 'ใส่จำนวนเงิน';

  @override
  String get settingsReminderTime => 'เวลาเตือน';

  @override
  String get settingsPrivacySecurity => 'ความเป็นส่วนตัวและความปลอดภัย';

  @override
  String get settingsSecurity => 'ความปลอดภัย';

  @override
  String get settingsBiometricLock => 'ล็อกด้วยไบโอเมตริก';

  @override
  String get settingsUseFingerprintOrFaceTo =>
      'ปลดล็อกด้วยลายนิ้วมือหรือใบหน้า';

  @override
  String get settingsAutoLock => 'ล็อกอัตโนมัติ';

  @override
  String get settingsDataPrivacy => 'ความเป็นส่วนตัวของข้อมูล';

  @override
  String get settingsClearCache => 'ล้างแคช';

  @override
  String get settingsClearCachedDataAndForce => 'ล้างแคชแล้วซิงค์ใหม่ทั้งหมด';

  @override
  String get settingsClearAllData => 'ล้างข้อมูลทั้งหมด';

  @override
  String get settingsDeleteAllTransactionsBudgetsAnd =>
      'ลบรายการ งบประมาณ และการตั้งค่าทั้งหมด';

  @override
  String get settingsDangerZone => 'โซนอันตราย';

  @override
  String get settingsDeleteAccount => 'ลบบัญชีผู้ใช้';

  @override
  String get settingsPermanentlyDeleteYourAccountAnd =>
      'ลบบัญชีผู้ใช้และข้อมูลทั้งหมดอย่างถาวร';

  @override
  String get settingsAutoLockTimeout => 'เวลาก่อนล็อกอัตโนมัติ';

  @override
  String get settingsDeleteEverything => 'ลบทุกอย่าง';

  @override
  String get settingsAreYouAbsolutelySure => 'แน่ใจจริงๆ ใช่ไหม';

  @override
  String get settingsYesDeleteAll => 'ใช่ ลบทั้งหมด';

  @override
  String get settingsContinue => 'ดำเนินการต่อ';

  @override
  String get settingsEditProfile => 'แก้ไขโปรไฟล์';

  @override
  String get settingsDisplayName => 'ชื่อที่แสดง';

  @override
  String get settingsEmailAddress => 'อีเมล';

  @override
  String get settingsUnsavedChanges => 'ยังไม่ได้บันทึก';

  @override
  String get settingsStay => 'อยู่ต่อ';

  @override
  String get settingsLeave => 'ออก';

  @override
  String get settingsSearchByCodeOrName => 'ค้นหาด้วยรหัสหรือชื่อ...';

  @override
  String get settingsSearchSettings => 'ค้นหาการตั้งค่า...';

  @override
  String get settingsSubscription => 'สมาชิก';

  @override
  String get settingsSignOut => 'ออกจากระบบ';

  @override
  String get settingsGoals => 'เป้าหมาย';

  @override
  String get settingsCardsInNetWorth => 'นับบัตรเครดิตในทรัพย์สินสุทธิ';

  @override
  String get settingsCardsInNetWorthSub =>
      'ปิด: นับเฉพาะเงินที่คุณมี ไม่นับยอดบัตร';

  @override
  String get settingsSaveTowardSomethingAndTrack =>
      'ออมเพื่อสิ่งที่อยากได้ และดูว่าไปถึงไหนแล้ว';

  @override
  String get settingsBudgets => 'งบประมาณ';

  @override
  String get settingsSetLimitsAndSeeHow =>
      'ตั้งวงเงินและดูว่ารอบนี้เป็นอย่างไร';

  @override
  String get settingsUpcomingAndOverdue => 'ที่จะถึงและเกินกำหนด';

  @override
  String get settingsWhatIsDueAndWhat => 'มีอะไรครบกำหนด และพลาดอะไรไปบ้าง';

  @override
  String get settingsAddReorderAndEditYour => 'เพิ่ม จัดลำดับ และแก้ไขบัญชี';

  @override
  String get settingsTheCardsAndAccountsYou => 'บัตรและบัญชีที่คุณใช้จ่าย';

  @override
  String get settingsWhereSomethingGoesBasedOn =>
      'เลือกหมวดหมู่ให้ตามชื่อรายการ';

  @override
  String get settingsNotificationSettings => 'ตั้งค่าการแจ้งเตือน';

  @override
  String get settingsCloudSync => 'ซิงค์คลาวด์';

  @override
  String get settingsSyncYourDataAcrossDevices =>
      'ซิงค์ข้อมูลระหว่างอุปกรณ์ของคุณ';

  @override
  String get settingsCsvIsFreePdfReport =>
      'CSV ฟรี · รายงาน PDF สำหรับ Premium';

  @override
  String get settingsQuestionsComplaintsOrFeedback =>
      'คำถาม ข้อร้องเรียน หรือคำแนะนำ';

  @override
  String get settingsRateTheApp => 'ให้คะแนนแอป';

  @override
  String get settingsShareWithFriends => 'แชร์ให้เพื่อน';

  @override
  String get settingsReplayAppTour => 'ดูทัวร์แอปอีกครั้ง';

  @override
  String get settingsSeeTheFeatureWalkthroughAgain => 'ดูแนะนำฟีเจอร์อีกรอบ';

  @override
  String get settingsAboutTheAccountant => 'เกี่ยวกับ The Accountant';

  @override
  String get settingsVersionLicensesAndMore => 'เวอร์ชัน ใบอนุญาต และอื่นๆ';

  @override
  String get settingsTestCrash => 'ทดสอบแครช';

  @override
  String get settingsTriggerATestExceptionFor =>
      'สร้างข้อผิดพลาดทดสอบสำหรับ Crashlytics';

  @override
  String get settingsDeveloper => 'ผู้พัฒนา';

  @override
  String get settingsRestoreFromCloud => 'กู้คืนจากคลาวด์ไหม';

  @override
  String get settingsSyncing => 'กำลังซิงค์...';

  @override
  String get settingsSynced => 'ซิงค์แล้ว';

  @override
  String get settingsSyncError => 'ซิงค์ผิดพลาด';

  @override
  String get syncBackgroundFailed =>
      'ซิงค์ไม่สำเร็จ สิ่งที่คุณแก้ไขยังปลอดภัยในเครื่องนี้และจะซิงค์ภายหลัง';

  @override
  String get settingsOffline => 'ออฟไลน์';

  @override
  String get settingsReady => 'พร้อม';

  @override
  String get settingsYesUseThis => 'ใช่ ใช้อันนี้';

  @override
  String get settingsKeepThemSeparate => 'แยกไว้คนละอันไหม';

  @override
  String get settingsCurrentPassword => 'รหัสผ่านปัจจุบัน';

  @override
  String get settingsNewPassword => 'รหัสผ่านใหม่';

  @override
  String get settingsConfirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get walletEGPersonalSavingsBusiness => 'เช่น ส่วนตัว เงินเก็บ ธุรกิจ';

  @override
  String get walletEnterCreditLimit => 'ใส่วงเงินบัตร';

  @override
  String get walletSelectBillingDay => 'เลือกวันตัดรอบบิล';

  @override
  String get walletCreateAccount => 'สร้างบัญชี';

  @override
  String get walletWalletCreatedSuccessfully => 'สร้างกระเป๋าเงินแล้ว';

  @override
  String get walletAccountUpdatedSuccessfully => 'อัปเดตบัญชีแล้ว';

  @override
  String get walletEditAccount => 'แก้ไขบัญชี';

  @override
  String get walletSetAsDefault => 'ตั้งเป็นบัญชีหลัก';

  @override
  String get walletUseDecimals => 'ใช้ทศนิยม';

  @override
  String get walletEnterWalletName => 'ใส่ชื่อกระเป๋าเงิน';

  @override
  String get walletCurrency => 'สกุลเงิน';

  @override
  String get walletIcon => 'ไอคอน';

  @override
  String get walletColor => 'สี';

  @override
  String get walletWalletName => 'ชื่อกระเป๋าเงิน';

  @override
  String get walletInitialBalance => 'ยอดเริ่มต้น';

  @override
  String get txAddATransferFee => 'เพิ่มค่าธรรมเนียมโอน';

  @override
  String get txRemove => 'เอาออก';

  @override
  String get txPaymentMethod => 'วิธีชำระเงิน';

  @override
  String get txObjective => 'เป้าหมาย';

  @override
  String get txTitle => 'ชื่อรายการ';

  @override
  String get txTesco => 'ร้านข้าวแกง';

  @override
  String get txAll => 'ทั้งหมด';

  @override
  String get txSkip => 'ข้าม';

  @override
  String get txMarkAsPaid2 => 'จ่ายแล้ว';

  @override
  String get txConfirmPayment => 'ยืนยันการจ่าย';

  @override
  String get txAmountCharged => 'ยอดที่ถูกเรียกเก็บ';

  @override
  String get txUndo => 'เลิกทำ';

  @override
  String get txNoLoan => 'ไม่มีเงินยืม';

  @override
  String get txLentMoney => 'เงินที่ให้ยืม';

  @override
  String get txBorrowedMoney => 'เงินที่ยืมมา';

  @override
  String get goalShowOnTheHomeScreen => 'แสดงในหน้าแรก';

  @override
  String get goalWhatAreYouSavingFor => 'กำลังออมเพื่ออะไร';

  @override
  String get goalNewLaptop => 'โน้ตบุ๊กเครื่องใหม่';

  @override
  String get goalTarget => 'ยอดเป้าหมาย';

  @override
  String get goalColour => 'สี';

  @override
  String get goalClear => 'ล้าง';

  @override
  String get goalGoal => 'เป้าหมาย';

  @override
  String get goalThisGoalNoLongerExists => 'ไม่มีเป้าหมายนี้แล้ว';

  @override
  String get goalAddToGoal => 'เพิ่มเข้าเป้าหมาย';

  @override
  String get goalUnlink => 'ยกเลิกลิงก์';

  @override
  String get reportUpgrade => 'อัปเกรด';

  @override
  String get budgetSpending => 'รายจ่าย';

  @override
  String get budgetEarnings => 'รายรับ';

  @override
  String get budgetEvery => 'ทุก';

  @override
  String get budgetCarryOverWhatIsLeft => 'ยกยอดที่เหลือไปรอบหน้า';

  @override
  String get budgetGroceries => 'ของกินของใช้';

  @override
  String get authLinkYourAccount => 'เชื่อมบัญชีของคุณ';

  @override
  String get authPassword => 'รหัสผ่าน';

  @override
  String get authLinkAccount => 'เชื่อมบัญชี';

  @override
  String get authEmailAddress => 'อีเมล';

  @override
  String get authSendResetCode => 'ส่งรหัสรีเซ็ต';

  @override
  String get authResetCode => 'รหัสรีเซ็ต';

  @override
  String get authResetPassword => 'รีเซ็ตรหัสผ่าน';

  @override
  String get authWelcomeBack => 'ยินดีต้อนรับกลับมา';

  @override
  String get authSignInToContinueYour => 'เข้าสู่ระบบเพื่อดูแลเงินของคุณต่อ';

  @override
  String get authSignIn => 'เข้าสู่ระบบ';

  @override
  String get authJoinUsToStartYour => 'สมัครเพื่อเริ่มดูแลเงินของคุณ';

  @override
  String get authFullName => 'ชื่อ-นามสกุล';

  @override
  String get premiumPremium => 'Premium';

  @override
  String get premiumMonthly => 'รายเดือน';

  @override
  String get premiumYearly => 'รายปี';

  @override
  String get premiumLifetime => 'ตลอดชีพ';

  @override
  String get premiumNotNow => 'ไว้ทีหลัง';

  @override
  String get aiRename => 'เปลี่ยนชื่อ';

  @override
  String get aiRenameChat => 'เปลี่ยนชื่อแชท';

  @override
  String get aiDeleteChat => 'ลบแชทไหม';

  @override
  String get aiChatName => 'ชื่อแชท';

  @override
  String get aiScanReceipt => 'สแกนใบเสร็จ';

  @override
  String get aiCamera => 'กล้อง';

  @override
  String get aiGallery => 'แกลเลอรี';

  @override
  String get aiMerchantTitle => 'ร้านค้า / ชื่อรายการ';

  @override
  String get aiSaveAsTransaction => 'บันทึกเป็นรายการ';

  @override
  String get onboardBrowseThemes => 'ดูธีม';

  @override
  String get onboardBack => 'กลับ';

  @override
  String get onboardGetStarted => 'เริ่มเลย';

  @override
  String get onboardMainAccount => 'บัญชีหลัก';

  @override
  String get creditRecordPayment => 'บันทึกการชำระ';

  @override
  String get creditPleaseEnterAValidAmount => 'ใส่จำนวนเงินให้ถูกต้อง';

  @override
  String get creditAmountExceedsRemainingBalance => 'จำนวนเงินเกินยอดที่เหลือ';

  @override
  String get creditPaymentAmount => 'ยอดชำระ';

  @override
  String get creditPaidOn => 'วันที่ชำระ';

  @override
  String get creditFullAmount => 'เต็มจำนวน';

  @override
  String get subSubscriptionName => 'ชื่อบริการ';

  @override
  String get subAskBeforeEachPayment => 'ถามก่อนบันทึกทุกครั้ง';

  @override
  String get subAskBeforeEachPaymentHint =>
      'แต่ละยอดจะรออยู่ใน “ที่จะถึง” จนกว่าคุณจะยืนยันยอดที่ถูกเรียกเก็บหรือข้ามไป เหมาะกับยอดที่ไม่คงที่ เช่น บัตรที่จ่ายเป็นสกุลเงินอื่น';

  @override
  String get subChangesApplyFromNext =>
      'ยอดหรือบัญชีใหม่จะเริ่มใช้ตั้งแต่ครั้งถัดไป รายการที่จ่ายไปแล้วยังเหมือนเดิม';

  @override
  String get catPleaseEnterACategoryName => 'ใส่ชื่อหมวดหมู่ก่อน';

  @override
  String get catEnterCategoryName => 'ใส่ชื่อหมวดหมู่';

  @override
  String get catSearch => 'ค้นหาหมวดหมู่';

  @override
  String get catNoMatch => 'ไม่มีหมวดหมู่ที่ตรงกัน';

  @override
  String get catUseEmoji => 'ใช้อิโมจิ';

  @override
  String get catEmojiHint => 'พิมพ์หรือเลือกอิโมจิ 1 ตัว';

  @override
  String get catArchive => 'เก็บเข้าคลัง';

  @override
  String get catMergeInto => 'รวมเข้ากับ…';

  @override
  String catMergeIntoTitle(String name) {
    return 'รวม $name เข้ากับ';
  }

  @override
  String get catMergeBuiltIn => 'ของแอป';

  @override
  String get catMergeNoTargets => 'ไม่มีหมวดหมู่อื่นประเภทเดียวกันให้รวม';

  @override
  String catMergeConfirmTitle(String from, String to) {
    return 'รวม $from เข้ากับ $to ไหม';
  }

  @override
  String catMergeConfirmBody(String from, String to) {
    return 'รายการ งบประมาณ และหมวดหมู่ย่อยทั้งหมดใน $from จะย้ายไป $to แล้ว $from จะถูกลบ การเปลี่ยนแปลงนี้จะซิงค์ไปยังอุปกรณ์อื่นของคุณ';
  }

  @override
  String get catMergeAction => 'รวม';

  @override
  String catMerged(String from, String to) {
    return 'รวม $from เข้ากับ $to แล้ว';
  }

  @override
  String get catExpenseSection => 'หมวดหมู่รายจ่าย';

  @override
  String get catIncomeSection => 'หมวดหมู่รายรับ';

  @override
  String get catSectionEmpty => 'ยังไม่มี';

  @override
  String catSubcategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หมวดหมู่ย่อย',
      one: '1 หมวดหมู่ย่อย',
    );
    return '$_temp0';
  }

  @override
  String catTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
      zero: 'ไม่มีรายการ',
    );
    return '$_temp0';
  }

  @override
  String catInParent(String name) {
    return 'อยู่ใน $name';
  }

  @override
  String get catAddSubcategory => 'เพิ่มหมวดหมู่ย่อย';

  @override
  String get catNoSubcategoriesYet => 'ยังไม่มีหมวดหมู่ย่อย เพิ่มเลย';

  @override
  String get catMoveTo => 'ย้ายไป…';

  @override
  String catMoveToTitle(String name) {
    return 'ย้าย $name ไปที่';
  }

  @override
  String get catTopLevel => 'ระดับบนสุด';

  @override
  String get catTopLevelHint => 'ไม่อยู่ในหมวดหมู่ใด';

  @override
  String catMovedInto(String name, String parent) {
    return 'ตอนนี้ $name อยู่ใน $parent แล้ว';
  }

  @override
  String catMovedToTop(String name) {
    return 'ตอนนี้ $name เป็นหมวดหมู่ระดับบนสุดแล้ว';
  }

  @override
  String get catMoveNoParents => 'ไม่มีหมวดหมู่ที่ย้ายเข้าไปได้';

  @override
  String get catMoveTransactions => 'ย้ายรายการ…';

  @override
  String catMoveTransactionsTitle(String name) {
    return 'ย้ายรายการของ $name ไปที่';
  }

  @override
  String catMoveTransactionsConfirmTitle(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไป $to ไหม',
      one: 'ย้าย 1 รายการไป $to ไหม',
    );
    return '$_temp0';
  }

  @override
  String catMoveTransactionsConfirmBody(String from, String to) {
    return 'ย้ายเฉพาะรายการเท่านั้น $from ยังอยู่พร้อมงบประมาณและหมวดหมู่ย่อย การเปลี่ยนแปลงนี้จะซิงค์ไปยังอุปกรณ์อื่นของคุณ';
  }

  @override
  String get catMoveAction => 'ย้าย';

  @override
  String catMovedTransactions(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไป $to แล้ว',
      one: 'ย้าย 1 รายการไป $to แล้ว',
    );
    return '$_temp0';
  }

  @override
  String catNoTransactionsToMove(String name) {
    return '$name ไม่มีรายการให้ย้าย';
  }

  @override
  String get catNoMoveTargets => 'ไม่มีหมวดหมู่อื่นประเภทเดียวกันให้ย้ายไป';

  @override
  String catDeleteTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get catDeleteEmptyBody => 'หมวดหมู่นี้ไม่มีรายการ จึงไม่กระทบส่วนอื่น';

  @override
  String get catDeleteChildrenNote => 'หมวดหมู่ย่อยจะย้ายขึ้นไประดับบนสุด';

  @override
  String catDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count รายการอยู่ในหมวดหมู่นี้ จะทำอย่างไรกับรายการเหล่านี้ดี',
      one: 'มี 1 รายการอยู่ในหมวดหมู่นี้ จะทำอย่างไรกับรายการนี้ดี',
    );
    return '$_temp0';
  }

  @override
  String get catDeleteMoveThem => 'ย้ายไปหมวดหมู่อื่น';

  @override
  String catDeleteMoveThemHint(String name) {
    return 'แล้วจึงลบ $name งบประมาณที่ใช้หมวดหมู่นี้จะย้ายตามไปด้วย';
  }

  @override
  String get catDeleteThemToo => 'ลบรายการไปด้วย';

  @override
  String get catDeleteThemTooHint =>
      'รายการจะไปอยู่ใน “ลบล่าสุด” ซึ่งกู้คืนได้ภายใน 30 วัน';

  @override
  String catDeleted(String name) {
    return 'ลบ $name แล้ว';
  }

  @override
  String get catActionFailed => 'ทำไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get catStaysTopLevel =>
      'หมวดหมู่นี้มีหมวดหมู่ย่อยของตัวเอง จึงต้องอยู่ระดับบนสุด';

  @override
  String get catUnarchive => 'นำออกจากคลัง';

  @override
  String get catArchivedSection => 'เก็บเข้าคลังแล้ว';

  @override
  String get catArchivedHint =>
      'เก็บไว้เพื่อดูประวัติ แต่จะไม่แสดงตอนเพิ่มรายการ';

  @override
  String get catNothingItsOwnCategory => 'ไม่มี — เป็นหมวดหมู่หลัก';

  @override
  String get notifEnableNotifications => 'เปิดการแจ้งเตือน';

  @override
  String get startupContinueWithoutChecking => 'ดำเนินการต่อโดยไม่ตรวจสอบไหม';

  @override
  String get startupContinueOffline => 'ใช้แบบออฟไลน์';

  @override
  String get startupViewSubscriptionOptions => 'ดูตัวเลือกสมาชิก';

  @override
  String get sharedWelcomeBack => 'ยินดีต้อนรับกลับมา';

  @override
  String get sharedRestoringYourDataFromThe => 'กำลังกู้คืนข้อมูลจากคลาวด์…';

  @override
  String walletMergeConfirmTitle(String source, String target) {
    return 'รวม $source เข้ากับ $target ไหม';
  }

  @override
  String get backupNothingHereYet => 'ยังไม่มีอะไรที่นี่';

  @override
  String get importAppliedAutomaticallyWhenAFile =>
      'ใช้อัตโนมัติเมื่อไฟล์มีคอลัมน์เหล่านี้';

  @override
  String get importDateFormat => 'รูปแบบวันที่';

  @override
  String get importChooseOne => 'เลือกหนึ่งอย่าง';

  @override
  String get importDecimalPoint => 'จุดทศนิยม';

  @override
  String get importFlipTheSigns => 'สลับเครื่องหมายบวกลบ';

  @override
  String get importForExportsThatWriteA => 'สำหรับไฟล์ที่แสดงรายจ่ายเป็นค่าบวก';

  @override
  String get importWhereRowsGoWhenThe =>
      'บัญชีที่จะใส่ เมื่อไฟล์ไม่ได้ระบุบัญชีของคุณ';

  @override
  String get importSkipWhatIsAlreadyHere => 'ข้ามรายการที่มีอยู่แล้ว';

  @override
  String get importCreateCategoriesTheFileNames =>
      'สร้างหมวดหมู่ตามที่ไฟล์ระบุ';

  @override
  String get importOtherwiseThoseRowsArriveUncategorised =>
      'ไม่อย่างนั้นแถวเหล่านั้นจะไม่มีหมวดหมู่';

  @override
  String get importCategoriesInThisFile => 'หมวดหมู่ในไฟล์นี้';

  @override
  String get settingsMadeWithLoveForPersonal => 'ทำด้วยใจเพื่อการเงินส่วนบุคคล';

  @override
  String get settingsTheAccountant => 'The Accountant';

  @override
  String get settingsDevelopedMaintainedBy => 'พัฒนาและดูแลโดย:';

  @override
  String get settingsPrantaDutta => 'Pranta Dutta';

  @override
  String get settingsClose => 'ปิด';

  @override
  String get settingsGetInTouch => 'ติดต่อเรา';

  @override
  String get settingsAsAPremiumMemberYour =>
      'คุณเป็นสมาชิก Premium คำขอของคุณจึงได้รับการดูแลก่อน';

  @override
  String get settingsWhatToInclude => 'ควรบอกอะไรบ้าง';

  @override
  String get settingsNoCurrenciesFound => 'ไม่พบสกุลเงิน';

  @override
  String get settingsExportYourFinancialDataTo =>
      'ส่งออกข้อมูลการเงินไปวิเคราะห์ในแอปอื่นหรือเก็บเป็นข้อมูลสำรอง';

  @override
  String get settingsDateRange => 'ช่วงวันที่';

  @override
  String get settingsPremium => 'PREMIUM';

  @override
  String get settingsPdfReports => 'รายงาน PDF';

  @override
  String get settingsGettingStarted => 'เริ่มต้นใช้งาน';

  @override
  String get settingsStillNeedHelp => 'ยังต้องการความช่วยเหลือไหม';

  @override
  String get settingsOurSupportTeamIsHere => 'ทีมงานของเราพร้อมช่วยคุณ';

  @override
  String get settingsAppLocked => 'แอปล็อกอยู่';

  @override
  String get settingsUnlockToAccessTheAccountant =>
      'ปลดล็อกเพื่อใช้ The Accountant';

  @override
  String get settingsConfigureWhenAndHowThe =>
      'ตั้งเวลาและวิธีที่ The Accountant จะเตือนให้คุณบันทึกรายจ่าย';

  @override
  String get settingsYourEmailIsUsedTo =>
      'อีเมลนี้ใช้เข้าสู่ระบบ จึงเปลี่ยนที่นี่ไม่ได้';

  @override
  String get settingsYourDataIsOnThis => 'ข้อมูลของคุณอยู่ในเครื่องนี้เท่านั้น';

  @override
  String get settingsUpgradeForCloudSync => 'อัปเกรดเพื่อซิงค์คลาวด์';

  @override
  String get settingsNoSettingsFound => 'ไม่พบการตั้งค่า';

  @override
  String get settingsTryADifferentSearchTerm => 'ลองใช้คำค้นอื่น';

  @override
  String get settingsSyncStatus => 'สถานะการซิงค์';

  @override
  String get settingsSyncNow => 'ซิงค์ตอนนี้';

  @override
  String get settingsRestoreFromCloud2 => 'กู้คืนจากคลาวด์';

  @override
  String get settingsPro => 'PRO';

  @override
  String get settingsNeedsYourConfirmation => 'รอคุณยืนยัน';

  @override
  String get walletCreateYourFirstAccount => 'สร้างบัญชีแรกของคุณ';

  @override
  String get walletYouNeedAtLeastOne =>
      'ต้องมีอย่างน้อยหนึ่งบัญชีเพื่อเริ่มบันทึกรายรับรายจ่าย';

  @override
  String get walletAccountType => 'ประเภทบัญชี';

  @override
  String get walletAccountName => 'ชื่อบัญชี';

  @override
  String get walletCreditLimit => 'วงเงินบัตร';

  @override
  String get walletCreditLimitHelp =>
      'วงเงินเพิ่มขึ้นใช่ไหม แก้ที่นี่ได้เลย วงเงินใหม่ไม่ใช่รายรับ';

  @override
  String get walletAmountOwed => 'ยอดค้างชำระ';

  @override
  String get walletAmountOwedHelp =>
      'ยอดที่คุณค้างในบัตรตอนนี้ ใส่ 0 ถ้าจ่ายหมดแล้ว';

  @override
  String get walletCurrentBalance => 'ยอดปัจจุบัน';

  @override
  String get walletCurrentBalanceHelp =>
      'การเปลี่ยนยอดจะบันทึกเป็นการปรับยอด ประวัติของคุณจึงยังตรงกัน';

  @override
  String walletCardBalanceQuestion(String amount) {
    return '$amount ในบัตรนี้คืออะไร';
  }

  @override
  String get walletCardBalanceCreditLeft => 'วงเงินที่เหลือ';

  @override
  String get walletCardBalanceOwed => 'ยอดที่ค้างชำระ';

  @override
  String get walletCardBalanceChoose =>
      'เลือกว่ายอดนี้คืออะไร เพื่อให้คำนวณหนี้ได้ถูกต้อง';

  @override
  String get walletBillingCycleDayOptional => 'วันตัดรอบบิล (ไม่บังคับ)';

  @override
  String get walletThisWillBeYourDefault => 'บัญชีนี้จะเป็นบัญชีหลักของคุณ';

  @override
  String get walletNothingRecordedAgainstThisAccount =>
      'ยังไม่มีรายการในบัญชีนี้';

  @override
  String get walletAddAccount => 'เพิ่มบัญชี';

  @override
  String get walletYourAccounts => 'บัญชีของคุณ';

  @override
  String get walletNoAccountsYet => 'ยังไม่มีบัญชี';

  @override
  String get walletOutstanding => 'ค้างชำระ';

  @override
  String get walletAvailable => 'ใช้ได้';

  @override
  String get walletLimit => 'วงเงิน';

  @override
  String get walletBalance => 'ยอดคงเหลือ';

  @override
  String get walletUseThisWalletForNew => 'ใช้กระเป๋านี้กับรายการใหม่';

  @override
  String get walletSelectIcon => 'เลือกไอคอน';

  @override
  String get walletSelectColor => 'เลือกสี';

  @override
  String get txYouNeedAtLeast2 => 'ต้องมีอย่างน้อย 2 บัญชีจึงจะโอนเงินได้';

  @override
  String get txNoAccountTitle => 'ไม่มีบัญชีให้บันทึกรายการนี้';

  @override
  String get txNoAccountBody =>
      'เพิ่มบัญชีหรือเปิดบัญชีที่ปิดไว้ แล้วใช้แบบฟอร์มนี้ได้เลย';

  @override
  String get txNoAccountAction => 'จัดการบัญชี';

  @override
  String get txDeleteTransaction => 'ลบรายการ';

  @override
  String get txAreYouSureYouWant => 'แน่ใจไหมว่าจะลบรายการนี้';

  @override
  String get txTransactionType => 'ประเภทรายการ';

  @override
  String get txTransferFee => 'ค่าธรรมเนียมโอน';

  @override
  String get txChargedSeparatelySoTheTransfer =>
      'คิดแยกต่างหาก ยอดโอนสองฝั่งจึงยังตรงกัน';

  @override
  String get txDeductedFrom => 'หักจาก';

  @override
  String get txNoPaymentMethods => 'ไม่มีวิธีชำระเงิน';

  @override
  String get txNothingDeletedRecently => 'ไม่มีอะไรถูกลบเร็วๆ นี้';

  @override
  String get txAnythingYouDeleteShowsUp =>
      'ทุกอย่างที่คุณลบจะอยู่ที่นี่สามสิบวัน';

  @override
  String get txNoRulesYet => 'ยังไม่มีกฎ';

  @override
  String get txClearAll => 'ล้างทั้งหมด';

  @override
  String get txApplyFilters => 'ใช้ตัวกรอง';

  @override
  String get txUpcomingOverdue => 'ที่จะถึงและเกินกำหนด';

  @override
  String get txnScheduledSection => 'ตั้งเวลาไว้';

  @override
  String get txnScheduledHint => 'จากรายการประจำของคุณ บันทึกเมื่อถึงวัน';

  @override
  String get txNew => 'ใหม่';

  @override
  String get txLoan => 'เงินยืม';

  @override
  String get goalStarted => 'เริ่มเมื่อ';

  @override
  String get goalTargetDate => 'วันที่ตั้งเป้าไว้';

  @override
  String get goalWithADateTheGoal =>
      'ถ้าใส่วันที่ แอปจะคำนวณให้ว่าต้องเก็บวันละเท่าไร';

  @override
  String get goalCountedTowardThisGoal => 'นับเข้าเป้าหมายนี้';

  @override
  String get goalGettingThere => 'ใกล้ถึงแล้ว';

  @override
  String get goalSetATargetDateAnd =>
      'ตั้งวันที่เป้าหมาย แล้วแอปจะคำนวณว่าต้องเก็บเท่าไร';

  @override
  String get reportSpendingInsights => 'เจาะลึกการใช้จ่าย';

  @override
  String get reportNoSpendingDataForThis => 'ไม่มีข้อมูลการใช้จ่ายในช่วงนี้';

  @override
  String get reportNoCategorySpendingData => 'ไม่มีข้อมูลการใช้จ่ายตามหมวดหมู่';

  @override
  String get reportNoSpendingDataAvailable => 'ไม่มีข้อมูลการใช้จ่าย';

  @override
  String get reportBudgetVsActual => 'งบเทียบกับที่ใช้จริง';

  @override
  String get reportNoActiveBudgets => 'ไม่มีงบที่ใช้อยู่';

  @override
  String get reportCreateABudgetToTrack => 'สร้างงบประมาณเพื่อติดตามการใช้จ่าย';

  @override
  String get budgetSpendingFasterThanThePeriod =>
      'ใช้เงินเร็วกว่าเวลาที่ผ่านไปในรอบนี้';

  @override
  String get budgetNothingRecordedInThisPeriod => 'ไม่มีรายการในรอบนี้';

  @override
  String budgetCardSemantics(String name, String spent, String limit) {
    return '$name ใช้ไป $spent จาก $limit';
  }

  @override
  String budgetAmountLeft(String amount) {
    return 'เหลือ $amount';
  }

  @override
  String budgetAmountOver(String amount) {
    return 'เกิน $amount';
  }

  @override
  String budgetDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เหลือ $days วัน',
      one: 'เหลือ 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String get authPasswordResetSuccessfullyPleaseSign =>
      'รีเซ็ตรหัสผ่านแล้ว เข้าสู่ระบบได้เลย';

  @override
  String get authResendCode => 'ส่งรหัสอีกครั้ง';

  @override
  String get authForgotPassword => 'ลืมรหัสผ่าน?';

  @override
  String get authOrContinueWith => 'หรือดำเนินการต่อด้วย';

  @override
  String get authContinueWithGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get authContinueWithApple => 'ดำเนินการต่อด้วย Apple';

  @override
  String get authSignUp => 'สมัคร';

  @override
  String get authPleaseAcceptTheTermsAnd => 'กรุณายอมรับข้อกำหนดและเงื่อนไข';

  @override
  String get authPasswordStrength => 'ความปลอดภัยของรหัสผ่าน';

  @override
  String get authAlreadyHaveAnAccount => 'มีบัญชีอยู่แล้วใช่ไหม ';

  @override
  String get authPersonalInformation => 'ข้อมูลส่วนตัว';

  @override
  String get authUpgradeToPremium => 'อัปเกรดเป็น Premium';

  @override
  String get authUnlockUnlimitedBudgetsAdvancedAnalytics =>
      'ปลดล็อกงบไม่จำกัด การวิเคราะห์ขั้นสูง และอีกมากมาย!';

  @override
  String get authUpgradeNow => 'อัปเกรดเลย';

  @override
  String get authPremiumMember => 'สมาชิก Premium';

  @override
  String get authEnjoyingAllPremiumFeatures =>
      'ใช้ฟีเจอร์ Premium ได้ครบทุกอย่าง';

  @override
  String get authSaveChanges => 'บันทึกการแก้ไข';

  @override
  String get authAreYouSureYouWant => 'แน่ใจไหมว่าจะออกจากระบบ';

  @override
  String get authChangeProfilePhoto => 'เปลี่ยนรูปโปรไฟล์';

  @override
  String get authTakePhoto => 'ถ่ายรูป';

  @override
  String get authUseYourCamera => 'ใช้กล้องของคุณ';

  @override
  String get authChooseFromGallery => 'เลือกจากแกลเลอรี';

  @override
  String get authSelectAnExistingPhoto => 'เลือกรูปที่มีอยู่';

  @override
  String get authPhotoSelectedUploadFeatureComing =>
      'เลือกรูปแล้ว! ฟีเจอร์อัปโหลดจะมาเร็วๆ นี้';

  @override
  String get authNameCannotBeEmpty => 'ต้องใส่ชื่อ';

  @override
  String get authProfileUpdatedSuccessfully => 'อัปเดตโปรไฟล์แล้ว!';

  @override
  String get authTheAccountant => 'The Accountant';

  @override
  String get legalPrivacyTerms => 'ความเป็นส่วนตัวและข้อกำหนด';

  @override
  String get legalReviewTheseBeforeYouContinue => 'อ่านก่อนดำเนินการต่อ';

  @override
  String get premiumLimitReached => 'ครบจำนวนแล้ว';

  @override
  String get aiChats => 'แชท';

  @override
  String get aiNewChat => 'แชทใหม่';

  @override
  String get aiNoConversationsYet => 'ยังไม่มีบทสนทนา';

  @override
  String get aiStartChattingAndYourThreads =>
      'เริ่มแชท แล้วบทสนทนาจะแสดงที่นี่';

  @override
  String get aiScanAReceipt => 'สแกนใบเสร็จ';

  @override
  String get aiReadingYourReceipt => 'กำลังอ่านใบเสร็จ…';

  @override
  String get aiReviewSave => 'ตรวจแล้วบันทึก';

  @override
  String get aiWeReadThisFromYour =>
      'ข้อมูลนี้อ่านมาจากใบเสร็จของคุณ — ตรวจและแก้ไขได้ก่อนบันทึก';

  @override
  String get dashErrorLoadingFinancialData => 'โหลดข้อมูลการเงินไม่ได้';

  @override
  String get dashNoSpendingDataYet => 'ยังไม่มีข้อมูลการใช้จ่าย';

  @override
  String get dashManage => 'จัดการ';

  @override
  String get dashAvailable => 'ใช้ได้: ****';

  @override
  String get onboardWelcome => 'ยินดีต้อนรับ!';

  @override
  String get onboardSelectYourDefaultCurrency => 'เลือกสกุลเงินหลักของคุณ';

  @override
  String get onboardLoadingCurrencies => 'กำลังโหลดสกุลเงิน...';

  @override
  String get onboardSetUpYourPrimaryWallet => 'ตั้งค่ากระเป๋าเงินหลัก';

  @override
  String get onboardInitialBalanceOptional => 'ยอดเริ่มต้น (ไม่บังคับ)';

  @override
  String get onboardYourAccountIsReadyTo => 'บัญชีของคุณพร้อมใช้แล้ว';

  @override
  String get onboardTipYouCanAddMore =>
      'เคล็ดลับ: เพิ่มบัญชีสกุลเงินอื่นได้ทุกเมื่อในส่วนกระเป๋าเงิน';

  @override
  String get creditSettled => 'เคลียร์แล้ว';

  @override
  String get creditOverdue => 'เกินกำหนด';

  @override
  String creditTabCredit(int count) {
    return 'ให้ยืม ($count)';
  }

  @override
  String creditTabDebt(int count) {
    return 'ยืมมา ($count)';
  }

  @override
  String get creditNetOutstanding => 'ยอดค้างสุทธิ';

  @override
  String get creditAllSettled => 'เคลียร์หมดแล้ว';

  @override
  String get creditOthersOweYou => 'คนอื่นติดคุณ';

  @override
  String get creditYouOweOthers => 'คุณติดคนอื่น';

  @override
  String creditOverdueCount(int count) {
    return 'เกินกำหนด $count';
  }

  @override
  String get creditEmptyAll => 'ไม่มีเงินให้ยืมหรือยืมมา';

  @override
  String get creditEmptyLent => 'ไม่มีเงินให้ยืม';

  @override
  String get creditEmptyBorrowed => 'ไม่มีเงินที่ยืมมา';

  @override
  String get creditEmptyAllSettled => 'เคลียร์ครบทุกรายการแล้ว';

  @override
  String get creditEmptyHint =>
      'เพิ่มเงินที่ให้ยืมหรือยืมมา จะได้รู้ว่าใครติดใครอยู่';

  @override
  String get creditShowAll => 'แสดงทั้งหมด';

  @override
  String get creditShowUnpaid => 'แสดงเฉพาะที่ยังค้าง';

  @override
  String get creditMoneyLent => 'เงินที่ให้ยืม';

  @override
  String get creditMoneyBorrowed => 'เงินที่ยืมมา';

  @override
  String get creditTheyOweYou => 'เขาติดคุณ';

  @override
  String get creditYouOwe => 'คุณติดอยู่';

  @override
  String get creditMarkCollected => 'รับคืนแล้ว';

  @override
  String creditPaidOf(String paid, String total) {
    return 'จ่ายแล้ว $paid จาก $total';
  }

  @override
  String get creditRecord => 'บันทึก';

  @override
  String get subRecurring => 'รายการประจำ';

  @override
  String get subPaused => 'หยุดชั่วคราว';

  @override
  String get subAsksFirst => 'ถามก่อน';

  @override
  String get subFrequency => 'ความถี่';

  @override
  String get notifMarkAllRead => 'อ่านแล้วทั้งหมด';

  @override
  String get notifTryAgain => 'ลองอีกครั้ง';

  @override
  String get notifStayOnTopOfYour => 'ไม่พลาดทุกเรื่องเงิน';

  @override
  String get notifNoNotificationsYet => 'ยังไม่มีการแจ้งเตือน';

  @override
  String get notifWhenYouReceiveNotificationsThey =>
      'เมื่อมีการแจ้งเตือน จะแสดงที่นี่';

  @override
  String get startupNothingHasBeenChangedOr => 'ไม่มีอะไรถูกเปลี่ยนหรือลบ';

  @override
  String get sharedIncludeCryptoCurrencies => 'รวมสกุลเงินคริปโต';

  @override
  String get sharedTotalBalance => 'ยอดรวมทั้งหมด';

  @override
  String get heatmapTitle => 'จังหวะรายวัน';

  @override
  String get heatmapSpentMore => 'ใช้มากกว่า';

  @override
  String get heatmapEarnedMore => 'ได้มากกว่า';

  @override
  String amountsLeftOutNoRate(int count, String currency) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'มี $count รายการไม่แสดง เพราะไม่มีอัตราแลกเปลี่ยนระหว่างสกุลเงินของบัญชีกับ $currency',
      one:
          'มี 1 รายการไม่แสดง เพราะไม่มีอัตราแลกเปลี่ยนระหว่างสกุลเงินของบัญชีกับ $currency',
    );
    return '$_temp0';
  }

  @override
  String get heatmapNothingYet => 'ยังไม่มีรายการในช่วงนี้';

  @override
  String get heatmapNetForRange => 'ยอดสุทธิของช่วงนี้';

  @override
  String get layoutTitle => 'จัดหน้าแรก';

  @override
  String get layoutSubtitle => 'เรียงลำดับหน้าแรก หรือซ่อนส่วนที่ไม่ได้ใช้';

  @override
  String get layoutExplain =>
      'ลากเพื่อเรียงลำดับ ส่วนที่ปิดไว้จะยังจำตำแหน่งเดิม เปิดอีกครั้งก็กลับมาที่เดิม';

  @override
  String get layoutReset => 'คืนค่าเริ่มต้น';

  @override
  String get layoutAllHidden => 'ทุกส่วนถูกซ่อนไว้ หน้าแรกจะว่างเปล่า';

  @override
  String get layoutSectionGreeting => 'คำทักทาย';

  @override
  String get layoutSectionAccounts => 'บัญชี';

  @override
  String get layoutSectionQuickStats => 'รายรับและรายจ่าย';

  @override
  String get layoutSectionQuickLinks => 'ทางลัด';

  @override
  String get layoutSectionSpendingChart => 'ภาพรวมการใช้จ่าย';

  @override
  String get layoutSectionRecent => 'รายการล่าสุด';

  @override
  String get layoutSectionBudgets => 'ความคืบหน้างบ';

  @override
  String get layoutSectionGoals => 'เป้าหมายที่ปักหมุด';

  @override
  String get shortcutAddExpense => 'เพิ่มรายจ่าย';

  @override
  String get shortcutAddIncome => 'เพิ่มรายรับ';

  @override
  String get shortcutScanReceipt => 'สแกนใบเสร็จ';

  @override
  String get shortcutTransactions => 'รายการ';

  @override
  String get backupBusySyncing => 'กำลังซิงค์อยู่ รอให้เสร็จก่อนแล้วค่อยกู้คืน';

  @override
  String get appearanceTitle => 'หน้าตาแอป';

  @override
  String get themeSunriseLight => 'แสงอรุณ สว่าง';

  @override
  String get themeSunriseDark => 'แสงอรุณ มืด';

  @override
  String get themeUnlockAll => 'ปลดล็อกธีมทั้งหมด';

  @override
  String get themeAccentSunrise => 'แสงอรุณ';

  @override
  String get themeAccentSapphire => 'ไพลิน';

  @override
  String get themeAccentEmerald => 'มรกต';

  @override
  String get themeAccentRuby => 'ทับทิม';

  @override
  String get themeAccentAmethyst => 'อเมทิสต์';

  @override
  String get themeAccentGraphite => 'กราไฟต์';

  @override
  String themeAppearanceValue(String accent, String mode) {
    return '$accent $mode';
  }

  @override
  String get navToday => 'วันนี้';

  @override
  String get navAdd => 'เพิ่ม';

  @override
  String get navStats => 'สถิติ';

  @override
  String get navMore => 'เพิ่มเติม';

  @override
  String get walkthroughAddTitle => 'เพิ่มได้ในไม่กี่วินาที';

  @override
  String get walkthroughAddBody =>
      'แตะ “เพิ่ม” เพื่อบันทึกรายจ่าย รายรับ หรือการโอน';

  @override
  String get walkthroughStatsTitle => 'ดูว่าเงินไปไหน';

  @override
  String get walkthroughStatsBody =>
      'กราฟรายสัปดาห์ เดือน และปี แยกตามหมวดหมู่';

  @override
  String get walkthroughMoreTitle => 'ที่เหลืออยู่ใน “เพิ่มเติม”';

  @override
  String get walkthroughMoreBody =>
      'งบประมาณ เป้าหมาย เงินยืม ค่าสมาชิก โค้ชการเงิน และการตั้งค่า พร้อมใช้แล้ว!';

  @override
  String get walkthroughBalanceTitle => 'ทรัพย์สินสุทธิและกระเป๋าเงิน';

  @override
  String get walkthroughBalanceBody =>
      'แตะการ์ดเพื่อดูภาพรวมทั้งหมด หรือแตะ “กระเป๋าเงิน” เพื่อดูทุกบัญชีและยอดคงเหลือ';

  @override
  String get txTransfer => 'โอนเงิน';

  @override
  String get txUncategorized => 'ไม่มีหมวดหมู่';

  @override
  String todayGoodMorning(String name) {
    return 'สวัสดีตอนเช้า $name';
  }

  @override
  String todayGoodAfternoon(String name) {
    return 'สวัสดีตอนบ่าย $name';
  }

  @override
  String todayGoodEvening(String name) {
    return 'สวัสดีตอนเย็น $name';
  }

  @override
  String get todayGoodMorningPlain => 'สวัสดีตอนเช้า';

  @override
  String get todayGoodAfternoonPlain => 'สวัสดีตอนบ่าย';

  @override
  String get todayGoodEveningPlain => 'สวัสดีตอนเย็น';

  @override
  String get todayNetWorth => 'ทรัพย์สินสุทธิ';

  @override
  String todayThisMonthDelta(String amount) {
    return '$amount เดือนนี้';
  }

  @override
  String get todayEarned => 'ได้รับ';

  @override
  String get todaySpent => 'ใช้ไป';

  @override
  String get todayTitle => 'วันนี้';

  @override
  String get todayRecent => 'ล่าสุด';

  @override
  String get todayAllActivity => 'ดูทั้งหมด';

  @override
  String get todayNothingYet => 'วันนี้ยังไม่มีรายการ';

  @override
  String get todayNothingYetBody => 'แตะ “เพิ่ม” เพื่อบันทึกรายการแรก';

  @override
  String get todayCoachTitle => 'ถามโค้ชการเงิน';

  @override
  String get todayCoachBody => 'คำตอบและคำแนะนำจากการใช้จ่ายจริงของคุณ';

  @override
  String get todayNotifications => 'การแจ้งเตือน';

  @override
  String get todayWithinBudget => 'อยู่ในงบ';

  @override
  String get todayOverBudget => 'เกินงบ';

  @override
  String get todayNetCredit => 'ให้ยืมสุทธิ';

  @override
  String get todayNetDebt => 'หนี้สุทธิ';

  @override
  String get todayMonthly => 'รายเดือน';

  @override
  String get walletsTitle => 'กระเป๋าเงิน';

  @override
  String get walletsAddHint => 'เพิ่มธนาคาร เงินสด เงินเก็บ…';

  @override
  String get walletsPlanning => 'วางแผน';

  @override
  String get walletsUpcoming => 'ที่จะถึง';

  @override
  String walletsUpcomingSub(int count, String amount) {
    return 'ครบกำหนด $count · $amount';
  }

  @override
  String get walletsUpcomingNone => 'ยังไม่มีอะไรใกล้ครบกำหนด';

  @override
  String get walletsLendBorrow => 'ให้ยืมและยืม';

  @override
  String get splitTitle => 'หารบิล';

  @override
  String get splitSubtitle =>
      'หารบิลกับเพื่อน ส่วนที่เพื่อนติดจะไปอยู่ใน “ให้ยืมและยืม”';

  @override
  String get splitWhatFor => 'ค่าอะไร';

  @override
  String get splitTotal => 'ยอดรวม';

  @override
  String get splitPeople => 'คนหาร';

  @override
  String get splitYou => 'คุณ';

  @override
  String get splitIncludeMe => 'ฉันหารด้วย';

  @override
  String get splitIncludeMeSub => 'ปิดถ้าคุณจ่ายแทนคนอื่นอย่างเดียว';

  @override
  String get splitAddPerson => 'เพิ่มคน';

  @override
  String get splitPersonName => 'ชื่อ';

  @override
  String get splitKnownPeople => 'จาก “ให้ยืมและยืม”';

  @override
  String get splitRemove => 'เอาออก';

  @override
  String get splitPaidBy => 'คนจ่าย';

  @override
  String get splitHow => 'หารแบบไหน';

  @override
  String get splitEqual => 'เท่ากัน';

  @override
  String get splitExact => 'ระบุยอด';

  @override
  String get splitPercent => 'เปอร์เซ็นต์';

  @override
  String get splitShares => 'สัดส่วน';

  @override
  String get splitYourShare => 'ส่วนของคุณ';

  @override
  String get splitOwesYou => 'ติดคุณ';

  @override
  String splitYouOwe(String name) {
    return 'คุณติด $name';
  }

  @override
  String get splitPaidTheBill => 'จ่ายบิลนี้';

  @override
  String splitSettlesWith(String name) {
    return 'เคลียร์กับ $name';
  }

  @override
  String splitSummaryIPaid(String total, String owed) {
    return 'จ่ายจากบัญชีคุณ $total เพื่อนต้องคืนคุณ $owed';
  }

  @override
  String splitSummaryTheyPaid(String name, String amount) {
    return 'ตอนนี้ยังไม่มีเงินออกจากบัญชีคุณ คุณติด $name $amount';
  }

  @override
  String get splitPercentLabel => 'เปอร์เซ็นต์ของบิล';

  @override
  String get splitSave => 'หารเลย';

  @override
  String get splitSaved => 'บันทึกการหารแล้ว';

  @override
  String get splitNeedCategory => 'เลือกหมวดหมู่ก่อน';

  @override
  String get splitThisBill => 'หารบิลนี้';

  @override
  String get splitThisBillSub =>
      'หารกับเพื่อน ส่วนที่เพื่อนติดจะไปอยู่ใน “ให้ยืมและยืม”';

  @override
  String get splitPartOf => 'บิลที่หาร';

  @override
  String walletsOwedToYou(String amount) {
    return 'คนอื่นติดคุณ $amount';
  }

  @override
  String walletsYouOwe(String amount) {
    return 'คุณติดอยู่ $amount';
  }

  @override
  String get walletsAllSettled => 'เคลียร์หมดแล้ว';

  @override
  String get walletsGoals => 'เป้าหมาย';

  @override
  String walletsGoalsSub(int count) {
    return 'กำลังทำ $count';
  }

  @override
  String get walletsBudgets => 'งบประมาณ';

  @override
  String get walletsSubscriptions => 'ค่าสมาชิก';

  @override
  String get walletsTransfer => 'โอนระหว่างกระเป๋าเงิน';

  @override
  String get walletsArchived => 'เก็บเข้าคลังแล้ว';

  @override
  String walletsDeleteMessage(String name) {
    return 'ลบ “$name” ไหม รายการทั้งหมดในบัญชีนี้จะถูกลบไปด้วย';
  }

  @override
  String walletsDeleted(String name) {
    return 'ลบ $name แล้ว';
  }

  @override
  String walletsSetDefaultDone(String name) {
    return '$name เป็นบัญชีหลักแล้ว';
  }

  @override
  String get walletsCreateFailed => 'สร้างบัญชีไม่ได้ ลองอีกครั้ง';

  @override
  String get walletsEmptyBody => 'สร้างบัญชีแรกเพื่อเริ่มบันทึก';

  @override
  String get walletsTypeBank => 'บัญชีธนาคาร';

  @override
  String get walletsTypeCard => 'บัตรเครดิต';

  @override
  String get walletsTypeCash => 'เงินสด';

  @override
  String get walletsTypeOther => 'บัญชี';

  @override
  String get moreTitle => 'เพิ่มเติม';

  @override
  String get moreGoPremium => 'สมัคร Premium';

  @override
  String get moreGoPremiumBody => 'ผู้ช่วย AI ซิงค์คลาวด์ และธีม';

  @override
  String get moreUnlock => 'ปลดล็อก';

  @override
  String get morePremiumActive => 'ใช้ Premium อยู่';

  @override
  String get sectionPreferences => 'การตั้งค่าส่วนตัว';

  @override
  String get sectionTools => 'เครื่องมือการเงิน';

  @override
  String get moreAiAssistant => 'ผู้ช่วย AI';

  @override
  String get moreAiAssistantSub => 'ถามเรื่องเงินของคุณได้เลย';

  @override
  String get moreSignOutConfirm => 'ออกจากระบบในเครื่องนี้ไหม';

  @override
  String get moreSignOutFailed => 'ออกจากระบบไม่ได้ ลองอีกครั้ง';

  @override
  String get moreDeviceOnlyBody =>
      'บัญชีฟรีไม่ได้สำรองข้อมูลบนคลาวด์ ถ้าติดตั้งใหม่หรือเปลี่ยนเครื่อง ข้อมูลอาจหายได้ อัปเกรดเพื่อซิงค์คลาวด์ หรือส่งออกข้อมูลสำรองเป็นประจำ';

  @override
  String get moreUpgradeToPremium => 'อัปเกรดเป็น Premium';

  @override
  String get moreUser => 'คุณ';

  @override
  String get statsTitle => 'สถิติ';

  @override
  String get statsWeek => 'สัปดาห์';

  @override
  String get statsMonth => 'เดือน';

  @override
  String get statsYear => 'ปี';

  @override
  String get statsSpending => 'รายจ่าย';

  @override
  String get statsIncome => 'รายรับ';

  @override
  String get statsCategories => 'หมวดหมู่';

  @override
  String get statsSpent => 'ใช้ไป';

  @override
  String get statsEarned => 'ได้รับ';

  @override
  String get statsNet => 'สุทธิ';

  @override
  String get statsThisMonth => 'เดือนนี้';

  @override
  String statsVsLastMonth(String change) {
    return '$change เทียบกับเดือนที่แล้ว';
  }

  @override
  String get statsInsightsSub => 'สรุป แนวโน้ม และเคล็ดลับของเดือนนี้';

  @override
  String get statsAskCoach => 'ถามโค้ช AI เรื่องนี้';

  @override
  String statsOverBy(String amount) {
    return 'เกิน $amount';
  }

  @override
  String statsRemaining(String percent) {
    return 'เหลือ $percent%';
  }

  @override
  String get activityAll => 'ทั้งหมด';

  @override
  String get activitySpent => 'ใช้ไป';

  @override
  String get activityEarned => 'ได้รับ';

  @override
  String get activityTransfers => 'โอน';

  @override
  String activitySoFar(String month) {
    return '$month จนถึงตอนนี้';
  }

  @override
  String activityNet(String amount) {
    return 'สุทธิ $amount';
  }

  @override
  String activitySearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พบ $count รายการจากทุกเดือน',
      one: 'พบ 1 รายการจากทุกเดือน',
    );
    return '$_temp0';
  }

  @override
  String get statsPeriodLast7Days => '7 วันล่าสุด';

  @override
  String get statsPeriodThisMonth => 'เดือนนี้';

  @override
  String get statsPeriodThisYear => 'ปีนี้';

  @override
  String statsCategoryCount(String period, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$period · $_temp0';
  }

  @override
  String activitySearchNothingTitle(String query) {
    return 'ไม่พบ “$query”';
  }

  @override
  String get activitySearchNothingBody =>
      'ค้นหาทุกเดือนแล้ว ลองใช้คำน้อยลง สะกดแบบอื่น หรือล้างตัวกรอง';

  @override
  String get activityIn => 'เข้า';

  @override
  String get activityOut => 'ออก';

  @override
  String get activityToday => 'วันนี้';

  @override
  String get activityYesterday => 'เมื่อวาน';

  @override
  String get activityTomorrow => 'พรุ่งนี้';

  @override
  String get activityEmptyFutureTitle => 'ไม่มีรายการที่วางแผนไว้';

  @override
  String activityEmptyFutureBody(String month) {
    return 'เพิ่มรายการล่วงหน้าของ $month';
  }

  @override
  String get activityEmptyNowTitle => 'ยังไม่มีรายการ';

  @override
  String get activityEmptyNowBody => 'เริ่มบันทึกรายจ่ายของเดือนนี้เลย';

  @override
  String get activityEmptyPastTitle => 'ไม่พบรายการ';

  @override
  String activityEmptyPastBody(String month) {
    return 'ไม่มีรายการใน $month';
  }

  @override
  String activityDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการแล้ว',
      one: 'ลบ 1 รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String activityMovedToCategory(int count, String name) {
    return 'ย้าย $count รายการไป $name แล้ว';
  }

  @override
  String get activityMixedCurrencies =>
      'รายการเหล่านี้อยู่คนละสกุลเงิน จึงย้ายไปบัญชีเดียวกันไม่ได้ เลือกเฉพาะรายการที่เป็นสกุลเงินเดียวกัน';

  @override
  String activityMovedPartial(int count) {
    return 'ย้าย $count รายการแล้ว ส่วนรายการโอนยังอยู่ที่เดิม';
  }

  @override
  String activityMoved(int count) {
    return 'ย้าย $count รายการไปบัญชีอื่นแล้ว';
  }

  @override
  String activityRedated(int count) {
    return 'เปลี่ยนวันที่ $count รายการแล้ว';
  }

  @override
  String get activityNothingToPay => 'ไม่มีรายการที่รอจ่าย';

  @override
  String activityMarkedPaid(int count) {
    return 'ทำเครื่องหมายว่าจ่ายแล้ว $count รายการ';
  }

  @override
  String activityCopiedPartial(int count) {
    return 'คัดลอก $count รายการแล้ว รายการโอนคัดลอกแยกเดี่ยวๆ ไม่ได้';
  }

  @override
  String activityCopied(int count) {
    return 'คัดลอก $count รายการแล้ว';
  }

  @override
  String get activityDeleteOneBody =>
      'รายการนี้จะถูกลบออก และยอดคงเหลือจะคำนวณใหม่';

  @override
  String get activitySearch => 'ค้นหา';

  @override
  String get addNewExpense => 'รายจ่ายใหม่';

  @override
  String get addNewIncome => 'รายรับใหม่';

  @override
  String get addNewTransfer => 'โอนเงินใหม่';

  @override
  String get addEditTitle => 'แก้ไขรายการ';

  @override
  String get addAmount => 'จำนวนเงิน';

  @override
  String get addCategory => 'หมวดหมู่';

  @override
  String get addMore => 'เพิ่มเติม';

  @override
  String get addWallet => 'กระเป๋า';

  @override
  String addChangeDate(String date) {
    return 'เปลี่ยนวันที่ $date';
  }

  @override
  String addChangeTime(String time) {
    return 'เปลี่ยนเวลา $time';
  }

  @override
  String get addSwapAccounts => 'สลับสองบัญชี';

  @override
  String get notifCheckTitle => 'ตรวจการแจ้งเตือน';

  @override
  String get notifAllowed => 'อนุญาตการแจ้งเตือนแล้ว';

  @override
  String get notifAllowedHint => 'การเตือนส่งถึงเครื่องนี้ได้';

  @override
  String get notifBlocked => 'การแจ้งเตือนปิดอยู่';

  @override
  String get notifBlockedHint =>
      'แตะเพื่ออนุญาต ไม่อย่างนั้นจะไม่มีอะไรส่งถึงคุณ';

  @override
  String get notifSendTest => 'ส่งการแจ้งเตือนทดสอบ';

  @override
  String get notifSendTestHint => 'ส่งจากเซิร์ฟเวอร์ของเรา เหมือนการเตือนจริง';

  @override
  String get notifSending => 'กำลังส่ง…';

  @override
  String get notifTestSent =>
      'ส่งแล้ว จะแสดงในไม่กี่วินาที และอยู่ในกล่องแจ้งเตือนด้วย';

  @override
  String notifTestFailed(String reason) {
    return 'ส่งไม่ได้: $reason';
  }

  @override
  String get notifTestOffline => 'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้';

  @override
  String get notifDailyPrimerBody =>
      'The Accountant จะเตือนเบาๆ ทุกวันให้บันทึกรายจ่าย ตามเวลาที่คุณเลือก ต้องได้รับอนุญาตให้แสดงการแจ้งเตือนก่อน';

  @override
  String get notifPrimerShow => 'แสดงการแจ้งเตือน';

  @override
  String get notifPrimerTime => 'มาตรงเวลาที่คุณเลือก';

  @override
  String get notifPrimerOff => 'ปิดได้ทุกเมื่อ';

  @override
  String get notifPrimerAllow => 'อนุญาต';

  @override
  String get cardBillsTitle => 'บิลบัตรเครดิต';

  @override
  String get cardBillsSubtitle => 'ใบแจ้งยอดบัตร วันครบกำหนด และการเตือน';

  @override
  String get cardBillsEmptyTitle => 'ยังไม่มีบัตรเครดิต';

  @override
  String get cardBillsEmptyBody =>
      'เพิ่มบัญชีประเภทบัตรเครดิต ตั้งวันตัดรอบและวันครบกำหนด แล้วบิลจะแสดงที่นี่';

  @override
  String get cardBillsAddCard => 'เพิ่มบัตร';

  @override
  String get cardStatementDay => 'วันตัดรอบบิล';

  @override
  String get cardStatementDayHint =>
      'วันที่ออกบิลของทุกเดือน ทุกรายการจนถึงสิ้นวันนั้นจะอยู่ในบิล';

  @override
  String get cardDueDay => 'วันครบกำหนดชำระ';

  @override
  String get cardDueDayHint =>
      'วันสุดท้ายที่ต้องจ่ายบิล คือวันที่นี้ที่มาถึงครั้งแรกหลังวันตัดรอบ';

  @override
  String get cardRemindTitle => 'เตือนฉัน';

  @override
  String get cardRemindHint =>
      'เตือนก่อนครบกำหนดถ้ายังจ่ายบิลไม่หมด ส่งประมาณ 9 โมงเช้า';

  @override
  String get cardRemindOff => 'ปิด';

  @override
  String cardRemindDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ล่วงหน้า $days วัน',
      one: 'ล่วงหน้า 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String get cardNotSet => 'ยังไม่ตั้ง';

  @override
  String cardDayOfMonth(int day) {
    return 'วันที่ $day';
  }

  @override
  String get cardSetUpBody =>
      'ตั้งวันตัดรอบและวันครบกำหนด เพื่อดูบิลของบัตรนี้และรับการเตือนก่อนครบกำหนด';

  @override
  String get cardSetUp => 'ตั้งวันที่';

  @override
  String cardDueBy(String date) {
    return 'เหลือจ่ายภายใน $date';
  }

  @override
  String get cardLeftToPay => 'เหลือจ่าย';

  @override
  String cardStatementClosed(String date) {
    return 'ใบแจ้งยอดวันที่ $date';
  }

  @override
  String get cardPaidSince => 'จ่ายหลังจากนั้น';

  @override
  String cardThisCycle(String date) {
    return 'ใช้หลังจากนั้น ตัดรอบถัดไป $date';
  }

  @override
  String cardPaymentTitle(String card) {
    return 'จ่ายบิล $card';
  }

  @override
  String get cardEdit => 'แก้ไขบัตร';

  @override
  String get cardEarlierStatements => 'ใบแจ้งยอดก่อนหน้า';

  @override
  String get cardPaidShort => 'จ่ายแล้ว';

  @override
  String cardUnpaidShort(String amount) {
    return 'ค้าง $amount';
  }

  @override
  String get cardStatusNotSetUp => 'ยังไม่ตั้งวันที่';

  @override
  String get cardStatusNothingDue => 'ไม่มียอดต้องจ่าย';

  @override
  String get cardStatusPaid => 'จ่ายแล้ว';

  @override
  String cardStatusDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ครบกำหนดในอีก $days วัน',
      one: 'ครบกำหนดพรุ่งนี้',
    );
    return '$_temp0';
  }

  @override
  String get cardStatusDueToday => 'ครบกำหนดวันนี้';

  @override
  String get cardStatusOverdue => 'เกินกำหนด';

  @override
  String cardPaidOf(String paid, String owed) {
    return 'จ่ายแล้ว $paid จาก $owed';
  }

  @override
  String get cardPayBill => 'จ่ายบิล';

  @override
  String cardPayTitle(String card) {
    return 'จ่าย $card';
  }

  @override
  String get cardPayHint =>
      'จ่ายทั้งหมดหรือบางส่วนก็ได้ ยอดที่จ่ายจะนับเข้าบิลนี้ ส่วนที่เหลือยังต้องจ่ายต่อ';

  @override
  String cardPayFull(String amount) {
    return 'จ่ายเต็มจำนวน $amount';
  }

  @override
  String get cardPayFullHint => 'ยอดที่เหลือทั้งหมดของบิลนี้';

  @override
  String get cardPayOther => 'จ่ายยอดอื่น';

  @override
  String get cardPayOtherHint => 'จ่ายบางส่วน หรือมากกว่ายอดบิล';

  @override
  String get addNoteHint => 'เพิ่มโน้ต';

  @override
  String get addRepeatMonthly => 'ทำซ้ำทุกเดือน';

  @override
  String get addMoreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get addMoreOptionsHint =>
      'ทำซ้ำ เงินยืม หารบิล วิธีชำระเงิน งบ เป้าหมาย';

  @override
  String get addForeign => 'สกุลเงินอื่น';

  @override
  String get addForeignHint => 'เงินที่รับหรือจ่ายเป็นดอลลาร์หรือสกุลเงินอื่น';

  @override
  String get addForeignIntro =>
      'จำนวนด้านบนคือยอดที่เข้าบัญชีนี้ ใส่ยอดเดิมในสกุลเงินอื่นที่นี่';

  @override
  String get addForeignCurrency => 'สกุลเงิน';

  @override
  String addForeignAmount(String currency) {
    return 'จำนวนเงินเป็น $currency';
  }

  @override
  String get addForeignFee => 'ค่าธรรมเนียมที่คิดแยก';

  @override
  String get addForeignFeeHelp =>
      'เว้นว่างไว้ถ้าไม่มี หรือถูกหักไปก่อนเงินเข้า';

  @override
  String get addForeignFeeAccount => 'หักค่าธรรมเนียมจาก';

  @override
  String get addForeignRemove => 'เอาออก';

  @override
  String get txnConversion => 'การแปลงสกุลเงิน';

  @override
  String txnRateLine(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String txnFeeLine(String amount) {
    return 'ค่าธรรมเนียม $amount';
  }

  @override
  String get addScanReceipt => 'สแกนใบเสร็จ';

  @override
  String get addDelete => 'ลบรายการ';

  @override
  String get addTypeExpense => 'รายจ่าย';

  @override
  String get addTypeIncome => 'รายรับ';

  @override
  String get addTypeTransfer => 'โอน';

  @override
  String get gatePremium => 'Premium';

  @override
  String get gateUnlock => 'ปลดล็อกด้วย Premium';

  @override
  String get gateFootnote => 'ตลอดชีพหรือแบบสมาชิก · กู้คืนได้ทุกเมื่อ';

  @override
  String get aiCoachTitle => 'รู้จักโค้ชการเงินของคุณ';

  @override
  String get aiCoachBody =>
      'ถามด้วยภาษาง่ายๆ รับคำตอบ คำแนะนำ และแผนจากการใช้จ่ายจริงของคุณ';

  @override
  String get aiAssistantTitle => 'ผู้ช่วย AI';

  @override
  String get aiAskAnything => 'ถามเรื่องเงินของคุณ…';

  @override
  String get aiSend => 'ส่ง';

  @override
  String get aiCopy => 'คัดลอก';

  @override
  String get aiCopied => 'คัดลอกแล้ว';

  @override
  String get aiRetry => 'ลองใหม่';

  @override
  String get aiDismiss => 'ปิด';

  @override
  String get aiTyping => 'โค้ชกำลังพิมพ์';

  @override
  String aiStarterCategory(String category) {
    return 'เงินค่า$categoryหายไปไหนหมด';
  }

  @override
  String get aiStarterBudgets => 'งบของฉันยังเป็นไปตามแผนไหม';

  @override
  String get aiStarterUpcoming => 'มีบิลอะไรกำลังจะถึงบ้าง';

  @override
  String get aiStarterAnalyze => 'วิเคราะห์การใช้จ่ายช่วงนี้ให้หน่อย';

  @override
  String get aiStarterBudgetTips => 'ขอเคล็ดลับจัดงบให้ดีขึ้น';

  @override
  String get aiStarterSave => 'ทำยังไงถึงจะเก็บเงินได้มากขึ้น';

  @override
  String aiDeleteChatBody(String title) {
    return '“$title” จะถูกลบถาวร';
  }

  @override
  String get aiJustNow => 'เมื่อกี้';

  @override
  String get aiErrorTitle => 'โค้ชตอบไม่ได้';

  @override
  String get paywallActiveTagline => 'ขอบคุณที่สนับสนุนเรา!';

  @override
  String get paywallProcessing => 'กำลังดำเนินการ…';

  @override
  String paywallTriggered(String feature) {
    return '$feature เป็นฟีเจอร์ Premium';
  }

  @override
  String paywallDaysRemaining(int days) {
    return 'เหลืออีก $days วัน';
  }

  @override
  String get paywallFeatSync => 'ซิงค์คลาวด์';

  @override
  String get paywallFeatSyncSub => 'ทุกอุปกรณ์';

  @override
  String get paywallFeatAi => 'ผู้ช่วย AI';

  @override
  String get paywallFeatAiSub => 'ไม่จำกัด ไม่มีโฆษณา';

  @override
  String get paywallFeatOcr => 'สแกนใบเสร็จ';

  @override
  String get paywallFeatOcrSub => 'OCR ด้วย AI';

  @override
  String get paywallFeatInsights => 'เจาะลึกการใช้จ่าย';

  @override
  String get paywallFeatInsightsSub => 'แนวโน้มรายเดือน';

  @override
  String get paywallFeatThemes => '5 ธีม';

  @override
  String get paywallFeatThemesSub => 'พิเศษเฉพาะคุณ';

  @override
  String get paywallFeatPdf => 'รายงาน PDF';

  @override
  String get paywallFeatPdfSub => 'CSV ยังฟรี';

  @override
  String get paywallFeatUnlimited => 'ไม่จำกัด';

  @override
  String get paywallFeatUnlimitedSub => 'กระเป๋าเงิน งบ';

  @override
  String get paywallFeatSupport => 'ช่วยเหลือก่อนใคร';

  @override
  String get paywallFeatSupportSub => 'ตอบเร็วกว่า';

  @override
  String get paywallPerMonth => '/เดือน';

  @override
  String get paywallPerYear => '/ปี';

  @override
  String get paywallOnce => 'ครั้งเดียว';

  @override
  String get paywallMonthlyDesc => 'เรียกเก็บรายเดือน';

  @override
  String get paywallYearlyDesc => 'เรียกเก็บรายปี';

  @override
  String paywallTrial(String trial, String rest) {
    return 'ฟรี $trial จากนั้น $rest';
  }

  @override
  String get paywallCtaLifetime => 'รับสิทธิ์ตลอดชีพ';

  @override
  String get paywallCtaYearly => 'เริ่มแพ็กเกจรายปี';

  @override
  String get paywallCtaMonthly => 'เริ่มแพ็กเกจรายเดือน';

  @override
  String get paywallFootLifetime => 'จ่ายครั้งเดียว · ไม่ต้องสมัครสมาชิก';

  @override
  String get paywallFootSubscription =>
      'ต่ออายุอัตโนมัติ · ยกเลิกในสโตร์ได้ทุกเมื่อ';

  @override
  String get paywallTerms =>
      'การสมัครสมาชิกจะเรียกเก็บผ่านบัญชี App Store หรือ Google Play ของคุณ และต่ออายุอัตโนมัติ เว้นแต่จะยกเลิกอย่างน้อย 24 ชั่วโมงก่อนสิ้นสุดรอบปัจจุบัน';

  @override
  String get paywallIapUnavailable =>
      'ซื้อในแอปบนเครื่องนี้ไม่ได้ ตรวจสอบว่าติดตั้ง Google Play Services แล้ว และดาวน์โหลดแอปจาก Play Store';

  @override
  String get paywallLoadingPlans => 'กำลังโหลดแพ็กเกจ…';

  @override
  String get paywallPlansFailed =>
      'โหลดแพ็กเกจไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get paywallTryAgain => 'ลองอีกครั้ง';

  @override
  String get paywallRestored => 'กู้คืนการซื้อแล้ว';

  @override
  String get paywallPurchased => 'ยินดีต้อนรับสู่ Premium!';

  @override
  String get paywallLifetimeNever => 'สิทธิ์ตลอดชีพไม่มีวันหมดอายุ';

  @override
  String get helpSearchQuestions => 'ค้นหาคำถาม';

  @override
  String get helpStepWallets => 'เพิ่มกระเป๋าเงิน';

  @override
  String get helpStepCategories => 'เลือกหมวดหมู่';

  @override
  String get helpStepTrack => 'บันทึกทุกวัน';

  @override
  String get splashTagline => 'เรื่องเงิน สดใสขึ้น';

  @override
  String get introStep1 => 'กำลังนับเหรียญ…';

  @override
  String get introStep2 => 'กำลังปลุกกระเป๋าเงิน…';

  @override
  String get introStep3 => 'กำลังขัดกราฟให้เงา…';

  @override
  String get introStep4 => 'ใกล้เสร็จแล้ว…';

  @override
  String get introTipLabel => 'เคล็ดลับการเงิน';

  @override
  String get introTip1 =>
      'ออมก่อนใช้: ย้ายเงินเก็บออกตั้งแต่วันที่เงินเดือนเข้า';

  @override
  String get introTip2 =>
      'รายจ่ายเล็กๆ รวมกันก็เยอะ แค่จดไว้ก็ชนะไปครึ่งทางแล้ว';

  @override
  String get introTip3 =>
      'เงินสำรอง 3 เดือน เปลี่ยนเรื่องฉุกเฉินให้เป็นแค่เรื่องกวนใจ';

  @override
  String get introTip4 => 'เช็กค่าสมาชิกทุกเดือน อันไหนไม่ได้ใช้ก็ยกเลิก';

  @override
  String get introTip5 => 'กำหนดหน้าที่ให้เงินทุกบาทก่อนเริ่มเดือนใหม่';

  @override
  String get introTip6 => 'รอ 24 ชั่วโมงก่อนซื้อของที่ไม่ได้วางแผนไว้';

  @override
  String get introTip7 =>
      'งบประมาณไม่ใช่ข้อห้าม แต่คือการอนุญาตให้ใช้กับสิ่งที่สำคัญ';

  @override
  String get introTip8 => 'ฉลองความสำเร็จเล็กๆ ทุกเป้าหมายเริ่มจากเงินก้อนแรก';

  @override
  String get adConfirmTitleAiCall => 'รับสิทธิ์ถาม AI เพิ่ม 1 ครั้ง';

  @override
  String get adConfirmTitleTheme => 'ลองธีม Premium 24 ชั่วโมง';

  @override
  String get adConfirmTitlePdf => 'ส่งออกรายงาน PDF 1 ฉบับ';

  @override
  String get adConfirmBodyAiCall =>
      'คุณใช้สิทธิ์ AI ฟรีของเดือนนี้ครบแล้ว ดูโฆษณาสั้นๆ แล้วรับเพิ่มอีก 1 ครั้ง';

  @override
  String get adConfirmBodyTheme =>
      'ดูโฆษณาสั้นๆ แล้วใช้ธีม Premium ได้ทุกธีมตลอด 24 ชั่วโมง';

  @override
  String get adConfirmBodyPdf => 'ดูโฆษณาสั้นๆ เพื่อส่งออกรายงาน PDF 1 ฉบับ';

  @override
  String get adConfirmWarning => 'กำลังจะเล่นโฆษณา ดำเนินการต่อไหม';

  @override
  String adConfirmLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เดือนนี้ดูโฆษณาได้อีก $count ครั้ง',
      one: 'เดือนนี้ดูโฆษณาได้อีก 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get adPremiumPitch =>
      'สมาชิก Premium ใช้ AI ได้ไม่จำกัด ครบทุกธีม พร้อมรายงาน PDF โดยไม่มีโฆษณาเลย';

  @override
  String get adWatch => 'ดูโฆษณา';

  @override
  String get adGetPremium => 'สมัคร Premium';

  @override
  String get adNotNow => 'ไว้ทีหลัง';

  @override
  String get adLoading => 'กำลังโหลดโฆษณา…';

  @override
  String get adVerifying => 'กำลังยืนยันสิทธิ์ของคุณ…';

  @override
  String get adUnavailable => 'ตอนนี้ยังไม่มีโฆษณา ลองใหม่อีกสักครู่';

  @override
  String get adSkipped => 'ปิดโฆษณาก่อนจบ จึงยังไม่ได้ปลดล็อก';

  @override
  String get adRewardAiCall => 'เรียบร้อย! คุณได้สิทธิ์ถาม AI เพิ่ม 1 ครั้ง';

  @override
  String get adRewardTheme => 'ปลดล็อกธีม Premium 24 ชั่วโมงแล้ว';

  @override
  String get adRewardPdf => 'ปลดล็อกการส่งออก PDF 1 ฉบับแล้ว';

  @override
  String get adMonthlyCapReached =>
      'ดูโฆษณาครบของเดือนนี้แล้ว สิทธิ์ฟรีจะกลับมาวันที่ 1 หรือสมัคร Premium เพื่อใช้แบบไม่จำกัด';

  @override
  String get adRewardPending => 'ขอบคุณ! สิทธิ์ของคุณจะแสดงในอีกสักครู่';

  @override
  String aiQuotaLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เดือนนี้เหลือสิทธิ์ AI ฟรี $count ครั้ง',
      one: 'เดือนนี้เหลือสิทธิ์ AI ฟรี 1 ครั้ง',
      zero: 'เดือนนี้ใช้สิทธิ์ AI ฟรีหมดแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get aiQuotaPremiumUnlimited => 'Premium: ไม่จำกัด';

  @override
  String get aiToolSearching => 'กำลังค้นหารายการ…';

  @override
  String get aiToolSummarizing => 'กำลังรวมตัวเลข…';

  @override
  String get aiToolAccounts => 'กำลังดูบัญชี…';

  @override
  String get aiToolCategories => 'กำลังดูหมวดหมู่…';

  @override
  String get aiToolCards => 'กำลังดูบิลบัตร…';

  @override
  String get aiToolPlans => 'กำลังดู EMI และเงินออม…';

  @override
  String get aiToolSaving => 'กำลังบันทึก…';

  @override
  String get aiActionAddTitle => 'เพิ่มรายการนี้ไหม';

  @override
  String get aiActionUpdateTitle => 'แก้ไขรายการนี้ไหม';

  @override
  String get aiActionDeleteTitle => 'ลบรายการนี้ไหม';

  @override
  String get aiActionPayCardTitle => 'จ่ายบิลบัตร';

  @override
  String get aiActionCardSettingsTitle => 'เปลี่ยนวันที่ของบัตร';

  @override
  String get aiActionCreatePlanTitle => 'เริ่มแผน';

  @override
  String get aiActionPayPlanTitle => 'บันทึกการจ่ายตามแผน';

  @override
  String get aiActionClosePlanTitle => 'จบแผนก่อนกำหนด';

  @override
  String get aiActionUpdatePlanTitle => 'แก้ไขแผน';

  @override
  String get aiActionCreateInvestmentTitle => 'เพิ่มการลงทุน';

  @override
  String get aiActionTradeInvestmentTitle => 'บันทึกการซื้อขาย';

  @override
  String get aiActionUpdateInvestmentTitle => 'อัปเดตราคา';

  @override
  String get aiActionConfirm => 'ยืนยัน';

  @override
  String get aiActionClosePlan => 'จบแผน';

  @override
  String get aiActionFrom => 'จาก';

  @override
  String get aiActionTo => 'ถึง';

  @override
  String get aiActionBill => 'บิล';

  @override
  String get aiActionLeftAfter => 'เหลือหลังจ่าย';

  @override
  String get aiActionRemindDays => 'เตือนล่วงหน้า (วัน)';

  @override
  String get aiActionPay => 'จ่าย';

  @override
  String get plansTitle => 'EMI เงินกู้ และเงินออม';

  @override
  String get investmentsTitle => 'การลงทุน';

  @override
  String get investmentsSubtitle => 'กองทุนรวม หุ้น และ SIP ตามราคาล่าสุด';

  @override
  String get forecastTitle => 'คาดการณ์กระแสเงินสด';

  @override
  String get forecastSubtitle =>
      'ดูว่าเงินสดและเงินในธนาคารจะไปทางไหน และวันไหนอาจไม่พอ';

  @override
  String forecastRangeDays(int days) {
    return '$days วัน';
  }

  @override
  String get forecastNow => 'เงินสดและธนาคารตอนนี้';

  @override
  String get forecastMoneyIn => 'จะเข้า';

  @override
  String get forecastMoneyOut => 'จะออก';

  @override
  String get forecastLowest => 'ต่ำสุด';

  @override
  String forecastLowestOn(String date) {
    return 'วันที่ $date';
  }

  @override
  String get forecastChartTitle => 'ยอดที่คาดไว้';

  @override
  String forecastShortfallTitle(String date, String amount) {
    return 'วันที่ $date เงินจะขาด $amount';
  }

  @override
  String get forecastShortfallCause => 'เงินที่ต้องออกวันนั้น:';

  @override
  String get forecastAlreadyShort => 'เงินสดและบัญชีธนาคารของคุณติดลบอยู่แล้ว';

  @override
  String forecastAllCoveredTitle(int days) {
    return 'เงินพอใช้ตลอด $days วันข้างหน้า';
  }

  @override
  String get forecastAllCoveredBody =>
      'เงินสดและเงินในธนาคารพอสำหรับรายการที่ตั้งไว้';

  @override
  String get forecastScheduledOnly =>
      'นับเฉพาะรายการที่กำหนดไว้: แผน บิลบัตร ค่าสมาชิก รายการประจำและที่จะถึง และเงินยืมที่มีวันครบกำหนด ไม่รวมค่าใช้จ่ายทั่วไปในแต่ละวัน';

  @override
  String get forecastEventsTitle => 'กำลังจะถึง';

  @override
  String forecastDayBalance(String amount) {
    return 'คงเหลือ $amount';
  }

  @override
  String get forecastEmptyTitle => 'ไม่มีรายการที่กำหนดไว้';

  @override
  String get forecastEmptyBody =>
      'แผน บิลบัตร ค่าสมาชิก และรายการที่จะถึงในช่วงนี้จะแสดงที่นี่';

  @override
  String get forecastOverdue => 'เกินกำหนด';

  @override
  String get forecastExpected => 'คาดว่าจะได้';

  @override
  String get forecastEventWhen => 'เมื่อไร';

  @override
  String get forecastEventKind => 'ประเภท';

  @override
  String get forecastEventAccount => 'บัญชี';

  @override
  String get forecastEventOpen => 'เปิดดู';

  @override
  String get forecastEventOverdueNote =>
      'เลยวันกำหนดแล้วแต่ยังค้างอยู่ จึงนับว่าครบกำหนดวันนี้';

  @override
  String get forecastKindInstallment => 'งวด';

  @override
  String get forecastKindPremium => 'เบี้ยประกัน';

  @override
  String get forecastKindDeposit => 'เงินฝาก';

  @override
  String get forecastKindSipBuy => 'ซื้อผ่าน SIP';

  @override
  String get forecastKindProfit => 'ผลตอบแทน';

  @override
  String get forecastKindMaturity => 'ครบกำหนดรับเงิน';

  @override
  String get forecastKindCardBill => 'บิลบัตร';

  @override
  String get forecastKindCardBillNext => 'บิลบัตรรอบหน้า จนถึงตอนนี้';

  @override
  String get forecastKindSubscription => 'ค่าสมาชิก';

  @override
  String get forecastKindRecurringBill => 'รายจ่ายประจำ';

  @override
  String get forecastKindRecurringIncome => 'รายรับประจำ';

  @override
  String get forecastKindUpcoming => 'ที่จะถึง';

  @override
  String get forecastKindBorrowed => 'เงินยืมที่ต้องคืน';

  @override
  String get forecastKindLent => 'ให้ยืม ถึงกำหนดคืน';

  @override
  String forecastHomeWarning(String date, String amount) {
    return 'เงินอาจขาด $amount ในวันที่ $date';
  }

  @override
  String get forecastHomeWarningBody => 'ดูว่ามีอะไรกำลังจะถึง';

  @override
  String get forecastDismiss => 'ปิด';

  @override
  String forecastNotifTitle(String day) {
    return 'เงินอาจไม่พอ $day';
  }

  @override
  String get settingsBillReminders => 'เตือนบิลและงวดผ่อน';

  @override
  String get settingsBillRemindersSub =>
      'บิลบัตรที่ครบกำหนด และงวด EMI หรือเงินออมที่กำลังจะถึง';

  @override
  String get settingsBillRemindersNote =>
      'แอปคำนวณบิลบัตรและงวดของแผนในโทรศัพท์ของคุณ ยอดเงินจึงเป็นส่วนตัว ถ้าไม่ได้เปิดแอปหลายวัน การเตือนอาจมาช้าหรือพลาดไปได้';

  @override
  String get forecastNotifNowTitle => 'วันนี้เงินไม่พอ';

  @override
  String forecastNotifNowBody(String amount) {
    return 'ยอดที่ต้องจ่ายตอนนี้มากกว่าเงินในบัญชีอยู่ $amount แตะเพื่อดูว่ามีอะไรกำลังจะถึง';
  }

  @override
  String forecastNotifBody(String amount) {
    return 'รายการที่กำหนดไว้จะทำให้เงินขาด $amount แตะเพื่อดูว่ามีอะไรกำลังจะถึง';
  }

  @override
  String get investmentsEmptyTitle => 'ยังไม่มีการลงทุน';

  @override
  String get investmentsEmptyBody =>
      'ติดตามกองทุนรวม หุ้น หรือทอง ทั้งราคาที่ซื้อ มูลค่าตอนนี้ และกำไร';

  @override
  String get investmentsSold => 'ขายแล้ว';

  @override
  String get investmentsWorth => 'มูลค่าตอนนี้';

  @override
  String get investmentNew => 'การลงทุนใหม่';

  @override
  String get investmentNewHint =>
      'หน่วยลงทุน หุ้นบริษัท หรืออะไรก็ตามที่ซื้อเป็นหน่วย เช่น ทองเป็นกรัม';

  @override
  String get investmentKindFund => 'กองทุน';

  @override
  String get investmentKindStock => 'หุ้น';

  @override
  String get investmentKindOther => 'อื่นๆ';

  @override
  String get investmentNameHintFund => 'เช่น กองทุนตราสารหนี้';

  @override
  String get investmentNameHintStock => 'เช่น ปตท.';

  @override
  String get investmentNameHintOther => 'เช่น ทองคำแท่ง 96.5%';

  @override
  String get investmentSymbol => 'สัญลักษณ์หรือรหัส (ไม่บังคับ)';

  @override
  String get investmentFirstBuy => 'ที่คุณซื้อ';

  @override
  String get investmentFirstBuyHint =>
      'เว้นจำนวนเงินว่างไว้ ถ้าจะเพิ่มโดยยังไม่ซื้อ';

  @override
  String get investmentPaid => 'จ่ายไป';

  @override
  String get investmentReceived => 'ได้รับ';

  @override
  String get investmentPaidInto => 'เข้าบัญชี';

  @override
  String get investmentFee => 'ค่าธรรมเนียมหรือค่านายหน้า';

  @override
  String get investmentUnits => 'หน่วย';

  @override
  String get investmentUnitsSold => 'หน่วยที่ขาย';

  @override
  String investmentUnitsShort(String units) {
    return '$units หน่วย';
  }

  @override
  String investmentPerUnit(String price) {
    return 'หน่วยละ $price';
  }

  @override
  String get investmentNeedUnits => 'ใส่จำนวนหน่วยที่ซื้อ';

  @override
  String get investmentSave => 'เพิ่มการลงทุน';

  @override
  String get investmentAdded => 'เพิ่มการลงทุนแล้ว';

  @override
  String get investmentGone => 'การลงทุนนี้ถูกลบแล้ว';

  @override
  String get netWorthSubtitle =>
      'ทุกอย่างที่คุณมี หักด้วยหนี้สิน และการเปลี่ยนแปลงที่ผ่านมา';

  @override
  String get netWorthToday => 'ทรัพย์สินสุทธิของคุณ';

  @override
  String netWorthSinceLastMonth(String amount) {
    return '$amount จากเดือนที่แล้ว';
  }

  @override
  String get netWorthBreakdown => 'ประกอบด้วยอะไรบ้าง';

  @override
  String get netWorthCash => 'เงินสดและธนาคาร';

  @override
  String get netWorthCards => 'บัตรเครดิต';

  @override
  String get netWorthDeposits => 'เงินฝากออมทรัพย์';

  @override
  String get netWorthAssets => 'ทรัพย์สิน';

  @override
  String get netWorthLent => 'ให้คนอื่นยืม';

  @override
  String get netWorthBorrowed => 'ยืมมา';

  @override
  String get netWorthLoansNote =>
      'เงินที่ให้ยืมยังนับเป็นของคุณจนกว่าจะได้คืน ส่วนเงินที่ยืมมาจะถูกหักออกจนกว่าคุณจะคืน';

  @override
  String get netWorthCardsLeftOut =>
      'ไม่ได้นับบัตรเครดิต เปลี่ยนได้ในการตั้งค่า';

  @override
  String get netWorthHistory => 'ณ สิ้นเดือน';

  @override
  String get netWorthSixMonths => '6 เดือน';

  @override
  String get netWorthOneYear => '1 ปี';

  @override
  String get netWorthAllTime => 'ทั้งหมด';

  @override
  String get netWorthHistoryEmpty =>
      'กราฟจะเริ่มเมื่อมีข้อมูลของคุณครบหนึ่งสิ้นเดือน';

  @override
  String get assetNew => 'เพิ่มทรัพย์สิน';

  @override
  String get assetNewHint =>
      'ที่ดิน คอนโด บ้าน รถ ทอง หรืออะไรก็ตามที่คุณเป็นเจ้าของ มูลค่าจะนับรวมในทรัพย์สินสุทธิ';

  @override
  String get assetKind => 'เป็นอะไร';

  @override
  String get assetKindLand => 'ที่ดิน';

  @override
  String get assetKindHome => 'คอนโดหรือบ้าน';

  @override
  String get assetKindCar => 'ยานพาหนะ';

  @override
  String get assetKindGold => 'ทองและเครื่องประดับ';

  @override
  String get assetKindOther => 'อย่างอื่น';

  @override
  String get assetNameHintLand => 'เช่น ที่ดินเชียงใหม่';

  @override
  String get assetNameHintHome => 'เช่น คอนโดลาดพร้าว';

  @override
  String get assetNameHintCar => 'เช่น Toyota Yaris';

  @override
  String get assetNameHintGold => 'เช่น ทองวันแต่งงาน';

  @override
  String get assetNameHintOther => 'เช่น กล้องถ่ายรูป';

  @override
  String get assetWorthNow => 'มูลค่าตอนนี้';

  @override
  String get assetBoughtNow => 'จ่ายเงินซื้อจากบัญชี';

  @override
  String get assetBoughtNowHint => 'ปิด: เป็นของคุณอยู่แล้ว ไม่มีเงินเข้าออก';

  @override
  String get assetSave => 'เพิ่มทรัพย์สิน';

  @override
  String get assetAdded => 'เพิ่มทรัพย์สินแล้ว';

  @override
  String get assetsEmptyTitle => 'ยังไม่มีทรัพย์สิน';

  @override
  String get assetsEmptyBody =>
      'เพิ่มที่ดิน บ้าน รถ หรือทอง เพื่อดูมูลค่าทุกอย่างที่คุณมี';

  @override
  String get assetsSold => 'ขายแล้ว';

  @override
  String assetCostLine(String amount) {
    return 'ซื้อมา $amount';
  }

  @override
  String get assetUpdateValue => 'อัปเดตมูลค่า';

  @override
  String get assetSell => 'ขาย';

  @override
  String get assetDelete => 'เอาออก';

  @override
  String get assetValueUpdated => 'อัปเดตมูลค่าแล้ว';

  @override
  String get assetSold => 'ขายแล้ว และบันทึกเงินที่ได้แล้ว';

  @override
  String assetDeleteTitle(String name) {
    return 'เอา $name ออกไหม';
  }

  @override
  String get assetDeleteBody =>
      'จะไม่ถูกนับอีก แต่ประวัติยังอยู่ในรายการของคุณ';

  @override
  String get assetDeleted => 'เอาทรัพย์สินออกแล้ว';

  @override
  String get aiActionCreateAssetTitle => 'เพิ่มทรัพย์สิน';

  @override
  String get aiActionUpdateAssetTitle => 'อัปเดตมูลค่าทรัพย์สิน';

  @override
  String get aiActionSellAssetTitle => 'ขายทรัพย์สิน';

  @override
  String get investmentWorthNow => 'มูลค่าตอนนี้';

  @override
  String investmentGainLine(String gain) {
    return 'รวม $gain';
  }

  @override
  String get investmentPrice => 'ราคา';

  @override
  String get investmentPutIn => 'ลงไป';

  @override
  String get investmentTakenOut => 'ถอนออก';

  @override
  String get investmentBuy => 'ซื้อ';

  @override
  String get investmentSell => 'ขาย';

  @override
  String investmentBuyTitle(String name) {
    return 'ซื้อ $name';
  }

  @override
  String investmentSellTitle(String name) {
    return 'ขาย $name';
  }

  @override
  String investmentDividendTitle(String name) {
    return 'เงินปันผลจาก $name';
  }

  @override
  String get investmentDividend => 'เงินปันผล';

  @override
  String get investmentRecordDividend => 'บันทึกเงินปันผล';

  @override
  String investmentHeldNow(String units) {
    return 'ถืออยู่ $units หน่วย';
  }

  @override
  String get investmentRecorded => 'บันทึกแล้ว';

  @override
  String get investmentUpdatePrice => 'อัปเดตราคา';

  @override
  String get investmentUpdatePriceHint =>
      'NAV หรือราคาหุ้นวันนี้ ต่อหนึ่งหน่วย';

  @override
  String get investmentPriceUpdated => 'อัปเดตราคาแล้ว';

  @override
  String get investmentStartSip => 'เริ่ม SIP';

  @override
  String get investmentStartSipHint => 'ซื้อเท่ากันทุกเดือนโดยอัตโนมัติ';

  @override
  String get investmentHistory => 'ประวัติ';

  @override
  String investmentBought(String units) {
    return 'ซื้อ $units หน่วย';
  }

  @override
  String investmentSold(String units) {
    return 'ขาย $units หน่วย';
  }

  @override
  String get investmentPriceRose => 'ราคาขึ้น';

  @override
  String get investmentPriceFell => 'ราคาลง';

  @override
  String get investmentUnitsUnknown => 'ยังไม่รู้จำนวนหน่วย แตะเพื่อเพิ่ม';

  @override
  String get investmentCorrectUnits => 'จำนวนหน่วยของรายการนี้';

  @override
  String get investmentCorrectUnitsHint => 'ตามใบแจ้งยอดของกองทุนหรือโบรกเกอร์';

  @override
  String get investmentUnitsCorrected => 'แก้จำนวนหน่วยแล้ว';

  @override
  String get investmentDelete => 'ลบการลงทุนนี้';

  @override
  String investmentDeleteTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get investmentDeleteBody =>
      'รายการซื้อขายยังอยู่ในประวัติ ลบได้เมื่อขายหมดแล้วเท่านั้น';

  @override
  String get investmentDeleted => 'ลบการลงทุนแล้ว';

  @override
  String get plansSubtitle =>
      'EMI เงินกู้ DPS FDR ประกัน พันธบัตร และ SIP จ่ายและรับเงินตรงเวลา';

  @override
  String get planNew => 'เริ่มแผน';

  @override
  String get planNewTitle => 'จะเริ่มอะไรดี';

  @override
  String get plansEmptyTitle => 'ยังไม่มี EMI เงินกู้ หรือเงินออม';

  @override
  String get plansEmptyBody =>
      'ติดตามของที่ผ่อน เงินกู้ DPS หรือ FDR แต่ละงวดจะบันทึกเมื่อถึงวัน และมีเตือนล่วงหน้าทุกงวด';

  @override
  String get plansEnded => 'จบแล้ว';

  @override
  String get planKindEmi => 'EMI';

  @override
  String get planKindLoan => 'เงินกู้';

  @override
  String get planKindDps => 'DPS';

  @override
  String get planKindFdr => 'FDR';

  @override
  String get planKindInsurance => 'ประกัน';

  @override
  String get planKindBond => 'พันธบัตรหรือตราสารออมทรัพย์';

  @override
  String get planKindSip => 'SIP';

  @override
  String get planKindEmiHint =>
      'ของที่ซื้อแบบผ่อน จ่ายด้วยเงินสด บัญชีธนาคาร หรือบัตร';

  @override
  String get planKindLoanHint => 'เงินที่กู้มาแล้วผ่อนคืนเป็นงวดพร้อมดอกเบี้ย';

  @override
  String get planKindDpsHint =>
      'ฝากเท่ากันทุกเดือนตามเวลาที่กำหนด แล้วรับคืนพร้อมผลตอบแทน';

  @override
  String get planKindFdrHint =>
      'ฝากเงินก้อนไว้กับธนาคารตามเวลาที่กำหนด รับผลตอบแทนทุกเดือน ทุกสามเดือน หรือตอนครบกำหนด';

  @override
  String get planKindInsuranceHint =>
      'กรมธรรม์ที่จ่ายเบี้ยทุกเดือน ทุกไตรมาส หรือทุกปี และได้เงินคืนตอนจบถ้ามี';

  @override
  String get planKindBondHint =>
      'พันธบัตรหรือตราสารออมทรัพย์: เงินก้อนเดียวถือหลายปี รับผลตอบแทนหลังหักภาษีทุกเดือน ทุกสามเดือน หรือตอนครบกำหนด';

  @override
  String get planKindSipHint =>
      'ลงทุนในกองทุนหรือหุ้นเท่ากันทุกเดือน ซื้อที่ราคาล่าสุด';

  @override
  String get planWeekly => 'รายสัปดาห์';

  @override
  String get planMonthly => 'รายเดือน';

  @override
  String get planQuarterly => 'รายไตรมาส';

  @override
  String get planHalfYearly => 'ทุกครึ่งปี';

  @override
  String get planYearly => 'รายปี';

  @override
  String get planMonths => 'เดือน';

  @override
  String get planYears => 'ปี';

  @override
  String planFdrLine(String amount, String date) {
    return '$amount ถึง $date';
  }

  @override
  String planSavedLine(String saved, String total) {
    return 'ออมแล้ว $saved จาก $total';
  }

  @override
  String planPaidLine(String paid, String total) {
    return 'จ่ายแล้ว $paid จาก $total';
  }

  @override
  String planNextLine(String amount, String date) {
    return 'ถัดไป: $amount วันที่ $date';
  }

  @override
  String get planStatusCompleted => 'ครบแล้ว';

  @override
  String get planStatusClosed => 'ปิดแล้ว';

  @override
  String get planStatusOverdue => 'เกินกำหนด';

  @override
  String get planStatusRunning => 'กำลังดำเนินอยู่';

  @override
  String planInstallmentsDone(int done, int total) {
    return '$done จาก $total';
  }

  @override
  String get planGone => 'แผนนี้ถูกลบแล้ว';

  @override
  String get planAccount => 'บัญชี';

  @override
  String get planAccountEmi => 'จ่ายจาก';

  @override
  String get planAccountLoan => 'รับเงินเข้าและจ่ายจาก';

  @override
  String get planAccountSaving => 'จากบัญชี';

  @override
  String get planPrice => 'ราคา';

  @override
  String get planBorrowed => 'ยอดเงินกู้';

  @override
  String get planDeposited => 'ยอดเงินฝาก';

  @override
  String get planDeposit => 'ฝากครั้งละ';

  @override
  String get planInstallment => 'งวดละ';

  @override
  String get planWorkedOut => 'คำนวณจากราคา อัตราดอกเบี้ย และระยะเวลา';

  @override
  String get planProgress => 'ทำแล้ว';

  @override
  String get planSavedSoFar => 'ออมแล้ว';

  @override
  String get planPaidSoFar => 'จ่ายแล้ว';

  @override
  String get planLeft => 'เหลือ';

  @override
  String get planTotal => 'รวมทั้งหมด';

  @override
  String get planInterestCharges => 'ดอกเบี้ยและค่าธรรมเนียม';

  @override
  String get planRate => 'อัตรา';

  @override
  String get planRateLabel => 'อัตรา % ต่อปี';

  @override
  String get planRateOptional => 'ไม่บังคับ';

  @override
  String get planPayout => 'จ่ายผลตอบแทน';

  @override
  String get planPayoutMonthly => 'ทุกเดือน';

  @override
  String get planPayoutQuarterly => 'ทุก 3 เดือน';

  @override
  String get planPayoutAtMaturity => 'ตอนครบกำหนด';

  @override
  String get planMaturesOn => 'ครบกำหนดวันที่';

  @override
  String get planMaturity => 'ได้คืนตอนครบกำหนด';

  @override
  String get planEstimated =>
      'ประมาณจากอัตราดอกเบี้ย แตะเพื่อใส่ตัวเลขของธนาคาร';

  @override
  String get planHolding => 'เงินฝากตอนนี้';

  @override
  String get planEnds => 'งวดสุดท้าย';

  @override
  String planTakeMaturity(String amount) {
    return 'รับเงินครบกำหนด $amount';
  }

  @override
  String planRecordProfit(String amount) {
    return 'บันทึกผลตอบแทน $amount';
  }

  @override
  String planPayNow(int number, String amount) {
    return 'จ่ายงวดที่ $number ตอนนี้ $amount';
  }

  @override
  String planPayPremiumNow(int number, String amount) {
    return 'จ่ายเบี้ยงวดที่ $number ตอนนี้ $amount';
  }

  @override
  String planDepositNow(int number, String amount) {
    return 'ฝากงวดที่ $number ตอนนี้ $amount';
  }

  @override
  String get planRecorded => 'บันทึกแล้ว';

  @override
  String get planSaved => 'บันทึกแล้ว';

  @override
  String get planPayOff => 'ปิดยอดก่อนกำหนด';

  @override
  String get planEncash => 'ถอนก่อนกำหนด';

  @override
  String get planSurrender => 'เวนคืนกรมธรรม์';

  @override
  String planSurrenderTitle(String name) {
    return 'เวนคืน $name ไหม';
  }

  @override
  String get planSurrenderBody =>
      'จะไม่ต้องจ่ายเบี้ยอีก เงินที่บริษัทประกันคืนให้จะบันทึกเป็นรายรับ';

  @override
  String get planSurrenderNothing => 'ไม่ได้เงินคืน';

  @override
  String get planSurrenderValue => 'ใส่มูลค่าเวนคืน';

  @override
  String get planSurrenderValueLabel => 'มูลค่าเวนคืน';

  @override
  String get planStopSip => 'หยุด SIP';

  @override
  String planStopSipTitle(String name) {
    return 'หยุด $name ไหม';
  }

  @override
  String get planStopSipBody =>
      'จะไม่ซื้อเพิ่มอีก ส่วนที่ซื้อไปแล้วยังอยู่ในการลงทุน';

  @override
  String get planSipStopped => 'หยุด SIP แล้ว';

  @override
  String get planSave => 'บันทึก';

  @override
  String get planSurrendered => 'เวนคืนกรมธรรม์แล้ว';

  @override
  String planPayOffTitle(String name) {
    return 'ปิดยอด $name ไหม';
  }

  @override
  String get planPayOffHint => 'จ่ายยอดที่เหลือครั้งเดียว แล้วแผนจะจบ';

  @override
  String planPayOffLeft(String amount) {
    return 'จ่ายยอดที่เหลือ $amount';
  }

  @override
  String get planPayOffOther => 'ผู้ให้กู้แจ้งยอดอื่น';

  @override
  String planEncashTitle(String name) {
    return 'ถอน $name ไหม';
  }

  @override
  String get planEncashBody => 'เงินฝากจะกลับเข้าบัญชีเดิม แล้วแผนจะจบ';

  @override
  String get planEncashNoProfit => 'ถอนโดยไม่มีผลตอบแทน';

  @override
  String get planEncashWithProfit => 'ถอนพร้อมผลตอบแทนที่ธนาคารจ่าย';

  @override
  String get planEncashed => 'ถอนแล้ว เงินกลับเข้าบัญชีเรียบร้อย';

  @override
  String get planPaidOff => 'ปิดยอดแล้ว';

  @override
  String get planAutoCollect => 'บันทึกอัตโนมัติ';

  @override
  String get planAutoCollectHint =>
      'ทุกงวด ผลตอบแทน และเงินครบกำหนดจะบันทึกเมื่อถึงวัน';

  @override
  String get planSchedule => 'กำหนดการ';

  @override
  String get planDelete => 'ลบแผนนี้';

  @override
  String planDeleteTitle(String name) {
    return 'ลบ $name ไหม';
  }

  @override
  String get planDeleteBody =>
      'สิ่งที่บันทึกไปแล้วยังอยู่ในรายการของคุณ แต่จะไม่บันทึกหรือเตือนอีก';

  @override
  String get planDeleted => 'ลบแล้ว';

  @override
  String planEventInstallment(int number, int total) {
    return 'งวดที่ $number จาก $total';
  }

  @override
  String planEventPremium(int number, int total) {
    return 'เบี้ยงวดที่ $number จาก $total';
  }

  @override
  String get planEventPayout => 'กรมธรรม์จ่ายเงิน';

  @override
  String planEventProfit(int number) {
    return 'ผลตอบแทน เดือนที่ $number';
  }

  @override
  String get planEventMaturity => 'ครบกำหนดรับเงิน';

  @override
  String get planEventDone => 'เสร็จแล้ว';

  @override
  String get planEventLate => 'เกินกำหนด';

  @override
  String get planEventUpcoming => 'ที่จะถึง';

  @override
  String get planNeedAccount => 'เลือกบัญชีก่อน';

  @override
  String get planCreated =>
      'เริ่มแผนแล้ว งวดที่ครบกำหนดไปแล้วบันทึกให้เรียบร้อย';

  @override
  String planSummaryInstallments(
    int count,
    String installment,
    String total,
    String interest,
  ) {
    return '$count × $installment = $total ในจำนวนนี้เป็นดอกเบี้ยและค่าธรรมเนียม $interest';
  }

  @override
  String planSummaryNoInterest(int count, String installment, String total) {
    return '$count × $installment = $total ไม่มีดอกเบี้ย';
  }

  @override
  String planSummaryDps(String deposited, String maturity, String date) {
    return 'คุณฝาก $deposited และจะได้คืนประมาณ $maturity ในวันที่ $date';
  }

  @override
  String planSummaryFdr(String principal, String maturity, String date) {
    return '$principal จะเพิ่มเป็นประมาณ $maturity ภายใน $date';
  }

  @override
  String planSummaryFdrMonthly(String profit, String principal, String date) {
    return 'ได้ผลตอบแทน $profit ทุกเดือน และได้ $principal คืนในวันที่ $date';
  }

  @override
  String planSummaryInsurance(int count, String premium, String total) {
    return 'เบี้ย $count งวด งวดละ $premium รวม $total';
  }

  @override
  String planSummaryInsurancePayout(
    int count,
    String premium,
    String total,
    String payout,
    String date,
  ) {
    return 'เบี้ย $count งวด งวดละ $premium รวม $total และได้คืน $payout ในวันที่ $date';
  }

  @override
  String planSummaryQuarterly(String profit, String principal, String date) {
    return 'ได้ผลตอบแทน $profit ทุกสามเดือน และได้ $principal คืนในวันที่ $date';
  }

  @override
  String planSummarySip(int count, String amount, String total, String fund) {
    return '$count × $amount ลงใน $fund รวม $total';
  }

  @override
  String planNewKind(String kind) {
    return '$kind ใหม่';
  }

  @override
  String get planName => 'ชื่อ';

  @override
  String get planNameHintEmi => 'เช่น ผ่อนโทรศัพท์';

  @override
  String get planNameHintLoan => 'เช่น เงินกู้ซื้อมอเตอร์ไซค์';

  @override
  String get planNameHintDps => 'เช่น เงินฝากรายเดือน 24 เดือน';

  @override
  String get planNameHintFdr => 'เช่น เงินฝากประจำ 12 เดือน';

  @override
  String get planNameHintInsurance => 'เช่น ประกันชีวิต';

  @override
  String get planNameHintBond => 'เช่น พันธบัตรออมทรัพย์ 5 ปี';

  @override
  String get planNameHintSip => 'เช่น SIP กองทุนรายเดือน';

  @override
  String get planSipFund => 'ซื้อ';

  @override
  String get planSipAmount => 'SIP ครั้งละ';

  @override
  String get planSipNoFund => 'เพิ่มกองทุนหรือหุ้นใน “การลงทุน” ก่อน';

  @override
  String get planProvider => 'ธนาคารหรือบริษัท';

  @override
  String get planReference => 'เลขกรมธรรม์หรือเลขบัญชี';

  @override
  String get planSumAssured => 'ทุนประกัน';

  @override
  String get planPremium => 'เบี้ยประกัน';

  @override
  String get planPremiums => 'เบี้ยประกัน';

  @override
  String get planTaxLabel => 'ภาษีหัก ณ ที่จ่าย %';

  @override
  String get planTax => 'ภาษีหัก ณ ที่จ่าย';

  @override
  String get planFirstPremium => 'เบี้ยงวดแรก';

  @override
  String get planLastPremium => 'เบี้ยงวดสุดท้าย';

  @override
  String get planInsurancePayout => 'ได้คืนตอนครบกำหนด';

  @override
  String get planNone => 'ไม่มี';

  @override
  String get planHowMany => 'กี่งวด';

  @override
  String get planTerm => 'ระยะเวลา';

  @override
  String get planOpenedOn => 'เปิดเมื่อ';

  @override
  String get planFirstDue => 'งวดแรก';

  @override
  String get planCategory => 'หมวดหมู่';

  @override
  String get planCategoryDefault => 'ผ่อนชำระเงินกู้';

  @override
  String get planCategoryInsurance => 'ประกัน';

  @override
  String get planLoanReceived => 'เงินกู้เข้าบัญชีนี้';

  @override
  String get planLoanReceivedHint => 'ปิดถ้าเงินไปถึงผู้ขายโดยตรง';

  @override
  String get planStart => 'เริ่ม';

  @override
  String get aiActionDeleteNote =>
      'รายการจะไปอยู่ใน “ลบล่าสุด” ซึ่งกู้คืนได้ภายใน 30 วัน';

  @override
  String get aiActionAdd => 'เพิ่มเลย';

  @override
  String get aiActionSave => 'บันทึกการแก้ไข';

  @override
  String get aiActionDelete => 'ลบเลย';

  @override
  String get aiActionCancel => 'ไม่ ปล่อยไว้';

  @override
  String get aiActionAmount => 'จำนวนเงิน';

  @override
  String get aiActionKind => 'ประเภท';

  @override
  String get aiActionTitle => 'ชื่อรายการ';

  @override
  String get aiActionCategory => 'หมวดหมู่';

  @override
  String get aiActionAccount => 'บัญชี';

  @override
  String get aiActionDate => 'วันที่';

  @override
  String get aiActionNotes => 'โน้ต';

  @override
  String get aiReport => 'แจ้งปัญหา';

  @override
  String get aiReportWrongAnswer => 'โค้ชตอบผิด';

  @override
  String get aiReportWrongAnswerHint =>
      'ตัวเลขผิด ข้อมูลที่ไม่จริง หรือการแก้ไขที่คุณไม่ได้ขอ';

  @override
  String get aiReportWrongAnswerSubject => 'โค้ชการเงิน: ตอบผิด';

  @override
  String get aiReportBug => 'แจ้งข้อบกพร่อง';

  @override
  String get aiReportBugHint => 'มีบางอย่างเสีย ค้าง หรือไม่โหลด';

  @override
  String get aiReportBugSubject => 'โค้ชการเงิน: แจ้งข้อบกพร่อง';

  @override
  String get aiAboutCoach => 'โค้ชทำงานอย่างไร';

  @override
  String get aiDisclaimerTitle => 'ก่อนถามโค้ช';

  @override
  String get aiDisclaimerMistakes =>
      'โค้ชเป็น AI อาจบอกตัวเลขผิด เข้าใจคำถามผิด หรือพูดสิ่งที่ไม่จริงได้ เรื่องสำคัญควรตรวจกับรายการของคุณเอง';

  @override
  String get aiDisclaimerData =>
      'แอปอ่านตัวเลขของคุณในโทรศัพท์ เมื่อจะตอบ แอปจะส่งคำถามและตัวเลขที่จำเป็นไปยังเซิร์ฟเวอร์และโมเดล AI ของเรา';

  @override
  String get aiDisclaimerChanges =>
      'โค้ชไม่เคยแก้ข้อมูลเงินของคุณเอง ทุกการเพิ่ม แก้ไข หรือลบจะให้คุณดูก่อน และทำต่อเมื่อคุณยืนยันเท่านั้น';

  @override
  String get aiDisclaimerReport => 'ถ้าคำตอบดูผิด แตะรูปธงด้านบนเพื่อบอกเรา';

  @override
  String get aiDisclaimerAccept => 'เข้าใจแล้ว';

  @override
  String get aiOutOfRequestsTitle => 'ใช้สิทธิ์ฟรีของเดือนนี้ครบแล้ว';

  @override
  String get aiOutOfRequestsBody =>
      'ดูโฆษณาสั้นๆ เพื่อถามคำถามนี้ หรือสมัคร Premium เพื่อถามได้ไม่จำกัดโดยไม่มีโฆษณา สิทธิ์ฟรีจะกลับมาวันที่ 1';

  @override
  String get ocrNoCamera => 'เปิดกล้องไม่ได้';

  @override
  String get ocrNoGallery => 'เปิดแกลเลอรีไม่ได้';

  @override
  String get ocrScanTitle => 'สแกนใบเสร็จ';

  @override
  String get ocrScanAnother => 'สแกนอีกใบ';

  @override
  String get ocrScanBody =>
      'ถ่ายรูปหรือเลือกรูป แอปจะอ่านแล้วให้ AI กรอกรายละเอียดให้';

  @override
  String get ocrReadingWithAi => 'AI กำลังอ่านใบเสร็จ…';

  @override
  String get ocrNothingRead =>
      'อ่านข้อความจากรูปนี้ไม่ได้ ลองใหม่ในที่สว่างขึ้น และให้เห็นใบเสร็จทั้งใบ';

  @override
  String get ocrAiOfferTitle => 'ให้ AI อ่านให้ละเอียด';

  @override
  String get ocrAiOfferBody =>
      'AI หายอดรวมจริง วันที่ สินค้าแต่ละชิ้น และหมวดหมู่ที่ใช่ได้ แม้ใบเสร็จจะอ่านยาก';

  @override
  String get ocrReadWithAi => 'อ่านด้วย AI';

  @override
  String get ocrReadByAi => 'อ่านโดย AI ตรวจก่อนบันทึก';

  @override
  String get ocrItems => 'สินค้า';

  @override
  String get quickAddTitle => 'เล่าให้ฟัง';

  @override
  String get quickAddSubtitle =>
      'พิมพ์เหมือนที่พูด แล้ว AI จะกรอกแบบฟอร์มให้คุณตรวจ';

  @override
  String get quickAddHint => 'เช่น ข้าวเที่ยง 80 เมื่อวาน จ่ายเงินสด';

  @override
  String get quickAddFill => 'กรอกให้เลย';

  @override
  String get summaryTitle => 'สรุปรายเดือน';

  @override
  String get summarySpent => 'เดือนนี้ใช้ไป';

  @override
  String summaryEarned(String amount) {
    return 'ได้รับ $amount';
  }

  @override
  String summaryLessThanLast(int percent) {
    return 'น้อยกว่าเดือนที่แล้ว $percent%';
  }

  @override
  String summaryMoreThanLast(int percent) {
    return 'มากกว่าเดือนที่แล้ว $percent%';
  }

  @override
  String get summaryAiTitle => 'เดือนของคุณแบบย่อ';

  @override
  String get summaryAiBody =>
      'AI เทียบเดือนนี้กับเดือนที่แล้ว เลือกเรื่องที่น่าสนใจ พร้อมหนึ่งอย่างให้ลองทำ';

  @override
  String get summaryWrite => 'เขียนสรุปให้ฉัน';

  @override
  String get summaryOutdated => 'รายการของคุณเปลี่ยนไปหลังจากเขียนสรุปนี้';

  @override
  String get summaryUpdate => 'อัปเดตสรุป';

  @override
  String get summaryWriting => 'กำลังเขียนสรุป…';

  @override
  String get summaryByCategory => 'ตามหมวดหมู่';

  @override
  String get summaryNoSpending => 'เดือนนี้ยังไม่มีรายจ่าย';

  @override
  String themeTrialUntil(String time) {
    return 'ใช้ธีม Premium ได้ถึง $time';
  }

  @override
  String get zakatTitle => 'ซะกาต';

  @override
  String get zakatSubtitle =>
      'คำนวณซะกาตจากทรัพย์สินของคุณ และบันทึกยอดที่จ่าย';

  @override
  String get zakatSubtitleOff => 'คุณไม่ได้จ่ายซะกาต แตะถ้าอยากลองดู';

  @override
  String get zakatAskTitle => 'คุณจ่ายซะกาตไหม';

  @override
  String get zakatAskBody =>
      'ไม่ใช่ทุกคนที่ต้องจ่าย ถ้าไม่จ่าย แอปจะไม่รบกวนคุณเรื่องซะกาต ไม่มียอดต้องจ่ายและไม่มีการเตือน';

  @override
  String get zakatIPay => 'ฉันจ่ายซะกาต';

  @override
  String get zakatIDontPay => 'ฉันไม่จ่ายซะกาต';

  @override
  String get zakatOffTitle => 'คุณไม่ได้จ่ายซะกาต';

  @override
  String get zakatOffBody =>
      'จึงไม่มียอดซะกาตที่ต้องจ่ายและไม่มีการเตือน คุณยังดูได้ทุกเมื่อว่าจะเป็นเท่าไร การดูไม่เปลี่ยนคำตอบของคุณ';

  @override
  String get zakatOffPeek => 'ดูว่าจะเป็นเท่าไร';

  @override
  String get zakatPeekBanner => 'แค่ลองดู คุณบอกไว้ว่าไม่จ่ายซะกาต';

  @override
  String get zakatOptOutTitle => 'เลิกติดตามซะกาตไหม';

  @override
  String get zakatOptOutBody =>
      'จะไม่มียอดที่ต้องจ่ายและไม่มีการเตือนซะกาต ตัวเลขของคุณยังเก็บไว้ ดูที่นี่ได้ทุกเมื่อ';

  @override
  String get zakatDue => 'ซะกาตที่ต้องจ่าย';

  @override
  String zakatAboveNisab(String amount) {
    return 'เกินนิศอบ: 2.5% ของทรัพย์สินสุทธิ $amount';
  }

  @override
  String zakatBelowNisab(String amount) {
    return 'ต่ำกว่านิศอบ $amount จึงไม่ต้องจ่ายซะกาต';
  }

  @override
  String get zakatNeedPrice => 'ใส่ราคาต่อกรัมเพื่อตรวจนิศอบ';

  @override
  String get zakatPaidSoFar => 'จ่ายแล้วปีนี้';

  @override
  String get zakatLeftToPay => 'เหลือจ่าย';

  @override
  String zakatNextDate(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'วันซะกาต $date อีก $days วัน',
      one: 'วันซะกาตคือพรุ่งนี้ $date',
      zero: 'วันนี้เป็นวันซะกาตของคุณ',
    );
    return '$_temp0';
  }

  @override
  String get zakatNoDate => 'ตั้งวันซะกาตเพื่อติดตามรอบปีและรับการเตือน';

  @override
  String get zakatPay => 'จ่ายซะกาต';

  @override
  String get zakatNisab => 'นิศอบ';

  @override
  String get zakatBasisGold => 'ทอง';

  @override
  String get zakatBasisSilver => 'เงิน (โลหะ)';

  @override
  String get zakatBasisHint =>
      'โลหะเงินให้นิศอบที่ต่ำกว่า จึงเป็นทางเลือกที่รอบคอบกว่าถ้าทรัพย์สินส่วนใหญ่เป็นเงินสด ใส่ราคาวันนี้ในพื้นที่ของคุณต่อหนึ่งกรัม';

  @override
  String zakatPricePerGram(String metal) {
    return 'ราคาต่อกรัม ($metal)';
  }

  @override
  String zakatNisabWeight(String grams) {
    return '$grams กรัมที่ราคานี้';
  }

  @override
  String get zakatGroupCash => 'เงินสดและธนาคาร';

  @override
  String get zakatGroupDeposits => 'เงินฝากออมทรัพย์';

  @override
  String get zakatGroupInvestments => 'การลงทุน';

  @override
  String get zakatGroupMetals => 'ทองและโลหะเงิน';

  @override
  String get zakatGroupLent => 'เงินที่ให้คนอื่นยืม';

  @override
  String get zakatGroupOtherAssets => 'ทรัพย์สินอื่น';

  @override
  String get zakatGroupPaid => 'ซะกาตที่จ่ายปีนี้';

  @override
  String get zakatGroupManual => 'คุณเพิ่มเอง';

  @override
  String get zakatGroupBorrowed => 'หัก: เงินที่คุณติดคนอื่น';

  @override
  String get zakatGroupCards => 'หัก: ยอดค้างบัตรเครดิต';

  @override
  String get zakatOtherAssetsNote =>
      'ที่ดิน บ้าน หรือรถที่ใช้เองไม่ต้องคิดซะกาต เปิดเฉพาะรายการที่ถือไว้เพื่อค้าขาย';

  @override
  String get zakatPaidNote =>
      'บวกกลับเข้าไป เพราะเงินออกจากบัญชีหลังจากนับทรัพย์สินของปีแล้ว';

  @override
  String get zakatNoMetals =>
      'ยังไม่มีทองหรือโลหะเงิน เพิ่มเป็นทรัพย์สิน หรือเพิ่มมูลค่าด้านล่าง';

  @override
  String get zakatAddAmount => 'เพิ่มจำนวนเงิน';

  @override
  String get zakatAmountLabel => 'คืออะไร';

  @override
  String get zakatAmountHint => 'สินค้าในร้าน เงินสดที่บ้าน…';

  @override
  String get zakatAmountDeduct => 'เป็นหนี้ที่ครบกำหนดแล้ว';

  @override
  String get zakatWealth => 'ทรัพย์สินที่ต้องคิดซะกาต';

  @override
  String get zakatDeductions => 'หนี้ที่ครบกำหนดแล้ว';

  @override
  String get zakatNet => 'ทรัพย์สินสุทธิ';

  @override
  String get zakatRate => '2.5% ของทรัพย์สินสุทธิ';

  @override
  String get zakatYear => 'รอบปีซะกาต';

  @override
  String get zakatDate => 'วันซะกาต';

  @override
  String get zakatDateHint =>
      'วันที่ครบรอบปีซะกาตของคุณ วนมาทุกปีจันทรคติ 354 วัน';

  @override
  String get zakatRemind => 'เตือนฉัน';

  @override
  String get zakatRemindHint => 'ล่วงหน้า 3 วัน และในวันนั้น';

  @override
  String get zakatDisclaimer =>
      'นี่เป็นเพียงแนวทางช่วยคำนวณซะกาต ไม่ใช่คำวินิจฉัยทางศาสนา นักวิชาการมีความเห็นต่างกันในบางเรื่อง ถ้าไม่แน่ใจ ให้ถามผู้รู้ในพื้นที่ของคุณ';

  @override
  String get zakatPayNote => 'บันทึกเป็นรายจ่ายในหมวดซะกาต และนับเข้ารอบปีนี้';

  @override
  String get zakatPayRecord => 'บันทึกการจ่าย';

  @override
  String get zakatPaidSnack => 'บันทึกซะกาตแล้ว';

  @override
  String get aiToolZakat => 'กำลังคำนวณซะกาต…';

  @override
  String get voiceButton => 'พูดเพื่อเพิ่มรายการ';

  @override
  String get voiceTitle => 'พูดเลย';

  @override
  String get voiceUnlimited => 'ไม่จำกัด';

  @override
  String get voiceTapToTalk => 'แตะวงกลมแล้วบอกว่าใช้อะไรไป';

  @override
  String get voiceListening => 'กำลังฟัง…';

  @override
  String get voiceStop => 'หยุดฟัง';

  @override
  String get voiceTypeInstead => 'พิมพ์';

  @override
  String get voiceSpeakInstead => 'พูด';

  @override
  String get voiceSend => 'เสร็จ';

  @override
  String get voiceTrySaying => 'ลองพูดว่า';

  @override
  String get voiceExample1 => 'ข้าวเที่ยง 80 วินมอเตอร์ไซค์ 30';

  @override
  String get voiceExample2 => 'เงินเดือนเข้า 25,000';

  @override
  String get voiceExample3 => 'ค่ากาแฟเมื่อวาน 50 ไม่ใช่ 40';

  @override
  String get voiceExample4 => 'ลบค่าข้าวเที่ยงวันนี้';

  @override
  String get voiceTypeHint => 'ข้าวเที่ยง 80 กับวินมอเตอร์ไซค์ 30 จ่ายเงินสด';

  @override
  String get voiceThinking => 'กำลังคิด…';

  @override
  String get voiceTryAgain => 'อีกครั้ง';

  @override
  String get voiceSaving => 'กำลังบันทึก…';

  @override
  String get voiceEdit => 'แก้ไข';

  @override
  String get voiceNeedsYou => 'รอคุณเติม';

  @override
  String get voiceNew => 'ใหม่';

  @override
  String get voiceChange => 'เปลี่ยน';

  @override
  String get voiceRemove => 'เอาออก';

  @override
  String get voiceNeedsAmount =>
      'ไม่ได้บอกจำนวนเงิน ใส่ก่อนเพื่อเพิ่มรายการนี้';

  @override
  String get voiceAdjust => 'ปรับ';

  @override
  String get voiceFillIn => 'กรอก';

  @override
  String get voiceTime => 'เวลา';

  @override
  String get voiceUndo => 'เลิกทำ';

  @override
  String get voiceUndone => 'กลับเป็นเหมือนเดิมแล้ว';

  @override
  String get voiceNoSpeech => 'ฟังไม่ทัน ลองอีกครั้งหรือพิมพ์แทน';

  @override
  String get voiceNeedsConnection => 'การพูดต้องใช้อินเทอร์เน็ต พิมพ์แทนได้';

  @override
  String get voiceMicOff =>
      'ยังไม่อนุญาตให้ใช้ไมโครโฟน เปิดในการตั้งค่า หรือพิมพ์แทน';

  @override
  String get voiceUnavailable => 'เครื่องนี้ใช้เสียงไม่ได้ พิมพ์แทนได้';

  @override
  String get voiceSomethingWrong => 'มีบางอย่างผิดพลาด ลองอีกครั้ง';

  @override
  String get voiceFabSetting => 'ไมค์ลอยในหน้าวันนี้';

  @override
  String get amountHidden => 'ซ่อนจำนวนเงินไว้';

  @override
  String get privacyShowAmounts => 'แสดงจำนวนเงิน';

  @override
  String get privacyHideAmounts => 'ซ่อนจำนวนเงิน';

  @override
  String get privacyAmounts => 'จำนวนเงินบนหน้าจอ';

  @override
  String get privacyAmountsFooter =>
      'ยอดคงเหลือและยอดรวมจะเบลอ คนข้างๆ จึงอ่านไม่ได้ แต่ละรายการยังมองเห็น รูปตาในหน้าวันนี้ก็ใช้แสดงหรือซ่อนได้';

  @override
  String get privacyHideTitle => 'ซ่อนยอดคงเหลือและยอดรวม';

  @override
  String get privacyHideSub => 'เบลอไว้จนกว่าคุณจะเลือกแสดง';

  @override
  String get privacyTapTitle => 'แตะยอดที่ซ่อนเพื่อแสดง';

  @override
  String get privacyTapSub => 'ไม่อย่างนั้นแสดงได้จากรูปตาในหน้าวันนี้เท่านั้น';

  @override
  String get privacyStartTitle => 'เมื่อเปิดแอป';

  @override
  String get privacyStartHidden => 'ซ่อน';

  @override
  String get privacyStartHiddenSub => 'เปิดมาแบบซ่อนยอดคงเหลือและยอดรวมเสมอ';

  @override
  String get privacyStartShown => 'แสดง';

  @override
  String get privacyStartShownSub => 'เปิดมาแบบแสดงยอดคงเหลือและยอดรวมเสมอ';

  @override
  String get privacyStartRemember => 'ตามที่ตั้งไว้ล่าสุด';

  @override
  String get privacyStartRememberSub => 'เปิดมาตามที่ตั้งรูปตาไว้ครั้งล่าสุด';

  @override
  String get privacyIntroTitle => 'ใหม่: ซ่อนยอดเงินได้แล้ว';

  @override
  String get privacyIntroBody =>
      'ตอนนี้ยอดคงเหลือและยอดรวมถูกซ่อนไว้ คนข้างๆ จึงอ่านไม่ได้ แตะรูปตาในหน้าวันนี้เพื่อแสดงหรือซ่อน แอปจะจำที่คุณตั้งไว้ และเลือกได้ในการตั้งค่าว่าจะให้เปิดแอปมาแบบไหน';

  @override
  String get privacyIntroOk => 'เข้าใจแล้ว';

  @override
  String get privacyIntroSettings => 'เลือกในการตั้งค่า';

  @override
  String get ppTitle => 'ป้องกันด้วยวลีรหัสผ่าน';

  @override
  String get ppRowOn => 'เปิด';

  @override
  String get ppRowOff => 'ปิด';

  @override
  String get ppRowLocked => 'ล็อกอยู่ในเครื่องนี้';

  @override
  String get ppIntro =>
      'ข้อมูลของคุณเข้ารหัสอยู่แล้วทั้งในเครื่องนี้และในข้อมูลสำรอง วลีรหัสผ่านช่วยล็อกเพิ่มอีกชั้น มีแค่คุณที่เปิดข้อมูลที่ซิงค์และข้อมูลสำรองได้ — แม้แต่เราก็เปิดไม่ได้';

  @override
  String get ppWithoutTitle => 'ไม่มีวลีรหัสผ่าน (แบบตอนนี้)';

  @override
  String get ppWithout1 => 'ทุกอย่างในเครื่องนี้เข้ารหัสไว้';

  @override
  String get ppWithout2 =>
      'ข้อมูลสำรองและข้อมูลที่ซิงค์เข้ารหัสด้วยกุญแจที่ผูกกับบัญชีของคุณ';

  @override
  String get ppWithout3 =>
      'เข้าสู่ระบบในเครื่องใหม่แล้วทุกอย่างกลับมา ไม่ต้องจำอะไร';

  @override
  String get ppWithout4 =>
      'เซิร์ฟเวอร์ของเราเก็บกุญแจนั้นไว้ โดยหลักการเราจึงเปิดข้อมูลที่ซิงค์ของคุณได้';

  @override
  String get ppWithTitle => 'มีวลีรหัสผ่าน';

  @override
  String get ppWith1 =>
      'มีแค่วลีรหัสผ่านหรือรหัสกู้คืนของคุณที่เปิดข้อมูลที่ซิงค์และข้อมูลสำรองได้';

  @override
  String get ppWith2 =>
      'เซิร์ฟเวอร์ของเราเก็บเฉพาะสำเนากุญแจที่ล็อกไว้ เราอ่านข้อมูลของคุณไม่ได้ และคนที่เจาะเซิร์ฟเวอร์ของเราก็อ่านไม่ได้เช่นกัน';

  @override
  String get ppWith3 =>
      'ในเครื่องใหม่หรือหลังติดตั้งใหม่ พิมพ์วลีรหัสผ่านแค่ครั้งเดียว';

  @override
  String get ppWith4 => 'เครื่องนี้ยังใช้งานได้เหมือนเดิมทุกอย่าง แม้ออฟไลน์';

  @override
  String get ppCatchTitle => 'ข้อควรรู้';

  @override
  String get ppCatchBody =>
      'ถ้าลืมวลีรหัสผ่านและทำรหัสกู้คืนหายด้วย จะไม่มีใครกู้ข้อมูลที่ซิงค์หรือข้อมูลสำรองของคุณได้ — ไม่ว่าเราหรือใครก็ตาม ส่วนข้อมูลที่อยู่ในเครื่องนี้แล้วยังอ่านได้ที่นี่';

  @override
  String get ppAiNote =>
      'ฟีเจอร์ AI ยังส่งสรุปการเงินของคุณเพื่อใช้ตอบคำถาม วลีรหัสผ่านไม่ได้เปลี่ยนเรื่องนี้';

  @override
  String get ppSetButton => 'ตั้งวลีรหัสผ่าน';

  @override
  String get ppSetTitle => 'เลือกวลีรหัสผ่าน';

  @override
  String get ppSetHint =>
      'ใช้อย่างน้อย 10 ตัวอักษร คำที่ไม่เกี่ยวกันสักสองสามคำจำง่ายและเดายาก';

  @override
  String get ppPassphraseLabel => 'วลีรหัสผ่าน';

  @override
  String get ppConfirmLabel => 'พิมพ์อีกครั้ง';

  @override
  String get ppTooShort => 'ใช้อย่างน้อย 10 ตัวอักษร';

  @override
  String get ppMismatch => 'วลีรหัสผ่านทั้งสองไม่ตรงกัน';

  @override
  String get ppUnderstand =>
      'ฉันเข้าใจว่าถ้าทำทั้งวลีรหัสผ่านและรหัสกู้คืนหาย จะกู้ข้อมูลที่ซิงค์และข้อมูลสำรองไม่ได้';

  @override
  String get ppTurnOn => 'เปิดการป้องกัน';

  @override
  String get ppWorking => 'กำลังล็อกกุญแจของคุณ ใช้เวลาไม่กี่วินาที…';

  @override
  String get ppMaybeSaved =>
      'การเชื่อมต่อหลุด เซิร์ฟเวอร์อาจบันทึกไปแล้ว ทำซ้ำจนกว่าจะเห็นรหัสกู้คืน แล้วเก็บรหัสนั้นไว้';

  @override
  String get ppRecoveryTitle => 'รหัสกู้คืนของคุณ';

  @override
  String get ppRecoveryBody =>
      'นี่เป็นอีกทางเดียวที่จะเข้าถึงข้อมูลได้ถ้าลืมวลีรหัสผ่าน จดไว้หรือเก็บในแอปจัดการรหัสผ่าน — ที่อื่นที่ไม่ใช่เครื่องนี้';

  @override
  String get ppCopy => 'คัดลอก';

  @override
  String get ppCopied => 'คัดลอกรหัสกู้คืนแล้ว';

  @override
  String get ppSavedIt => 'ฉันเก็บรหัสกู้คืนไว้ในที่ปลอดภัยแล้ว';

  @override
  String get ppDone => 'เสร็จสิ้น';

  @override
  String get ppOnTitle => 'เปิดการป้องกันอยู่';

  @override
  String get ppOnBody =>
      'มีแค่วลีรหัสผ่านหรือรหัสกู้คืนของคุณที่เปิดข้อมูลที่ซิงค์และข้อมูลสำรองได้';

  @override
  String get ppChange => 'เปลี่ยนวลีรหัสผ่าน';

  @override
  String get ppNewCode => 'ขอรหัสกู้คืนใหม่';

  @override
  String get ppNewCodeWarn =>
      'รหัสกู้คืนปัจจุบันจะใช้ไม่ได้อีก อย่าลืมเก็บรหัสใหม่ไว้';

  @override
  String get ppTurnOff => 'ปิดการป้องกัน';

  @override
  String get ppTurnOffBody =>
      'เซิร์ฟเวอร์ของเราจะกลับมาเก็บกุญแจของคุณเหมือนเดิม ข้อมูลยังเข้ารหัสอยู่ แต่โดยหลักการเราเปิดข้อมูลที่ซิงค์ของคุณได้';

  @override
  String get ppLockedTitle => 'ปลดล็อกข้อมูลของคุณ';

  @override
  String get ppLockedBody =>
      'ข้อมูลของคุณป้องกันด้วยวลีรหัสผ่าน ใส่ครั้งเดียวในเครื่องนี้เพื่อเปิดข้อมูลที่ซิงค์และข้อมูลสำรอง';

  @override
  String get ppUnlock => 'ปลดล็อก';

  @override
  String get ppUseRecovery => 'ใช้รหัสกู้คืนแทน';

  @override
  String get ppUsePassphrase => 'ใช้วลีรหัสผ่านแทน';

  @override
  String get ppRecoveryLabel => 'รหัสกู้คืน';

  @override
  String get ppWrongPassphrase => 'วลีรหัสผ่านไม่ถูกต้อง';

  @override
  String get ppWrongRecovery => 'รหัสกู้คืนไม่ถูกต้อง';

  @override
  String get ppUnlocked => 'ปลดล็อกในเครื่องนี้แล้ว';

  @override
  String get ppChanged => 'เปลี่ยนวลีรหัสผ่านแล้ว';

  @override
  String get ppTurnedOn => 'เปิดการป้องกันแล้ว';

  @override
  String get ppTurnedOff => 'ปิดการป้องกันแล้ว';

  @override
  String get encIntroTitle => 'ข้อมูลของคุณเข้ารหัสแล้ว';

  @override
  String get encIntroBody =>
      'ทุกอย่างในเครื่องนี้เก็บแบบเข้ารหัส ข้อมูลสำรองและข้อมูลที่ซิงค์ก็เข้ารหัสก่อนออกจากเครื่อง คุณไม่ต้องทำอะไรเลย';

  @override
  String get encIntroPassphrase =>
      'อยากล็อกเพิ่มอีกชั้นไหม ตั้งวลีรหัสผ่าน แล้วมีแค่คุณที่เปิดข้อมูลที่ซิงค์และข้อมูลสำรองได้ — แม้แต่เราก็เปิดไม่ได้ จะตั้งหรือไม่ก็ได้ แต่ถ้าทำทั้งวลีรหัสผ่านและรหัสกู้คืนหาย จะกู้ข้อมูลนั้นไม่ได้';

  @override
  String get encIntroSetUp => 'ตั้งวลีรหัสผ่าน';

  @override
  String get encIntroNotNow => 'ไว้ทีหลัง';

  @override
  String get voiceFabSettingSub =>
      'ไมค์ที่ลอยอยู่บนหน้าวันนี้ ไว้พูดเพื่อเพิ่มรายการ';

  @override
  String get voiceFabAskTitle => 'เพิ่มไมค์ในหน้าวันนี้ไหม';

  @override
  String get voiceFabAskBody =>
      'แตะแล้วบอกว่าใช้อะไรไป เช่น “ข้าวเที่ยง 80 กับวินมอเตอร์ไซค์ 30” คุณได้ตรวจทุกอย่างก่อนบันทึก ลากไปวางตรงไหนก็ได้';

  @override
  String get voiceFabAskYes => 'ใช่ เพิ่มไมค์';

  @override
  String get voiceFabAskNo => 'ไว้ทีหลัง';

  @override
  String get voiceFabAskLater => 'เปิดหรือปิดได้ทุกเมื่อใน “เพิ่มเติม”';

  @override
  String get voiceFabHideTitle => 'ซ่อนไมค์ลอยไหม';

  @override
  String get voiceFabHideBody =>
      'ไมค์ด้านบนของหน้าวันนี้ยังอยู่ เปิดไมค์ลอยกลับมาได้ใน “เพิ่มเติม”';

  @override
  String get voiceFabHide => 'ซ่อน';

  @override
  String voiceReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พร้อมบันทึก $count รายการ',
      one: 'พร้อมบันทึก 1 รายการ',
      zero: 'ยังไม่มีรายการพร้อมบันทึก',
    );
    return '$_temp0';
  }

  @override
  String voiceSaveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึก $count รายการ',
      one: 'บันทึก 1 รายการ',
      zero: 'ยังไม่ได้เลือก',
    );
    return '$_temp0';
  }

  @override
  String voiceSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึก $count รายการแล้ว',
      one: 'บันทึก 1 รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get ppNeedsConnection =>
      'การตั้งค่าวลีรหัสผ่านต้องใช้อินเทอร์เน็ต เชื่อมต่อเครือข่ายแล้วเปิดใหม่อีกครั้ง';

  @override
  String get offlineToast =>
      'คุณออฟไลน์อยู่ ทุกอย่างที่เพิ่มจะบันทึกในเครื่องนี้ และซิงค์เมื่อกลับมาออนไลน์';

  @override
  String get backupLockedTitle => 'ปลดล็อกข้อมูลสำรองนี้';

  @override
  String get backupLockedBody =>
      'ข้อมูลสำรองนี้ป้องกันด้วยวลีรหัสผ่าน ใส่วลีรหัสผ่านหรือรหัสกู้คืนเพื่อเปิด ใช้ได้แม้ไม่มีอินเทอร์เน็ต';

  @override
  String get settingsSupportDescribeFirst => 'เล่าปัญหาของคุณก่อน';

  @override
  String get settingsSupportSent => 'ขอบคุณ! ส่งข้อความแล้ว';

  @override
  String get settingsSupportSendFailed =>
      'ตอนนี้ส่งไม่ได้ ลองอีกครั้งหรือส่งอีเมลหาเราโดยตรง';

  @override
  String get settingsSupportSubjectHint => 'เกี่ยวกับเรื่องอะไร';

  @override
  String get settingsSupportMessageHint => 'เล่าคำถาม ปัญหา หรือคำแนะนำของคุณ…';

  @override
  String get settingsSupportHeroBody =>
      'คำถาม ข้อบกพร่อง หรือคำแนะนำ — ส่งมาได้เลย แล้วเราจะตอบกลับ';

  @override
  String get settingsSupportTipDescription => 'คำอธิบายปัญหาที่ชัดเจน';

  @override
  String get settingsSupportTipSteps =>
      'ขั้นตอนที่ทำให้เกิดปัญหา (ถ้าเป็นข้อบกพร่อง)';

  @override
  String get settingsSupportTipDevice => 'รุ่นโทรศัพท์และเวอร์ชัน Android';

  @override
  String settingsSupportPreferEmail(String email) {
    return 'อยากส่งอีเมลมากกว่า? $email';
  }

  @override
  String get settingsSupportEmailCopied => 'คัดลอกอีเมลแล้ว';

  @override
  String get settingsAboutTagline => 'เพื่อนคู่ใจเรื่องการเงินส่วนตัวของคุณ';

  @override
  String settingsAboutVersion(String version) {
    return 'เวอร์ชัน: $version';
  }

  @override
  String get settingsAboutDescription =>
      'แอปการเงินส่วนบุคคลที่ให้ความสำคัญ\nกับความเป็นส่วนตัวและดีไซน์ที่สวยงาม';

  @override
  String settingsBaseCurrencyLabel(String currency) {
    return 'สกุลเงินฐาน: $currency';
  }

  @override
  String settingsRatesLastUpdated(String when) {
    return 'อัปเดตล่าสุด: $when';
  }

  @override
  String settingsEditRateTitle(String base, String target) {
    return 'แก้ไขอัตรา: $base → $target';
  }

  @override
  String settingsCurrentApiRate(String rate) {
    return 'อัตราจาก API ปัจจุบัน: $rate';
  }

  @override
  String settingsMinutesAgo(int count) {
    return '$count นาทีที่แล้ว';
  }

  @override
  String settingsHoursAgo(int count) {
    return '$count ชั่วโมงที่แล้ว';
  }

  @override
  String settingsDaysAgo(int count) {
    return '$count วันที่แล้ว';
  }

  @override
  String get settingsExportSectionDateRange => 'ช่วงวันที่';

  @override
  String get settingsExportSectionFormat => 'รูปแบบไฟล์';

  @override
  String get settingsExportSectionInclude => 'ข้อมูลที่รวม';

  @override
  String get settingsExportAllTime => 'ทั้งหมด';

  @override
  String get settingsExportThisMonth => 'เดือนนี้';

  @override
  String get settingsExportLastMonth => 'เดือนที่แล้ว';

  @override
  String get settingsExportLast3Months => '3 เดือนล่าสุด';

  @override
  String get settingsExportThisYear => 'ปีนี้';

  @override
  String get settingsExportPdfPremiumBody =>
      'ส่งออก CSV ได้ฟรี — ข้อมูลเป็นของคุณเสมอ ส่วนรายงาน PDF ที่จัดรูปแบบสวยงาม พร้อมสรุปและรายละเอียดตามหมวดหมู่และกระเป๋าเงิน เป็นฟีเจอร์ Premium';

  @override
  String settingsExportButton(String format) {
    return 'ส่งออก $format';
  }

  @override
  String settingsExportFailed(String error) {
    return 'ส่งออกไม่สำเร็จ: $error';
  }

  @override
  String get settingsExportShareSubject => 'The Accountant - ข้อมูลส่งออก';

  @override
  String settingsExportedCount(int count) {
    return 'ส่งออก $count รายการแล้ว';
  }

  @override
  String get settingsExportPdfShareSubject => 'The Accountant - รายงานการเงิน';

  @override
  String settingsExportPdfGenerated(int count) {
    return 'สร้างรายงาน PDF จาก $count รายการแล้ว';
  }

  @override
  String get settingsNumberFormatCommaThousands => 'ใช้จุลภาคคั่นหลักพัน';

  @override
  String get settingsNumberFormatDotThousands => 'ใช้จุดคั่นหลักพัน';

  @override
  String get settingsNumberFormatSpaceThousands => 'ใช้ช่องว่างคั่นหลักพัน';

  @override
  String get settingsNumberFormatNoSeparator => 'ไม่มีตัวคั่น';

  @override
  String get settingsAutoLockImmediately => 'ทันที';

  @override
  String settingsAutoLockMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoLockNever => 'ไม่ล็อก';

  @override
  String get settingsBiometricUnavailable =>
      'เครื่องนี้ใช้ลายนิ้วมือหรือใบหน้าไม่ได้';

  @override
  String get settingsSetPassword => 'ตั้งรหัสผ่าน';

  @override
  String get settingsChangePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get settingsAddPasswordSubtitle => 'เพิ่มรหัสผ่านให้บัญชีของคุณ';

  @override
  String get settingsPasswordChanged => 'เปลี่ยนรหัสผ่านแล้ว';

  @override
  String get settingsPasswordSet => 'ตั้งรหัสผ่านแล้ว';

  @override
  String get settingsClearCacheBody =>
      'จะล้างแคชและซิงค์ใหม่เมื่อเปิดแอปครั้งถัดไป ข้อมูลของคุณจะไม่ถูกลบ';

  @override
  String get settingsClearingCache => 'กำลังล้างแคช...';

  @override
  String get settingsCacheCleared => 'ล้างแคชและเริ่มซิงค์แล้ว';

  @override
  String get settingsClearCacheFailed => 'ล้างแคชไม่สำเร็จ';

  @override
  String get settingsClearAllDataBody =>
      'รายการ งบประมาณ กระเป๋าเงิน หมวดหมู่ และการตั้งค่าทั้งหมดของคุณจะถูกลบถาวร และย้อนกลับไม่ได้!';

  @override
  String get settingsClearAllDataConfirmBody =>
      'ข้อมูลการเงินทั้งหมดของคุณจะถูกลบถาวร';

  @override
  String get settingsClearingAllData => 'กำลังล้างข้อมูลทั้งหมด...';

  @override
  String get settingsAllDataCleared => 'ล้างข้อมูลทั้งหมดแล้ว';

  @override
  String settingsClearDataFailed(String error) {
    return 'ล้างข้อมูลไม่สำเร็จ: $error';
  }

  @override
  String get settingsDeleteAccountBody =>
      'เราจะพาคุณไปที่แบบฟอร์มขอลบบัญชี ใช้เวลาดำเนินการไม่กี่วัน เมื่อเสร็จแล้ว ข้อมูลทั้งหมดบนเซิร์ฟเวอร์จะถูกลบถาวร';

  @override
  String get settingsLockAuthFailed => 'ยืนยันตัวตนไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get settingsLockError => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get settingsLockAuthenticating => 'กำลังยืนยันตัวตน...';

  @override
  String get settingsProfileNameEmpty => 'ต้องใส่ชื่อ';

  @override
  String get settingsProfileUpdated => 'อัปเดตโปรไฟล์แล้ว';

  @override
  String get settingsProfileUpdateFailed => 'อัปเดตโปรไฟล์ไม่สำเร็จ';

  @override
  String get settingsProfileSaveChanges => 'บันทึกการแก้ไข';

  @override
  String get settingsProfileSaved => 'บันทึกแล้ว';

  @override
  String get settingsProfilePhotoSoon => 'อัปโหลดรูปได้เร็วๆ นี้';

  @override
  String get settingsProfileAccountInformation => 'ข้อมูลบัญชี';

  @override
  String get settingsProfileMemberSince => 'เป็นสมาชิกตั้งแต่';

  @override
  String get settingsProfileUnknown => 'ไม่ทราบ';

  @override
  String get settingsProfileFree => 'ฟรี';

  @override
  String get settingsProfileUserId => 'รหัสผู้ใช้';

  @override
  String get settingsProfileUserIdCopied => 'คัดลอกรหัสผู้ใช้แล้ว';

  @override
  String get settingsPremiumMonthly => 'Premium รายเดือน';

  @override
  String get settingsPremiumYearly => 'Premium รายปี';

  @override
  String get settingsPremiumLifetime => 'Premium ตลอดชีพ';

  @override
  String get settingsUnsavedChangesBody =>
      'มีการแก้ไขที่ยังไม่ได้บันทึก แน่ใจไหมว่าจะออก';

  @override
  String settingsShareAppText(String url) {
    return 'ลองใช้ The Accountant - แอปการเงินส่วนบุคคลสวยๆ!\n\n$url';
  }

  @override
  String get settingsShareAppSubject => 'The Accountant - แอปการเงินส่วนบุคคล';

  @override
  String get settingsCloudSyncGateBody =>
      'ให้ข้อมูลการเงินตรงกันทุกอุปกรณ์ ไม่ต้องกลัวข้อมูลหายอีก';

  @override
  String settingsSyncPushed(int count) {
    return 'ส่ง $count';
  }

  @override
  String settingsSyncPulled(int count) {
    return 'รับ $count';
  }

  @override
  String settingsSyncConflicts(int count) {
    return 'ขัดแย้ง $count';
  }

  @override
  String get settingsSyncNowSubtitle => 'ส่งและรับการเปลี่ยนแปลงทั้งหมด';

  @override
  String settingsSyncComplete(int pushed, int pulled) {
    return 'ซิงค์เสร็จแล้ว — ส่ง $pushed รับ $pulled';
  }

  @override
  String settingsSyncIncomplete(int count, String details) {
    return 'ซิงค์ยังไม่ครบ — บันทึกไม่ได้ $count รายการ และจะลองใหม่ $details';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'ซิงค์ไม่สำเร็จ: $error';
  }

  @override
  String get settingsRestoreFromCloudSubtitle =>
      'แทนที่ข้อมูลในเครื่องนี้ด้วยข้อมูลบนคลาวด์';

  @override
  String get settingsRestoreFromCloudBody =>
      'ข้อมูลทั้งหมดในเครื่องนี้จะถูกลบและแทนที่ด้วยข้อมูลบนคลาวด์ การเปลี่ยนแปลงในเครื่องนี้ที่ยังไม่ซิงค์จะหายไป และย้อนกลับไม่ได้';

  @override
  String settingsRestoredFromCloud(int count) {
    return 'กู้คืน $count รายการจากคลาวด์แล้ว';
  }

  @override
  String settingsRestoreCancelled(String details) {
    return 'ยกเลิกการกู้คืนแล้ว — ข้อมูลในเครื่องไม่เปลี่ยนแปลง $details';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'กู้คืนไม่สำเร็จ: $error';
  }

  @override
  String get settingsSyncInfoBody =>
      'ข้อมูลของคุณซิงค์อัตโนมัติทุก 15 นาทีและเมื่อเปิดแอป จำนวนเงิน ชื่อ และโน้ตเข้ารหัสในเครื่องนี้ก่อนซิงค์ เซิร์ฟเวอร์ของเราจึงอ่านไม่ได้';

  @override
  String settingsSyncCompletedSeconds(int seconds) {
    return 'เสร็จใน $seconds วิ';
  }

  @override
  String settingsSyncCompletedMinutes(int minutes, int seconds) {
    return 'เสร็จใน $minutes นาที $seconds วิ';
  }

  @override
  String settingsReconcileQuestion(String name) {
    return 'นี่คือหมวดหมู่ “$name” ของคุณใช่ไหม';
  }

  @override
  String get settingsReconcileSavedPending =>
      'บันทึกแล้ว จะมีผลเมื่อซิงค์ครั้งถัดไป';

  @override
  String settingsReconcileBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'บัญชีของคุณมีหมวดหมู่ชื่อ “$name” อยู่แล้ว $count หมวดหมู่ บอกเราว่าจะใช้อันใดอันหนึ่งเป็นหมวดหมู่ของแอปหรือแยกไว้ต่างหาก จะไม่มีอะไรเปลี่ยนจนกว่าคุณจะเลือก',
      one:
          'บัญชีของคุณมีหมวดหมู่ชื่อ “$name” อยู่แล้ว บอกเราว่าจะใช้เป็นหมวดหมู่ของแอปหรือแยกไว้ต่างหาก จะไม่มีอะไรเปลี่ยนจนกว่าคุณจะเลือก',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepMine =>
      'ไม่ — เก็บของฉันไว้และเพิ่มอันใหม่แยก';

  @override
  String get settingsReconcileNoneOfThese => 'ไม่ใช่สักอัน — เพิ่มอันใหม่แยก';

  @override
  String settingsReconcileKeepSeparateBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'หมวดหมู่ “$name” เดิมของคุณทุกอันจะเหมือนเดิมทุกอย่าง พร้อมรายการทั้งหมด และจะเพิ่ม “$name” ของแอปไว้คู่กัน',
      one:
          'หมวดหมู่ “$name” เดิมของคุณจะเหมือนเดิมทุกอย่าง พร้อมรายการทั้งหมด และจะเพิ่ม “$name” ของแอปไว้คู่กัน',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepSeparate => 'แยกไว้';

  @override
  String settingsReconcileTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
      zero: 'ไม่มีรายการ',
    );
    return '$_temp0';
  }

  @override
  String settingsReconcileUseTitle(String name) {
    return 'ใช้ “$name” ไหม';
  }

  @override
  String settingsReconcileUseBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'หมวดหมู่นี้จะเป็นหมวดหมู่ “$name” ของแอป โดยเก็บทั้ง $count รายการไว้ รวมถึงหมวดหมู่ย่อย ไม่มีอะไรถูกลบ',
      zero:
          'หมวดหมู่นี้จะเป็นหมวดหมู่ “$name” ของแอป โดยเก็บทุกอย่างข้างในไว้ รวมถึงหมวดหมู่ย่อย ไม่มีอะไรถูกลบ',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileUseThisOne => 'ใช้อันนี้';

  @override
  String settingsReconcileWillUse(String name) {
    return 'จะใช้ “$name”';
  }

  @override
  String settingsReconcileWillAdd(String name) {
    return 'จะเพิ่ม “$name” แยกต่างหาก';
  }

  @override
  String get settingsChangePasswordSubtitle =>
      'ใส่รหัสผ่านปัจจุบันแล้วตั้งรหัสใหม่';

  @override
  String get settingsSetPasswordSubtitle =>
      'เพิ่มรหัสผ่านให้บัญชีเพื่อความปลอดภัยยิ่งขึ้น';

  @override
  String get settingsEnterCurrentPassword => 'ใส่รหัสผ่านปัจจุบัน';

  @override
  String get settingsEnterNewPassword => 'ใส่รหัสผ่านใหม่';

  @override
  String get settingsPasswordMinLength => 'รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร';

  @override
  String get settingsConfirmYourPassword => 'ยืนยันรหัสผ่านของคุณ';

  @override
  String get settingsPasswordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get settingsPleaseWait => 'รอสักครู่...';

  @override
  String settingsTypeToConfirm(String word) {
    return 'พิมพ์ “$word” เพื่อยืนยัน';
  }

  @override
  String settingsPercentOfBudget(int percent) {
    return '$percent% ของงบ';
  }

  @override
  String get authTooManyAttempts => 'ลองหลายครั้งเกินไป รอสักนาทีแล้วลองใหม่';

  @override
  String get authServerDown =>
      'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้ ปัญหาอยู่ที่ฝั่งเรา — ลองอีกครั้งในไม่กี่นาที';

  @override
  String get authInitFailed => 'เริ่มระบบยืนยันตัวตนไม่สำเร็จ';

  @override
  String get authSignInError => 'เกิดข้อผิดพลาดขณะเข้าสู่ระบบ';

  @override
  String get authSignUpError => 'เกิดข้อผิดพลาดขณะสมัคร';

  @override
  String get authGoogleCancelled =>
      'การเข้าสู่ระบบด้วย Google ถูกยกเลิกหรือไม่สำเร็จ';

  @override
  String get authFirebaseTokenFailed => 'รับโทเค็น Firebase ID ไม่สำเร็จ';

  @override
  String get authGoogleSignInError => 'เกิดข้อผิดพลาดขณะเข้าสู่ระบบด้วย Google';

  @override
  String get authAccountExistsDifferentCredential =>
      'มีบัญชีที่ใช้อีเมลนี้อยู่แล้ว แต่ใช้วิธีเข้าสู่ระบบแบบอื่น';

  @override
  String get authInvalidCredential =>
      'ข้อมูลเข้าสู่ระบบไม่ถูกต้องหรือหมดอายุแล้ว';

  @override
  String get authGoogleDisabled => 'การเข้าสู่ระบบด้วย Google ปิดอยู่';

  @override
  String get authUserDisabled => 'บัญชีผู้ใช้นี้ถูกปิดใช้งาน';

  @override
  String get authAppleSignInError => 'เกิดข้อผิดพลาดขณะเข้าสู่ระบบด้วย Apple';

  @override
  String get authAppleDisabled => 'การเข้าสู่ระบบด้วย Apple ปิดอยู่';

  @override
  String get authNoPendingLink => 'ไม่มีบัญชีที่รอเชื่อม';

  @override
  String get authLinkFailed => 'เชื่อมบัญชีไม่สำเร็จ';

  @override
  String get authIncorrectPassword => 'รหัสผ่านไม่ถูกต้อง ลองอีกครั้ง';

  @override
  String get authSignOutError => 'เกิดข้อผิดพลาดขณะออกจากระบบ';

  @override
  String get authLinkSubtitle =>
      'มีบัญชีที่ใช้อีเมลนี้อยู่แล้ว ใส่รหัสผ่านเพื่อเชื่อมกับบัญชี Google ของคุณ';

  @override
  String get authEnterYourPasswordHint => 'ใส่รหัสผ่าน';

  @override
  String get authEnterYourPassword => 'กรุณาใส่รหัสผ่าน';

  @override
  String get authLinkInfo =>
      'หลังเชื่อมแล้ว เข้าสู่ระบบด้วยอีเมลและรหัสผ่าน หรือ Google ก็ได้';

  @override
  String get authEnterYourEmail => 'กรุณาใส่อีเมล';

  @override
  String get authEnterValidEmail => 'ใส่อีเมลให้ถูกต้อง';

  @override
  String get authPasswordMin6 => 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';

  @override
  String get authNoAccountPrompt => 'ยังไม่มีบัญชีใช่ไหม ';

  @override
  String get authForgotPasswordTitle => 'ลืมรหัสผ่าน';

  @override
  String get authCheckYourEmail => 'เช็กอีเมลของคุณ';

  @override
  String get authForgotPasswordSubtitle =>
      'ใส่อีเมล แล้วเราจะส่งรหัสสำหรับรีเซ็ตรหัสผ่านให้';

  @override
  String authCodeSentSubtitle(String email) {
    return 'เราส่งรหัส 6 หลักไปที่ $email แล้ว ใส่รหัสด้านล่างพร้อมรหัสผ่านใหม่';
  }

  @override
  String get authEnterYourEmailHint => 'ใส่อีเมล';

  @override
  String get authSixDigitCodeHint => 'รหัส 6 หลัก';

  @override
  String get authEnterTheCode => 'กรุณาใส่รหัส';

  @override
  String get authCodeIsSixDigits => 'รหัสต้องมี 6 หลัก';

  @override
  String get authCreateNewPasswordHint => 'ตั้งรหัสผ่านใหม่';

  @override
  String get authReenterNewPasswordHint => 'ใส่รหัสผ่านใหม่อีกครั้ง';

  @override
  String get authEnterYourNameHint => 'ใส่ชื่อของคุณ';

  @override
  String get authEnterFullName => 'กรุณาใส่ชื่อ-นามสกุล';

  @override
  String get authNameMin2 => 'ชื่อต้องมีอย่างน้อย 2 ตัวอักษร';

  @override
  String get authCreatePasswordHint => 'ตั้งรหัสผ่าน';

  @override
  String get authPasswordComplexity =>
      'ต้องมีตัวพิมพ์ใหญ่ ตัวพิมพ์เล็ก และตัวเลข';

  @override
  String get authReenterPasswordHint => 'ใส่รหัสผ่านอีกครั้ง';

  @override
  String get authStrengthWeak => 'อ่อน';

  @override
  String get authStrengthFair => 'พอใช้';

  @override
  String get authStrengthGood => 'ดี';

  @override
  String get authStrengthStrong => 'ดีมาก';

  @override
  String authAgreeToTerms(String terms, String privacy) {
    return 'ฉันยอมรับ$termsและ$privacy';
  }

  @override
  String get authDefaultUserName => 'ผู้ใช้';

  @override
  String authMemberSince(String date) {
    return 'เป็นสมาชิกตั้งแต่ $date';
  }

  @override
  String get authFieldRequired => 'ต้องกรอกช่องนี้';

  @override
  String authSignOutFailed(String error) {
    return 'ออกจากระบบไม่สำเร็จ: $error';
  }

  @override
  String authPickImageFailed(String error) {
    return 'เลือกรูปไม่สำเร็จ: $error';
  }

  @override
  String authUpdateProfileFailed(String error) {
    return 'อัปเดตโปรไฟล์ไม่สำเร็จ: $error';
  }

  @override
  String get premiumSaveAbout44 => 'ประหยัด ~44%';

  @override
  String get premiumBestValue => 'คุ้มที่สุด';

  @override
  String get premiumIapUnavailable => 'ซื้อในแอปไม่ได้';

  @override
  String get premiumProductNotFound => 'ไม่พบสินค้า';

  @override
  String get premiumPlanUnavailable =>
      'ตอนนี้บัญชีของคุณยังใช้แพ็กเกจนี้ไม่ได้';

  @override
  String get premiumRestoreFailed => 'กู้คืนการซื้อไม่สำเร็จ';

  @override
  String get premiumPurchaseFailed => 'ซื้อไม่สำเร็จ';

  @override
  String get premiumVerificationFailed => 'ตรวจสอบไม่สำเร็จ';

  @override
  String premiumPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
      one: '1 วัน',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สัปดาห์',
      one: '1 สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือน',
      one: '1 เดือน',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปี',
      one: '1 ปี',
    );
    return '$_temp0';
  }

  @override
  String premiumLimitUsed(int count, int limit, String items) {
    return 'คุณใช้$itemsฟรีไปแล้ว $count จาก $limit';
  }

  @override
  String premiumLimitUpgrade(String items) {
    return 'อัปเกรดเป็น Premium เพื่อใช้$itemsไม่จำกัดและอีกมากมาย!';
  }

  @override
  String premiumFreeLimitMessage(int limit, String items) {
    return 'คุณใช้$itemsครบ $limit ตามสิทธิ์แบบฟรีแล้ว อัปเกรดเป็น Premium เพื่อใช้$itemsไม่จำกัด';
  }

  @override
  String get premiumLimitWallets => 'กระเป๋าเงิน';

  @override
  String get premiumLimitCategories => 'หมวดหมู่ที่สร้างเอง';

  @override
  String get premiumLimitBudgets => 'งบที่ใช้อยู่';

  @override
  String get premiumLimitObjectives => 'เป้าหมายที่กำลังทำ';

  @override
  String get premiumLimitPaymentMethods => 'วิธีชำระเงิน';

  @override
  String get backupErrNotJson =>
      'ไฟล์นี้ไม่ใช่ข้อมูลสำรอง — อ่านเป็น JSON ไม่ได้';

  @override
  String get backupErrNotOurs => 'ไฟล์นี้ไม่ใช่ข้อมูลสำรองจาก The Accountant';

  @override
  String get backupErrNewerVersion =>
      'ข้อมูลสำรองนี้มาจากแอปเวอร์ชันใหม่กว่า อัปเดต The Accountant แล้วลองอีกครั้ง';

  @override
  String backupErrTooOld(int version, int oldest) {
    return 'ข้อมูลสำรองนี้มาจากแอปเวอร์ชันเก่าเกินกว่าจะอ่านได้ (ฐานข้อมูล $version เก่าสุดที่รองรับ $oldest)';
  }

  @override
  String get backupErrNoData => 'ไม่มีข้อมูลในข้อมูลสำรองนี้';

  @override
  String backupErrSectionDamaged(String section) {
    return 'ส่วน “$section” ของข้อมูลสำรองนี้เสียหาย';
  }

  @override
  String get backupErrNoHeader =>
      'ข้อมูลสำรองนี้ไม่มีส่วนหัวที่บอกว่าเป็นไฟล์อะไร';

  @override
  String get backupErrNoSchemaVersion =>
      'ข้อมูลสำรองนี้ไม่ได้บอกว่ามาจากฐานข้อมูลเวอร์ชันใด จึงกู้คืนอย่างปลอดภัยไม่ได้';

  @override
  String get backupErrNoDate => 'ข้อมูลสำรองนี้ไม่ได้บอกว่าสำรองไว้เมื่อไร';

  @override
  String get backupErrDamaged => 'ไฟล์สำรองนี้เสียหาย';

  @override
  String get backupErrWrongKey =>
      'ข้อมูลสำรองนี้เป็นของบัญชีอื่น หรือไฟล์ถูกแก้ไข เข้าสู่ระบบด้วยบัญชีที่สร้างไฟล์นี้เพื่อกู้คืน';

  @override
  String get backupErrNoPassphraseLock =>
      'ข้อมูลสำรองนี้เปิดด้วยวลีรหัสผ่านไม่ได้';

  @override
  String get backupErrNeedsSecret =>
      'ข้อมูลสำรองนี้ป้องกันด้วยวลีรหัสผ่าน ใส่วลีรหัสผ่านหรือรหัสกู้คืนเพื่อกู้คืนข้อมูล';

  @override
  String get backupErrWrongSecret =>
      'วลีรหัสผ่านหรือรหัสกู้คืนนี้เปิดข้อมูลสำรองไม่ได้';

  @override
  String backupErrNewerSchema(int version, int supported) {
    return 'ข้อมูลสำรองนี้มาจากแอปเวอร์ชันใหม่กว่า (ฐานข้อมูล $version เวอร์ชันนี้อ่านได้ถึง $supported) อัปเดต The Accountant แล้วลองอีกครั้ง';
  }

  @override
  String backupDriveUnreachable(String error) {
    return 'เชื่อมต่อ Google Drive ไม่ได้: $error';
  }

  @override
  String get backupDriveNotAllowed =>
      'The Accountant ยังไม่ได้รับอนุญาตให้ใช้ Google Drive';

  @override
  String get backupDriveNoFolder =>
      'Google Drive สร้างโฟลเดอร์เก็บข้อมูลสำรองไม่ได้';

  @override
  String get backupDriveNoFileId =>
      'Google Drive รับข้อมูลสำรองแล้ว แต่ไม่ได้บอกว่าเก็บไว้ที่ไหน';

  @override
  String get backupDriveTimeout => 'Google Drive ตอบช้าเกินไป ลองใหม่ภายหลัง';

  @override
  String get backupDriveOffline =>
      'เชื่อมต่อ Google Drive ไม่ได้ ลองอีกครั้งเมื่อออนไลน์';

  @override
  String get backupDriveDenied =>
      'Google Drive ปฏิเสธคำขอ อนุญาตการเข้าถึงอีกครั้งแล้วลองใหม่';

  @override
  String get backupDriveFileGone => 'ข้อมูลสำรองนี้ไม่อยู่ใน Google Drive แล้ว';

  @override
  String backupDriveHttpError(int status, String reason) {
    return 'Google Drive ตอบกลับ $status $reason';
  }

  @override
  String get backupDriveTryAgainSoon => 'ลองอีกครั้งในอีกสักครู่';

  @override
  String backupTakeFailed(String error) {
    return 'สำรองข้อมูลไม่ได้: $error';
  }

  @override
  String get backupUnrestorableNewer => 'มาจากแอปเวอร์ชันใหม่กว่า';

  @override
  String get backupUnrestorableOlder =>
      'เก่าเกินกว่าที่แอปเวอร์ชันนี้จะอ่านได้';

  @override
  String get backupKeyUnusable =>
      'เซิร์ฟเวอร์ส่งกุญแจเข้ารหัสที่ใช้ไม่ได้มา ลองใหม่ภายหลัง';

  @override
  String get backupKeyNeedsSignIn =>
      'เข้าสู่ระบบเพื่อสำรองหรือกู้คืนข้อมูล — ข้อมูลสำรองเข้ารหัสด้วยบัญชีของคุณ';

  @override
  String get backupKeyNeedsInternet =>
      'เชื่อมต่ออินเทอร์เน็ตหนึ่งครั้งเพื่อให้เข้ารหัสข้อมูลได้ แล้วลองอีกครั้ง';

  @override
  String get backupKeyLocked =>
      'ข้อมูลของคุณป้องกันด้วยวลีรหัสผ่าน ปลดล็อกในเครื่องนี้ก่อน';

  @override
  String get backupFrequencyManual => 'เฉพาะเมื่อฉันสั่ง';

  @override
  String get backupFrequencyDaily => 'ทุกวัน';

  @override
  String get backupFrequencyWeekly => 'ทุกสัปดาห์';

  @override
  String get backupFrequencyMonthly => 'ทุกเดือน';

  @override
  String get backupIntro =>
      'ข้อมูลสำรองคือไฟล์เดียวที่เก็บทุกอย่างในเครื่องนี้ — ทุกรายการ บัญชี งบประมาณ และเป้าหมาย เก็บไว้ในที่ปลอดภัย แล้วข้อมูลจะไม่มีวันหายไปถาวร';

  @override
  String get backupSectionOnDevice => 'ในเครื่องนี้';

  @override
  String get backupSectionGoogleDrive => 'Google Drive';

  @override
  String get backupSectionInDrive => 'ข้อมูลสำรองใน Drive';

  @override
  String backupBackedUpCount(int count) {
    return 'สำรอง $count รายการแล้ว';
  }

  @override
  String get backupSaveDialogTitle => 'บันทึกข้อมูลสำรอง';

  @override
  String get backupChooseFileTitle => 'เลือกไฟล์สำรอง';

  @override
  String backupFileUnreadable(String error) {
    return 'อ่านไฟล์นี้ไม่ได้: $error';
  }

  @override
  String backupTakenOn(String date) {
    return 'สำรองเมื่อ $date';
  }

  @override
  String backupTakenOnDevice(String date, String device) {
    return 'สำรองเมื่อ $date จาก $device';
  }

  @override
  String backupBelongedTo(String email) {
    return 'เป็นของ $email';
  }

  @override
  String get backupDifferentAccountWarning =>
      'นี่ไม่ใช่บัญชีที่เข้าสู่ระบบอยู่ การกู้คืนจะนำข้อมูลของคนอื่นมาไว้ในเครื่องนี้';

  @override
  String get backupRestoreEraseWarning =>
      'ทุกอย่างในเครื่องนี้จะถูกลบและแทนที่ สิ่งที่ยังไม่ซิงค์จะหายไป และย้อนกลับไม่ได้';

  @override
  String backupRestoredCount(int count) {
    return 'กู้คืน $count รายการแล้ว';
  }

  @override
  String backupRestoredPartial(int count) {
    return 'กู้คืน $count รายการแล้ว บางส่วนของไฟล์ใช้กับเวอร์ชันนี้ไม่ได้จึงข้ามไป';
  }

  @override
  String backupRestoreFailed(String error) {
    return 'ไม่มีอะไรเปลี่ยนแปลง — กู้คืนไม่สำเร็จ: $error';
  }

  @override
  String get backupConnectDriveSubtitle =>
      'ข้อมูลสำรองจะอยู่ในโฟลเดอร์ส่วนตัวที่มีแค่แอปนี้เปิดได้ แอปไม่อ่านไฟล์อื่นของคุณ';

  @override
  String get backupDriveConnectedTitle => 'เชื่อมต่อ Google Drive แล้ว';

  @override
  String backupDriveFolderFirst(String folder) {
    return 'ข้อมูลสำรองจากเครื่องนี้จะไปอยู่ในโฟลเดอร์ชื่อ “$folder” ใน Drive ของคุณ';
  }

  @override
  String backupDriveFolder(String folder) {
    return 'ข้อมูลสำรองอยู่ใน “$folder” ใน Drive ของคุณ';
  }

  @override
  String get backupNoneYet => 'เครื่องนี้ยังไม่เคยสำรองข้อมูล';

  @override
  String backupLastBackedUp(String date) {
    return 'สำรองล่าสุด $date';
  }

  @override
  String backupKeepSubtitle(int count) {
    return '$count ชุด — ชุดเก่าจะถูกลบเมื่อมีชุดใหม่';
  }

  @override
  String get backupDisconnectSubtitle =>
      'หยุดสำรองอัตโนมัติ ข้อมูลที่บันทึกไว้แล้วจะไม่ถูกลบ';

  @override
  String backupListFailed(String error) {
    return 'แสดงข้อมูลสำรองไม่ได้: $error';
  }

  @override
  String get backupDriveNotGranted => 'ไม่ได้รับอนุญาตให้เข้าถึง Google Drive';

  @override
  String get backupDriveConnected => 'เชื่อมต่อ Google Drive แล้ว';

  @override
  String backupDriveConnectFailed(String error) {
    return 'เชื่อมต่อ Google Drive ไม่ได้: $error';
  }

  @override
  String get backupDisconnectBody =>
      'การสำรองอัตโนมัติจะหยุด ข้อมูลสำรองใน Drive ยังอยู่ที่เดิม และเชื่อมต่อใหม่ได้ทุกเมื่อ';

  @override
  String backupSavedToDrive(String name) {
    return 'บันทึก $name ลง Google Drive แล้ว';
  }

  @override
  String backupCopyFailed(String error) {
    return 'บันทึกข้อมูลสำรองนี้ไม่ได้: $error';
  }

  @override
  String get backupDeleteBody => 'จะถูกลบออกจาก Google Drive ถาวร';

  @override
  String get backupRefresh => 'รีเฟรช';

  @override
  String get ppErrKdfParams => 'พารามิเตอร์สร้างกุญแจใช้ไม่ได้';

  @override
  String get ppErrKdfAlgorithm => 'ไม่รู้จักอัลกอริทึมสร้างกุญแจ';

  @override
  String get onboardingIntroAccountsTitle => 'ทุกบัญชี ยอดเดียว';

  @override
  String get onboardingIntroAccountsBody =>
      'เงินสด บัตร และเงินเก็บอยู่ด้วยกัน เห็นชัดว่าตอนนี้เหลือเงินจริงเท่าไร';

  @override
  String get onboardingIntroBudgetsTitle => 'งบที่เตือนก่อนสาย';

  @override
  String get onboardingIntroBudgetsBody =>
      'ตั้งวงเงินแต่ละหมวดหมู่ แอปคอยดูยอดและเตือนก่อนเกิน ไม่ใช่หลังเกิน';

  @override
  String get onboardingIntroAskTitle => 'ถามเรื่องการใช้จ่ายของคุณ';

  @override
  String get onboardingIntroAskBody =>
      'สแกนใบเสร็จ หรือถามว่าเดือนที่แล้วเงินไปไหน แล้วรับคำตอบจากข้อมูลของคุณ';

  @override
  String get onboardingIntroThemeTitle => 'แต่งให้เป็นสไตล์คุณ';

  @override
  String get onboardingIntroThemeBody =>
      'เลือกธีมตอนนี้ หรือเปลี่ยนในการตั้งค่าได้ทุกเมื่อ';

  @override
  String get onboardingCreateYourAccount => 'สร้างบัญชีของคุณ';

  @override
  String get onboardingNext => 'ถัดไป';

  @override
  String get onboardingCurrencyInfo =>
      'จะใช้เป็นสกุลเงินหลักของคุณ เพิ่มบัญชีสกุลเงินอื่นทีหลังได้';

  @override
  String get onboardingTypeCash => 'เงินสด';

  @override
  String get onboardingTypeBank => 'บัญชีธนาคาร';

  @override
  String get onboardingTypeCard => 'บัตรเครดิต';

  @override
  String get onboardingTypeDeposit => 'เงินฝาก';

  @override
  String get onboardingTypeInvestment => 'การลงทุน';

  @override
  String get onboardingTypeAsset => 'ทรัพย์สิน';

  @override
  String onboardingDayN(int day) {
    return 'วันที่ $day';
  }

  @override
  String get onboardingAllSet => 'พร้อมแล้ว!';

  @override
  String onboardingCompleteFailed(String error) {
    return 'ตั้งค่าเริ่มต้นไม่สำเร็จ: $error';
  }

  @override
  String get onboardingSkipFailed => 'ข้ามการตั้งค่าเริ่มต้นไม่สำเร็จ';

  @override
  String get startupOfflineConfirmBody =>
      'ข้อมูลของคุณยังอยู่ที่เดิม — ไม่มีอะไรในเครื่องนี้หรือบนคลาวด์ถูกลบ\n\nแต่ถ้าบัญชีมีข้อมูลบันทึกไว้ สิ่งที่คุณเพิ่มตอนนี้จะอยู่รวมกับข้อมูลเดิมเมื่อกู้คืน — อาจมีรายการซ้ำให้ต้องจัดการ';

  @override
  String get startupDataInCloudTitle => 'ข้อมูลของคุณรออยู่บนคลาวด์';

  @override
  String get startupLoadFailedTitle => 'โหลดบัญชีของคุณไม่สำเร็จ';

  @override
  String get startupGenericReason => 'มีบางอย่างผิดพลาดขณะตรวจสอบบัญชีนี้';

  @override
  String get startupUseWithoutRestoring => 'ใช้แอปโดยไม่กู้คืน';

  @override
  String get legalTermsTab => 'ข้อกำหนด';

  @override
  String get legalConsent =>
      'ฉันได้อ่านและยอมรับนโยบายความเป็นส่วนตัวและข้อกำหนดและเงื่อนไข';

  @override
  String get walkthroughGotIt => 'เข้าใจแล้ว!';

  @override
  String get settingsFaqSectionGettingStarted => 'เริ่มต้นใช้งาน';

  @override
  String get settingsFaq01Question => 'เพิ่มรายการอย่างไร';

  @override
  String get settingsFaq01Answer =>
      'แตะปุ่ม + ด้านล่างของหน้าแรก ใส่จำนวนเงิน เลือกหมวดหมู่และกระเป๋าเงิน จะเพิ่มโน้ตด้วยก็ได้ แล้วแตะ “บันทึก”';

  @override
  String get settingsFaq02Question => 'กระเป๋าเงินกับหมวดหมู่ต่างกันอย่างไร';

  @override
  String get settingsFaq02Answer =>
      'กระเป๋าเงินคือที่ที่เงินของคุณอยู่ (เช่น เงินสด บัญชีธนาคาร บัตรเครดิต) ส่วนหมวดหมู่บอกว่าใช้เงินไปกับอะไรหรือได้มาจากไหน (เช่น อาหาร เงินเดือน ความบันเทิง)';

  @override
  String get settingsFaq03Question => 'ปรับรูปแบบวันที่และตัวเลขอย่างไร';

  @override
  String get settingsFaq03Answer =>
      'ไปที่ การตั้งค่า > ภาษาและภูมิภาค คุณเปลี่ยนสกุลเงินหลัก รูปแบบวันที่ (เช่น DD/MM/YYYY หรือ MM/DD/YYYY) และรูปแบบตัวเลข (เช่น 1,234.56 หรือ 1.234,56) ได้ พร้อมตัวอย่างให้ดูทันที';

  @override
  String get settingsFaqSectionTransactions => 'รายการ';

  @override
  String get settingsFaq04Question => 'บันทึกรายการประจำได้ไหม';

  @override
  String get settingsFaq04Answer =>
      'ได้! ตอนเพิ่มรายการ ให้เปิดตัวเลือก “รายการประจำ” ตั้งให้ทำซ้ำรายวัน รายสัปดาห์ รายเดือน หรือรายปีได้ แล้วแอปจะสร้างรายการให้อัตโนมัติ';

  @override
  String get settingsFaq05Question => 'โอนเงินระหว่างกระเป๋าเงินอย่างไร';

  @override
  String get settingsFaq05Answer =>
      'ตอนเพิ่มรายการ เลือกประเภท “โอน” เลือกกระเป๋าเงินต้นทางและปลายทาง แล้วใส่จำนวนเงิน แอปจะหักจากกระเป๋าหนึ่งและเพิ่มให้อีกกระเป๋าเอง';

  @override
  String get settingsFaq06Question => 'รายการที่จะถึงคืออะไร';

  @override
  String get settingsFaq06Answer =>
      'รายการที่จะถึงคือรายจ่ายหรือรายรับในอนาคตที่ยังไม่ได้จ่าย จะไม่กระทบยอดคงเหลือจนกว่าคุณจะทำเครื่องหมายว่าจ่ายแล้ว ดูรายการที่เกินกำหนดและที่จะถึงได้ในส่วนรายการ';

  @override
  String get settingsFaq07Question => 'ติดตามค่าสมาชิกอย่างไร';

  @override
  String get settingsFaq07Answer =>
      'ตอนเพิ่มรายการ ตั้งประเภทพิเศษเป็น “ค่าสมาชิก” เพื่อระบุว่าเป็นค่าบริการที่จ่ายประจำ คุณดูค่าสมาชิกทั้งหมดได้ในที่เดียว และรู้ว่าเดือนหนึ่งจ่ายไปเท่าไร';

  @override
  String get settingsFaq08Question =>
      'การติดตามเงินให้ยืมและหนี้สินทำงานอย่างไร';

  @override
  String get settingsFaq08Answer =>
      'ใช้ “ให้ยืม” กับเงินที่คุณให้คนอื่นยืม และ “ยืม” กับเงินที่คุณยืมมา แต่ละรายการบอกจำนวนเงิน ใครติดใคร และจ่ายคืนไปเท่าไรแล้ว บันทึกการจ่ายบางส่วนได้ และทำเครื่องหมายว่าเคลียร์แล้วเมื่อคืนครบ';

  @override
  String get settingsFaq09Question => 'เพิ่มโน้ตหรือใบเสร็จในรายการได้ไหม';

  @override
  String get settingsFaq09Answer =>
      'ได้ เมื่อเพิ่มหรือแก้ไขรายการ คุณพิมพ์ในช่องโน้ตได้ และยังสแกนใบเสร็จได้ด้วย ระบบจะกรอกจำนวนเงิน วันที่ และร้านให้ คุณแค่ตรวจสอบ';

  @override
  String get settingsFaqSectionWalletsCurrencies => 'กระเป๋าเงินและสกุลเงิน';

  @override
  String get settingsFaq10Question => 'จัดการหลายบัญชีอย่างไร';

  @override
  String get settingsFaq10Answer =>
      'เปิด เพิ่มเติม > กระเป๋าเงิน หรือแตะ กระเป๋าเงิน บนการ์ดทรัพย์สินสุทธิในหน้าวันนี้ เพิ่มได้มากเท่าที่ต้องการ ทั้งเงินสด บัญชีธนาคาร บัตรเครดิต และอื่นๆ แต่ละรายการมีชื่อ ไอคอน สี และสกุลเงินของตัวเอง บัตรเครดิตมีวงเงินและวันตัดรอบบิลด้วย คุณจึงเห็นวงเงินที่เหลือ';

  @override
  String get settingsFaq11Question => 'ใช้หลายสกุลเงินได้ไหม';

  @override
  String get settingsFaq11Answer =>
      'ได้! แต่ละกระเป๋าเงินมีสกุลเงินของตัวเองได้ แอปแปลงสกุลเงินให้อัตโนมัติด้วยอัตราแลกเปลี่ยนล่าสุด และคุณกำหนดอัตราเองได้ที่ การตั้งค่า > ภาษาและภูมิภาค';

  @override
  String get settingsFaq12Question => 'การแปลงสกุลเงินทำงานอย่างไร';

  @override
  String get settingsFaq12Answer =>
      'แต่ละกระเป๋าเงินใช้สกุลเงินต่างกันได้ แอปแปลงจำนวนเงินให้อัตโนมัติด้วยอัตราแลกเปลี่ยนที่อัปเดตทุกไม่กี่ชั่วโมง คุณกำหนดอัตราของคู่สกุลเงินใดก็ได้ที่ การตั้งค่า > ภาษาและภูมิภาค แอปรองรับมากกว่า 150 สกุลเงินและดึงอัตราให้อัตโนมัติ';

  @override
  String get settingsFaq13Question =>
      'ถ้าลบหมวดหมู่ที่มีรายการอยู่จะเป็นอย่างไร';

  @override
  String get settingsFaq13Answer =>
      'รายการเหล่านั้นจะย้ายไปที่ “ไม่มีหมวดหมู่” จากนั้นคุณย้ายไปหมวดหมู่อื่นหรือปล่อยไว้แบบนั้นก็ได้';

  @override
  String get settingsFaq14Question => 'หมวดหมู่ย่อยคืออะไร ใช้อย่างไร';

  @override
  String get settingsFaq14Answer =>
      'คุณสร้างหมวดหมู่ย่อยใต้หมวดหมู่หลักได้เพื่อให้ละเอียดขึ้น เช่น ใต้ “อาหาร” อาจมี “ของสด” “ร้านอาหาร” และ “กาแฟ” หมวดหมู่ย่อยช่วยให้เห็นชัดว่าเงินไปไหนบ้าง';

  @override
  String get settingsFaq15Question => 'การปรับยอดคืออะไร';

  @override
  String get settingsFaq15Answer =>
      'การปรับยอดช่วยแก้ยอดคงเหลือของกระเป๋าเงินเมื่อไม่ตรงกับยอดจริง แอปจะสร้างรายการพิเศษเพื่อให้ยอดตรงกับความจริง โดยไม่ต้องเพิ่มรายรับหรือรายจ่ายเอง';

  @override
  String get settingsFaqSectionBudgetsGoals => 'งบประมาณและเป้าหมาย';

  @override
  String get settingsFaq16Question => 'ตั้งงบประมาณอย่างไร';

  @override
  String get settingsFaq16Answer =>
      'ไปที่ เพิ่มเติม > งบประมาณ แล้วสร้างใหม่ เลือกชื่อ วงเงิน ช่วงเวลา (รายวัน รายสัปดาห์ รายเดือน รายปี หรือกำหนดเอง) และหมวดหมู่ คุณจะได้รับแจ้งเตือนเมื่อใกล้ถึงวงเงิน และอีกครั้งหากใช้เกิน';

  @override
  String get settingsFaq17Question => 'เป้าหมายการออมคืออะไร';

  @override
  String get settingsFaq17Answer =>
      'เป้าหมายการออมให้คุณตั้งยอดเงินที่อยากเก็บ สร้างเป้าหมายในส่วนเป้าหมาย ตั้งยอด แล้วลิงก์รายการเข้ามาเพื่อดูความคืบหน้า แอปจะแสดงแถบและเปอร์เซ็นต์ที่ทำได้';

  @override
  String get settingsFaq18Question => 'ติดตามเงินกู้อย่างไร';

  @override
  String get settingsFaq18Answer =>
      'สร้างเป้าหมายแบบเงินกู้ในส่วนเป้าหมายโดยใส่ยอดที่ค้างทั้งหมด เมื่อจ่ายแต่ละครั้ง ให้ลิงก์รายการนั้นเข้ากับเงินกู้เพื่อดูความคืบหน้า แอปจะแสดงว่าจ่ายไปแล้วเท่าไรและเหลือเท่าไร';

  @override
  String get settingsFaqSectionDataSync => 'ข้อมูลและการซิงค์';

  @override
  String get settingsFaq19Question => 'ซิงค์คลาวด์ทำงานอย่างไร';

  @override
  String get settingsFaq19Answer =>
      'ซิงค์คลาวด์ทำให้ข้อมูลตรงกันทุกอุปกรณ์ เปิดได้ที่ การตั้งค่า > จัดการข้อมูล > ซิงค์คลาวด์ แอปจะซิงค์อัตโนมัติทุก 15 นาทีและเมื่อเปิดแอป หรือแตะ “ซิงค์ตอนนี้” เพื่อซิงค์ทันที เป็นฟีเจอร์ Premium';

  @override
  String get settingsFaq20Question => 'ส่งออกข้อมูลอย่างไร';

  @override
  String get settingsFaq20Answer =>
      'ไปที่ เพิ่มเติม > ส่งออกข้อมูล เลือกวันที่แล้วแตะส่งออก ไฟล์ CSV สำหรับสเปรดชีตใช้ฟรี ส่วนรายงาน PDF อยู่ใน Premium หรือปลดล็อกหนึ่งฉบับได้ด้วยการดูโฆษณาสั้นๆ';

  @override
  String get settingsFaq21Question => 'ถ้าล้างข้อมูลจะเป็นอย่างไร';

  @override
  String get settingsFaq21Answer =>
      'ไปที่ การตั้งค่า > ความเป็นส่วนตัวและความปลอดภัย “ล้างแคช” จะลบข้อมูลชั่วคราวและซิงค์ใหม่โดยไม่ลบรายการของคุณ ส่วน “ล้างข้อมูลทั้งหมด” จะลบทุกอย่างถาวร — ต้องพิมพ์ DELETE เพื่อยืนยัน และย้อนกลับไม่ได้';

  @override
  String get settingsFaqSectionPremiumAiFeatures => 'ฟีเจอร์ Premium และ AI';

  @override
  String get settingsFaq22Question => 'Premium มีฟีเจอร์อะไรบ้าง';

  @override
  String get settingsFaq22Answer =>
      'Premium ให้คุณใช้ AI ไม่จำกัด (โค้ช สรุปรายเดือน อ่านใบเสร็จ และเพิ่มรายการด้วยการบรรยาย) ซิงค์คลาวด์ระหว่างอุปกรณ์ รายงาน PDF และธีมพรีเมียมทั้งหมด โดยไม่มีโฆษณา';

  @override
  String get settingsFaq23Question => 'แบบฟรีจำกัดอะไรบ้าง';

  @override
  String get settingsFaq23Answer =>
      'ไม่จำกัดจำนวนกระเป๋าเงิน หมวดหมู่ งบประมาณ เป้าหมาย หรือวิธีชำระเงิน การสำรองข้อมูลและส่งออก CSV ก็ฟรีเช่นกัน เวอร์ชันฟรีใช้ AI ได้ 10 ครั้งต่อเดือน และดูโฆษณาสั้นๆ เพื่อรับเพิ่มได้';

  @override
  String get settingsFaq24Question => 'ผู้ช่วย AI ทำอะไรได้บ้าง';

  @override
  String get settingsFaq24Answer =>
      'โค้ชการเงินตอบคำถามเรื่องเงินของคุณ: เงินไปไหน งบและเป้าหมายเป็นไปตามแผนไหม มีบิลอะไรกำลังจะถึง และจะใช้น้อยลงหรือเก็บมากขึ้นได้อย่างไร โค้ชเห็นสรุปตัวเลขของคุณ (ยอดรวม หมวดหมู่ งบประมาณ เป้าหมาย บิล และรายการล่าสุด) คำตอบจึงมาจากตัวเลขจริง และแนะนำคำถามต่อให้ทุกครั้ง คำตอบเป็นแนวทางทั่วไป ไม่ใช่คำแนะนำทางการเงินจากผู้เชี่ยวชาญ บทสนทนาจะบันทึกไว้ให้คุยต่อได้ และลบได้ทุกเมื่อ';

  @override
  String get settingsFaq25Question => 'การเจาะลึกด้วย AI ทำงานอย่างไร';

  @override
  String get settingsFaq25Answer =>
      'สรุปรายเดือน (สถิติ > เจาะลึกการใช้จ่าย) เทียบเดือนนี้กับเดือนที่แล้ว: ได้รับและใช้ไปเท่าไร และแต่ละหมวดหมู่เปลี่ยนไปอย่างไร แตะ “เขียนสรุปให้ฉัน” แล้ว AI จะเลือกเรื่องที่น่าสนใจพร้อมแนะนำหนึ่งอย่างให้ลองทำ ตัวเลขดูได้ฟรีทุกคน ส่วนการเขียนสรุปใช้สิทธิ์ AI 1 ครั้ง';

  @override
  String get settingsFaq26Question => 'การจัดหมวดหมู่อัจฉริยะคืออะไร';

  @override
  String get settingsFaq26Answer =>
      'เมื่อคุณเลือกหมวดหมู่ให้รายการเอง แอปจะจำว่าชื่อนั้นอยู่หมวดหมู่ไหนและเลือกให้ในครั้งหน้า (ดูและแก้ไขได้ใน “กฎตามชื่อรายการ”) สำหรับรายการใหม่ แตะปุ่มประกายในหน้าเพิ่มรายการแล้วใช้ “เล่าให้ฟัง” พิมพ์เช่น “ข้าวเที่ยง 80 เมื่อวาน จ่ายเงินสด” AI จะกรอกจำนวนเงิน วันที่ หมวดหมู่ และบัญชีให้คุณตรวจ';

  @override
  String get settingsFaq27Question => 'การสแกนใบเสร็จด้วย AI ทำงานอย่างไร';

  @override
  String get settingsFaq27Answer =>
      'ถ่ายรูปหรือเลือกรูปใบเสร็จ โทรศัพท์จะอ่านข้อความในเครื่องแล้วเสนอชื่อร้านและยอดรวม แตะ “อ่านด้วย AI” เพื่อให้ AI หายอดรวมจริง วันที่ สินค้าแต่ละชิ้น และหมวดหมู่ที่ใช่ แม้ใบเสร็จจะอ่านยาก แอปส่งเฉพาะข้อความ ไม่เคยส่งรูป คุณตรวจและแก้ไขได้ก่อนบันทึก การอ่านด้วย AI ใช้สิทธิ์ AI 1 ครั้ง';

  @override
  String get settingsFaq28Question => 'ใช้ AI ได้กี่ครั้ง และโฆษณามีไว้ทำอะไร';

  @override
  String get settingsFaq28Answer =>
      'ทุกคนได้สิทธิ์ AI ฟรีเดือนละ 10 ครั้ง และเริ่มใหม่ทุกวันที่ 1 ถ้าอยากได้เพิ่ม เลือกดูโฆษณาสั้นๆ แลกได้ครั้งละ 1 สิทธิ์ สูงสุดอีก 10 ครั้งต่อเดือน โฆษณายังใช้ปลดล็อกการลองธีม Premium 24 ชั่วโมงหรือการส่งออก PDF ได้ด้วย โฆษณาจะเล่นเมื่อคุณแตะปุ่มและยืนยันเท่านั้น ไม่มีแบนเนอร์และไม่มีอะไรเด้งขึ้นมาเอง สมาชิก Premium ใช้ AI และทุกอย่างได้ไม่จำกัดโดยไม่มีโฆษณาเลย';

  @override
  String get settingsFaq29Question => 'จัดการการซื้อ Premium อย่างไร';

  @override
  String get settingsFaq29Answer =>
      'แพ็กเกจของคุณเรียกเก็บเงินผ่านสโตร์ที่คุณดาวน์โหลดแอป เปิดการตั้งค่าการสมัครสมาชิกในสโตร์นั้นเพื่อดู เปลี่ยน หรือยกเลิก Premium มีแบบรายเดือน รายปี หรือจ่ายครั้งเดียวใช้ตลอดชีพ';

  @override
  String get settingsFaqSectionPrivacySecurity =>
      'ความเป็นส่วนตัวและความปลอดภัย';

  @override
  String get settingsFaq30Question => 'ตั้งล็อกด้วยไบโอเมตริกอย่างไร';

  @override
  String get settingsFaq30Answer =>
      'ไปที่ การตั้งค่า > ความเป็นส่วนตัวและความปลอดภัย แล้วเปิด “ล็อกด้วยไบโอเมตริก” จากนั้นต้องใช้ลายนิ้วมือหรือใบหน้าเพื่อเปิดแอป และตั้งเวลาล็อกอัตโนมัติเมื่อไม่ได้ใช้งานได้ด้วย';

  @override
  String get settingsFaq31Question => 'ข้อมูลการเงินของฉันปลอดภัยไหม';

  @override
  String get settingsFaq31Answer =>
      'ปลอดภัย ข้อมูลทั้งหมดเก็บอยู่ในเครื่องของคุณ ถ้าเปิดซิงค์คลาวด์ ข้อมูลจะเข้ารหัสระหว่างส่ง เราไม่เคยแชร์ข้อมูลการเงินของคุณกับบุคคลที่สาม อ่านนโยบายความเป็นส่วนตัวได้ที่ การตั้งค่า > เกี่ยวกับ';

  @override
  String get txnLoadPaymentMethodsFailed => 'โหลดวิธีชำระเงินไม่สำเร็จ';

  @override
  String get txnAddPaymentMethodFailed => 'เพิ่มวิธีชำระเงินไม่สำเร็จ';

  @override
  String get txnPaymentMethodNotFound => 'ไม่พบวิธีชำระเงิน';

  @override
  String get txnUpdatePaymentMethodFailed => 'อัปเดตวิธีชำระเงินไม่สำเร็จ';

  @override
  String get txnDeletePaymentMethodFailed => 'ลบวิธีชำระเงินไม่สำเร็จ';

  @override
  String txnLoadFailed(String error) {
    return 'โหลดรายการไม่สำเร็จ: $error';
  }

  @override
  String get txnAddFailed => 'เพิ่มรายการไม่สำเร็จ';

  @override
  String txnAddFailedWithError(String error) {
    return 'เพิ่มรายการไม่สำเร็จ: $error';
  }

  @override
  String get txnNotFound => 'ไม่พบรายการ';

  @override
  String get txnUpdateFailed => 'อัปเดตรายการไม่สำเร็จ';

  @override
  String txnNotATransfer(String id) {
    return 'รายการ $id ไม่ใช่การโอน';
  }

  @override
  String txnUpdateTransferFailed(String error) {
    return 'อัปเดตการโอนไม่สำเร็จ: $error';
  }

  @override
  String get txnDeleteFailed => 'ลบรายการไม่สำเร็จ';

  @override
  String txnLoadTransfersFailed(String error) {
    return 'โหลดรายการโอนไม่สำเร็จ: $error';
  }

  @override
  String txnCreateTransferFailed(String error) {
    return 'สร้างการโอนไม่สำเร็จ: $error';
  }

  @override
  String txnDeleteTransferFailed(String error) {
    return 'ลบการโอนไม่สำเร็จ: $error';
  }

  @override
  String txnLoadDataFailed(String error) {
    return 'โหลดข้อมูลไม่สำเร็จ: $error';
  }

  @override
  String txnMarkPaidFailed(String error) {
    return 'ทำเครื่องหมายว่าจ่ายแล้วไม่สำเร็จ: $error';
  }

  @override
  String txnMarkUnpaidFailed(String error) {
    return 'ทำเครื่องหมายว่ายังไม่จ่ายไม่สำเร็จ: $error';
  }

  @override
  String txnSkipFailed(String error) {
    return 'ข้ามรายการไม่สำเร็จ: $error';
  }

  @override
  String creditReceivedTitle(String title) {
    return 'ได้รับคืน: $title';
  }

  @override
  String creditPaidTitle(String title) {
    return 'จ่ายคืน: $title';
  }

  @override
  String creditReversedTitle(String title) {
    return 'ย้อนรายการ: $title';
  }

  @override
  String creditMarkSettledFailed(String error) {
    return 'ทำเครื่องหมายว่าเคลียร์แล้วไม่สำเร็จ: $error';
  }

  @override
  String get creditPaymentMustBePositive => 'ยอดชำระต้องมากกว่าศูนย์';

  @override
  String creditRecordPaymentFailed(String error) {
    return 'บันทึกการชำระไม่สำเร็จ: $error';
  }

  @override
  String creditMarkPendingFailed(String error) {
    return 'ทำเครื่องหมายว่ายังค้างไม่สำเร็จ: $error';
  }

  @override
  String creditRemaining(String amount) {
    return 'เหลือ: $amount';
  }

  @override
  String creditPaymentRecorded(String amount) {
    return 'บันทึกการชำระ $amount แล้ว';
  }

  @override
  String creditMarkedCollected(String title) {
    return 'บันทึกว่าได้รับคืนจาก “$title” แล้ว';
  }

  @override
  String get importFieldDescription => 'คำอธิบาย';

  @override
  String get importFieldDirection => 'ประเภท (เครดิต/เดบิต)';

  @override
  String get importMissingDate => 'คอลัมน์วันที่';

  @override
  String get importMissingAmount => 'คอลัมน์จำนวนเงิน';

  @override
  String importColumnN(int index) {
    return 'คอลัมน์ $index';
  }

  @override
  String get importNoDate => 'ไม่มีวันที่';

  @override
  String importDateMismatch(String date, String format) {
    return 'วันที่ “$date” ไม่ตรงกับ $format';
  }

  @override
  String get importAnyKnownFormat => 'รูปแบบที่รู้จัก';

  @override
  String get importNoAmount => 'ไม่มีจำนวนเงิน';

  @override
  String get importIntro =>
      'ส่งออก CSV จากธนาคารแล้วเปิดที่นี่ แอปจะจับคู่คอลัมน์ให้ และจะไม่เพิ่มอะไรจนกว่าคุณจะได้เห็นว่าจะเพิ่มอะไรบ้าง';

  @override
  String get importSavedBanks => 'ธนาคารที่บันทึกไว้';

  @override
  String get importChooseStatement => 'เลือกไฟล์รายการเดินบัญชี';

  @override
  String get importNoRows => 'ไฟล์นี้ไม่มีข้อมูล';

  @override
  String importUsingSavedMapping(String name) {
    return 'ใช้การจับคู่ที่บันทึกไว้ของ $name';
  }

  @override
  String importCouldNotRead(String error) {
    return 'อ่านไฟล์นี้ไม่ได้: $error';
  }

  @override
  String importForgetTitle(String name) {
    return 'เลิกจำ $name ไหม';
  }

  @override
  String get importForgetBody => 'ครั้งหน้าคุณจะต้องจับคู่คอลัมน์ใหม่';

  @override
  String get importColumnsHeader => 'คอลัมน์';

  @override
  String get importHowToRead => 'วิธีอ่านค่า';

  @override
  String get importWhereItGoes => 'จะเก็บไว้ที่ไหน';

  @override
  String get importWhatWillBeAdded => 'สิ่งที่จะเพิ่ม';

  @override
  String importRowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แถว',
      one: '1 แถว',
    );
    return '$_temp0';
  }

  @override
  String importColumnsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอลัมน์',
      one: '1 คอลัมน์',
    );
    return '$_temp0';
  }

  @override
  String importSeparatedBy(String separator) {
    return 'คั่นด้วย$separator';
  }

  @override
  String importMappedAs(String name) {
    return 'จับคู่แบบ $name';
  }

  @override
  String get importDelimCommas => 'จุลภาค';

  @override
  String get importDelimSemicolons => 'อัฒภาค';

  @override
  String get importDelimTabs => 'แท็บ';

  @override
  String get importDelimPipes => 'ขีดตั้ง';

  @override
  String get importRequired => 'จำเป็น';

  @override
  String get importNotImported => 'ไม่นำเข้า';

  @override
  String get importEmptySample => 'ว่าง';

  @override
  String get importPickDateColumnFirst => 'เลือกคอลัมน์วันที่ก่อน';

  @override
  String importDateDoesNotFit(String sample) {
    return '“$sample” ไม่ตรงกับรูปแบบนี้';
  }

  @override
  String importDateReadsAs(String sample, String date) {
    return '“$sample” อ่านเป็น $date';
  }

  @override
  String get importDecimalAuto => 'ดูจากไฟล์ให้เอง';

  @override
  String get importDecimalFullStop => 'จุด เช่น 1,234.56';

  @override
  String get importDecimalComma => 'จุลภาค เช่น 1.234,56';

  @override
  String get importDuplicatesHint =>
      'เทียบจากวัน จำนวนเงิน และคำอธิบาย นำเข้าไฟล์ที่ช่วงเวลาทับกันก็ไม่มีรายการซ้ำ';

  @override
  String importStillNeeds(String item) {
    return 'ยังขาด$item';
  }

  @override
  String importStillNeedsBoth(String first, String second) {
    return 'ยังขาด$firstและ$second';
  }

  @override
  String get importNothingReadable =>
      'อ่านไฟล์นี้ด้วยการตั้งค่านี้ไม่ได้เลย ตรวจรูปแบบวันที่และคอลัมน์ที่เป็นจำนวนเงิน';

  @override
  String importTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String importAmountIn(String amount) {
    return 'เข้า $amount';
  }

  @override
  String importAmountOut(String amount) {
    return 'ออก $amount';
  }

  @override
  String importAndMore(int count) {
    return 'และอีก $count';
  }

  @override
  String importLinesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'จะข้าม $count บรรทัด',
      one: 'จะข้าม 1 บรรทัด',
    );
    return '$_temp0';
  }

  @override
  String importLinesSkippedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'จะข้าม $count บรรทัด',
      one: 'จะข้าม 1 บรรทัด',
    );
    return '$_temp0';
  }

  @override
  String importLineProblem(int line, String problem) {
    return 'บรรทัด $line: $problem';
  }

  @override
  String get importAddAccountFirst => 'เพิ่มบัญชีก่อน';

  @override
  String importImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้า $count รายการ',
      one: 'นำเข้า 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String importConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้า $count รายการไหม',
      one: 'นำเข้า 1 รายการไหม',
    );
    return '$_temp0';
  }

  @override
  String get importConfirmBody =>
      'จะเพิ่มลงในข้อมูลของคุณและอัปโหลดเมื่อซิงค์ครั้งถัดไป';

  @override
  String get importConfirmDuplicates =>
      'รายการที่มีอยู่แล้วซึ่งวัน จำนวนเงิน และคำอธิบายตรงกัน จะปล่อยไว้ตามเดิม';

  @override
  String importFailed(String error) {
    return 'นำเข้าไม่สำเร็จ: $error';
  }

  @override
  String importImportedTitle(int count) {
    return 'นำเข้าแล้ว $count รายการ';
  }

  @override
  String importSkippedDuplicates(int count) {
    return 'มีอยู่แล้ว $count รายการ ปล่อยไว้ตามเดิม';
  }

  @override
  String importUnreadableLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อ่านไม่ได้ $count บรรทัด',
      one: 'อ่านไม่ได้ 1 บรรทัด',
    );
    return '$_temp0';
  }

  @override
  String importNewCategories(String names) {
    return 'หมวดหมู่ใหม่: $names';
  }

  @override
  String importUnmatchedAccounts(String names) {
    return 'ไม่มีบัญชีที่ตรงกับชื่อเหล่านี้ รายการจึงไปอยู่ในบัญชีที่คุณเลือก: $names';
  }

  @override
  String get importRememberBody =>
      'ไฟล์ถัดไปที่มีคอลัมน์แบบเดียวกันจะจับคู่แบบนี้โดยไม่ถาม';

  @override
  String get importNoHeaderCannotSave =>
      'ไฟล์ที่ไม่มีชื่อคอลัมน์จะจำไม่ได้ในครั้งหน้า จึงบันทึกไม่ได้';

  @override
  String get importTemplateSaved =>
      'บันทึกแล้ว ต่อไปไฟล์ที่มีคอลัมน์แบบนี้จะใช้การจับคู่นี้';

  @override
  String get txnTransferSameWallet =>
      'กระเป๋าเงินต้นทางและปลายทางต้องไม่ใช่อันเดียวกัน';

  @override
  String get txnTransferAmountPositive => 'ยอดโอนต้องมากกว่าศูนย์';

  @override
  String get txnTransferFeeNegative => 'ค่าธรรมเนียมโอนติดลบไม่ได้';

  @override
  String txnSourceWalletNotFound(String id) {
    return 'ไม่พบกระเป๋าเงินต้นทาง: $id';
  }

  @override
  String txnDestinationWalletNotFound(String id) {
    return 'ไม่พบกระเป๋าเงินปลายทาง: $id';
  }

  @override
  String txnTransferTitle(String from, String to) {
    return 'โอน: $from → $to';
  }

  @override
  String txnTransferWalletsMissing(String source, String destination) {
    return 'ต้องมีกระเป๋าเงินทั้งสองจึงจะโอนได้ (ต้นทาง: $source ปลายทาง: $destination)';
  }

  @override
  String txnTransferSameCurrencyReceived(
    String source,
    String destination,
    String currency,
  ) {
    return 'การโอนในสกุลเงินเดียวกันมียอดเดียว: $source และ $destination เป็น $currency ทั้งคู่ ยอดที่ได้รับจึงต่างกันไม่ได้';
  }

  @override
  String txnTransferNoRate(String from, String to, String destination) {
    return 'ไม่มีอัตราแลกเปลี่ยนระหว่าง $from กับ $to ใส่ยอดที่เข้า $destination จริง';
  }

  @override
  String txnTransferReceivedPositive(String destination) {
    return 'ยอดที่ได้รับต้องมากกว่าศูนย์ ใส่ยอดที่เข้า $destination จริง';
  }

  @override
  String txnFeeTitle(String title) {
    return 'ค่าธรรมเนียม: $title';
  }

  @override
  String txnNotFoundWithId(String id) {
    return 'ไม่พบรายการ: $id';
  }

  @override
  String get txnNotATransferNoPair =>
      'รายการนี้ไม่ใช่การโอน (ไม่มีรายการคู่กัน)';

  @override
  String txnPairedNotFound(String id) {
    return 'ไม่พบรายการคู่กัน $id จึงไม่แก้ไขการโอนเพียงครึ่งเดียว';
  }

  @override
  String walletNoSuchAccount(String id) {
    return 'ไม่มีบัญชีนี้: $id';
  }

  @override
  String get walletCorrectionTitle => 'ปรับยอด';

  @override
  String walletCorrectionNote(String name) {
    return 'ปรับ $name ให้ตรงกับยอดจริง';
  }

  @override
  String get walletMergeIntoItself => 'รวมบัญชีเข้ากับตัวเองไม่ได้';

  @override
  String get walletMergeBothMustExist => 'ต้องมีบัญชีทั้งสองจึงจะรวมได้';

  @override
  String walletMergeNoRate(String from, String to) {
    return 'ไม่มีอัตราแลกเปลี่ยนระหว่าง $from กับ $to จึงยังรวมบัญชีเหล่านี้ไม่ได้';
  }

  @override
  String get walletMergeAdjustmentTitle => 'ปรับยอดจากการรวม';

  @override
  String walletMergeAdjustmentNote(String name) {
    return 'อัตราที่ใช้โอนระหว่างบัญชีเหล่านี้ต่างจากอัตราที่ใช้รวม $name รายการนี้บันทึกส่วนต่างไว้เพื่อให้ยอดรวมเท่าเดิม';
  }

  @override
  String get splitErrNoTotal => 'ใส่ยอดบิล';

  @override
  String get splitErrNoPeople => 'เพิ่มคนที่จะหารด้วย';

  @override
  String splitErrPayerNotOnBill(String name) {
    return '$name ไม่ได้อยู่ในบิลนี้';
  }

  @override
  String get splitErrNothingToRecord =>
      'คนอื่นจ่ายและคุณไม่ได้หารด้วย จึงไม่มีอะไรต้องบันทึก';

  @override
  String get splitErrGiveOwnShare => 'ใส่ส่วนของคุณ';

  @override
  String splitErrGiveShare(String name) {
    return 'ใส่ส่วนของ $name';
  }

  @override
  String get splitErrNegativeShare => 'ส่วนที่หารติดลบไม่ได้';

  @override
  String splitErrSharesSum(String sum, String total) {
    return 'รวมทุกส่วนได้ $sum ไม่ใช่ $total';
  }

  @override
  String splitErrPercentSum(String sum) {
    return 'รวมเปอร์เซ็นต์ได้ $sum% ไม่ใช่ 100%';
  }

  @override
  String get splitErrNameTooLong => 'ชื่อต้องไม่เกิน 100 ตัวอักษร';

  @override
  String splitErrDuplicateName(String name) {
    return 'มี $name ในบิลซ้ำสองครั้ง';
  }

  @override
  String get splitErrTitleTooLong => 'ชื่อรายการต้องไม่เกิน 200 ตัวอักษร';

  @override
  String get splitErrChooseAccount => 'เลือกบัญชีที่ใช้จ่าย';

  @override
  String get splitErrOrdinaryAccount => 'เลือกบัญชีทั่วไป';

  @override
  String get splitErrYourShareNothing =>
      'ส่วนของคุณเป็นศูนย์ จึงไม่มีอะไรติดค้าง';

  @override
  String get splitErrEveryShareNothing => 'ทุกส่วนเป็นศูนย์';

  @override
  String get recurringDaily => 'ทุกวัน';

  @override
  String recurringEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count วัน',
      one: 'ทุกวัน',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count สัปดาห์',
      one: 'ทุกสัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count เดือน',
      one: 'ทุกเดือน',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count ปี',
      one: 'ทุกปี',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryOther(int count, String unit) {
    return 'ทุก $count $unit';
  }

  @override
  String get recurringUntitled => 'รายการประจำ';

  @override
  String recurringInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count วัน',
      one: 'อีก 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String get recurringNextWeek => 'สัปดาห์หน้า';

  @override
  String recurringInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count สัปดาห์',
      one: 'อีก 1 สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String get txnPmKindCard => 'บัตร';

  @override
  String get txnPmKindDigitalWallet => 'วอลเล็ตดิจิทัล';

  @override
  String get txnPmEmptyHint =>
      'เพิ่มบัตรและบัญชีที่ใช้จ่าย แล้วเลือกใช้ในรายการได้';

  @override
  String get txnPmDeleteBody =>
      'รายการที่เคยใช้วิธีนี้ยังอยู่เหมือนเดิม แค่ไม่แสดงวิธีชำระเงินอีก';

  @override
  String get txnPmNew => 'วิธีชำระเงินใหม่';

  @override
  String get txnPmEdit => 'แก้ไขวิธีชำระเงิน';

  @override
  String get txnRecentlyDeletedFooter =>
      'รายการที่ลบจะเก็บไว้สามสิบวัน จากนั้นจะถูกลบถาวร';

  @override
  String get txnUnknownCategory => 'ไม่ทราบ';

  @override
  String txnRuleSubtitle(String match, String category) {
    return '$match → $category';
  }

  @override
  String get txnRuleExactly => 'ตรงกันทุกตัว';

  @override
  String get txnRuleContaining => 'มีคำนี้อยู่';

  @override
  String get txnRulesFooter =>
      'กฎจะดูทุกส่วนของชื่อรายการ เว้นแต่คุณตั้งให้ต้องตรงกันทุกตัว แอปจะเพิ่มกฎให้ทุกครั้งที่คุณเลือกหมวดหมู่เอง';

  @override
  String get txnRulesEmptyHint =>
      'บอกแอปครั้งเดียวว่ารายการนี้อยู่หมวดหมู่ไหน แล้วแอปจะจัดให้แบบนั้นตลอดไป';

  @override
  String get txnRuleNew => 'กฎใหม่';

  @override
  String get txnRuleEdit => 'แก้ไขกฎ';

  @override
  String get txnRuleExactHint => 'เฉพาะชื่อรายการที่ตรงกันทุกตัว';

  @override
  String get txnRuleContainingHint => 'ทุกชื่อรายการที่มีคำนี้';

  @override
  String get txnKindTransfer => 'โอนระหว่างบัญชี';

  @override
  String get txnKindRecurring => 'จากรายการประจำ';

  @override
  String get txnMoneyIn => 'เงินเข้า';

  @override
  String get txnMoneyOut => 'เงินออก';

  @override
  String get txnNotYetPaid => 'ยังไม่จ่าย';

  @override
  String get txnLentOut => 'ให้ยืม';

  @override
  String get txnSettledInFull => 'เคลียร์ครบแล้ว';

  @override
  String txnLoanProgress(String paid, String owed) {
    return 'คืนแล้ว $paid ยังค้าง $owed';
  }

  @override
  String get txnUncategorised => 'ไม่มีหมวดหมู่';

  @override
  String get txnUnknownAccount => 'ไม่ทราบ';

  @override
  String get txnTransferCannotCopy => 'คัดลอกการโอนแยกเดี่ยวๆ ไม่ได้';

  @override
  String get txnCopied => 'คัดลอกแล้ว';

  @override
  String get txnDeleteOneBody =>
      'ยอดคงเหลือของบัญชีจะคำนวณใหม่ ถ้าเป็นฝั่งหนึ่งของการโอน อีกฝั่งจะถูกลบไปด้วย';

  @override
  String txnUpcomingTab(int count) {
    return 'ที่จะถึง ($count)';
  }

  @override
  String txnOverdueTab(int count) {
    return 'เกินกำหนด ($count)';
  }

  @override
  String get txnNoOverdue => 'ไม่มีรายการเกินกำหนด';

  @override
  String get txnNoUpcoming => 'ไม่มีรายการที่จะถึง';

  @override
  String get txnNoOverdueBody => 'จ่ายครบทุกรายการแล้ว!';

  @override
  String get txnNoUpcomingBody => 'ไม่มีรายการที่รอจ่าย';

  @override
  String get txnTotalOverdue => 'รวมเกินกำหนด';

  @override
  String get txnTotalUpcoming => 'รวมที่จะถึง';

  @override
  String txnItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String txnDaysOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เกินกำหนด $count วัน',
      one: 'เกินกำหนด 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String txnMarkedPaid(String title) {
    return 'ทำเครื่องหมาย “$title” ว่าจ่ายแล้ว';
  }

  @override
  String txnSkippedTitle(String title) {
    return 'ข้าม “$title” แล้ว';
  }

  @override
  String txnDateHeaderToday(String date) {
    return 'วันนี้ $date';
  }

  @override
  String txnDateHeaderYesterday(String date) {
    return 'เมื่อวาน $date';
  }

  @override
  String txnDateHeaderTomorrow(String date) {
    return 'พรุ่งนี้ $date';
  }

  @override
  String txnDeleteError(String error) {
    return 'ลบรายการไม่ได้: $error';
  }

  @override
  String txnFilterTitle(String title) {
    return 'กรอง$title';
  }

  @override
  String get txnMonthlyIncome => 'รายรับรายเดือน';

  @override
  String get txnMonthlyExpenses => 'รายจ่ายรายเดือน';

  @override
  String txnStatTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รายการ',
      one: 'รายการ',
    );
    return '$_temp0';
  }

  @override
  String get txnAvgPerTransaction => 'เฉลี่ยต่อรายการ';

  @override
  String get txnNoPlannedIncome => 'ไม่มีรายรับที่วางแผนไว้';

  @override
  String get txnNoPlannedExpenses => 'ไม่มีรายจ่ายที่วางแผนไว้';

  @override
  String txnAddFutureIncome(String month) {
    return 'เพิ่มรายรับล่วงหน้าของ $month';
  }

  @override
  String txnAddFutureExpenses(String month) {
    return 'เพิ่มรายจ่ายล่วงหน้าของ $month';
  }

  @override
  String get txnNoIncomeYet => 'เดือนนี้ยังไม่มีรายรับ';

  @override
  String get txnNoExpensesYet => 'เดือนนี้ยังไม่มีรายจ่าย';

  @override
  String get txnStartTrackingIncome => 'เริ่มบันทึกรายรับของเดือนนี้เลย';

  @override
  String get txnStartTrackingExpenses => 'เริ่มบันทึกรายจ่ายของเดือนนี้เลย';

  @override
  String txnNoIncomeIn(String month) {
    return 'ไม่มีรายรับใน $month';
  }

  @override
  String txnNoExpensesIn(String month) {
    return 'ไม่มีรายจ่ายใน $month';
  }

  @override
  String txnNoRecordsFor(String month) {
    return 'ไม่มีรายการใน $month';
  }

  @override
  String get txnOtherCategory => 'อื่นๆ';

  @override
  String get txnSearchIncome => 'ค้นหารายรับ';

  @override
  String get txnSearchExpenses => 'ค้นหารายจ่าย';

  @override
  String txnErrorWith(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get txnTapToEditAmount => 'แตะเพื่อแก้จำนวนเงิน';

  @override
  String get txnTapToEnterAmount => 'แตะเพื่อใส่จำนวนเงิน';

  @override
  String get txnSpecialDefault => 'ปกติ';

  @override
  String get txnSpecialRepetitive => 'ทำซ้ำ';

  @override
  String get txnRepeatSettings => 'ตั้งค่าการทำซ้ำ';

  @override
  String get txnSubscriptionSettings => 'ตั้งค่าค่าสมาชิก';

  @override
  String txnEndsOn(String date) {
    return 'สิ้นสุด: $date';
  }

  @override
  String get txnNoEndDate => 'ไม่มีวันสิ้นสุด';

  @override
  String get txnEditTransaction => 'แก้ไขรายการ';

  @override
  String get txnNewTransaction => 'รายการใหม่';

  @override
  String get txnFromAccount => 'จากบัญชี';

  @override
  String get txnToAccount => 'เข้าบัญชี';

  @override
  String get txnAmountReceived => 'ยอดที่ได้รับ';

  @override
  String txnAmountReceivedHint(String account) {
    return 'สองบัญชีนี้ใช้สกุลเงินต่างกัน ใส่ยอดที่เข้า $account จริง หรือเว้นว่างไว้เพื่อใช้อัตราของแอป';
  }

  @override
  String txnInCurrency(String currency) {
    return 'เป็น $currency';
  }

  @override
  String get txnTransferTitleHint => 'เช่น ย้ายไปเงินเก็บ (ไม่บังคับ)';

  @override
  String get txnTitleHint => 'ค่าอะไร';

  @override
  String get txnUpdate => 'อัปเดต';

  @override
  String get txnSelectCategory => 'เลือกหมวดหมู่';

  @override
  String get txnSearchTransactions => 'ค้นหารายการ';

  @override
  String get txnSpecialRegular => 'ทั่วไป';

  @override
  String get txnSpecialLend => 'ให้ยืม';

  @override
  String get txnSpecialBorrow => 'ยืม';

  @override
  String get txnSpecialRegularDesc => 'รายการปกติ';

  @override
  String get txnSpecialUpcomingDesc => 'รายการในอนาคตที่ต้องจ่าย';

  @override
  String get txnSpecialSubscriptionDesc => 'ค่าบริการที่จ่ายประจำ';

  @override
  String get txnSpecialRepetitiveDesc => 'รายการที่ทำซ้ำ';

  @override
  String get txnSpecialLendDesc => 'เงินที่คุณให้ยืม (เขาติดคุณ)';

  @override
  String get txnSpecialBorrowDesc => 'เงินที่คุณยืมมา (คุณติดเขา)';

  @override
  String txnFilterBoundsInverted(String min, String max) {
    return 'ยอดต่ำสุดมากกว่ายอดสูงสุด จึงไม่มีรายการที่ตรงกัน $min ถึง $max';
  }

  @override
  String get walletMyWallet => 'กระเป๋าของฉัน';

  @override
  String walletCreateFailed(String error) {
    return 'สร้างกระเป๋าเงินไม่สำเร็จ: $error';
  }

  @override
  String get walletTypeBankAccount => 'บัญชีธนาคาร';

  @override
  String get walletTypeCreditCard => 'บัตรเครดิต';

  @override
  String get walletTypeSubscription => 'ค่าสมาชิก';

  @override
  String get walletTypeDeposit => 'เงินฝาก';

  @override
  String get walletTypeInvestment => 'การลงทุน';

  @override
  String get walletTypeAsset => 'ทรัพย์สิน';

  @override
  String get walletEnterAccountName => 'กรุณาใส่ชื่อบัญชี';

  @override
  String get walletCreditLimitRequired => 'ต้องใส่วงเงินบัตร';

  @override
  String get walletEnterValidCreditLimit => 'ใส่วงเงินบัตรให้ถูกต้อง';

  @override
  String get walletEnterValidCreditLimitAboveZero =>
      'ใส่วงเงินบัตรที่มากกว่า 0';

  @override
  String get walletEditWallet => 'แก้ไขกระเป๋าเงิน';

  @override
  String get walletAddNewWallet => 'เพิ่มกระเป๋าเงินใหม่';

  @override
  String get walletEnterWalletNameError => 'กรุณาใส่ชื่อกระเป๋าเงิน';

  @override
  String get walletEnterValidNumber => 'ใส่ตัวเลขให้ถูกต้อง';

  @override
  String get walletShowCents => 'แสดงทศนิยม (เช่น ฿1,234.56)';

  @override
  String get walletWholeNumbersOnly => 'เฉพาะจำนวนเต็ม (เช่น ฿1,235)';

  @override
  String get walletCreateWallet => 'สร้างกระเป๋าเงิน';

  @override
  String get walletClosedPill =>
      'ปิดแล้ว ประวัติยังอยู่ แต่ไม่แสดงให้เลือกและไม่นับยอด';

  @override
  String get walletExcludedPill => 'ไม่รวมในยอดรวมของทุกบัญชี';

  @override
  String get walletReopen => 'เปิดอีกครั้ง';

  @override
  String get walletCloseAccount => 'ปิดบัญชี';

  @override
  String get walletReopenSubtitle => 'ให้เลือกใช้และนับยอดอีกครั้ง';

  @override
  String get walletCloseAccountSubtitle => 'เก็บประวัติไว้ แต่เลิกนับยอด';

  @override
  String get walletIncludeInTotal => 'รวมในยอดรวม';

  @override
  String get walletLeaveOutOfTotal => 'ไม่รวมในยอดรวม';

  @override
  String get walletAlreadyTheBalance => 'ยอดตรงกันอยู่แล้ว';

  @override
  String get walletCorrectionRecorded => 'บันทึกส่วนต่างเป็นการปรับยอดแล้ว';

  @override
  String walletMergeConfirmBody(String name) {
    return 'ทุกรายการใน $name จะย้ายไป แล้วปิด $name ไม่มีอะไรถูกลบ';
  }

  @override
  String walletMergeConfirmBodyConverted(String name, String from, String to) {
    return 'จำนวนเงินจะแปลงจาก $from เป็น $to ตอนย้าย ไม่มีอะไรถูกลบ และ $name จะถูกปิด ไม่ใช่ลบทิ้ง';
  }

  @override
  String walletCardInCredit(String amount, String available) {
    return 'จ่ายเกินไว้ $amount · ใช้ได้ $available';
  }

  @override
  String walletCardOwed(String amount, String available) {
    return 'ค้างชำระ $amount · ยังใช้ได้ $available';
  }

  @override
  String walletCorrectBalanceBody(String name) {
    return 'ใส่ยอดที่ $name มีอยู่จริง ส่วนต่างจะบันทึกเป็นรายการ บัญชีจึงยังตรงกับประวัติของตัวเอง';
  }

  @override
  String get apiUpdateRequired =>
      'อัปเดต The Accountant เพื่อซิงค์ต่อ ระหว่างนี้ทุกอย่างยังอยู่ในเครื่องนี้';

  @override
  String get apiAccountExistsLink =>
      'มีบัญชีที่ใช้อีเมลนี้อยู่แล้ว กรุณาเชื่อมบัญชีของคุณ';

  @override
  String get apiServerTrouble =>
      'ตอนนี้เซิร์ฟเวอร์ของเรามีปัญหา ข้อมูลในเครื่องนี้ปลอดภัยดี ลองอีกครั้งในไม่กี่นาที';

  @override
  String apiRequestFailedHttp(String status) {
    return 'คำขอไม่สำเร็จ (HTTP $status)';
  }

  @override
  String get apiServerTimeout =>
      'เซิร์ฟเวอร์ของเราตอบช้าเกินไป ตรวจสอบการเชื่อมต่อ หรือลองอีกครั้งในไม่กี่นาที';

  @override
  String get apiCannotReachServer =>
      'ติดต่อเซิร์ฟเวอร์ของเราไม่ได้ ตรวจสอบการเชื่อมต่อ ถ้าออนไลน์อยู่ ลองอีกครั้งในไม่กี่นาที';

  @override
  String get apiSomethingWentWrong =>
      'มีบางอย่างผิดพลาดขณะติดต่อเซิร์ฟเวอร์ของเรา ลองอีกครั้ง';

  @override
  String get syncAlreadyInProgress => 'กำลังซิงค์อยู่แล้ว';

  @override
  String get syncRequiresPremium => 'ซิงค์คลาวด์ต้องเป็นสมาชิก Premium';

  @override
  String get syncNoInternet => 'ไม่มีการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get syncNotAuthenticated => 'ยังไม่ได้เข้าสู่ระบบ';

  @override
  String get syncCouldNotFetchCloud =>
      'ดึงข้อมูลจากคลาวด์ไม่ได้ ข้อมูลในเครื่องไม่เปลี่ยนแปลง';

  @override
  String get syncAccountUnknown =>
      'ระบุบัญชีที่เข้าสู่ระบบไม่ได้ จึงยกเลิกการซิงค์';

  @override
  String get syncStoreOtherAccount =>
      'ข้อมูลในเครื่องนี้เป็นของบัญชีอื่น เข้าสู่ระบบด้วยบัญชีนั้น หรือล้างข้อมูลในเครื่องก่อนซิงค์';

  @override
  String syncRecordsNotSaved(String record) {
    return 'บันทึกข้อมูลบางรายการจากคลาวด์ลงเครื่องนี้ไม่ได้: $record จะลองใหม่เมื่อซิงค์ครั้งถัดไป';
  }

  @override
  String syncRecordsNotSavedMore(String record, int count) {
    return 'บันทึกข้อมูลบางรายการจากคลาวด์ลงเครื่องนี้ไม่ได้: $record (และอีก $count) จะลองใหม่เมื่อซิงค์ครั้งถัดไป';
  }

  @override
  String notifCardStatementReady(String name) {
    return 'ใบแจ้งยอด $name มาแล้ว';
  }

  @override
  String notifCardStatementPaid(String amount) {
    return 'ยอด $amount จ่ายครบแล้ว ไม่มียอดต้องจ่ายเพิ่ม';
  }

  @override
  String notifCardDueBy(String amount, String date) {
    return 'ต้องจ่าย $amount ภายใน $date';
  }

  @override
  String notifCardPaidSoFar(String paid, String owed) {
    return 'จ่ายแล้ว $paid จาก $owed';
  }

  @override
  String notifCardDueTomorrow(String name) {
    return 'บิล $name ครบกำหนดพรุ่งนี้';
  }

  @override
  String notifCardDueInDays(String name, int days) {
    return 'บิล $name ครบกำหนดในอีก $days วัน';
  }

  @override
  String notifPayBy(String amount, String date) {
    return 'จ่าย $amount ภายใน $date';
  }

  @override
  String notifCardDueToday(String name) {
    return 'บิล $name ครบกำหนดวันนี้';
  }

  @override
  String notifCardStillUnpaid(String amount, String paidSoFar) {
    return 'ยังค้างอยู่ $amount$paidSoFar จ่ายวันนี้ไม่ต้องเสียค่าปรับล่าช้า';
  }

  @override
  String get notifWhenToday => 'วันนี้';

  @override
  String get notifWhenTomorrow => 'พรุ่งนี้';

  @override
  String notifWhenInDays(int days) {
    return 'ในอีก $days วัน';
  }

  @override
  String notifPlanPaysOut(String name, String when) {
    return '$name จ่ายเงิน$when';
  }

  @override
  String notifPlanPayoutBody(String amount, String account, String date) {
    return '$amount จะเข้า $account วันที่ $date';
  }

  @override
  String notifPlanMatures(String name, String when) {
    return '$name ครบกำหนด$when';
  }

  @override
  String notifPlanMaturityBody(String amount, String account, String date) {
    return '$amount จะกลับเข้า $account วันที่ $date';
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
      'dps': 'เงินฝาก',
      'insurance': 'เบี้ยประกัน',
      'sip': 'SIP',
      'other': 'งวดผ่อน',
    });
    return '$name: $_temp0 ที่ $number จาก $total ครบกำหนด$when';
  }

  @override
  String notifInvestBy(String amount, String date) {
    return 'ลงทุน $amount ภายใน $date';
  }

  @override
  String notifWillBeInvested(String amount, String account, String date) {
    return 'จะลงทุน $amount จาก $account วันที่ $date';
  }

  @override
  String notifWillBeRecorded(String amount, String account, String date) {
    return 'จะบันทึก $amount จาก $account วันที่ $date';
  }

  @override
  String get notifYourAccount => 'บัญชีของคุณ';

  @override
  String get notifPlansUpdatedTitle => 'อัปเดต EMI และเงินออมแล้ว';

  @override
  String notifPlansUpdatedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึก $count รายการของแผนตามกำหนดแล้ว',
      one: 'บันทึก 1 รายการของแผนตามกำหนดแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get notifRecurringRecordedTitle => 'บันทึกรายการประจำแล้ว';

  @override
  String notifRecurringRecordedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึกรายการประจำ $count รายการแล้ว',
      one: 'บันทึกรายการประจำ 1 รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String notifPaymentsToConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count ยอดรอยืนยัน',
      one: 'มี 1 ยอดรอยืนยัน',
    );
    return '$_temp0';
  }

  @override
  String get notifPaymentsToConfirmBody =>
      'ยืนยันยอดที่ถูกเรียกเก็บหรือข้ามได้ใน “ที่จะถึง”';

  @override
  String notifPaymentsToConfirmBodyNames(String names) {
    return '$names — ยืนยันยอดที่ถูกเรียกเก็บหรือข้ามได้ใน “ที่จะถึง”';
  }

  @override
  String get notifUpcomingFallbackTitle => 'รายการที่จะถึง';

  @override
  String notifUpcomingTitle(String title) {
    return 'ที่จะถึง: $title';
  }

  @override
  String notifUpcomingIncomeBody(String amount) {
    return 'รายรับ $amount ใกล้ถึงกำหนดแล้ว';
  }

  @override
  String notifUpcomingExpenseBody(String amount) {
    return 'รายจ่าย $amount ใกล้ถึงกำหนดแล้ว';
  }

  @override
  String get notifCreditFallback => 'เงินให้ยืม';

  @override
  String get notifDebtFallback => 'หนี้สิน';

  @override
  String notifOverdueCreditTitle(String title) {
    return 'เงินให้ยืมเกินกำหนด: $title';
  }

  @override
  String notifOverdueDebtTitle(String title) {
    return 'หนี้เกินกำหนด: $title';
  }

  @override
  String notifOutstandingBody(String amount) {
    return 'ยังค้างอยู่ $amount แตะเพื่อดู';
  }

  @override
  String get notifRecurringFallbackTitle => 'รายการประจำ';

  @override
  String notifUpcomingRecurringTitle(String title) {
    return 'รายการประจำที่จะถึง: $title';
  }

  @override
  String notifDueOnBody(String amount, String date) {
    return '$amount ครบกำหนด $date';
  }

  @override
  String notifCreditDueTitle(String title) {
    return 'เงินให้ยืมถึงกำหนด: $title';
  }

  @override
  String notifDebtDueTitle(String title) {
    return 'หนี้ถึงกำหนด: $title';
  }

  @override
  String notifSubscriptionDueTitle(String title) {
    return 'ค่าสมาชิกถึงกำหนด: $title';
  }

  @override
  String notifBillDueTitle(String title) {
    return 'บิลถึงกำหนด: $title';
  }

  @override
  String notifDueSoonTitle(String title) {
    return 'ใกล้ครบกำหนด: $title';
  }

  @override
  String get notifRepetitiveBillFallback => 'บิลประจำ';

  @override
  String notifDueSoonBody(String amount) {
    return '$amount ใกล้ครบกำหนดแล้ว แตะเพื่อดู';
  }

  @override
  String get notifChannelRecurring => 'รายการประจำ';

  @override
  String get notifChannelRecurringDesc => 'แจ้งเมื่อสร้างรายการประจำอัตโนมัติ';

  @override
  String get notifChannelUpcoming => 'เตือนรายการที่จะถึง';

  @override
  String get notifChannelUpcomingDesc => 'เตือนรายการที่กำลังจะถึง';

  @override
  String get notifChannelLoan => 'เตือนเงินยืม';

  @override
  String get notifChannelLoanDesc => 'เตือนเงินให้ยืมและหนี้สินที่เกินกำหนด';

  @override
  String get notifChannelDueDate => 'เตือนวันครบกำหนด';

  @override
  String get notifChannelDueDateDesc =>
      'เตือนครั้งเดียวสำหรับวันครบกำหนดของแต่ละรายการ';

  @override
  String get notifChannelBillsDesc =>
      'บิลบัตรเครดิตและงวดของแผนที่ใกล้ครบกำหนด';

  @override
  String get notifOffset1Hour => 'ล่วงหน้า 1 ชั่วโมง';

  @override
  String get notifOffset1Day => 'ล่วงหน้า 1 วัน';

  @override
  String get notifOffset3Days => 'ล่วงหน้า 3 วัน';

  @override
  String get notifOffset1Week => 'ล่วงหน้า 1 สัปดาห์';

  @override
  String notifOffsetMinutes(int minutes) {
    return 'ล่วงหน้า $minutes นาที';
  }

  @override
  String get notifChannelGeneral => 'ทั่วไป';

  @override
  String get notifChannelGeneralDesc => 'การแจ้งเตือนเกี่ยวกับบัญชีและแอป';

  @override
  String get notifChannelReminders => 'เตือนรายวัน';

  @override
  String get notifChannelRemindersDesc => 'เตือนเบาๆ ให้บันทึกรายจ่ายของวัน';

  @override
  String get notifChannelBillsStatementsDesc =>
      'ใบแจ้งยอดบัตรเครดิตและวันครบกำหนด';

  @override
  String get notifChannelBudgets => 'แจ้งเตือนงบ';

  @override
  String get notifChannelBudgetsDesc => 'เมื่อใช้งบใกล้หมดหรือหมดแล้ว';

  @override
  String notifOverBudgetTitle(String name) {
    return 'เกินงบ: $name';
  }

  @override
  String notifBudgetAlertTitle(String name) {
    return 'แจ้งเตือนงบ: $name';
  }

  @override
  String notifOverBudgetBody(String percent, String name) {
    return 'คุณใช้ไป $percent% ของงบ $name ในรอบนี้';
  }

  @override
  String notifBudgetAlertBody(String percent, String name) {
    return 'คุณใช้งบ $name ไปแล้ว $percent%';
  }

  @override
  String get notifPremiumEndingTitle => 'Premium ใกล้หมดอายุ';

  @override
  String get notifPremiumEndsTomorrow =>
      'Premium ของคุณหมดอายุพรุ่งนี้ ต่ออายุเพื่อใช้ฟีเจอร์ Premium ต่อ';

  @override
  String notifPremiumEndsInDays(int days) {
    return 'Premium ของคุณหมดอายุในอีก $days วัน ต่ออายุเพื่อใช้ฟีเจอร์ Premium ต่อ';
  }

  @override
  String get notifLargeIncomeTitle => 'มีรายรับก้อนใหญ่';

  @override
  String get notifLargeExpenseTitle => 'มีรายจ่ายก้อนใหญ่';

  @override
  String notifLargeIncomeBodyTitled(String amount, String title) {
    return 'บันทึกรายรับ $amount: $title';
  }

  @override
  String notifLargeIncomeBody(String amount) {
    return 'บันทึกรายรับ $amount แล้ว';
  }

  @override
  String notifLargeExpenseBodyTitled(String amount, String title) {
    return 'บันทึกรายจ่าย $amount: $title';
  }

  @override
  String notifLargeExpenseBody(String amount) {
    return 'บันทึกรายจ่าย $amount แล้ว';
  }

  @override
  String get notifChannelDailyRemindersDesc => 'การเตือนให้บันทึกรายจ่ายรายวัน';

  @override
  String get notifDailyReminderTitle => 'ได้เวลาบันทึกรายจ่าย';

  @override
  String get notifDailyReminderBody =>
      'อย่าลืมบันทึกรายจ่ายวันนี้! จะได้รู้ว่าเงินไปไหนบ้าง';

  @override
  String get notifTestTitle => 'ทดสอบการแจ้งเตือน';

  @override
  String get notifTestBody => 'ถ้าเห็นข้อความนี้ แปลว่าการแจ้งเตือนใช้ได้!';

  @override
  String get notifActionSnooze1Day => 'เลื่อน 1 วัน';

  @override
  String get notifActionSnooze1Week => 'เลื่อน 1 สัปดาห์';

  @override
  String get notifGroupThisWeek => 'สัปดาห์นี้';

  @override
  String get notifGroupThisMonth => 'เดือนนี้';

  @override
  String notifDateAtTime(String date, String time) {
    return '$date เวลา $time';
  }

  @override
  String notifMinutesAgo(int count) {
    return '$count นาทีที่แล้ว';
  }

  @override
  String notifHoursAgo(int count) {
    return '$count ชม.ที่แล้ว';
  }

  @override
  String notifDaysAgo(int count) {
    return '$count วันที่แล้ว';
  }

  @override
  String get notifPrimerSheetBody =>
      'เปิดการแจ้งเตือน แล้วเราจะบอกคุณล่วงหน้าในเรื่องที่สำคัญ';

  @override
  String get notifPrimerBudgetsBody => 'รู้ตัวก่อนใช้เงินเกินงบ';

  @override
  String get notifPrimerBillsTitle => 'เตือนบิลและค่าสมาชิก';

  @override
  String get notifPrimerBillsBody => 'ไม่พลาดรายการที่ต้องจ่ายประจำ';

  @override
  String get notifPrimerLargeTitle => 'รายการก้อนใหญ่';

  @override
  String get notifPrimerLargeBody => 'รับแจ้งเมื่อมีความเคลื่อนไหวผิดปกติ';

  @override
  String get notifLoadFailed => 'โหลดการแจ้งเตือนไม่สำเร็จ';

  @override
  String get startupReasonSomethingWrong =>
      'มีบางอย่างผิดพลาดขณะเริ่มแอป ข้อมูลของคุณยังปลอดภัยในเครื่องนี้';

  @override
  String get startupReasonCouldNotOpenLocal =>
      'เปิดข้อมูลในเครื่องของบัญชีนี้ไม่ได้';

  @override
  String get startupReasonSetupFailed =>
      'ตั้งค่าบัญชีนี้ในเครื่องนี้ไม่สำเร็จ ไม่มีอะไรถูกลบ';

  @override
  String get startupReasonOffline =>
      'ติดต่อบัญชีของคุณไม่ได้ และเครื่องนี้ยังไม่มีข้อมูลของบัญชี ถ้าเคยใช้ The Accountant มาก่อน ให้เชื่อมต่ออินเทอร์เน็ต แล้วเราจะนำข้อมูลกลับมา เพิ่งเริ่มใช้? เริ่มในเครื่องนี้ได้เลย';

  @override
  String get startupReasonNeedsSubscription =>
      'บัญชีนี้มีข้อมูลบนคลาวด์ การกู้คืนต้องเป็นสมาชิกที่ยังไม่หมดอายุ ไม่มีอะไรถูกลบ';

  @override
  String get startupReasonConfirmingSubscription =>
      'บัญชีนี้มีข้อมูลบนคลาวด์ เรากำลังตรวจสอบสมาชิกของคุณเพื่อกู้คืนข้อมูล';

  @override
  String startupReasonRestoreFailed(String error) {
    return 'กู้คืนไม่สำเร็จ: $error';
  }

  @override
  String get startupReasonNotRestoredYet =>
      'บัญชีนี้มีข้อมูลบนคลาวด์ แต่ยังกู้คืนไม่ได้';

  @override
  String get commonBiometricReason => 'ยืนยันตัวตนเพื่อปลดล็อก The Accountant';

  @override
  String get commonLoadCurrenciesFailed => 'โหลดสกุลเงินไม่สำเร็จ';

  @override
  String get commonLoadRatesFailed => 'โหลดอัตราแลกเปลี่ยนไม่สำเร็จ';

  @override
  String get commonRefreshRatesFailed => 'อัปเดตอัตราแลกเปลี่ยนไม่สำเร็จ';

  @override
  String get commonAllCategories => 'ทุกหมวดหมู่';

  @override
  String commonCategoryCount(int count) {
    return '$count หมวดหมู่';
  }

  @override
  String get commonTierFree => 'ฟรี';

  @override
  String get commonTierMonthly => 'Premium รายเดือน';

  @override
  String get commonTierYearly => 'Premium รายปี';

  @override
  String get commonTierLifetime => 'Premium ตลอดชีพ';

  @override
  String get commonCategoryMergeSelf => 'รวมหมวดหมู่เข้ากับตัวเองไม่ได้';

  @override
  String get commonCategoryMergeMissing => 'ต้องมีหมวดหมู่ทั้งสองจึงจะรวมได้';

  @override
  String get commonCategoryMergeSystem => 'รวมหมวดหมู่ของแอปไม่ได้';

  @override
  String get commonCategoryMergeKinds => 'รวมหมวดหมู่รายรับกับรายจ่ายไม่ได้';

  @override
  String get commonCategoryOneLevel =>
      'หมวดหมู่นั้นอยู่ในหมวดหมู่อื่นแล้ว และหมวดหมู่ซ้อนได้แค่ชั้นเดียว';

  @override
  String get commonCategoryMoveSame => 'เลือกหมวดหมู่อื่นที่จะย้ายไป';

  @override
  String get commonCategoryMoveMissing => 'ต้องมีหมวดหมู่ทั้งสองจึงจะย้ายได้';

  @override
  String get commonCategoryMoveSystem =>
      'ย้ายรายการเข้าหรือออกจากหมวดหมู่ของแอปไม่ได้';

  @override
  String get commonCategoryMoveKinds =>
      'รายรับกับรายจ่ายใช้หมวดหมู่สลับกันไม่ได้';

  @override
  String get commonCategoryGone => 'ไม่มีหมวดหมู่นั้นแล้ว';

  @override
  String get commonCategoryParentSystem => 'ย้ายหมวดหมู่ของแอปไม่ได้';

  @override
  String get commonCategoryParentSelf => 'หมวดหมู่อยู่ในตัวเองไม่ได้';

  @override
  String get commonCategoryParentIntoSystem =>
      'ใส่อะไรไว้ในหมวดหมู่ของแอปไม่ได้';

  @override
  String get commonCategoryParentKinds => 'ซ้อนหมวดหมู่รายรับกับรายจ่ายไม่ได้';

  @override
  String get commonCategoryHasChildren =>
      'หมวดหมู่นี้มีหมวดหมู่ย่อยของตัวเอง จึงต้องอยู่ระดับบนสุด';

  @override
  String get commonTapToChange => 'แตะเพื่อเปลี่ยน';

  @override
  String get commonSelectColor => 'เลือกสี';

  @override
  String get commonShowPalette => 'แสดงจานสี';

  @override
  String get commonCustomColor => 'สีที่กำหนดเอง';

  @override
  String get commonSelectCurrency => 'เลือกสกุลเงิน';

  @override
  String get commonEnableCryptoHint =>
      'เปิด “รวมสกุลเงินคริปโต” เพื่อค้นหาเหรียญคริปโต';

  @override
  String get commonSearchHint => 'ค้นหา...';

  @override
  String get aiLoadConversationsFailed => 'โหลดบทสนทนาไม่สำเร็จ';

  @override
  String get aiLoadHistoryFailed => 'โหลดประวัติแชทไม่สำเร็จ';

  @override
  String get aiPremiumRequired => 'ผู้ช่วย AI ต้องเป็นสมาชิก Premium';

  @override
  String get aiUnexpectedError => 'เกิดข้อผิดพลาดที่ไม่คาดคิด ลองอีกครั้ง';

  @override
  String get aiResponseFailed => 'AI ตอบไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get aiServiceNotAnswering => 'บริการ AI ไม่ตอบ';

  @override
  String get aiReplyCutOff => 'คำตอบขาดกลางคัน ลองอีกครั้ง';

  @override
  String get aiCouldNotReachServer =>
      'ติดต่อเซิร์ฟเวอร์ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get aiSomethingWentWrong => 'มีบางอย่างผิดพลาด';

  @override
  String get aiOpenConversationFailed => 'เปิดบทสนทนาไม่สำเร็จ';

  @override
  String aiChangesSavedReplyLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'บันทึกการแก้ไข $count อย่างของคุณแล้ว แต่โค้ชตอบไม่จบ ตรวจในรายการของคุณก่อนถามอีกครั้ง',
      one:
          'บันทึกการแก้ไขของคุณแล้ว แต่โค้ชตอบไม่จบ ตรวจในรายการของคุณก่อนถามอีกครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get aiServiceNotAnsweringNow => 'ตอนนี้บริการ AI ไม่ตอบ ลองอีกครั้ง';

  @override
  String aiMinutesShort(int count) {
    return '$count นาที';
  }

  @override
  String aiHoursShort(int count) {
    return '$count ชม.';
  }

  @override
  String aiDaysShort(int count) {
    return '$count วัน';
  }

  @override
  String get aiOcrTextFailed => 'อ่านข้อความจากรูปไม่สำเร็จ';

  @override
  String get aiOcrReceiptFailed => 'อ่านข้อมูลใบเสร็จจากรูปไม่สำเร็จ';

  @override
  String get coachYes => 'ใช่';

  @override
  String get coachNo => 'ไม่';

  @override
  String get coachTradeBuy => 'ซื้อ';

  @override
  String get coachTradeSell => 'ขาย';

  @override
  String get coachTradeDividend => 'เงินปันผล';

  @override
  String get planAccountGone => 'ไม่มีบัญชีนั้นแล้ว';

  @override
  String get planPaidFromOrdinary =>
      'แผนต้องจ่ายจากบัญชีทั่วไป ไม่ใช่จากเงินฝาก';

  @override
  String get planSipChooseHolding => 'เลือกกองทุนหรือหุ้นที่ SIP จะซื้อ';

  @override
  String get planSipPayFromOther => 'จ่าย SIP จากบัญชีอื่น';

  @override
  String get planNeedNameError => 'ตั้งชื่อแผนก่อน';

  @override
  String get planInstallmentCountRange => 'จำนวนงวดต้องอยู่ระหว่าง 1 ถึง 1200';

  @override
  String get planIntervalMin => 'ช่วงห่างต้องไม่น้อยกว่า 1';

  @override
  String get planRateRange => 'อัตราต้องอยู่ระหว่าง 0 ถึง 100 เปอร์เซ็นต์';

  @override
  String get planTaxRange => 'ภาษีต้องอยู่ระหว่าง 0 ถึง 100 เปอร์เซ็นต์';

  @override
  String get planProviderTooLong =>
      'ชื่อบริษัทและเลขที่ต้องไม่เกิน 100 ตัวอักษร';

  @override
  String get planNeedPremium => 'ใส่เบี้ยประกัน';

  @override
  String get planNeedInstallmentAmount => 'ใส่ยอดของแต่ละงวด';

  @override
  String get planNeedDeposited => 'ใส่ยอดเงินฝาก';

  @override
  String get planTermMonthsOrYears => 'ระยะเวลาต้องเป็นเดือนหรือปี';

  @override
  String get planAmountNotNegative => 'จำนวนเงินติดลบไม่ได้';

  @override
  String planMaturesOnCloseEarly(String name, String date) {
    return '$name ครบกำหนดวันที่ $date ถ้าจะถอนเงินก่อน ให้ปิดก่อนกำหนด';
  }

  @override
  String get planNoLongerExists => 'ไม่มีแผนนั้นแล้ว';

  @override
  String get planReminderDaysRange => 'เตือนล่วงหน้าได้ 0 (ปิด) ถึง 30 วัน';

  @override
  String planStillHoldsMoney(String name, String account) {
    return '$name ยังมีเงินอยู่ ปิดก่อนเพื่อย้ายเงินกลับไปที่ $account';
  }

  @override
  String get planItsAccount => 'บัญชีเดิม';

  @override
  String planAlreadyEnded(String name) {
    return '$name จบไปแล้ว';
  }

  @override
  String get investNeedName => 'ตั้งชื่อการลงทุนก่อน';

  @override
  String get investNameTooLong => 'ชื่อต้องไม่เกิน 100 ตัวอักษร';

  @override
  String get investSymbolTooLong => 'สัญลักษณ์ต้องไม่เกิน 20 ตัวอักษร';

  @override
  String get investPriceNotNegative => 'ราคาติดลบไม่ได้';

  @override
  String investAlreadyTracked(String name) {
    return 'มี $name อยู่แล้ว';
  }

  @override
  String get investNeedPaid => 'ใส่ยอดที่จ่าย';

  @override
  String get investUnitsBoughtPositive => 'หน่วยที่ซื้อต้องมากกว่าศูนย์';

  @override
  String get investPayFromOther => 'จ่ายจากบัญชีอื่น';

  @override
  String get investNeedSaleAmount => 'ใส่ยอดที่ขายได้';

  @override
  String get investUnitsSoldPositive => 'หน่วยที่ขายต้องมากกว่าศูนย์';

  @override
  String get investSellIntoOther => 'รับเงินจากการขายเข้าบัญชีอื่น';

  @override
  String investOnlyUnitsHeld(String units, String name) {
    return 'มี $name อยู่แค่ $units หน่วย';
  }

  @override
  String get investNeedDividend => 'ใส่เงินปันผลที่ได้รับ';

  @override
  String get investReceiveIntoOrdinary => 'รับเข้าบัญชีทั่วไป';

  @override
  String get investPricePositive => 'ราคาต้องมากกว่าศูนย์';

  @override
  String get investUnitsPositive => 'จำนวนหน่วยต้องมากกว่าศูนย์';

  @override
  String get investNotATrade => 'นี่ไม่ใช่รายการซื้อขายการลงทุน';

  @override
  String investStillHoldsUnits(String name) {
    return '$name ยังมีหน่วยเหลืออยู่ ขายให้หมดก่อน';
  }

  @override
  String get investNoLongerExists => 'ไม่มีการลงทุนนั้นแล้ว';

  @override
  String get networthNeedAssetName => 'ตั้งชื่อทรัพย์สินก่อน';

  @override
  String get networthValueNotNegative => 'มูลค่าติดลบไม่ได้';

  @override
  String get networthNeedPaidFor => 'ใส่ราคาที่ซื้อมา';

  @override
  String get networthPayFromOrdinary => 'จ่ายจากบัญชีทั่วไป';

  @override
  String get networthNeedWorth => 'ใส่มูลค่า';

  @override
  String get networthNeedSoldFor => 'ใส่ราคาที่ขายได้';

  @override
  String get networthReceiveIntoOrdinary => 'รับเงินเข้าบัญชีทั่วไป';

  @override
  String networthStillWorth(String name) {
    return '$name ยังมีมูลค่าอยู่ ขายก่อน หรือตั้งมูลค่าเป็นศูนย์ก่อน';
  }

  @override
  String get networthAssetGone => 'ไม่ได้ติดตามทรัพย์สินนั้นแล้ว';

  @override
  String get zakatNeedAmountPaid => 'ใส่ยอดที่จ่าย';

  @override
  String get zakatPayFromOrdinary => 'จ่ายจากบัญชีทั่วไป';

  @override
  String get zakatReminderTitleToday => 'ซะกาตของคุณครบกำหนดวันนี้';

  @override
  String zakatReminderTitleIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ซะกาตครบกำหนดในอีก $count วัน',
      one: 'ซะกาตครบกำหนดในอีก 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String get zakatReminderBodyToday =>
      'วันนี้ครบรอบปีซะกาตของคุณ แตะเพื่อดูยอดที่ต้องจ่าย';

  @override
  String zakatReminderBodyOn(String date) {
    return 'รอบปีซะกาตของคุณจะครบใน$date แตะเพื่อดูยอดที่ต้องจ่าย';
  }

  @override
  String get budgetLoadFailed => 'โหลดงบประมาณไม่สำเร็จ';

  @override
  String get budgetAddFailed => 'เพิ่มงบประมาณไม่สำเร็จ';

  @override
  String get budgetNotFound => 'ไม่พบงบประมาณ';

  @override
  String get budgetUpdateFailed => 'อัปเดตงบประมาณไม่สำเร็จ';

  @override
  String get budgetDeleteFailed => 'ลบงบประมาณไม่สำเร็จ';

  @override
  String get budgetEdit => 'แก้ไขงบ';

  @override
  String get budgetNeedName => 'ตั้งชื่องบก่อน';

  @override
  String get budgetEnterAmount => 'ใส่จำนวนเงิน';

  @override
  String get budgetAmountMoreThanZero => 'จำนวนเงินต้องมากกว่าศูนย์';

  @override
  String get budgetTrackingEarnings => 'ติดตามรายรับ';

  @override
  String get budgetTrackingSpending => 'ติดตามรายจ่าย';

  @override
  String get budgetRepeats => 'ทำซ้ำ';

  @override
  String get budgetTooBig => 'มากเกินไป';

  @override
  String get budgetStarts => 'เริ่ม';

  @override
  String get budgetEnds => 'สิ้นสุด';

  @override
  String get budgetStopsRepeating => 'หยุดทำซ้ำ';

  @override
  String get budgetNever => 'ไม่มีกำหนด';

  @override
  String get budgetCategoriesAll => 'หมวดหมู่: ทั้งหมด';

  @override
  String budgetCategoriesSelected(int count) {
    return 'หมวดหมู่: เลือก $count';
  }

  @override
  String get budgetNoIncomeCategories => 'ยังไม่มีหมวดหมู่รายรับ';

  @override
  String get budgetNoExpenseCategories => 'ยังไม่มีหมวดหมู่รายจ่าย';

  @override
  String get budgetCategoriesHint =>
      'เว้นว่างไว้เพื่อดูทุกหมวดหมู่ รายการในหมวดหมู่ย่อยของหมวดหมู่ที่เลือกจะนับด้วย';

  @override
  String get budgetAccountsAll => 'บัญชี: ทั้งหมด';

  @override
  String budgetAccountsSelected(int count) {
    return 'บัญชี: เลือก $count';
  }

  @override
  String get budgetRolloverHint =>
      'เงินที่ใช้ไม่หมดจะเพิ่มในรอบหน้า ถ้าใช้เกินจะไม่ยกหนี้ไป';

  @override
  String get budgetPeriodDaily => 'รายวัน';

  @override
  String get budgetPeriodFortnightly => 'ทุกสองสัปดาห์';

  @override
  String get budgetPeriodOneOff => 'ครั้งเดียว';

  @override
  String get budgetUnitDays => 'วัน';

  @override
  String get budgetUnitWeeks => 'สัปดาห์';

  @override
  String get budgetUnitFortnights => 'ช่วงสองสัปดาห์';

  @override
  String get budgetUnitMonths => 'เดือน';

  @override
  String get budgetUnitYears => 'ปี';

  @override
  String get budgetOneOffNeedsEnd => 'งบแบบครั้งเดียวต้องมีวันสิ้นสุด';

  @override
  String get budgetEndAfterStart => 'วันสิ้นสุดต้องอยู่หลังวันเริ่ม';

  @override
  String get budgetSaveFailed => 'บันทึกงบไม่ได้';

  @override
  String get budgetThisPeriod => 'รอบนี้';

  @override
  String budgetPeriodsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รอบที่แล้ว',
      one: '1 รอบที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String budgetDateRange(String start, String end) {
    return '$start ถึง $end';
  }

  @override
  String budgetOfLimit(String limit) {
    return 'จาก $limit';
  }

  @override
  String budgetOfLimitCarried(String limit, String carried) {
    return 'จาก $limit รวมยอดที่ยกมา $carried';
  }

  @override
  String get budgetUncategorised => 'ไม่มีหมวดหมู่';

  @override
  String budgetOverTheLimit(String amount) {
    return 'เกินวงเงิน $amount';
  }

  @override
  String budgetLeftPerDay(String left, String daily) {
    return 'เหลือ $left ใช้ได้ประมาณวันละ $daily';
  }

  @override
  String budgetLeftPlain(String left) {
    return 'เหลือ $left';
  }

  @override
  String budgetAveraging(String amount) {
    return 'เฉลี่ยรอบละ $amount';
  }

  @override
  String budgetHeadingOver(String amount) {
    return 'มีแนวโน้มเกิน $amount';
  }

  @override
  String budgetForecastScheduled(String scheduled) {
    return 'ถ้าใช้ในอัตรานี้ และรวม $scheduled ที่กำหนดไว้แล้วก่อนจบรอบ';
  }

  @override
  String get budgetForecastPlain => 'ถ้าใช้ในอัตรานี้จนจบรอบ';

  @override
  String get budgetCapsExplain =>
      'งบบอกว่ารอบนี้ใช้เกินไหม ส่วนเพดานบอกว่าเกินตรงไหน งบอาหารที่ดูพอดี อาจหมดไปกับเดลิเวอรีเป็นส่วนใหญ่';

  @override
  String get budgetPercentOfBudget => 'เปอร์เซ็นต์ของงบ';

  @override
  String get budgetArchivedTitle => 'งบที่เก็บเข้าคลัง';

  @override
  String get budgetShowActive => 'แสดงที่ใช้อยู่';

  @override
  String get budgetShowArchived => 'แสดงที่เก็บเข้าคลัง';

  @override
  String get budgetUnpin => 'เลิกปักหมุด';

  @override
  String get budgetPinToTop => 'ปักหมุดไว้บนสุด';

  @override
  String get budgetStartCounting => 'เริ่มนับอีกครั้ง';

  @override
  String get budgetStopCounting => 'เก็บประวัติไว้ แต่เลิกนับ';

  @override
  String get budgetDeleteBody =>
      'งบจะถูกลบ แต่รายการของคุณยังอยู่ สิ่งที่บันทึกไว้ไม่หายไปไหน';

  @override
  String get budgetNothingArchived => 'ไม่มีอะไรในคลัง';

  @override
  String get budgetNoneYet => 'ยังไม่มีงบประมาณ';

  @override
  String get budgetArchivedEmptyHint => 'งบที่คุณเก็บเข้าคลังจะอยู่ที่นี่';

  @override
  String get budgetEmptyHint =>
      'ตั้งวงเงินให้หมวดหมู่ แล้วดูว่าเดือนนี้เป็นอย่างไร';

  @override
  String dashLoadFailed(String error) {
    return 'โหลดข้อมูลการเงินไม่สำเร็จ: $error';
  }

  @override
  String get categoryUnknown => 'ไม่ทราบ';

  @override
  String dashCardAvailable(String amount) {
    return 'ใช้ได้: $amount';
  }

  @override
  String dashCardInCreditAvailable(String amount) {
    return 'จ่ายเกินไว้ · ใช้ได้: $amount';
  }

  @override
  String get dashTypeBank => 'ธนาคาร';

  @override
  String get dashTypeCredit => 'เครดิต';

  @override
  String get dashTypeSubs => 'สมาชิก';

  @override
  String get dashTypeDeposit => 'เงินฝาก';

  @override
  String get dashTypeInvest => 'ลงทุน';

  @override
  String get dashTypeAsset => 'ทรัพย์สิน';

  @override
  String get dashAddAccountTile => 'เพิ่ม\nบัญชี';

  @override
  String get categoryLoadFailed => 'โหลดหมวดหมู่ไม่สำเร็จ';

  @override
  String get categoryAddFailed => 'เพิ่มหมวดหมู่ไม่สำเร็จ';

  @override
  String get categoryNotFound => 'ไม่พบหมวดหมู่';

  @override
  String get categoryUpdateFailed => 'อัปเดตหมวดหมู่ไม่สำเร็จ';

  @override
  String get categoryCannotDeleteSystem => 'ลบหมวดหมู่ของแอปไม่ได้';

  @override
  String get categoryCannotDeleteWithTransactions =>
      'ลบหมวดหมู่ที่มีรายการไม่ได้ ย้ายหรือลบรายการก่อน';

  @override
  String get categoryDeleteFailed => 'ลบหมวดหมู่ไม่สำเร็จ';

  @override
  String categorySaveFailed(String error) {
    return 'บันทึกหมวดหมู่ไม่สำเร็จ: $error';
  }

  @override
  String get categoryEditTitle => 'แก้ไขหมวดหมู่';

  @override
  String get categoryNewTitle => 'หมวดหมู่ใหม่';

  @override
  String get categoryPartOf => 'เป็นส่วนหนึ่งของ';

  @override
  String get categoryNamePlaceholder => 'ชื่อหมวดหมู่';

  @override
  String get categoryUpdate => 'อัปเดตหมวดหมู่';

  @override
  String get categoryCreate => 'สร้างหมวดหมู่';

  @override
  String reportLoadFailed(String error) {
    return 'โหลดรายงานไม่สำเร็จ: $error';
  }

  @override
  String get goalEdit => 'แก้ไขเป้าหมาย';

  @override
  String get goalNeedName => 'ตั้งชื่อเป้าหมายก่อน';

  @override
  String get goalTargetMoreThanZero => 'ยอดเป้าหมายต้องมากกว่าศูนย์';

  @override
  String get goalNoDeadline => 'ไม่มีกำหนด';

  @override
  String get goalTargetDateAfterStart => 'วันที่เป้าหมายต้องอยู่หลังวันเริ่ม';

  @override
  String get goalSaveFailed => 'บันทึกเป้าหมายไม่ได้';

  @override
  String get goalArchivedTitle => 'เป้าหมายที่เก็บเข้าคลัง';

  @override
  String get goalHideFromHome => 'ซ่อนจากหน้าแรก';

  @override
  String get goalShowOnHome => 'แสดงในหน้าแรก';

  @override
  String get goalReached => 'ถึงเป้าแล้ว';

  @override
  String goalToGo(String amount) {
    return 'อีก $amount';
  }

  @override
  String get goalNoneYet => 'ยังไม่มีเป้าหมาย';

  @override
  String get goalArchivedEmptyHint => 'เป้าหมายที่คุณเก็บเข้าคลังจะอยู่ที่นี่';

  @override
  String get goalEmptyHint =>
      'ตั้งชื่อสิ่งที่กำลังออมเพื่อให้ได้มา แล้วลิงก์รายการที่เก็บเงินเข้าเป้าหมายนั้น';

  @override
  String goalSavedOfTarget(String saved, String target) {
    return '$saved จาก $target';
  }

  @override
  String goalOfTarget(String target) {
    return 'จาก $target';
  }

  @override
  String get goalReachedNicelyDone => 'ถึงเป้าแล้ว เก่งมาก';

  @override
  String goalStillToGo(String amount) {
    return 'เหลืออีก $amount';
  }

  @override
  String goalDailyToArrive(String amount) {
    return 'เก็บวันละ $amount จะถึงเป้าทันเวลา';
  }

  @override
  String get goalNothingLinked =>
      'ยังไม่มีรายการที่ลิงก์ไว้ เลือกเป้าหมายนี้ในรายการ แล้วจะแสดงที่นี่';

  @override
  String get goalDeleteBody =>
      'เป้าหมายจะถูกลบ แต่รายการของคุณยังอยู่ แค่ไม่นับเข้าเป้าหมายนี้อีก';

  @override
  String goalPaymentsOf(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครั้ง ครั้งละ $amount',
      one: '1 ครั้ง ครั้งละ $amount',
    );
    return '$_temp0';
  }

  @override
  String goalFinishingAround(String date) {
    return 'น่าจะครบประมาณ $date';
  }

  @override
  String goalNotFound(String id) {
    return 'ไม่พบเป้าหมาย: $id';
  }

  @override
  String get goalPaidOff => 'จ่ายหมดแล้ว!';

  @override
  String get goalCompleted => 'สำเร็จแล้ว!';

  @override
  String goalPercentComplete(String percent) {
    return 'สำเร็จ $percent%';
  }

  @override
  String goalWeeksLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลือ $count สัปดาห์',
      one: 'เหลือ 1 สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String goalMonthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เหลือ $count เดือน',
      one: 'เหลือ 1 เดือน',
    );
    return '$_temp0';
  }

  @override
  String goalYearsLeft(String years) {
    return 'เหลือ $years ปี';
  }

  @override
  String get subRecurringBill => 'บิลประจำ';

  @override
  String subEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count วัน',
      one: 'ทุก 1 วัน',
    );
    return '$_temp0';
  }

  @override
  String subEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count สัปดาห์',
      one: 'ทุก 1 สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String subEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count เดือน',
      one: 'ทุก 1 เดือน',
    );
    return '$_temp0';
  }

  @override
  String subEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count ปี',
      one: 'ทุก 1 ปี',
    );
    return '$_temp0';
  }

  @override
  String subEveryOther(int count, String unit) {
    return 'ทุก $count $unit';
  }

  @override
  String subLoadFailed(String error) {
    return 'โหลดค่าสมาชิกไม่สำเร็จ: $error';
  }

  @override
  String subPauseFailed(String error) {
    return 'หยุดค่าสมาชิกชั่วคราวไม่สำเร็จ: $error';
  }

  @override
  String subResumeFailed(String error) {
    return 'เริ่มค่าสมาชิกต่อไม่สำเร็จ: $error';
  }

  @override
  String subUpdateFailed(String error) {
    return 'อัปเดตค่าสมาชิกไม่สำเร็จ: $error';
  }

  @override
  String subCancelFailed(String error) {
    return 'ยกเลิกค่าสมาชิกไม่สำเร็จ: $error';
  }

  @override
  String subActiveCount(int count) {
    return 'ใช้อยู่ ($count)';
  }

  @override
  String subPausedCount(int count) {
    return 'หยุดชั่วคราว ($count)';
  }

  @override
  String get subEmptyTitle => 'ไม่มีค่าสมาชิกหรือบิล';

  @override
  String get subEmptyBody => 'เพิ่มค่าสมาชิกหรือบิลประจำเพื่อติดตามที่นี่';

  @override
  String get subRecurringCost => 'ค่าใช้จ่ายประจำ';

  @override
  String subPerYear(String amount) {
    return '$amount / ปี';
  }

  @override
  String get subActive => 'ใช้อยู่';

  @override
  String subNext(String date) {
    return 'ถัดไป $date';
  }

  @override
  String get subResume => 'เริ่มต่อ';

  @override
  String get subPause => 'หยุดชั่วคราว';

  @override
  String get subCancelBillTitle => 'ยกเลิกบิลประจำ';

  @override
  String get subCancelSubTitle => 'ยกเลิกค่าสมาชิก';

  @override
  String subCancelConfirm(String name) {
    return 'แน่ใจไหมว่าจะยกเลิก “$name” รายการประจำในอนาคตทั้งหมดจะหยุด';
  }

  @override
  String subCancelled(String name) {
    return 'ยกเลิก “$name” แล้ว';
  }

  @override
  String subSaveError(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get subEditBill => 'แก้ไขบิลประจำ';

  @override
  String get subEditSub => 'แก้ไขค่าสมาชิก';

  @override
  String subUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วัน',
      one: 'วัน',
    );
    return '$_temp0';
  }

  @override
  String subUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สัปดาห์',
      one: 'สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String subUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เดือน',
      one: 'เดือน',
    );
    return '$_temp0';
  }

  @override
  String subUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ปี',
      one: 'ปี',
    );
    return '$_temp0';
  }

  @override
  String subEndsOn(String date) {
    return 'สิ้นสุด: $date';
  }

  @override
  String get subNoEndDate => 'ไม่มีวันสิ้นสุด';

  @override
  String get themeAccentAlpine => 'อัลไพน์';

  @override
  String get themeDisplayMode => 'โหมดการแสดงผล';

  @override
  String get themeColorTheme => 'ธีมสี';

  @override
  String get themeSystem => 'ตามระบบ';

  @override
  String get themeDefaultLabel => 'ค่าเริ่มต้น';

  @override
  String get themeReset => 'รีเซ็ต';

  @override
  String get themeAllIncluded => 'Premium ใช้ได้ทุกธีม';

  @override
  String get themeNetWorthPreview => 'ตัวอย่างธีมในหน้าวันนี้';

  @override
  String get walkthroughTransactionsTitle => 'รายการของคุณ';

  @override
  String get walkthroughTransactionsBody =>
      'ทุกรายการเรียงตามเดือน ค้นหาและกรองได้ทุกอย่าง';

  @override
  String get paywallHeadline => 'ดูว่าเงินของคุณไปไหนในแต่ละเดือน';

  @override
  String get paywallHeadlineMember => 'Premium เป็นของคุณแล้ว';

  @override
  String get paywallRestorePurchases => 'กู้คืนการซื้อ';

  @override
  String get paywallChoosePlan => 'เลือกแพ็กเกจ';

  @override
  String paywallMonthlyEquivalent(Object price) {
    return '$price/เดือน เรียกเก็บรายปี';
  }

  @override
  String paywallSavePercent(Object percent) {
    return 'ประหยัด $percent%';
  }

  @override
  String get paywallWhatElse => 'มีอะไรอีกบ้าง';

  @override
  String get paywallYourBenefits => 'สิทธิประโยชน์ของคุณ';

  @override
  String get paywallFaqSaveQ => 'รายปีประหยัดได้เท่าไร';

  @override
  String paywallFaqSaveA(Object monthlyTotal, Object saved, Object yearly) {
    return 'จ่ายรายเดือนสิบสองครั้งรวมเป็น $monthlyTotal ส่วนแพ็กเกจรายปีคือ $yearly คุณจึงประหยัดได้ $saved ต่อปี';
  }

  @override
  String get paywallFaqCancelQ => 'ยกเลิกได้ทุกเมื่อไหม';

  @override
  String get paywallFaqCancelA =>
      'ได้ ปิดการต่ออายุในการตั้งค่าการสมัครสมาชิกของสโตร์ แล้วยังใช้ได้จนจบรอบที่จ่ายไว้ ส่วนแบบตลอดชีพไม่มีการต่ออายุ';

  @override
  String get holdToConfirm => 'กดค้างไว้เพื่อยืนยัน';
}
