// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class L10nId extends L10n {
  L10nId([String locale = 'id']) : super(locale);

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionConfirm => 'Konfirmasi';

  @override
  String get dateToday => 'Hari ini';

  @override
  String get dateYesterday => 'Kemarin';

  @override
  String get dateTomorrow => 'Besok';

  @override
  String get navTransactions => 'Transaksi';

  @override
  String get settingsRegionalTitle => 'Pengaturan wilayah';

  @override
  String get settingsSectionCurrency => 'MATA UANG';

  @override
  String get settingsSectionDisplayFormat => 'FORMAT TAMPILAN';

  @override
  String get settingsSectionLanguage => 'BAHASA';

  @override
  String get settingsDefaultCurrency => 'Mata uang utama';

  @override
  String get settingsExchangeRates => 'Kurs';

  @override
  String get settingsExchangeRatesSubtitle => 'Atur kurs konversi mata uang';

  @override
  String get settingsDateFormat => 'Format tanggal';

  @override
  String get settingsNumberFormat => 'Format angka';

  @override
  String get settingsCurrencySymbol => 'Simbol mata uang';

  @override
  String get settingsTimeFormat => 'Format waktu';

  @override
  String get settingsFirstDayOfWeek => 'Hari pertama dalam seminggu';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsPreview => 'Pratinjau';

  @override
  String get previewDate => 'Tanggal';

  @override
  String get previewTime => 'Waktu';

  @override
  String get previewAmount => 'Jumlah';

  @override
  String get previewWeekStarts => 'Awal minggu ini';

  @override
  String get choiceMatchMyPhone => 'Ikuti HP';

  @override
  String get symbolBeforeAmount => 'Sebelum jumlah';

  @override
  String get symbolAfterAmount => 'Setelah jumlah';

  @override
  String get time12Hour => '12 jam (1:30 PM)';

  @override
  String get time24Hour => '24 jam (13:30)';

  @override
  String get weekdayMonday => 'Senin';

  @override
  String get weekdaySaturday => 'Sabtu';

  @override
  String get weekdaySunday => 'Minggu';

  @override
  String get selectDateFormat => 'Pilih format tanggal';

  @override
  String get selectNumberFormat => 'Pilih format angka';

  @override
  String get selectCurrency => 'Pilih mata uang';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get languageSystem => 'Ikuti HP';

  @override
  String get sectionAccount => 'AKUN';

  @override
  String get sectionDataManagement => 'KELOLA DATA';

  @override
  String get sectionHelpSupport => 'BANTUAN & DUKUNGAN';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsBackupRestore => 'Cadangkan & pulihkan';

  @override
  String get settingsBackupRestoreSubtitle =>
      'File yang kamu simpan sendiri, atau salinan otomatis di Google Drive';

  @override
  String get settingsImportStatement => 'Impor mutasi rekening';

  @override
  String get settingsImportStatementSubtitle =>
      'Ambil CSV dari bankmu, cukup dicocokkan sekali lalu diingat';

  @override
  String get settingsExportData => 'Ekspor data';

  @override
  String get settingsRecentlyDeleted => 'Baru dihapus';

  @override
  String get settingsRecentlyDeletedSubtitle =>
      'Kembalikan yang dihapus dalam tiga puluh hari terakhir';

  @override
  String get actionRetry => 'Coba lagi';

  @override
  String get dashCreditDebt => 'Utang piutang';

  @override
  String get dashSubscriptions => 'Langganan';

  @override
  String get moneyIncome => 'Pemasukan';

  @override
  String get dashExpenses => 'Pengeluaran';

  @override
  String get dashSpendingOverview => 'Ringkasan pengeluaran';

  @override
  String get dashBudgetProgress => 'Perkembangan anggaran';

  @override
  String get actionDelete => 'Hapus';

  @override
  String txDeleteManyTitle(int count) {
    return 'Hapus $count transaksi?';
  }

  @override
  String get txDeleteManyBody =>
      'Saldo akan dihitung ulang. Kalau ada transfer, pasangannya ikut terhapus.';

  @override
  String get txMoveToAccount => 'Pindahkan ke akun';

  @override
  String get txDeleted => 'Transaksi dihapus';

  @override
  String txDeleteFailed(String error) {
    return 'Transaksi itu tidak bisa dihapus: $error';
  }

  @override
  String txSelectedCount(int count) {
    return '$count dipilih';
  }

  @override
  String get txActions => 'Tindakan';

  @override
  String get txChangeCategory => 'Ubah kategori';

  @override
  String get txChangeDate => 'Ubah tanggal';

  @override
  String get txMarkAsPaid => 'Tandai sudah dibayar';

  @override
  String get txMarkAsCorrection => 'Tandai sebagai koreksi saldo';

  @override
  String get txMarkAsCorrectionTitle => 'Bukan pemasukan atau pengeluaran?';

  @override
  String get txMarkAsCorrectionBody =>
      'Pakai ini untuk uang yang bukan hasil dan bukan belanja, misalnya limit kartu yang naik. Saldonya tetap sama, hanya tidak lagi dihitung sebagai pemasukan atau pengeluaran.';

  @override
  String get txMarkedAsCorrection => 'Sekarang menjadi koreksi saldo.';

  @override
  String get txMarkAsCorrectionFailed => 'Yang ini tidak bisa jadi koreksi.';

  @override
  String get txDuplicate => 'Duplikat';

  @override
  String get filterTitle => 'Filter';

  @override
  String get filterDirection => 'Arah';

  @override
  String get filterState => 'Status';

  @override
  String get filterKind => 'Jenis';

  @override
  String get filterTransfers => 'Transfer';

  @override
  String get filterAccounts => 'Akun';

  @override
  String get filterCategories => 'Kategori';

  @override
  String get filterDates => 'Tanggal';

  @override
  String get filterBudget => 'Anggaran';

  @override
  String get filterGoal => 'Target';

  @override
  String get filterNone => 'Tidak ada';

  @override
  String get filterThisMonth => 'Bulan ini';

  @override
  String get filterLastMonth => 'Bulan lalu';

  @override
  String get filterLast3Months => '3 bulan terakhir';

  @override
  String get filterThisYear => 'Tahun ini';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tampilkan $count transaksi',
      one: 'Tampilkan 1 transaksi',
      zero: 'Tidak ada transaksi yang cocok',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'Hapus';

  @override
  String get filterNoMatches => 'Tidak ada yang cocok';

  @override
  String get filterAny => 'Semua';

  @override
  String get filterSpent => 'Pengeluaran';

  @override
  String get filterEarned => 'Pemasukan';

  @override
  String get filterHidden => 'Sembunyi';

  @override
  String get filterIncluded => 'Termasuk';

  @override
  String get filterOnly => 'Hanya ini';

  @override
  String get filterFrom => 'Dari';

  @override
  String get filterTo => 'Sampai';

  @override
  String get actionApply => 'Terapkan';

  @override
  String get filterPaid => 'Lunas';

  @override
  String get filterNotYet => 'Belum';

  @override
  String get filterSkipped => 'Dilewati';

  @override
  String get filterAmount => 'Jumlah';

  @override
  String get actionEdit => 'Ubah';

  @override
  String get entityBudget => 'Anggaran';

  @override
  String get budgetGone => 'Anggaran ini sudah tidak ada.';

  @override
  String get budgetEarlier => 'Sebelumnya';

  @override
  String get budgetLater => 'Berikutnya';

  @override
  String get budgetWhereItWent => 'Ke mana perginya';

  @override
  String get budgetRecentPeriods => 'Periode terakhir';

  @override
  String get budgetCaps => 'Batas';

  @override
  String get actionAdd => 'Tambah';

  @override
  String get budgetNoCategoriesToCap =>
      'Anggaran ini belum punya kategori untuk dibatasi.';

  @override
  String get budgetCapACategory => 'Batasi satu kategori';

  @override
  String get entityCategory => 'Kategori';

  @override
  String get budgetAsShare => 'Sebagai bagian dari anggaran';

  @override
  String get budgetAsShareHint => 'Ikut berubah saat anggarannya kamu ubah';

  @override
  String get actionSet => 'Atur';

  @override
  String get budgetAcrossPeriod => 'Sepanjang periode';

  @override
  String get budgetPreviousPeriod => 'Periode sebelumnya';

  @override
  String get budgetEvenPace => 'Laju merata';

  @override
  String get budgetNew => 'Anggaran baru';

  @override
  String get budgetCreate => 'Buat anggaran';

  @override
  String budgetDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get entityAccount => 'Akun';

  @override
  String get entityTransaction => 'Transaksi';

  @override
  String get walletGone => 'Akun ini sudah tidak ada.';

  @override
  String get walletCorrectBalance => 'Koreksi saldo';

  @override
  String get walletCorrectBalanceSubtitle =>
      'Catat selisihnya dari angka sebenarnya';

  @override
  String get walletMergeInto => 'Gabungkan ke akun lain';

  @override
  String get walletInThisMonth => 'Masuk bulan ini';

  @override
  String get walletOutThisMonth => 'Keluar bulan ini';

  @override
  String get walletRecentActivity => 'Aktivitas terbaru';

  @override
  String get walletNoOtherAccount => 'Tidak ada akun lain untuk digabungkan.';

  @override
  String get walletMergeIntoTitle => 'Gabungkan ke';

  @override
  String get walletMergeAction => 'Gabungkan';

  @override
  String walletMerged(int count, String target) {
    return '$count dipindahkan ke $target.';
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
      other: '$removed transfer di antara kedua akun itu dihapus',
      one: 'Satu transfer di antara kedua akun itu dihapus',
    );
    return '$count dipindahkan ke $target. $_temp0, karena tidak lagi punya dua ujung.';
  }

  @override
  String get walletRealBalance => 'Saldo sebenarnya';

  @override
  String get walletCorrectAction => 'Koreksi';

  @override
  String get txGone => 'Transaksi ini sudah tidak ada.';

  @override
  String get txKind => 'Jenis';

  @override
  String get txState => 'Status';

  @override
  String get txWasDue => 'Jatuh tempo';

  @override
  String get txNotes => 'Catatan';

  @override
  String get txDeleteOneTitle => 'Hapus transaksi ini?';

  @override
  String get rulesTitle => 'Aturan nama';

  @override
  String get rulesAdd => 'Tambah aturan';

  @override
  String rulesRemoved(String title) {
    return 'Aturan untuk $title dihapus';
  }

  @override
  String get rulesWhenTitleSays => 'Kalau judulnya berisi';

  @override
  String get rulesMatchExactly => 'Harus sama persis';

  @override
  String get rulesChooseCategory => 'Pilih kategori';

  @override
  String get actionSave => 'Simpan';

  @override
  String get goalNew => 'Target baru';

  @override
  String get goalLoadFailed => 'Targetmu tidak bisa dimuat.';

  @override
  String get goalCreate => 'Buat target';

  @override
  String get trashTitle => 'Baru dihapus';

  @override
  String get trashRestore => 'Pulihkan';

  @override
  String get trashRestored => 'Dipulihkan.';

  @override
  String get payTitle => 'Metode pembayaran';

  @override
  String get payDefault => 'Utama';

  @override
  String get payAddOne => 'Tambah';

  @override
  String payDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get payName => 'Nama';

  @override
  String get payNameHint => 'Debit harian';

  @override
  String get payKind => 'Jenis';

  @override
  String get payBankOrIssuer => 'Bank atau penerbit';

  @override
  String get payLastFour => 'Empat digit terakhir';

  @override
  String get payUseByDefault => 'Jadikan pilihan utama';

  @override
  String get backupChecking => 'Memeriksa…';

  @override
  String get backupLoading => 'Memuat…';

  @override
  String get backupSaveACopy => 'Simpan salinan';

  @override
  String get backupAutomaticBackups => 'Cadangan otomatis';

  @override
  String get backupHowManyBackupsToKeep => 'Jumlah cadangan yang disimpan';

  @override
  String get backupSaveABackupFile => 'Simpan file cadangan';

  @override
  String get backupShareItToFilesEmail =>
      'Kirim ke File, email, atau ke mana pun kamu mau';

  @override
  String get backupRestoreFromAFile => 'Pulihkan dari file';

  @override
  String get backupReplacesEverythingCurrentlyOnThis =>
      'Mengganti semua yang ada di perangkat ini';

  @override
  String get backupRestoreThisBackup => 'Pulihkan cadangan ini?';

  @override
  String get backupEraseRestore => 'Hapus & pulihkan';

  @override
  String get backupGoogleDriveIsUnavailable => 'Google Drive tidak tersedia';

  @override
  String get backupConnectGoogleDrive => 'Hubungkan Google Drive';

  @override
  String get backupBackUpNow => 'Cadangkan sekarang';

  @override
  String get backupKeep => 'Simpan';

  @override
  String get backupTheLastAutomaticBackupDid =>
      'Cadangan otomatis terakhir tidak berjalan';

  @override
  String get backupDisconnectGoogleDrive => 'Putuskan Google Drive';

  @override
  String get backupDisconnectGoogleDrive2 => 'Putuskan Google Drive?';

  @override
  String get backupDisconnect => 'Putuskan';

  @override
  String get backupDeleteThisBackup => 'Hapus cadangan ini?';

  @override
  String get importChooseACsvFile => 'Pilih file CSV';

  @override
  String get importRememberTheseSettingsForThis =>
      'Ingat pengaturan ini untuk bank ini';

  @override
  String get importChange => 'Ubah';

  @override
  String get importAuto => 'Otomatis';

  @override
  String get importDone => 'Selesai';

  @override
  String get importRememberThisBank => 'Ingat bank ini';

  @override
  String get importForget => 'Lupakan';

  @override
  String get importImport => 'Impor';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get settingsTermsOfService => 'Ketentuan Layanan';

  @override
  String get settingsRefundPolicy => 'Kebijakan Pengembalian Dana';

  @override
  String get settingsOpenSourceLicenses => 'Lisensi sumber terbuka';

  @override
  String get settingsMeetTheDeveloper => 'Kenalan dengan pengembang';

  @override
  String get settingsContactSupport => 'Hubungi dukungan';

  @override
  String get settingsSubject => 'Subjek';

  @override
  String get settingsMessage => 'Pesan';

  @override
  String get settingsSendMessage => 'Kirim pesan';

  @override
  String get settingsUseApiRate => 'Pakai kurs API';

  @override
  String get settingsRefreshRates => 'Perbarui kurs';

  @override
  String get settingsSearchCurrencies => 'Cari mata uang...';

  @override
  String get settingsCustomRate => 'Kurs sendiri';

  @override
  String get settingsSetCustomRate => 'Atur kurs sendiri';

  @override
  String get settingsNotNow => 'Nanti saja';

  @override
  String get settingsGoPremium => 'Ambil Premium';

  @override
  String get settingsCsv => 'CSV';

  @override
  String get settingsSpreadsheetFormatForExcelGoogle =>
      'Format tabel untuk Excel dan Google Sheets';

  @override
  String get settingsPdfReport => 'Laporan PDF';

  @override
  String get settingsFormattedSummaryWithBreakdowns =>
      'Ringkasan rapi lengkap dengan rinciannya';

  @override
  String get settingsAllIncomeAndExpenseRecords =>
      'Semua catatan pemasukan dan pengeluaran';

  @override
  String get settingsCategories => 'Kategori';

  @override
  String get settingsCategoryBreakdownAndTotals =>
      'Rincian dan total per kategori';

  @override
  String get settingsWallets => 'Dompet';

  @override
  String get settingsWalletBalancesAndHistory => 'Saldo dan riwayat dompet';

  @override
  String get settingsHelpFaq => 'Bantuan & FAQ';

  @override
  String get settingsNotifications => 'Notifikasi';

  @override
  String get settingsLargeTransactionThreshold => 'Batas transaksi besar';

  @override
  String get settingsRemindMeBeforeDueDate => 'Ingatkan sebelum jatuh tempo';

  @override
  String get settingsDailyReminders => 'PENGINGAT HARIAN';

  @override
  String get settingsDailyReminders2 => 'Pengingat harian';

  @override
  String get settingsGetRemindedToTrackYour =>
      'Diingatkan untuk mencatat pengeluaranmu';

  @override
  String get settingsBudgetAlerts => 'PERINGATAN ANGGARAN';

  @override
  String get settingsBudgetAlerts2 => 'Peringatan anggaran';

  @override
  String get settingsNotifyWhenApproachingBudgetLimit =>
      'Beri tahu saat hampir mencapai batas anggaran';

  @override
  String get settingsWarningThreshold => 'Batas peringatan';

  @override
  String get settingsTransactionAlerts => 'PERINGATAN TRANSAKSI';

  @override
  String get settingsLargeTransactionAlerts => 'Peringatan transaksi besar';

  @override
  String get settingsNotifyForTransactionsAboveThreshold =>
      'Beri tahu untuk transaksi di atas batas';

  @override
  String get settingsRecurringTransactionReminders =>
      'Pengingat transaksi berulang';

  @override
  String get settingsRemindAboutUpcomingRecurringPayments =>
      'Ingatkan pembayaran berulang yang akan datang';

  @override
  String get settingsOtherNotifications => 'NOTIFIKASI LAINNYA';

  @override
  String get settingsSubscriptionExpiryAlerts =>
      'Peringatan langganan berakhir';

  @override
  String get settingsGetNotifiedBeforeYourPremium =>
      'Diberi tahu sebelum Premium-mu berakhir';

  @override
  String get settingsPromotionalNotifications => 'Notifikasi promo';

  @override
  String get settingsReceiveOffersAndFeatureUpdates =>
      'Terima penawaran dan kabar fitur baru';

  @override
  String get settingsTurnOnDailyReminders => 'Nyalakan pengingat harian?';

  @override
  String get settingsEnterAmount => 'Masukkan jumlah';

  @override
  String get settingsReminderTime => 'Waktu pengingat';

  @override
  String get settingsPrivacySecurity => 'Privasi & keamanan';

  @override
  String get settingsSecurity => 'KEAMANAN';

  @override
  String get settingsBiometricLock => 'Kunci biometrik';

  @override
  String get settingsUseFingerprintOrFaceTo =>
      'Buka kunci dengan sidik jari atau wajah';

  @override
  String get settingsAutoLock => 'Kunci otomatis';

  @override
  String get settingsDataPrivacy => 'PRIVASI DATA';

  @override
  String get settingsClearCache => 'Hapus cache';

  @override
  String get settingsClearCachedDataAndForce =>
      'Hapus data cache dan sinkronkan ulang';

  @override
  String get settingsClearAllData => 'Hapus semua data';

  @override
  String get settingsDeleteAllTransactionsBudgetsAnd =>
      'Hapus semua transaksi, anggaran, dan pengaturan';

  @override
  String get settingsDangerZone => 'ZONA BERBAHAYA';

  @override
  String get settingsDeleteAccount => 'Hapus akun';

  @override
  String get settingsPermanentlyDeleteYourAccountAnd =>
      'Hapus akunmu dan semua data secara permanen';

  @override
  String get settingsAutoLockTimeout => 'Jeda kunci otomatis';

  @override
  String get settingsDeleteEverything => 'Hapus semuanya';

  @override
  String get settingsAreYouAbsolutelySure => 'Kamu benar-benar yakin?';

  @override
  String get settingsYesDeleteAll => 'Ya, hapus semua';

  @override
  String get settingsContinue => 'Lanjut';

  @override
  String get settingsEditProfile => 'Ubah profil';

  @override
  String get settingsDisplayName => 'Nama tampilan';

  @override
  String get settingsEmailAddress => 'Alamat email';

  @override
  String get settingsUnsavedChanges => 'Perubahan belum disimpan';

  @override
  String get settingsStay => 'Tetap';

  @override
  String get settingsLeave => 'Keluar';

  @override
  String get settingsSearchByCodeOrName => 'Cari kode atau nama...';

  @override
  String get settingsSearchSettings => 'Cari pengaturan...';

  @override
  String get settingsSubscription => 'Langganan';

  @override
  String get settingsSignOut => 'Keluar';

  @override
  String get settingsGoals => 'Target';

  @override
  String get settingsCardsInNetWorth =>
      'Hitung kartu kredit dalam kekayaan bersih';

  @override
  String get settingsCardsInNetWorthSub =>
      'Mati: hanya uang yang kamu punya yang dihitung, bukan saldo kartu.';

  @override
  String get settingsSaveTowardSomethingAndTrack =>
      'Menabung untuk sesuatu dan pantau sudah sejauh mana';

  @override
  String get settingsBudgets => 'Anggaran';

  @override
  String get settingsSetLimitsAndSeeHow =>
      'Tentukan batas dan lihat jalannya periode ini';

  @override
  String get settingsUpcomingAndOverdue => 'Mendatang dan terlambat';

  @override
  String get settingsWhatIsDueAndWhat => 'Yang jatuh tempo, dan yang terlewat';

  @override
  String get settingsAddReorderAndEditYour =>
      'Tambah, urutkan, dan ubah akunmu';

  @override
  String get settingsTheCardsAndAccountsYou =>
      'Kartu dan akun yang kamu pakai membayar';

  @override
  String get settingsWhereSomethingGoesBasedOn =>
      'Masuk ke kategori mana, berdasarkan namanya';

  @override
  String get settingsNotificationSettings => 'Pengaturan notifikasi';

  @override
  String get settingsCloudSync => 'Sinkronisasi cloud';

  @override
  String get settingsSyncYourDataAcrossDevices =>
      'Sinkronkan datamu di semua perangkat';

  @override
  String get settingsCsvIsFreePdfReport =>
      'CSV gratis · Laporan PDF untuk Premium';

  @override
  String get settingsQuestionsComplaintsOrFeedback =>
      'Pertanyaan, keluhan, atau masukan';

  @override
  String get settingsRateTheApp => 'Beri nilai aplikasi';

  @override
  String get settingsShareWithFriends => 'Bagikan ke teman';

  @override
  String get settingsReplayAppTour => 'Ulangi tur aplikasi';

  @override
  String get settingsSeeTheFeatureWalkthroughAgain =>
      'Lihat lagi perkenalan fiturnya';

  @override
  String get settingsAboutTheAccountant => 'Tentang The Accountant';

  @override
  String get settingsVersionLicensesAndMore => 'Versi, lisensi, dan lainnya';

  @override
  String get settingsTestCrash => 'Tes crash';

  @override
  String get settingsTriggerATestExceptionFor =>
      'Picu error percobaan untuk Crashlytics';

  @override
  String get settingsDeveloper => 'PENGEMBANG';

  @override
  String get settingsRestoreFromCloud => 'Pulihkan dari cloud?';

  @override
  String get settingsSyncing => 'Menyinkronkan...';

  @override
  String get settingsSynced => 'Tersinkron';

  @override
  String get settingsSyncError => 'Gagal sinkron';

  @override
  String get syncBackgroundFailed =>
      'Belum bisa sinkron. Perubahanmu aman di perangkat ini dan akan disinkronkan nanti.';

  @override
  String get settingsOffline => 'Offline';

  @override
  String get settingsReady => 'Siap';

  @override
  String get settingsYesUseThis => 'Ya, pakai ini';

  @override
  String get settingsKeepThemSeparate => 'Biarkan terpisah?';

  @override
  String get settingsCurrentPassword => 'Kata sandi saat ini';

  @override
  String get settingsNewPassword => 'Kata sandi baru';

  @override
  String get settingsConfirmPassword => 'Konfirmasi kata sandi';

  @override
  String get walletEGPersonalSavingsBusiness => 'mis. Pribadi, Tabungan, Usaha';

  @override
  String get walletEnterCreditLimit => 'Masukkan limit kredit';

  @override
  String get walletSelectBillingDay => 'Pilih tanggal tagihan';

  @override
  String get walletCreateAccount => 'Buat akun';

  @override
  String get walletWalletCreatedSuccessfully => 'Dompet berhasil dibuat';

  @override
  String get walletAccountUpdatedSuccessfully => 'Akun berhasil diperbarui';

  @override
  String get walletEditAccount => 'Ubah akun';

  @override
  String get walletSetAsDefault => 'Jadikan utama';

  @override
  String get walletUseDecimals => 'Pakai desimal';

  @override
  String get walletEnterWalletName => 'Masukkan nama dompet';

  @override
  String get walletCurrency => 'Mata uang';

  @override
  String get walletIcon => 'Ikon';

  @override
  String get walletColor => 'Warna';

  @override
  String get walletWalletName => 'Nama dompet';

  @override
  String get walletInitialBalance => 'Saldo awal';

  @override
  String get txAddATransferFee => 'Tambah biaya transfer';

  @override
  String get txRemove => 'Hapus';

  @override
  String get txPaymentMethod => 'Metode pembayaran';

  @override
  String get txObjective => 'Target';

  @override
  String get txTitle => 'Judul';

  @override
  String get txTesco => 'Warung Bu Sri';

  @override
  String get txAll => 'Semua';

  @override
  String get txSkip => 'Lewati';

  @override
  String get txMarkAsPaid2 => 'Tandai dibayar';

  @override
  String get txConfirmPayment => 'Konfirmasi pembayaran';

  @override
  String get txAmountCharged => 'Jumlah yang ditagih';

  @override
  String get txUndo => 'Urungkan';

  @override
  String get txNoLoan => 'Tanpa pinjaman';

  @override
  String get txLentMoney => 'Uang dipinjamkan';

  @override
  String get txBorrowedMoney => 'Uang dipinjam';

  @override
  String get goalShowOnTheHomeScreen => 'Tampilkan di layar utama';

  @override
  String get goalWhatAreYouSavingFor => 'Menabung untuk apa?';

  @override
  String get goalNewLaptop => 'Laptop baru';

  @override
  String get goalTarget => 'Jumlah target';

  @override
  String get goalColour => 'Warna';

  @override
  String get goalClear => 'Hapus';

  @override
  String get goalGoal => 'Target';

  @override
  String get goalThisGoalNoLongerExists => 'Target ini sudah tidak ada.';

  @override
  String get goalAddToGoal => 'Tambah ke target';

  @override
  String get goalUnlink => 'Lepas';

  @override
  String get reportUpgrade => 'Upgrade';

  @override
  String get budgetSpending => 'Pengeluaran';

  @override
  String get budgetEarnings => 'Pemasukan';

  @override
  String get budgetEvery => 'Setiap';

  @override
  String get budgetCarryOverWhatIsLeft => 'Bawa sisa ke periode berikutnya';

  @override
  String get budgetGroceries => 'Belanja dapur';

  @override
  String get authLinkYourAccount => 'Tautkan akunmu';

  @override
  String get authPassword => 'Kata sandi';

  @override
  String get authLinkAccount => 'Tautkan akun';

  @override
  String get authEmailAddress => 'Alamat email';

  @override
  String get authSendResetCode => 'Kirim kode reset';

  @override
  String get authResetCode => 'Kode reset';

  @override
  String get authResetPassword => 'Reset kata sandi';

  @override
  String get authWelcomeBack => 'Halo lagi!';

  @override
  String get authSignInToContinueYour =>
      'Masuk untuk melanjutkan catatan keuanganmu';

  @override
  String get authSignIn => 'Masuk';

  @override
  String get authJoinUsToStartYour => 'Daftar dan mulai rapikan keuanganmu';

  @override
  String get authFullName => 'Nama lengkap';

  @override
  String get premiumPremium => 'Premium';

  @override
  String get premiumMonthly => 'Bulanan';

  @override
  String get premiumYearly => 'Tahunan';

  @override
  String get premiumLifetime => 'Seumur hidup';

  @override
  String get premiumNotNow => 'Nanti saja';

  @override
  String get aiRename => 'Ganti nama';

  @override
  String get aiRenameChat => 'Ganti nama chat';

  @override
  String get aiDeleteChat => 'Hapus chat?';

  @override
  String get aiChatName => 'Nama chat';

  @override
  String get aiScanReceipt => 'Pindai struk';

  @override
  String get aiCamera => 'Kamera';

  @override
  String get aiGallery => 'Galeri';

  @override
  String get aiMerchantTitle => 'Toko / judul';

  @override
  String get aiSaveAsTransaction => 'Simpan sebagai transaksi';

  @override
  String get onboardBrowseThemes => 'Lihat tema';

  @override
  String get onboardBack => 'Kembali';

  @override
  String get onboardGetStarted => 'Mulai';

  @override
  String get onboardMainAccount => 'Akun utama';

  @override
  String get creditRecordPayment => 'Catat pembayaran';

  @override
  String get creditPleaseEnterAValidAmount => 'Masukkan jumlah yang benar';

  @override
  String get creditAmountExceedsRemainingBalance =>
      'Jumlahnya melebihi sisa pinjaman';

  @override
  String get creditPaymentAmount => 'Jumlah pembayaran';

  @override
  String get creditPaidOn => 'Dibayar pada';

  @override
  String get creditFullAmount => 'Seluruhnya';

  @override
  String get subSubscriptionName => 'Nama langganan';

  @override
  String get subAskBeforeEachPayment =>
      'Tanya dulu sebelum mencatat pembayaran';

  @override
  String get subAskBeforeEachPaymentHint =>
      'Setiap pembayaran menunggu di Mendatang sampai kamu konfirmasi jumlah yang ditagih, atau melewatinya. Cocok untuk tagihan yang berubah-ubah, misalnya kartu yang dibayar dalam mata uang lain.';

  @override
  String get subChangesApplyFromNext =>
      'Jumlah atau akun baru berlaku mulai pembayaran berikutnya. Pembayaran yang sudah ada tidak berubah.';

  @override
  String get catPleaseEnterACategoryName => 'Masukkan nama kategori';

  @override
  String get catEnterCategoryName => 'Masukkan nama kategori';

  @override
  String get catSearch => 'Cari kategori';

  @override
  String get catNoMatch => 'Tidak ada kategori yang cocok.';

  @override
  String get catUseEmoji => 'Pakai emoji';

  @override
  String get catEmojiHint => 'Ketik atau pilih satu emoji';

  @override
  String get catArchive => 'Arsipkan';

  @override
  String get catMergeInto => 'Gabungkan ke…';

  @override
  String catMergeIntoTitle(String name) {
    return 'Gabungkan $name ke';
  }

  @override
  String get catMergeBuiltIn => 'Bawaan';

  @override
  String get catMergeNoTargets =>
      'Tidak ada kategori lain yang sejenis untuk digabungkan.';

  @override
  String catMergeConfirmTitle(String from, String to) {
    return 'Gabungkan $from ke $to?';
  }

  @override
  String catMergeConfirmBody(String from, String to) {
    return 'Semua transaksi, anggaran, dan subkategori di $from pindah ke $to, lalu $from dihapus. Ini juga disinkronkan ke perangkatmu yang lain.';
  }

  @override
  String get catMergeAction => 'Gabungkan';

  @override
  String catMerged(String from, String to) {
    return '$from digabungkan ke $to.';
  }

  @override
  String get catExpenseSection => 'Kategori pengeluaran';

  @override
  String get catIncomeSection => 'Kategori pemasukan';

  @override
  String get catSectionEmpty => 'Belum ada';

  @override
  String catSubcategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subkategori',
      one: '1 subkategori',
    );
    return '$_temp0';
  }

  @override
  String catTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
      zero: 'Tidak ada transaksi',
    );
    return '$_temp0';
  }

  @override
  String catInParent(String name) {
    return 'Di $name';
  }

  @override
  String get catAddSubcategory => 'Tambah subkategori';

  @override
  String get catNoSubcategoriesYet => 'Belum ada subkategori. Tambahkan satu';

  @override
  String get catMoveTo => 'Pindahkan ke…';

  @override
  String catMoveToTitle(String name) {
    return 'Pindahkan $name ke';
  }

  @override
  String get catTopLevel => 'Tingkat teratas';

  @override
  String get catTopLevelHint => 'Tidak di dalam kategori mana pun';

  @override
  String catMovedInto(String name, String parent) {
    return '$name sekarang ada di $parent.';
  }

  @override
  String catMovedToTop(String name) {
    return '$name sekarang kategori tingkat teratas.';
  }

  @override
  String get catMoveNoParents => 'Tidak ada kategori yang bisa menampungnya.';

  @override
  String get catMoveTransactions => 'Pindahkan transaksi…';

  @override
  String catMoveTransactionsTitle(String name) {
    return 'Pindahkan transaksi $name ke';
  }

  @override
  String catMoveTransactionsConfirmTitle(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pindahkan $count transaksi ke $to?',
      one: 'Pindahkan 1 transaksi ke $to?',
    );
    return '$_temp0';
  }

  @override
  String catMoveTransactionsConfirmBody(String from, String to) {
    return 'Hanya transaksinya yang pindah. $from tetap ada, beserta anggaran dan subkategorinya. Ini juga disinkronkan ke perangkatmu yang lain.';
  }

  @override
  String get catMoveAction => 'Pindahkan';

  @override
  String catMovedTransactions(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi dipindahkan ke $to.',
      one: '1 transaksi dipindahkan ke $to.',
    );
    return '$_temp0';
  }

  @override
  String catNoTransactionsToMove(String name) {
    return '$name tidak punya transaksi untuk dipindahkan.';
  }

  @override
  String get catNoMoveTargets =>
      'Tidak ada kategori lain yang sejenis sebagai tujuan.';

  @override
  String catDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get catDeleteEmptyBody =>
      'Kategori ini tidak punya transaksi, jadi tidak ada lagi yang berubah.';

  @override
  String get catDeleteChildrenNote =>
      'Subkategorinya pindah ke tingkat teratas.';

  @override
  String catDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ada $count transaksi di dalamnya. Mau diapakan?',
      one: 'Ada 1 transaksi di dalamnya. Mau diapakan?',
    );
    return '$_temp0';
  }

  @override
  String get catDeleteMoveThem => 'Pindahkan ke kategori lain';

  @override
  String catDeleteMoveThemHint(String name) {
    return 'Lalu $name dihapus. Anggaran yang memakainya ikut pindah.';
  }

  @override
  String get catDeleteThemToo => 'Hapus juga transaksinya';

  @override
  String get catDeleteThemTooHint =>
      'Semuanya masuk ke Baru dihapus, dan bisa dipulihkan selama 30 hari.';

  @override
  String catDeleted(String name) {
    return '$name dihapus.';
  }

  @override
  String get catActionFailed => 'Tidak berhasil. Coba lagi.';

  @override
  String get catStaysTopLevel =>
      'Kategori ini punya subkategori sendiri, jadi tetap di tingkat teratas.';

  @override
  String get catUnarchive => 'Batal arsip';

  @override
  String get catArchivedSection => 'Diarsipkan';

  @override
  String get catArchivedHint =>
      'Disimpan demi riwayatnya, tapi tidak muncul saat kamu menambah transaksi.';

  @override
  String get catNothingItsOwnCategory => 'Tidak ada — kategori sendiri';

  @override
  String get notifEnableNotifications => 'Aktifkan notifikasi';

  @override
  String get startupContinueWithoutChecking => 'Lanjut tanpa memeriksa?';

  @override
  String get startupContinueOffline => 'Lanjut offline';

  @override
  String get startupViewSubscriptionOptions => 'Lihat pilihan langganan';

  @override
  String get sharedWelcomeBack => 'Halo lagi!';

  @override
  String get sharedRestoringYourDataFromThe => 'Memulihkan datamu dari cloud…';

  @override
  String walletMergeConfirmTitle(String source, String target) {
    return 'Gabungkan $source ke $target?';
  }

  @override
  String get backupNothingHereYet => 'Belum ada apa-apa di sini.';

  @override
  String get importAppliedAutomaticallyWhenAFile =>
      'Dipakai otomatis kalau file punya kolom-kolom ini';

  @override
  String get importDateFormat => 'Format tanggal';

  @override
  String get importChooseOne => 'Pilih satu';

  @override
  String get importDecimalPoint => 'Tanda desimal';

  @override
  String get importFlipTheSigns => 'Balik tanda plus-minus';

  @override
  String get importForExportsThatWriteA =>
      'Untuk file yang menulis pengeluaran sebagai angka positif';

  @override
  String get importWhereRowsGoWhenThe =>
      'Tujuan baris kalau file tidak menyebut akunmu';

  @override
  String get importSkipWhatIsAlreadyHere => 'Lewati yang sudah ada';

  @override
  String get importCreateCategoriesTheFileNames =>
      'Buat kategori yang disebut file';

  @override
  String get importOtherwiseThoseRowsArriveUncategorised =>
      'Kalau tidak, baris itu masuk tanpa kategori';

  @override
  String get importCategoriesInThisFile => 'Kategori di file ini';

  @override
  String get settingsMadeWithLoveForPersonal =>
      'Dibuat dengan cinta untuk keuangan pribadi';

  @override
  String get settingsTheAccountant => 'The Accountant';

  @override
  String get settingsDevelopedMaintainedBy => 'Dikembangkan & dirawat oleh:';

  @override
  String get settingsPrantaDutta => 'Pranta Dutta';

  @override
  String get settingsClose => 'Tutup';

  @override
  String get settingsGetInTouch => 'Hubungi kami';

  @override
  String get settingsAsAPremiumMemberYour =>
      'Sebagai anggota Premium, permintaanmu didahulukan.';

  @override
  String get settingsWhatToInclude => 'Yang perlu disertakan';

  @override
  String get settingsNoCurrenciesFound => 'Mata uang tidak ditemukan';

  @override
  String get settingsExportYourFinancialDataTo =>
      'Ekspor data keuanganmu untuk diolah di aplikasi lain atau disimpan sebagai cadangan.';

  @override
  String get settingsDateRange => 'Rentang tanggal';

  @override
  String get settingsPremium => 'PREMIUM';

  @override
  String get settingsPdfReports => 'Laporan PDF';

  @override
  String get settingsGettingStarted => 'Mulai dari sini';

  @override
  String get settingsStillNeedHelp => 'Masih butuh bantuan?';

  @override
  String get settingsOurSupportTeamIsHere => 'Tim dukungan kami siap membantu';

  @override
  String get settingsAppLocked => 'Aplikasi terkunci';

  @override
  String get settingsUnlockToAccessTheAccountant =>
      'Buka kunci untuk masuk ke The Accountant';

  @override
  String get settingsConfigureWhenAndHowThe =>
      'Atur kapan dan bagaimana The Accountant mengingatkanmu mencatat pengeluaran.';

  @override
  String get settingsYourEmailIsUsedTo =>
      'Emailmu dipakai untuk masuk dan tidak bisa diubah di sini.';

  @override
  String get settingsYourDataIsOnThis => 'Datamu hanya ada di perangkat ini';

  @override
  String get settingsUpgradeForCloudSync => 'Upgrade untuk sinkronisasi cloud';

  @override
  String get settingsNoSettingsFound => 'Pengaturan tidak ditemukan';

  @override
  String get settingsTryADifferentSearchTerm => 'Coba kata kunci lain';

  @override
  String get settingsSyncStatus => 'STATUS SINKRONISASI';

  @override
  String get settingsSyncNow => 'Sinkronkan sekarang';

  @override
  String get settingsRestoreFromCloud2 => 'Pulihkan dari cloud';

  @override
  String get settingsPro => 'PRO';

  @override
  String get settingsNeedsYourConfirmation => 'PERLU KONFIRMASIMU';

  @override
  String get walletCreateYourFirstAccount => 'Buat akun pertamamu';

  @override
  String get walletYouNeedAtLeastOne =>
      'Kamu perlu minimal satu akun untuk mulai mencatat keuangan';

  @override
  String get walletAccountType => 'Jenis akun';

  @override
  String get walletAccountName => 'Nama akun';

  @override
  String get walletCreditLimit => 'Limit kredit';

  @override
  String get walletCreditLimitHelp =>
      'Limit naik? Ubah di sini. Limit baru bukan pemasukan.';

  @override
  String get walletAmountOwed => 'Jumlah terutang';

  @override
  String get walletAmountOwedHelp =>
      'Tagihan kartumu saat ini. Isi 0 kalau sudah lunas.';

  @override
  String get walletCurrentBalance => 'Saldo saat ini';

  @override
  String get walletCurrentBalanceHelp =>
      'Perubahan disimpan sebagai koreksi saldo, jadi riwayatmu tetap cocok.';

  @override
  String walletCardBalanceQuestion(String amount) {
    return '$amount di kartu ini artinya apa?';
  }

  @override
  String get walletCardBalanceCreditLeft => 'Sisa limitku';

  @override
  String get walletCardBalanceOwed => 'Utangku';

  @override
  String get walletCardBalanceChoose =>
      'Pilih arti jumlah ini supaya utangnya dihitung dengan benar.';

  @override
  String get walletBillingCycleDayOptional =>
      'Tanggal siklus tagihan (opsional)';

  @override
  String get walletThisWillBeYourDefault => 'Ini akan jadi akun utamamu';

  @override
  String get walletNothingRecordedAgainstThisAccount =>
      'Belum ada catatan di akun ini.';

  @override
  String get walletAddAccount => 'Tambah akun';

  @override
  String get walletYourAccounts => 'Akunmu';

  @override
  String get walletNoAccountsYet => 'Belum ada akun';

  @override
  String get walletOutstanding => 'Belum dibayar';

  @override
  String get walletAvailable => 'Tersedia';

  @override
  String get walletLimit => 'Limit';

  @override
  String get walletBalance => 'Saldo';

  @override
  String get walletUseThisWalletForNew =>
      'Pakai dompet ini untuk transaksi baru';

  @override
  String get walletSelectIcon => 'Pilih ikon';

  @override
  String get walletSelectColor => 'Pilih warna';

  @override
  String get txYouNeedAtLeast2 => 'Kamu perlu minimal 2 akun untuk transfer';

  @override
  String get txNoAccountTitle => 'Belum ada akun untuk mencatat ini';

  @override
  String get txNoAccountBody =>
      'Tambah akun, atau buka lagi akun yang ditutup, dan formulir ini siap dipakai.';

  @override
  String get txNoAccountAction => 'Kelola akun';

  @override
  String get txDeleteTransaction => 'Hapus transaksi';

  @override
  String get txAreYouSureYouWant => 'Yakin mau menghapus transaksi ini?';

  @override
  String get txTransactionType => 'Jenis transaksi';

  @override
  String get txTransferFee => 'Biaya transfer';

  @override
  String get txChargedSeparatelySoTheTransfer =>
      'Dikenakan terpisah, jadi transfernya tetap seimbang.';

  @override
  String get txDeductedFrom => 'Dipotong dari';

  @override
  String get txNoPaymentMethods => 'Tidak ada metode pembayaran';

  @override
  String get txNothingDeletedRecently => 'Tidak ada yang baru dihapus';

  @override
  String get txAnythingYouDeleteShowsUp =>
      'Apa pun yang kamu hapus muncul di sini selama tiga puluh hari.';

  @override
  String get txNoRulesYet => 'Belum ada aturan';

  @override
  String get txClearAll => 'Hapus semua';

  @override
  String get txApplyFilters => 'Terapkan filter';

  @override
  String get txUpcomingOverdue => 'Mendatang & terlambat';

  @override
  String get txnScheduledSection => 'Terjadwal';

  @override
  String get txnScheduledHint =>
      'Dari pembayaran berulangmu, dicatat pada harinya';

  @override
  String get txNew => 'Baru';

  @override
  String get txLoan => 'Pinjaman';

  @override
  String get goalStarted => 'Dimulai';

  @override
  String get goalTargetDate => 'Tanggal target';

  @override
  String get goalWithADateTheGoal =>
      'Dengan tanggal, target ini menghitung berapa yang perlu disisihkan tiap hari.';

  @override
  String get goalCountedTowardThisGoal => 'Dihitung untuk target ini';

  @override
  String get goalGettingThere => 'Menuju ke sana';

  @override
  String get goalSetATargetDateAnd =>
      'Atur tanggal target dan jumlah yang perlu disisihkan akan dihitung.';

  @override
  String get reportSpendingInsights => 'Analisis pengeluaran';

  @override
  String get reportNoSpendingDataForThis =>
      'Belum ada data pengeluaran di periode ini';

  @override
  String get reportNoCategorySpendingData =>
      'Belum ada data pengeluaran per kategori';

  @override
  String get reportNoSpendingDataAvailable => 'Belum ada data pengeluaran';

  @override
  String get reportBudgetVsActual => 'Anggaran vs kenyataan';

  @override
  String get reportNoActiveBudgets => 'Tidak ada anggaran aktif';

  @override
  String get reportCreateABudgetToTrack =>
      'Buat anggaran untuk memantau pengeluaranmu';

  @override
  String get budgetSpendingFasterThanThePeriod =>
      'Pengeluaran lebih cepat daripada jalannya periode.';

  @override
  String get budgetNothingRecordedInThisPeriod =>
      'Tidak ada catatan di periode ini.';

  @override
  String budgetCardSemantics(String name, String spent, String limit) {
    return '$name, terpakai $spent dari $limit';
  }

  @override
  String budgetAmountLeft(String amount) {
    return 'Sisa $amount';
  }

  @override
  String budgetAmountOver(String amount) {
    return 'Lewat $amount';
  }

  @override
  String budgetDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari lagi',
      one: '1 hari lagi',
    );
    return '$_temp0';
  }

  @override
  String get authPasswordResetSuccessfullyPleaseSign =>
      'Kata sandi berhasil direset. Silakan masuk.';

  @override
  String get authResendCode => 'Kirim ulang kode';

  @override
  String get authForgotPassword => 'Lupa kata sandi?';

  @override
  String get authOrContinueWith => 'Atau lanjut dengan';

  @override
  String get authContinueWithGoogle => 'Lanjut dengan Google';

  @override
  String get authContinueWithApple => 'Lanjut dengan Apple';

  @override
  String get authSignUp => 'Daftar';

  @override
  String get authPleaseAcceptTheTermsAnd =>
      'Setujui dulu syarat dan ketentuannya';

  @override
  String get authPasswordStrength => 'Kekuatan kata sandi';

  @override
  String get authAlreadyHaveAnAccount => 'Sudah punya akun? ';

  @override
  String get authPersonalInformation => 'Informasi pribadi';

  @override
  String get authUpgradeToPremium => 'Upgrade ke Premium';

  @override
  String get authUnlockUnlimitedBudgetsAdvancedAnalytics =>
      'Buka anggaran tanpa batas, analisis lanjutan, dan banyak lagi!';

  @override
  String get authUpgradeNow => 'Upgrade sekarang';

  @override
  String get authPremiumMember => 'Anggota Premium';

  @override
  String get authEnjoyingAllPremiumFeatures => 'Menikmati semua fitur Premium';

  @override
  String get authSaveChanges => 'Simpan perubahan';

  @override
  String get authAreYouSureYouWant => 'Yakin mau keluar dari akunmu?';

  @override
  String get authChangeProfilePhoto => 'Ganti foto profil';

  @override
  String get authTakePhoto => 'Ambil foto';

  @override
  String get authUseYourCamera => 'Pakai kameramu';

  @override
  String get authChooseFromGallery => 'Pilih dari galeri';

  @override
  String get authSelectAnExistingPhoto => 'Pilih foto yang sudah ada';

  @override
  String get authPhotoSelectedUploadFeatureComing =>
      'Foto dipilih! Fitur unggah segera hadir.';

  @override
  String get authNameCannotBeEmpty => 'Nama tidak boleh kosong';

  @override
  String get authProfileUpdatedSuccessfully => 'Profil berhasil diperbarui!';

  @override
  String get authTheAccountant => 'The Accountant';

  @override
  String get legalPrivacyTerms => 'Privasi & ketentuan';

  @override
  String get legalReviewTheseBeforeYouContinue => 'Baca dulu sebelum lanjut.';

  @override
  String get premiumLimitReached => 'Batas tercapai';

  @override
  String get aiChats => 'Chat';

  @override
  String get aiNewChat => 'Chat baru';

  @override
  String get aiNoConversationsYet => 'Belum ada percakapan';

  @override
  String get aiStartChattingAndYourThreads =>
      'Mulai chat dan percakapanmu akan muncul di sini.';

  @override
  String get aiScanAReceipt => 'Pindai struk';

  @override
  String get aiReadingYourReceipt => 'Membaca strukmu…';

  @override
  String get aiReviewSave => 'Periksa & simpan';

  @override
  String get aiWeReadThisFromYour =>
      'Ini hasil bacaan dari strukmu — periksa dan ubah yang perlu sebelum disimpan.';

  @override
  String get dashErrorLoadingFinancialData => 'Data keuangan gagal dimuat';

  @override
  String get dashNoSpendingDataYet => 'Belum ada data pengeluaran';

  @override
  String get dashManage => 'Kelola';

  @override
  String get dashAvailable => 'Tersedia: ****';

  @override
  String get onboardWelcome => 'Selamat datang!';

  @override
  String get onboardSelectYourDefaultCurrency => 'Pilih mata uang utamamu';

  @override
  String get onboardLoadingCurrencies => 'Memuat mata uang...';

  @override
  String get onboardSetUpYourPrimaryWallet => 'Siapkan dompet utamamu';

  @override
  String get onboardInitialBalanceOptional => 'Saldo awal (opsional)';

  @override
  String get onboardYourAccountIsReadyTo => 'Akunmu siap dipakai';

  @override
  String get onboardTipYouCanAddMore =>
      'Tips: kamu bisa menambah akun dengan mata uang lain kapan saja dari bagian Dompet.';

  @override
  String get creditSettled => 'Lunas';

  @override
  String get creditOverdue => 'Terlambat';

  @override
  String creditTabCredit(int count) {
    return 'Piutang ($count)';
  }

  @override
  String creditTabDebt(int count) {
    return 'Utang ($count)';
  }

  @override
  String get creditNetOutstanding => 'Selisih belum lunas';

  @override
  String get creditAllSettled => 'Semua lunas';

  @override
  String get creditOthersOweYou => 'Orang berutang padamu';

  @override
  String get creditYouOweOthers => 'Kamu berutang';

  @override
  String creditOverdueCount(int count) {
    return '$count terlambat';
  }

  @override
  String get creditEmptyAll => 'Tidak ada utang piutang';

  @override
  String get creditEmptyLent => 'Tidak ada piutang';

  @override
  String get creditEmptyBorrowed => 'Tidak ada utang';

  @override
  String get creditEmptyAllSettled => 'Semuanya sudah lunas.';

  @override
  String get creditEmptyHint =>
      'Tambahkan uang yang kamu pinjamkan atau pinjam, biar jelas siapa berutang ke siapa.';

  @override
  String get creditShowAll => 'Tampilkan semua';

  @override
  String get creditShowUnpaid => 'Hanya yang belum lunas';

  @override
  String get creditMoneyLent => 'Uang dipinjamkan';

  @override
  String get creditMoneyBorrowed => 'Uang dipinjam';

  @override
  String get creditTheyOweYou => 'Berutang padamu';

  @override
  String get creditYouOwe => 'Kamu berutang';

  @override
  String get creditMarkCollected => 'Tandai diterima';

  @override
  String creditPaidOf(String paid, String total) {
    return 'Dibayar $paid dari $total';
  }

  @override
  String get creditRecord => 'Catat';

  @override
  String get subRecurring => 'Berulang';

  @override
  String get subPaused => 'Dijeda';

  @override
  String get subAsksFirst => 'Tanya dulu';

  @override
  String get subFrequency => 'Frekuensi';

  @override
  String get notifMarkAllRead => 'Tandai semua dibaca';

  @override
  String get notifTryAgain => 'Coba lagi';

  @override
  String get notifStayOnTopOfYour => 'Pantau terus keuanganmu';

  @override
  String get notifNoNotificationsYet => 'Belum ada notifikasi';

  @override
  String get notifWhenYouReceiveNotificationsThey =>
      'Notifikasi yang masuk akan muncul di sini.';

  @override
  String get startupNothingHasBeenChangedOr =>
      'Tidak ada yang diubah atau dihapus.';

  @override
  String get sharedIncludeCryptoCurrencies => 'Sertakan mata uang kripto';

  @override
  String get sharedTotalBalance => 'Total saldo';

  @override
  String get heatmapTitle => 'Ritme harian';

  @override
  String get heatmapSpentMore => 'Lebih banyak keluar';

  @override
  String get heatmapEarnedMore => 'Lebih banyak masuk';

  @override
  String amountsLeftOutNoRate(int count, String currency) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count transaksi tidak ditampilkan: kurs antara mata uang akunnya dan $currency tidak diketahui',
      one:
          'Satu transaksi tidak ditampilkan: kurs antara mata uang akunnya dan $currency tidak diketahui',
    );
    return '$_temp0.';
  }

  @override
  String get heatmapNothingYet => 'Belum ada catatan di periode ini.';

  @override
  String get heatmapNetForRange => 'Selisih di rentang ini';

  @override
  String get layoutTitle => 'Tata letak beranda';

  @override
  String get layoutSubtitle =>
      'Urutkan layar utama, atau sembunyikan yang tidak kamu pakai';

  @override
  String get layoutExplain =>
      'Seret untuk mengurutkan. Yang dimatikan tetap di tempatnya, jadi saat dinyalakan lagi posisinya sama seperti semula.';

  @override
  String get layoutReset => 'Kembalikan ke awal';

  @override
  String get layoutAllHidden =>
      'Semua bagian disembunyikan. Layar utama akan kosong.';

  @override
  String get layoutSectionGreeting => 'Sapaan';

  @override
  String get layoutSectionAccounts => 'Akun';

  @override
  String get layoutSectionQuickStats => 'Pemasukan dan pengeluaran';

  @override
  String get layoutSectionQuickLinks => 'Pintasan';

  @override
  String get layoutSectionSpendingChart => 'Ringkasan pengeluaran';

  @override
  String get layoutSectionRecent => 'Transaksi terbaru';

  @override
  String get layoutSectionBudgets => 'Perkembangan anggaran';

  @override
  String get layoutSectionGoals => 'Target yang disematkan';

  @override
  String get shortcutAddExpense => 'Tambah pengeluaran';

  @override
  String get shortcutAddIncome => 'Tambah pemasukan';

  @override
  String get shortcutScanReceipt => 'Pindai struk';

  @override
  String get shortcutTransactions => 'Transaksi';

  @override
  String get backupBusySyncing =>
      'Sinkronisasi sedang berjalan. Tunggu selesai sebelum memulihkan.';

  @override
  String get appearanceTitle => 'Tampilan';

  @override
  String get themeSunriseLight => 'Fajar Terang';

  @override
  String get themeSunriseDark => 'Fajar Gelap';

  @override
  String get themeUnlockAll => 'Buka semua tema';

  @override
  String get themeAccentSunrise => 'Fajar';

  @override
  String get themeAccentSapphire => 'Safir';

  @override
  String get themeAccentEmerald => 'Zamrud';

  @override
  String get themeAccentRuby => 'Rubi';

  @override
  String get themeAccentAmethyst => 'Kecubung';

  @override
  String get themeAccentGraphite => 'Grafit';

  @override
  String themeAppearanceValue(String accent, String mode) {
    return '$accent $mode';
  }

  @override
  String get navToday => 'Hari ini';

  @override
  String get navAdd => 'Tambah';

  @override
  String get navStats => 'Statistik';

  @override
  String get navMore => 'Lainnya';

  @override
  String get walkthroughAddTitle => 'Catat dalam hitungan detik';

  @override
  String get walkthroughAddBody =>
      'Ketuk Tambah untuk mencatat pengeluaran, pemasukan, atau transfer.';

  @override
  String get walkthroughStatsTitle => 'Lihat ke mana perginya';

  @override
  String get walkthroughStatsBody =>
      'Grafik per minggu, bulan, dan tahun, menurut kategori.';

  @override
  String get walkthroughMoreTitle => 'Sisanya ada di Lainnya';

  @override
  String get walkthroughMoreBody =>
      'Anggaran, target, pinjaman, langganan, coach keuangan, dan pengaturan. Kamu sudah siap!';

  @override
  String get walkthroughBalanceTitle => 'Kekayaan bersih dan dompet';

  @override
  String get walkthroughBalanceBody =>
      'Ketuk kartunya untuk gambaran lengkap, atau Dompet untuk melihat semua akun dan saldonya.';

  @override
  String get txTransfer => 'Transfer';

  @override
  String get txUncategorized => 'Tanpa kategori';

  @override
  String todayGoodMorning(String name) {
    return 'Selamat pagi, $name';
  }

  @override
  String todayGoodAfternoon(String name) {
    return 'Selamat siang, $name';
  }

  @override
  String todayGoodEvening(String name) {
    return 'Selamat malam, $name';
  }

  @override
  String get todayGoodMorningPlain => 'Selamat pagi';

  @override
  String get todayGoodAfternoonPlain => 'Selamat siang';

  @override
  String get todayGoodEveningPlain => 'Selamat malam';

  @override
  String get todayNetWorth => 'Kekayaan bersih';

  @override
  String todayThisMonthDelta(String amount) {
    return '$amount bulan ini';
  }

  @override
  String get todayEarned => 'Pemasukan';

  @override
  String get todaySpent => 'Pengeluaran';

  @override
  String get todayTitle => 'Hari ini';

  @override
  String get todayRecent => 'Terbaru';

  @override
  String get todayAllActivity => 'Semua aktivitas';

  @override
  String get todayNothingYet => 'Belum ada catatan hari ini';

  @override
  String get todayNothingYetBody => 'Ketuk Tambah untuk mencatat yang pertama.';

  @override
  String get todayCoachTitle => 'Tanya coach keuanganmu';

  @override
  String get todayCoachBody => 'Jawaban dan saran dari pengeluaranmu sendiri';

  @override
  String get todayNotifications => 'Notifikasi';

  @override
  String get todayWithinBudget => 'Sesuai anggaran';

  @override
  String get todayOverBudget => 'Lewat anggaran';

  @override
  String get todayNetCredit => 'Piutang bersih';

  @override
  String get todayNetDebt => 'Utang bersih';

  @override
  String get todayMonthly => 'Bulanan';

  @override
  String get walletsTitle => 'Dompet';

  @override
  String get walletsAddHint => 'Tambah bank, tunai, tabungan…';

  @override
  String get walletsPlanning => 'Perencanaan';

  @override
  String get walletsUpcoming => 'Mendatang';

  @override
  String walletsUpcomingSub(int count, String amount) {
    return '$count jatuh tempo · $amount';
  }

  @override
  String get walletsUpcomingNone => 'Tidak ada yang segera jatuh tempo';

  @override
  String get walletsLendBorrow => 'Utang piutang';

  @override
  String get splitTitle => 'Patungan';

  @override
  String get splitSubtitle =>
      'Bagi tagihan dengan teman; bagian mereka masuk ke Utang piutang';

  @override
  String get splitWhatFor => 'Untuk apa';

  @override
  String get splitTotal => 'Total';

  @override
  String get splitPeople => 'Orang';

  @override
  String get splitYou => 'Kamu';

  @override
  String get splitIncludeMe => 'Aku ikut patungan';

  @override
  String get splitIncludeMeSub => 'Matikan kalau kamu cuma membayari yang lain';

  @override
  String get splitAddPerson => 'Tambah orang';

  @override
  String get splitPersonName => 'Nama';

  @override
  String get splitKnownPeople => 'Dari Utang piutang';

  @override
  String get splitRemove => 'Hapus';

  @override
  String get splitPaidBy => 'Dibayar oleh';

  @override
  String get splitHow => 'Cara membagi';

  @override
  String get splitEqual => 'Rata';

  @override
  String get splitExact => 'Jumlah';

  @override
  String get splitPercent => 'Persen';

  @override
  String get splitShares => 'Porsi';

  @override
  String get splitYourShare => 'Bagianmu';

  @override
  String get splitOwesYou => 'Berutang padamu';

  @override
  String splitYouOwe(String name) {
    return 'Kamu berutang ke $name';
  }

  @override
  String get splitPaidTheBill => 'Membayar tagihan';

  @override
  String splitSettlesWith(String name) {
    return 'Bayar ke $name';
  }

  @override
  String splitSummaryIPaid(String total, String owed) {
    return '$total dari akunmu; $owed akan dikembalikan padamu';
  }

  @override
  String splitSummaryTheyPaid(String name, String amount) {
    return 'Belum ada uang keluar dari akunmu; kamu berutang $amount ke $name';
  }

  @override
  String get splitPercentLabel => 'Persen dari tagihan';

  @override
  String get splitSave => 'Bagi';

  @override
  String get splitSaved => 'Patungan dicatat';

  @override
  String get splitNeedCategory => 'Pilih kategori dulu.';

  @override
  String get splitThisBill => 'Bagi tagihan ini';

  @override
  String get splitThisBillSub =>
      'Dengan teman; bagian mereka masuk ke Utang piutang';

  @override
  String get splitPartOf => 'Patungan';

  @override
  String walletsOwedToYou(String amount) {
    return 'Orang berutang $amount padamu';
  }

  @override
  String walletsYouOwe(String amount) {
    return 'Kamu berutang $amount';
  }

  @override
  String get walletsAllSettled => 'Semua lunas';

  @override
  String get walletsGoals => 'Target';

  @override
  String walletsGoalsSub(int count) {
    return '$count aktif';
  }

  @override
  String get walletsBudgets => 'Anggaran';

  @override
  String get walletsSubscriptions => 'Langganan';

  @override
  String get walletsTransfer => 'Transfer antar dompet';

  @override
  String get walletsArchived => 'Diarsipkan';

  @override
  String walletsDeleteMessage(String name) {
    return 'Hapus “$name”? Semua transaksi di akun ini ikut terhapus.';
  }

  @override
  String walletsDeleted(String name) {
    return '$name dihapus';
  }

  @override
  String walletsSetDefaultDone(String name) {
    return '$name sekarang jadi pilihan utamamu';
  }

  @override
  String get walletsCreateFailed => 'Akun gagal dibuat. Coba lagi.';

  @override
  String get walletsEmptyBody => 'Buat akun pertamamu untuk mulai mencatat.';

  @override
  String get walletsTypeBank => 'Rekening bank';

  @override
  String get walletsTypeCard => 'Kartu kredit';

  @override
  String get walletsTypeCash => 'Tunai';

  @override
  String get walletsTypeOther => 'Akun';

  @override
  String get moreTitle => 'Lainnya';

  @override
  String get moreGoPremium => 'Ambil Premium';

  @override
  String get moreGoPremiumBody => 'Asisten AI, sinkronisasi cloud, tema';

  @override
  String get moreUnlock => 'Buka';

  @override
  String get morePremiumActive => 'Premium aktif';

  @override
  String get sectionPreferences => 'PREFERENSI';

  @override
  String get sectionTools => 'ALAT KEUANGAN';

  @override
  String get moreAiAssistant => 'Asisten AI';

  @override
  String get moreAiAssistantSub => 'Tanya soal uangmu';

  @override
  String get moreSignOutConfirm => 'Keluar dari akunmu di perangkat ini?';

  @override
  String get moreSignOutFailed => 'Gagal keluar. Coba lagi.';

  @override
  String get moreDeviceOnlyBody =>
      'Akun gratis tidak dicadangkan ke cloud, jadi datamu bisa hilang kalau aplikasi dipasang ulang atau kamu ganti HP. Upgrade untuk sinkronisasi cloud, atau ekspor cadangan secara rutin.';

  @override
  String get moreUpgradeToPremium => 'Upgrade ke Premium';

  @override
  String get moreUser => 'Kamu';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsWeek => 'Minggu';

  @override
  String get statsMonth => 'Bulan';

  @override
  String get statsYear => 'Tahun';

  @override
  String get statsSpending => 'Pengeluaran';

  @override
  String get statsIncome => 'Pemasukan';

  @override
  String get statsCategories => 'Kategori';

  @override
  String get statsSpent => 'Pengeluaran';

  @override
  String get statsEarned => 'Pemasukan';

  @override
  String get statsNet => 'Selisih';

  @override
  String get statsThisMonth => 'Bulan ini';

  @override
  String statsVsLastMonth(String change) {
    return '$change vs bulan lalu';
  }

  @override
  String get statsInsightsSub => 'Ringkasan, tren & tips bulan ini';

  @override
  String get statsAskCoach => 'Tanya coach AI soal ini';

  @override
  String statsOverBy(String amount) {
    return 'Lewat $amount';
  }

  @override
  String statsRemaining(String percent) {
    return 'Sisa $percent%';
  }

  @override
  String get activityAll => 'Semua';

  @override
  String get activitySpent => 'Pengeluaran';

  @override
  String get activityEarned => 'Pemasukan';

  @override
  String get activityTransfers => 'Transfer';

  @override
  String activitySoFar(String month) {
    return '$month sejauh ini';
  }

  @override
  String activityNet(String amount) {
    return 'Selisih $amount';
  }

  @override
  String activitySearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hasil dari semua bulan',
      one: '1 hasil dari semua bulan',
    );
    return '$_temp0';
  }

  @override
  String get statsPeriodLast7Days => '7 hari terakhir';

  @override
  String get statsPeriodThisMonth => 'Bulan ini';

  @override
  String get statsPeriodThisYear => 'Tahun ini';

  @override
  String statsCategoryCount(String period, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
    );
    return '$period · $_temp0';
  }

  @override
  String activitySearchNothingTitle(String query) {
    return 'Tidak ada yang cocok dengan “$query”';
  }

  @override
  String get activitySearchNothingBody =>
      'Semua bulan sudah dicari. Coba kata yang lebih sedikit, ejaan lain, atau hapus filter.';

  @override
  String get activityIn => 'Masuk';

  @override
  String get activityOut => 'Keluar';

  @override
  String get activityToday => 'Hari ini';

  @override
  String get activityYesterday => 'Kemarin';

  @override
  String get activityTomorrow => 'Besok';

  @override
  String get activityEmptyFutureTitle => 'Tidak ada transaksi terencana';

  @override
  String activityEmptyFutureBody(String month) {
    return 'Tambah pembayaran mendatang untuk $month';
  }

  @override
  String get activityEmptyNowTitle => 'Belum ada transaksi';

  @override
  String get activityEmptyNowBody => 'Mulai catat pengeluaranmu bulan ini';

  @override
  String get activityEmptyPastTitle => 'Transaksi tidak ditemukan';

  @override
  String activityEmptyPastBody(String month) {
    return 'Tidak ada catatan untuk $month';
  }

  @override
  String activityDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi dihapus',
      one: '1 transaksi dihapus',
    );
    return '$_temp0';
  }

  @override
  String activityMovedToCategory(int count, String name) {
    return '$count dipindahkan ke $name';
  }

  @override
  String get activityMixedCurrencies =>
      'Mata uangnya berbeda-beda, jadi tidak ada satu akun yang bisa menampung semuanya. Pilih baris dari satu mata uang.';

  @override
  String activityMovedPartial(int count) {
    return '$count dipindahkan; transfer dibiarkan di tempatnya';
  }

  @override
  String activityMoved(int count) {
    return '$count dipindahkan ke akun lain';
  }

  @override
  String activityRedated(int count) {
    return 'Tanggal $count transaksi diubah';
  }

  @override
  String get activityNothingToPay => 'Tidak ada yang menunggu dibayar';

  @override
  String activityMarkedPaid(int count) {
    return '$count ditandai sudah dibayar';
  }

  @override
  String activityCopiedPartial(int count) {
    return '$count disalin; transfer tidak bisa disalin sendirian';
  }

  @override
  String activityCopied(int count) {
    return '$count disalin';
  }

  @override
  String get activityDeleteOneBody =>
      'Transaksi ini dihapus dari catatanmu dan saldomu dihitung ulang.';

  @override
  String get activitySearch => 'Cari';

  @override
  String get addNewExpense => 'Pengeluaran baru';

  @override
  String get addNewIncome => 'Pemasukan baru';

  @override
  String get addNewTransfer => 'Transfer baru';

  @override
  String get addEditTitle => 'Ubah transaksi';

  @override
  String get addAmount => 'Jumlah';

  @override
  String get addCategory => 'Kategori';

  @override
  String get addMore => 'Lainnya';

  @override
  String get addWallet => 'Dompet';

  @override
  String addChangeDate(String date) {
    return 'Ubah tanggal, $date';
  }

  @override
  String addChangeTime(String time) {
    return 'Ubah waktu, $time';
  }

  @override
  String get addSwapAccounts => 'Tukar kedua akun';

  @override
  String get notifCheckTitle => 'Periksa notifikasi';

  @override
  String get notifAllowed => 'Notifikasi diizinkan';

  @override
  String get notifAllowedHint => 'Pengingat bisa sampai ke HP ini';

  @override
  String get notifBlocked => 'Notifikasi mati';

  @override
  String get notifBlockedHint =>
      'Ketuk untuk mengizinkan, kalau tidak, tidak ada yang sampai padamu';

  @override
  String get notifSendTest => 'Kirim notifikasi percobaan';

  @override
  String get notifSendTestHint =>
      'Dikirim dari server kami, sama seperti pengingat';

  @override
  String get notifSending => 'Mengirim…';

  @override
  String get notifTestSent =>
      'Terkirim. Akan muncul dalam beberapa detik, dan ada di kotak masukmu.';

  @override
  String notifTestFailed(String reason) {
    return 'Tidak bisa dikirim: $reason';
  }

  @override
  String get notifTestOffline => 'tidak ada koneksi ke server';

  @override
  String get notifDailyPrimerBody =>
      'The Accountant akan mengingatkanmu dengan lembut setiap hari untuk mencatat pengeluaran, pada jam yang kamu pilih. Untuk itu, izin notifikasi diperlukan.';

  @override
  String get notifPrimerShow => 'Tampilkan notifikasi pengingat';

  @override
  String get notifPrimerTime => 'Datang pada jam pilihanmu';

  @override
  String get notifPrimerOff => 'Bisa dimatikan kapan saja';

  @override
  String get notifPrimerAllow => 'Izinkan';

  @override
  String get cardBillsTitle => 'Tagihan kartu';

  @override
  String get cardBillsSubtitle =>
      'Lembar tagihan kartu kredit, jatuh tempo, dan pengingat';

  @override
  String get cardBillsEmptyTitle => 'Belum ada kartu kredit';

  @override
  String get cardBillsEmptyBody =>
      'Tambah akun jenis Kartu kredit, atur tanggal cetak dan jatuh temponya, lalu tagihannya muncul di sini.';

  @override
  String get cardBillsAddCard => 'Tambah kartu';

  @override
  String get cardStatementDay => 'Tanggal cetak tagihan';

  @override
  String get cardStatementDayHint =>
      'Tanggal tagihan dibuat setiap bulan. Semua transaksi sampai akhir hari itu masuk ke dalamnya.';

  @override
  String get cardDueDay => 'Tanggal jatuh tempo';

  @override
  String get cardDueDayHint =>
      'Hari terakhir membayar tagihan, yaitu saat pertama tanggal itu tiba setelah tagihan dicetak.';

  @override
  String get cardRemindTitle => 'Ingatkan aku';

  @override
  String get cardRemindHint =>
      'Sebelum jatuh tempo, kalau tagihannya belum lunas. Dikirim sekitar jam 9 pagi.';

  @override
  String get cardRemindOff => 'Mati';

  @override
  String cardRemindDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari sebelumnya',
      one: 'Sehari sebelumnya',
    );
    return '$_temp0';
  }

  @override
  String get cardNotSet => 'Belum diatur';

  @override
  String cardDayOfMonth(int day) {
    return 'Tanggal $day';
  }

  @override
  String get cardSetUpBody =>
      'Atur tanggal cetak dan jatuh tempo untuk melihat tagihan kartu ini dan diingatkan sebelum waktunya.';

  @override
  String get cardSetUp => 'Atur tanggal';

  @override
  String cardDueBy(String date) {
    return 'Sisa yang harus dibayar sebelum $date';
  }

  @override
  String get cardLeftToPay => 'Sisa tagihan';

  @override
  String cardStatementClosed(String date) {
    return 'Tagihan $date';
  }

  @override
  String get cardPaidSince => 'Dibayar sejak itu';

  @override
  String cardThisCycle(String date) {
    return 'Pemakaian sejak itu, tagihan berikutnya $date';
  }

  @override
  String cardPaymentTitle(String card) {
    return 'Pembayaran tagihan $card';
  }

  @override
  String get cardEdit => 'Ubah kartu';

  @override
  String get cardEarlierStatements => 'TAGIHAN SEBELUMNYA';

  @override
  String get cardPaidShort => 'lunas';

  @override
  String cardUnpaidShort(String amount) {
    return '$amount belum dibayar';
  }

  @override
  String get cardStatusNotSetUp => 'Tanggal belum diatur';

  @override
  String get cardStatusNothingDue => 'Tidak ada tagihan';

  @override
  String get cardStatusPaid => 'Lunas';

  @override
  String cardStatusDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Jatuh tempo $days hari lagi',
      one: 'Jatuh tempo besok',
    );
    return '$_temp0';
  }

  @override
  String get cardStatusDueToday => 'Jatuh tempo hari ini';

  @override
  String get cardStatusOverdue => 'Terlambat';

  @override
  String cardPaidOf(String paid, String owed) {
    return '$paid dari $owed sudah dibayar';
  }

  @override
  String get cardPayBill => 'Bayar tagihan';

  @override
  String cardPayTitle(String card) {
    return 'Bayar $card';
  }

  @override
  String get cardPayHint =>
      'Bayar semua atau sebagian. Berapa pun yang kamu bayar mengurangi tagihan ini, dan sisanya tetap harus dibayar.';

  @override
  String cardPayFull(String amount) {
    return 'Bayar lunas, $amount';
  }

  @override
  String get cardPayFullHint => 'Seluruh sisa tagihan ini';

  @override
  String get cardPayOther => 'Bayar jumlah lain';

  @override
  String get cardPayOtherHint => 'Sebagian, atau lebih dari tagihan';

  @override
  String get addNoteHint => 'Tambah catatan';

  @override
  String get addRepeatMonthly => 'Ulangi tiap bulan';

  @override
  String get addMoreOptions => 'Opsi lain';

  @override
  String get addMoreOptionsHint =>
      'Ulangi, pinjaman, patungan, metode pembayaran, anggaran, target';

  @override
  String get addForeign => 'Mata uang lain';

  @override
  String get addForeignHint =>
      'Uang yang diterima atau dibayar dalam dolar atau mata uang lain';

  @override
  String get addForeignIntro =>
      'Jumlah di atas adalah yang masuk ke akun ini. Masukkan nilainya dalam mata uang lain itu.';

  @override
  String get addForeignCurrency => 'Mata uang';

  @override
  String addForeignAmount(String currency) {
    return 'Jumlah dalam $currency';
  }

  @override
  String get addForeignFee => 'Biaya yang dikenakan terpisah';

  @override
  String get addForeignFeeHelp =>
      'Kosongkan kalau tidak ada, atau kalau sudah dipotong sebelum uangnya masuk.';

  @override
  String get addForeignFeeAccount => 'Biaya dipotong dari';

  @override
  String get addForeignRemove => 'Hapus';

  @override
  String get txnConversion => 'Konversi';

  @override
  String txnRateLine(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String txnFeeLine(String amount) {
    return 'biaya $amount';
  }

  @override
  String get addScanReceipt => 'Pindai struk';

  @override
  String get addDelete => 'Hapus transaksi';

  @override
  String get addTypeExpense => 'Pengeluaran';

  @override
  String get addTypeIncome => 'Pemasukan';

  @override
  String get addTypeTransfer => 'Transfer';

  @override
  String get gatePremium => 'Premium';

  @override
  String get gateUnlock => 'Buka dengan Premium';

  @override
  String get gateFootnote =>
      'Seumur hidup atau langganan · Pulihkan kapan saja';

  @override
  String get aiCoachTitle => 'Kenalan dengan coach keuanganmu';

  @override
  String get aiCoachBody =>
      'Tanya dengan bahasa sehari-hari. Dapatkan jawaban, saran, dan rencana dari pengeluaranmu sendiri.';

  @override
  String get aiAssistantTitle => 'Asisten AI';

  @override
  String get aiAskAnything => 'Tanya soal uangmu…';

  @override
  String get aiSend => 'Kirim';

  @override
  String get aiCopy => 'Salin';

  @override
  String get aiCopied => 'Disalin';

  @override
  String get aiRetry => 'Coba lagi';

  @override
  String get aiDismiss => 'Tutup';

  @override
  String get aiTyping => 'Coach sedang mengetik';

  @override
  String aiStarterCategory(String category) {
    return 'Uang untuk $category habis ke mana?';
  }

  @override
  String get aiStarterBudgets => 'Apakah anggaranku masih aman?';

  @override
  String get aiStarterUpcoming => 'Tagihan apa yang akan datang?';

  @override
  String get aiStarterAnalyze => 'Analisis pola pengeluaranku belakangan ini';

  @override
  String get aiStarterBudgetTips => 'Beri aku tips menyusun anggaran';

  @override
  String get aiStarterSave => 'Bagaimana caranya menabung lebih banyak?';

  @override
  String aiDeleteChatBody(String title) {
    return '“$title” akan dihapus permanen.';
  }

  @override
  String get aiJustNow => 'Baru saja';

  @override
  String get aiErrorTitle => 'Coach tidak bisa menjawab';

  @override
  String get paywallActiveTagline => 'Terima kasih atas dukunganmu!';

  @override
  String get paywallProcessing => 'Memproses…';

  @override
  String paywallTriggered(String feature) {
    return '$feature adalah fitur Premium';
  }

  @override
  String paywallDaysRemaining(int days) {
    return 'Sisa $days hari';
  }

  @override
  String get paywallFeatSync => 'Sinkron cloud';

  @override
  String get paywallFeatSyncSub => 'Semua perangkat';

  @override
  String get paywallFeatAi => 'Asisten AI';

  @override
  String get paywallFeatAiSub => 'Tanpa batas, tanpa iklan';

  @override
  String get paywallFeatOcr => 'Pindai struk';

  @override
  String get paywallFeatOcrSub => 'OCR dengan AI';

  @override
  String get paywallFeatInsights => 'Analisis pengeluaran';

  @override
  String get paywallFeatInsightsSub => 'Tren bulanan';

  @override
  String get paywallFeatThemes => '5 tema';

  @override
  String get paywallFeatThemesSub => 'Eksklusif';

  @override
  String get paywallFeatPdf => 'Laporan PDF';

  @override
  String get paywallFeatPdfSub => 'CSV tetap gratis';

  @override
  String get paywallFeatUnlimited => 'Tanpa batas';

  @override
  String get paywallFeatUnlimitedSub => 'Dompet, anggaran';

  @override
  String get paywallFeatSupport => 'Bantuan prioritas';

  @override
  String get paywallFeatSupportSub => 'Dibalas lebih cepat';

  @override
  String get paywallPerMonth => '/bulan';

  @override
  String get paywallPerYear => '/tahun';

  @override
  String get paywallOnce => 'sekali bayar';

  @override
  String get paywallMonthlyDesc => 'Ditagih tiap bulan';

  @override
  String get paywallYearlyDesc => 'Ditagih tiap tahun';

  @override
  String paywallTrial(String trial, String rest) {
    return 'Gratis $trial, lalu $rest';
  }

  @override
  String get paywallCtaLifetime => 'Ambil akses seumur hidup';

  @override
  String get paywallCtaYearly => 'Mulai paket tahunan';

  @override
  String get paywallCtaMonthly => 'Mulai paket bulanan';

  @override
  String get paywallFootLifetime => 'Sekali bayar · Tanpa langganan';

  @override
  String get paywallFootSubscription =>
      'Diperpanjang otomatis · Batalkan kapan saja di toko aplikasi';

  @override
  String get paywallTerms =>
      'Langganan ditagihkan ke akun App Store atau Google Play kamu dan diperpanjang otomatis kecuali dibatalkan paling lambat 24 jam sebelum periode berjalan berakhir.';

  @override
  String get paywallIapUnavailable =>
      'Pembelian dalam aplikasi tidak tersedia di perangkat ini. Pastikan Layanan Google Play terpasang dan aplikasinya diunduh dari Play Store.';

  @override
  String get paywallLoadingPlans => 'Memuat paket…';

  @override
  String get paywallPlansFailed =>
      'Paket gagal dimuat. Periksa koneksimu lalu coba lagi.';

  @override
  String get paywallTryAgain => 'Coba lagi';

  @override
  String get paywallRestored => 'Pembelian dipulihkan';

  @override
  String get paywallPurchased => 'Selamat datang di Premium!';

  @override
  String get paywallLifetimeNever => 'Akses seumur hidup tidak pernah berakhir';

  @override
  String get helpSearchQuestions => 'Cari pertanyaan';

  @override
  String get helpStepWallets => 'Tambah dompet';

  @override
  String get helpStepCategories => 'Pilih kategori';

  @override
  String get helpStepTrack => 'Catat tiap hari';

  @override
  String get splashTagline => 'Uang, lebih cerah.';

  @override
  String get introStep1 => 'Menghitung koinmu…';

  @override
  String get introStep2 => 'Membangunkan dompetmu…';

  @override
  String get introStep3 => 'Merapikan grafik…';

  @override
  String get introStep4 => 'Sebentar lagi…';

  @override
  String get introTipLabel => 'Tips keuangan';

  @override
  String get introTip1 =>
      'Bayar dirimu dulu: sisihkan tabungan di hari gajian.';

  @override
  String get introTip2 =>
      'Jajan kecil lama-lama jadi besar. Mencatatnya sudah setengah jalan.';

  @override
  String get introTip3 =>
      'Dana darurat 3 bulan mengubah kejutan jadi sekadar kerepotan kecil.';

  @override
  String get introTip4 =>
      'Cek langganan tiap bulan: batalkan yang tidak dipakai.';

  @override
  String get introTip5 =>
      'Beri tugas untuk setiap rupiah sebelum bulan dimulai.';

  @override
  String get introTip6 =>
      'Tunggu 24 jam sebelum membeli sesuatu di luar rencana.';

  @override
  String get introTip7 =>
      'Anggaran bukan batasan, tapi izin untuk belanja hal yang penting.';

  @override
  String get introTip8 =>
      'Rayakan kemenangan kecil: setiap target dimulai dari setoran pertama.';

  @override
  String get adConfirmTitleAiCall => 'Dapatkan satu permintaan AI lagi';

  @override
  String get adConfirmTitleTheme => 'Coba tema premium selama 24 jam';

  @override
  String get adConfirmTitlePdf => 'Ekspor satu laporan PDF';

  @override
  String get adConfirmBodyAiCall =>
      'Permintaan AI gratis bulan ini sudah habis. Tonton iklan pendek dan kamu dapat satu lagi.';

  @override
  String get adConfirmBodyTheme =>
      'Tonton iklan pendek dan semua tema premium jadi milikmu selama 24 jam ke depan.';

  @override
  String get adConfirmBodyPdf =>
      'Tonton iklan pendek untuk mengekspor satu laporan PDF.';

  @override
  String get adConfirmWarning => 'Kamu akan menonton iklan. Lanjut?';

  @override
  String adConfirmLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iklan lagi tersedia bulan ini',
      one: '1 iklan lagi tersedia bulan ini',
    );
    return '$_temp0';
  }

  @override
  String get adPremiumPitch =>
      'Anggota Premium dapat AI tanpa batas, semua tema, dan laporan PDF, tanpa iklan sama sekali.';

  @override
  String get adWatch => 'Tonton iklan';

  @override
  String get adGetPremium => 'Ambil Premium';

  @override
  String get adNotNow => 'Nanti saja';

  @override
  String get adLoading => 'Memuat iklan…';

  @override
  String get adVerifying => 'Mengonfirmasi hadiahmu…';

  @override
  String get adUnavailable =>
      'Belum ada iklan yang tersedia. Coba lagi sebentar lagi.';

  @override
  String get adSkipped =>
      'Iklannya ditutup sebelum selesai, jadi belum ada yang terbuka.';

  @override
  String get adRewardAiCall => 'Selesai! Kamu punya satu permintaan AI lagi.';

  @override
  String get adRewardTheme => 'Tema premium terbuka selama 24 jam.';

  @override
  String get adRewardPdf => 'Satu ekspor PDF terbuka.';

  @override
  String get adMonthlyCapReached =>
      'Iklan untuk bulan ini sudah habis. Permintaan gratismu kembali tanggal 1, atau ambil Premium untuk tanpa batas.';

  @override
  String get adRewardPending =>
      'Terima kasih! Hadiahmu akan muncul sebentar lagi.';

  @override
  String aiQuotaLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sisa $count permintaan AI gratis bulan ini',
      one: 'Sisa 1 permintaan AI gratis bulan ini',
      zero: 'Permintaan AI gratis bulan ini sudah habis',
    );
    return '$_temp0';
  }

  @override
  String get aiQuotaPremiumUnlimited => 'Premium: tanpa batas';

  @override
  String get aiToolSearching => 'Mencari transaksimu…';

  @override
  String get aiToolSummarizing => 'Menjumlahkan angkanya…';

  @override
  String get aiToolAccounts => 'Memeriksa akunmu…';

  @override
  String get aiToolCategories => 'Melihat kategorimu…';

  @override
  String get aiToolCards => 'Memeriksa tagihan kartu…';

  @override
  String get aiToolPlans => 'Memeriksa EMI dan tabungan…';

  @override
  String get aiToolSaving => 'Menyimpan…';

  @override
  String get aiActionAddTitle => 'Tambah transaksi ini?';

  @override
  String get aiActionUpdateTitle => 'Ubah transaksi ini?';

  @override
  String get aiActionDeleteTitle => 'Hapus transaksi ini?';

  @override
  String get aiActionPayCardTitle => 'Bayar tagihan kartu';

  @override
  String get aiActionCardSettingsTitle => 'Ubah tanggal kartu';

  @override
  String get aiActionCreatePlanTitle => 'Mulai rencana';

  @override
  String get aiActionPayPlanTitle => 'Catat pembayaran rencana';

  @override
  String get aiActionClosePlanTitle => 'Akhiri rencana lebih awal';

  @override
  String get aiActionUpdatePlanTitle => 'Ubah rencana';

  @override
  String get aiActionCreateInvestmentTitle => 'Tambah investasi';

  @override
  String get aiActionTradeInvestmentTitle => 'Catat jual beli';

  @override
  String get aiActionUpdateInvestmentTitle => 'Perbarui harga';

  @override
  String get aiActionConfirm => 'Konfirmasi';

  @override
  String get aiActionClosePlan => 'Akhiri';

  @override
  String get aiActionFrom => 'Dari';

  @override
  String get aiActionTo => 'Ke';

  @override
  String get aiActionBill => 'Tagihan';

  @override
  String get aiActionLeftAfter => 'Sisa setelahnya';

  @override
  String get aiActionRemindDays => 'Ingatkan, hari sebelumnya';

  @override
  String get aiActionPay => 'Bayar';

  @override
  String get plansTitle => 'EMI, pinjaman & tabungan';

  @override
  String get investmentsTitle => 'Investasi';

  @override
  String get investmentsSubtitle =>
      'Reksa dana, saham, dan SIP, dinilai dengan harga terbaru';

  @override
  String get forecastTitle => 'Perkiraan arus kas';

  @override
  String get forecastSubtitle =>
      'Ke mana arah uang tunai dan bankmu, dan hari saat uangnya kurang';

  @override
  String forecastRangeDays(int days) {
    return '$days hari';
  }

  @override
  String get forecastNow => 'Tunai dan bank sekarang';

  @override
  String get forecastMoneyIn => 'Akan masuk';

  @override
  String get forecastMoneyOut => 'Akan keluar';

  @override
  String get forecastLowest => 'Terendah';

  @override
  String forecastLowestOn(String date) {
    return 'pada $date';
  }

  @override
  String get forecastChartTitle => 'Perkiraan saldo';

  @override
  String forecastShortfallTitle(String date, String amount) {
    return 'Pada $date uangmu akan kurang $amount';
  }

  @override
  String get forecastShortfallCause => 'Yang keluar hari itu:';

  @override
  String get forecastAlreadyShort =>
      'Akun tunai dan bankmu sudah di bawah nol.';

  @override
  String forecastAllCoveredTitle(int days) {
    return 'Uangmu cukup untuk $days hari ke depan';
  }

  @override
  String get forecastAllCoveredBody =>
      'Semua yang terjadwal tertutup oleh uang tunai dan bankmu.';

  @override
  String get forecastScheduledOnly =>
      'Hanya menghitung yang terjadwal: rencana, tagihan kartu, langganan, pembayaran berulang dan mendatang, serta pinjaman yang punya jatuh tempo. Pengeluaran harian tidak termasuk.';

  @override
  String get forecastEventsTitle => 'Akan datang';

  @override
  String forecastDayBalance(String amount) {
    return 'Saldo $amount';
  }

  @override
  String get forecastEmptyTitle => 'Tidak ada yang terjadwal';

  @override
  String get forecastEmptyBody =>
      'Rencana, tagihan kartu, langganan, dan pembayaran mendatang di periode ini tampil di sini.';

  @override
  String get forecastOverdue => 'Terlambat';

  @override
  String get forecastExpected => 'Perkiraan';

  @override
  String get forecastEventWhen => 'Kapan';

  @override
  String get forecastEventKind => 'Jenis';

  @override
  String get forecastEventAccount => 'Akun';

  @override
  String get forecastEventOpen => 'Buka';

  @override
  String get forecastEventOverdueNote =>
      'Tanggalnya sudah lewat tapi belum selesai, jadi dihitung jatuh tempo hari ini.';

  @override
  String get forecastKindInstallment => 'Cicilan';

  @override
  String get forecastKindPremium => 'Premi';

  @override
  String get forecastKindDeposit => 'Setoran';

  @override
  String get forecastKindSipBuy => 'Pembelian SIP';

  @override
  String get forecastKindProfit => 'Imbal hasil';

  @override
  String get forecastKindMaturity => 'Pencairan';

  @override
  String get forecastKindCardBill => 'Tagihan kartu';

  @override
  String get forecastKindCardBillNext => 'Tagihan kartu berikutnya, sejauh ini';

  @override
  String get forecastKindSubscription => 'Langganan';

  @override
  String get forecastKindRecurringBill => 'Pembayaran berulang';

  @override
  String get forecastKindRecurringIncome => 'Pemasukan berulang';

  @override
  String get forecastKindUpcoming => 'Mendatang';

  @override
  String get forecastKindBorrowed => 'Utang yang harus dibayar';

  @override
  String get forecastKindLent => 'Piutang yang akan kembali';

  @override
  String forecastHomeWarning(String date, String amount) {
    return 'Uangmu bisa kurang $amount pada $date';
  }

  @override
  String get forecastHomeWarningBody => 'Lihat apa yang akan datang';

  @override
  String get forecastDismiss => 'Tutup';

  @override
  String forecastNotifTitle(String day) {
    return 'Uangmu bisa kurang pada $day';
  }

  @override
  String get settingsBillReminders => 'Pengingat tagihan dan cicilan';

  @override
  String get settingsBillRemindersSub =>
      'Tagihan kartu yang jatuh tempo, serta cicilan EMI atau tabungan yang akan datang';

  @override
  String get settingsBillRemindersNote =>
      'Tagihan kartu dan cicilan rencana dihitung oleh aplikasi di HP-mu, jadi jumlahnya tetap rahasia. Kalau aplikasinya tidak dibuka beberapa hari, pengingat bisa terlambat atau terlewat.';

  @override
  String get forecastNotifNowTitle => 'Uangmu kurang hari ini';

  @override
  String forecastNotifNowBody(String amount) {
    return 'Yang jatuh tempo sekarang $amount lebih besar dari isi akunmu. Ketuk untuk melihat yang akan datang.';
  }

  @override
  String forecastNotifBody(String amount) {
    return 'Pembayaran terjadwal akan membuat uangmu kurang $amount. Ketuk untuk melihat yang akan datang.';
  }

  @override
  String get investmentsEmptyTitle => 'Belum ada investasi';

  @override
  String get investmentsEmptyBody =>
      'Pantau reksa dana, saham, atau emas: berapa yang kamu bayar, nilainya sekarang, dan untungnya.';

  @override
  String get investmentsSold => 'Terjual';

  @override
  String get investmentsWorth => 'Nilai sekarang';

  @override
  String get investmentNew => 'Investasi baru';

  @override
  String get investmentNewHint =>
      'Unit reksa dana, saham perusahaan, atau apa pun yang dibeli per unit, misalnya emas per gram.';

  @override
  String get investmentKindFund => 'Reksa dana';

  @override
  String get investmentKindStock => 'Saham';

  @override
  String get investmentKindOther => 'Lainnya';

  @override
  String get investmentNameHintFund => 'mis. Reksa Dana Pasar Uang';

  @override
  String get investmentNameHintStock => 'mis. Saham bank';

  @override
  String get investmentNameHintOther => 'mis. Emas 24 karat';

  @override
  String get investmentSymbol => 'Simbol atau kode (opsional)';

  @override
  String get investmentFirstBuy => 'Yang kamu beli';

  @override
  String get investmentFirstBuyHint =>
      'Kosongkan jumlahnya untuk menambahkan tanpa membeli dulu.';

  @override
  String get investmentPaid => 'Dibayar';

  @override
  String get investmentReceived => 'Diterima';

  @override
  String get investmentPaidInto => 'Masuk ke';

  @override
  String get investmentFee => 'Biaya atau komisi';

  @override
  String get investmentUnits => 'Unit';

  @override
  String get investmentUnitsSold => 'Unit terjual';

  @override
  String investmentUnitsShort(String units) {
    return '$units unit';
  }

  @override
  String investmentPerUnit(String price) {
    return '$price per unit';
  }

  @override
  String get investmentNeedUnits => 'Masukkan jumlah unit yang dibeli.';

  @override
  String get investmentSave => 'Tambah investasi';

  @override
  String get investmentAdded => 'Investasi ditambahkan';

  @override
  String get investmentGone => 'Investasi ini sudah dihapus.';

  @override
  String get netWorthSubtitle =>
      'Semua yang kamu punya dikurangi utangmu, dan pergerakannya';

  @override
  String get netWorthToday => 'Kekayaanmu';

  @override
  String netWorthSinceLastMonth(String amount) {
    return '$amount sejak bulan lalu';
  }

  @override
  String get netWorthBreakdown => 'Terdiri dari';

  @override
  String get netWorthCash => 'Tunai & bank';

  @override
  String get netWorthCards => 'Kartu kredit';

  @override
  String get netWorthDeposits => 'Simpanan berjangka';

  @override
  String get netWorthAssets => 'Aset';

  @override
  String get netWorthLent => 'Dipinjamkan';

  @override
  String get netWorthBorrowed => 'Utang';

  @override
  String get netWorthLoansNote =>
      'Uang yang kamu pinjamkan tetap dihitung milikmu sampai dikembalikan, dan uang yang kamu pinjam mengurangi kekayaanmu sampai dilunasi.';

  @override
  String get netWorthCardsLeftOut =>
      'Kartu kredit tidak dihitung; kamu bisa mengubahnya di Pengaturan.';

  @override
  String get netWorthHistory => 'Di setiap akhir bulan';

  @override
  String get netWorthSixMonths => '6 bulan';

  @override
  String get netWorthOneYear => '1 tahun';

  @override
  String get netWorthAllTime => 'Semua';

  @override
  String get netWorthHistoryEmpty =>
      'Garisnya mulai muncul setelah satu bulan berakhir dengan catatanmu di dalamnya.';

  @override
  String get assetNew => 'Tambah aset';

  @override
  String get assetNewHint =>
      'Tanah, apartemen atau rumah, mobil, emas, atau apa pun milikmu. Nilainya dihitung dalam kekayaan bersihmu.';

  @override
  String get assetKind => 'Jenis aset';

  @override
  String get assetKindLand => 'Tanah';

  @override
  String get assetKindHome => 'Apartemen atau rumah';

  @override
  String get assetKindCar => 'Kendaraan';

  @override
  String get assetKindGold => 'Emas & perhiasan';

  @override
  String get assetKindOther => 'Yang lain';

  @override
  String get assetNameHintLand => 'mis. Tanah di Bogor';

  @override
  String get assetNameHintHome => 'mis. Rumah di Depok';

  @override
  String get assetNameHintCar => 'mis. Motor matic';

  @override
  String get assetNameHintGold => 'mis. Perhiasan nikah';

  @override
  String get assetNameHintOther => 'mis. Kamera';

  @override
  String get assetWorthNow => 'Nilai sekarang';

  @override
  String get assetBoughtNow => 'Dibayar dari salah satu akun';

  @override
  String get assetBoughtNowHint =>
      'Mati: kamu sudah memilikinya, dan tidak ada uang yang berpindah.';

  @override
  String get assetSave => 'Tambah aset';

  @override
  String get assetAdded => 'Aset ditambahkan';

  @override
  String get assetsEmptyTitle => 'Belum ada aset';

  @override
  String get assetsEmptyBody =>
      'Tambah tanah, rumah, mobil, atau emas untuk melihat seluruh kekayaanmu.';

  @override
  String get assetsSold => 'Terjual';

  @override
  String assetCostLine(String amount) {
    return 'Modal $amount';
  }

  @override
  String get assetUpdateValue => 'Perbarui nilai';

  @override
  String get assetSell => 'Jual';

  @override
  String get assetDelete => 'Hapus';

  @override
  String get assetValueUpdated => 'Nilai diperbarui';

  @override
  String get assetSold => 'Terjual, dan uangnya dicatat';

  @override
  String assetDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get assetDeleteBody =>
      'Tidak dihitung lagi. Riwayatnya tetap ada di catatanmu.';

  @override
  String get assetDeleted => 'Aset dihapus';

  @override
  String get aiActionCreateAssetTitle => 'Tambah aset';

  @override
  String get aiActionUpdateAssetTitle => 'Perbarui nilai aset';

  @override
  String get aiActionSellAssetTitle => 'Jual aset';

  @override
  String get investmentWorthNow => 'Nilai sekarang';

  @override
  String investmentGainLine(String gain) {
    return '$gain secara keseluruhan';
  }

  @override
  String get investmentPrice => 'Harga';

  @override
  String get investmentPutIn => 'Modal masuk';

  @override
  String get investmentTakenOut => 'Ditarik';

  @override
  String get investmentBuy => 'Beli';

  @override
  String get investmentSell => 'Jual';

  @override
  String investmentBuyTitle(String name) {
    return 'Beli $name';
  }

  @override
  String investmentSellTitle(String name) {
    return 'Jual $name';
  }

  @override
  String investmentDividendTitle(String name) {
    return 'Dividen dari $name';
  }

  @override
  String get investmentDividend => 'Dividen';

  @override
  String get investmentRecordDividend => 'Catat dividen';

  @override
  String investmentHeldNow(String units) {
    return 'Sekarang punya $units unit.';
  }

  @override
  String get investmentRecorded => 'Dicatat';

  @override
  String get investmentUpdatePrice => 'Perbarui harga';

  @override
  String get investmentUpdatePriceHint =>
      'NAB atau harga saham hari ini, untuk satu unit';

  @override
  String get investmentPriceUpdated => 'Harga diperbarui';

  @override
  String get investmentStartSip => 'Mulai SIP';

  @override
  String get investmentStartSipHint =>
      'Beli dengan jumlah tetap setiap bulan, otomatis';

  @override
  String get investmentHistory => 'Riwayat';

  @override
  String investmentBought(String units) {
    return 'Beli $units unit';
  }

  @override
  String investmentSold(String units) {
    return 'Jual $units unit';
  }

  @override
  String get investmentPriceRose => 'Harga naik';

  @override
  String get investmentPriceFell => 'Harga turun';

  @override
  String get investmentUnitsUnknown =>
      'jumlah unit belum diketahui, ketuk untuk mengisi';

  @override
  String get investmentCorrectUnits => 'Unit di transaksi ini';

  @override
  String get investmentCorrectUnitsHint =>
      'Sesuai laporan dari reksa dana atau sekuritasmu.';

  @override
  String get investmentUnitsCorrected => 'Unit dikoreksi';

  @override
  String get investmentDelete => 'Hapus investasi ini';

  @override
  String investmentDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get investmentDeleteBody =>
      'Jual belinya tetap ada di riwayatmu. Hanya bisa dihapus setelah semuanya terjual.';

  @override
  String get investmentDeleted => 'Investasi dihapus';

  @override
  String get plansSubtitle =>
      'EMI, pinjaman, DPS, FDR, asuransi, obligasi, dan SIP, dibayar dan diterima tepat waktu';

  @override
  String get planNew => 'Mulai rencana';

  @override
  String get planNewTitle => 'Kamu mau mulai apa?';

  @override
  String get plansEmptyTitle => 'Belum ada EMI, pinjaman, atau tabungan';

  @override
  String get plansEmptyBody =>
      'Pantau barang yang dibeli dengan cicilan, pinjaman, DPS, atau FDR. Cicilan dicatat pada harinya dan kamu diingatkan sebelumnya.';

  @override
  String get plansEnded => 'Selesai';

  @override
  String get planKindEmi => 'EMI';

  @override
  String get planKindLoan => 'Pinjaman';

  @override
  String get planKindDps => 'DPS';

  @override
  String get planKindFdr => 'FDR';

  @override
  String get planKindInsurance => 'Asuransi';

  @override
  String get planKindBond => 'Obligasi atau sertifikat';

  @override
  String get planKindSip => 'SIP';

  @override
  String get planKindEmiHint =>
      'Barang yang dibeli dengan cicilan, dibayar tunai, dari rekening bank, atau dengan kartu';

  @override
  String get planKindLoanHint =>
      'Uang yang dipinjam dan dibayar kembali dengan cicilan, beserta bunganya';

  @override
  String get planKindDpsHint =>
      'Menabung jumlah tetap tiap bulan selama jangka waktu tertentu, lalu kembali beserta imbal hasilnya';

  @override
  String get planKindFdrHint =>
      'Menyimpan sejumlah uang di bank untuk jangka waktu tertentu, dengan imbal hasil bulanan, tiga bulanan, atau di akhir';

  @override
  String get planKindInsuranceHint =>
      'Polis dengan premi bulanan, tiga bulanan, atau tahunan, dan uang pertanggungan di akhir kalau ada';

  @override
  String get planKindBondHint =>
      'Obligasi atau sertifikat tabungan: satu jumlah yang disimpan bertahun-tahun, dengan imbal hasil bulanan, tiga bulanan, atau di akhir, setelah pajak';

  @override
  String get planKindSipHint =>
      'Jumlah tetap ke reksa dana atau saham setiap bulan, dibeli dengan harga terbaru';

  @override
  String get planWeekly => 'Mingguan';

  @override
  String get planMonthly => 'Bulanan';

  @override
  String get planQuarterly => 'Tiga bulanan';

  @override
  String get planHalfYearly => 'Enam bulanan';

  @override
  String get planYearly => 'Tahunan';

  @override
  String get planMonths => 'Bulan';

  @override
  String get planYears => 'Tahun';

  @override
  String planFdrLine(String amount, String date) {
    return '$amount sampai $date';
  }

  @override
  String planSavedLine(String saved, String total) {
    return '$saved dari $total terkumpul';
  }

  @override
  String planPaidLine(String paid, String total) {
    return '$paid dari $total dibayar';
  }

  @override
  String planNextLine(String amount, String date) {
    return 'Berikutnya: $amount pada $date';
  }

  @override
  String get planStatusCompleted => 'Selesai';

  @override
  String get planStatusClosed => 'Ditutup';

  @override
  String get planStatusOverdue => 'Terlambat';

  @override
  String get planStatusRunning => 'Berjalan';

  @override
  String planInstallmentsDone(int done, int total) {
    return '$done dari $total';
  }

  @override
  String get planGone => 'Rencana ini sudah dihapus.';

  @override
  String get planAccount => 'Akun';

  @override
  String get planAccountEmi => 'Dibayar dari';

  @override
  String get planAccountLoan => 'Diterima di dan dibayar dari';

  @override
  String get planAccountSaving => 'Dari akun';

  @override
  String get planPrice => 'Harga';

  @override
  String get planBorrowed => 'Jumlah pinjaman';

  @override
  String get planDeposited => 'Jumlah yang disimpan';

  @override
  String get planDeposit => 'Setiap setoran';

  @override
  String get planInstallment => 'Setiap cicilan';

  @override
  String get planWorkedOut => 'Dihitung dari harga, bunga, dan jangka waktu';

  @override
  String get planProgress => 'Selesai';

  @override
  String get planSavedSoFar => 'Terkumpul sejauh ini';

  @override
  String get planPaidSoFar => 'Dibayar sejauh ini';

  @override
  String get planLeft => 'Sisa';

  @override
  String get planTotal => 'Total';

  @override
  String get planInterestCharges => 'Bunga dan biaya';

  @override
  String get planRate => 'Bunga';

  @override
  String get planRateLabel => 'Bunga % per tahun';

  @override
  String get planRateOptional => 'Opsional';

  @override
  String get planPayout => 'Imbal hasil dibayar';

  @override
  String get planPayoutMonthly => 'Setiap bulan';

  @override
  String get planPayoutQuarterly => 'Setiap 3 bulan';

  @override
  String get planPayoutAtMaturity => 'Di akhir';

  @override
  String get planMaturesOn => 'Jatuh tempo';

  @override
  String get planMaturity => 'Dikembalikan di akhir';

  @override
  String get planEstimated =>
      'Perkiraan dari bunganya; ketuk untuk memasukkan angka dari bank';

  @override
  String get planHolding => 'Isi simpanan sekarang';

  @override
  String get planEnds => 'Cicilan terakhir';

  @override
  String planTakeMaturity(String amount) {
    return 'Cairkan, $amount';
  }

  @override
  String planRecordProfit(String amount) {
    return 'Catat imbal hasil, $amount';
  }

  @override
  String planPayNow(int number, String amount) {
    return 'Bayar cicilan ke-$number sekarang, $amount';
  }

  @override
  String planPayPremiumNow(int number, String amount) {
    return 'Bayar premi ke-$number sekarang, $amount';
  }

  @override
  String planDepositNow(int number, String amount) {
    return 'Setor ke-$number sekarang, $amount';
  }

  @override
  String get planRecorded => 'Dicatat.';

  @override
  String get planSaved => 'Disimpan.';

  @override
  String get planPayOff => 'Lunasi lebih awal';

  @override
  String get planEncash => 'Cairkan lebih awal';

  @override
  String get planSurrender => 'Tutup polis';

  @override
  String planSurrenderTitle(String name) {
    return 'Tutup polis $name?';
  }

  @override
  String get planSurrenderBody =>
      'Premi berhenti. Uang yang dikembalikan perusahaan asuransi dicatat sebagai pemasukan.';

  @override
  String get planSurrenderNothing => 'Tidak ada yang dikembalikan';

  @override
  String get planSurrenderValue => 'Masukkan nilai tunai polis';

  @override
  String get planSurrenderValueLabel => 'Nilai tunai';

  @override
  String get planStopSip => 'Hentikan SIP';

  @override
  String planStopSipTitle(String name) {
    return 'Hentikan $name?';
  }

  @override
  String get planStopSipBody =>
      'Tidak ada pembelian lagi. Yang sudah dibeli tetap ada di investasinya.';

  @override
  String get planSipStopped => 'SIP dihentikan';

  @override
  String get planSave => 'Simpan';

  @override
  String get planSurrendered => 'Polis ditutup';

  @override
  String planPayOffTitle(String name) {
    return 'Lunasi $name?';
  }

  @override
  String get planPayOffHint =>
      'Satu pembayaran untuk semua sisanya, lalu rencana ini selesai.';

  @override
  String planPayOffLeft(String amount) {
    return 'Bayar sisanya, $amount';
  }

  @override
  String get planPayOffOther => 'Pemberi pinjaman menyebut jumlah lain';

  @override
  String planEncashTitle(String name) {
    return 'Cairkan $name?';
  }

  @override
  String get planEncashBody =>
      'Isi simpanannya kembali ke akunnya, dan rencana ini berakhir.';

  @override
  String get planEncashNoProfit => 'Cairkan, tanpa imbal hasil';

  @override
  String get planEncashWithProfit =>
      'Cairkan, dengan imbal hasil yang dibayar bank';

  @override
  String get planEncashed => 'Dicairkan. Uangnya sudah kembali ke akunnya.';

  @override
  String get planPaidOff => 'Lunas.';

  @override
  String get planAutoCollect => 'Catat otomatis';

  @override
  String get planAutoCollectHint =>
      'Setiap cicilan, imbal hasil, dan pencairan dicatat pada harinya';

  @override
  String get planSchedule => 'JADWAL';

  @override
  String get planDelete => 'Hapus rencana ini';

  @override
  String planDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get planDeleteBody =>
      'Yang sudah dicatat tetap ada di transaksimu. Tidak ada lagi yang dicatat atau diingatkan.';

  @override
  String get planDeleted => 'Dihapus.';

  @override
  String planEventInstallment(int number, int total) {
    return 'Cicilan $number dari $total';
  }

  @override
  String planEventPremium(int number, int total) {
    return 'Premi $number dari $total';
  }

  @override
  String get planEventPayout => 'Polis dibayarkan';

  @override
  String planEventProfit(int number) {
    return 'Imbal hasil, bulan ke-$number';
  }

  @override
  String get planEventMaturity => 'Pencairan';

  @override
  String get planEventDone => 'Selesai';

  @override
  String get planEventLate => 'Terlambat';

  @override
  String get planEventUpcoming => 'Mendatang';

  @override
  String get planNeedAccount => 'Pilih akun dulu.';

  @override
  String get planCreated =>
      'Dimulai. Yang sudah jatuh tempo juga sudah dicatat.';

  @override
  String planSummaryInstallments(
    int count,
    String installment,
    String total,
    String interest,
  ) {
    return '$count × $installment = $total, dengan $interest di antaranya bunga dan biaya.';
  }

  @override
  String planSummaryNoInterest(int count, String installment, String total) {
    return '$count × $installment = $total, tanpa bunga.';
  }

  @override
  String planSummaryDps(String deposited, String maturity, String date) {
    return 'Kamu menyetor $deposited dan menerima kembali sekitar $maturity pada $date.';
  }

  @override
  String planSummaryFdr(String principal, String maturity, String date) {
    return '$principal bertumbuh jadi sekitar $maturity pada $date.';
  }

  @override
  String planSummaryFdrMonthly(String profit, String principal, String date) {
    return 'Imbal hasil $profit setiap bulan, dan $principal kembali pada $date.';
  }

  @override
  String planSummaryInsurance(int count, String premium, String total) {
    return '$count premi sebesar $premium, total $total.';
  }

  @override
  String planSummaryInsurancePayout(
    int count,
    String premium,
    String total,
    String payout,
    String date,
  ) {
    return '$count premi sebesar $premium, total $total, dan $payout kembali pada $date.';
  }

  @override
  String planSummaryQuarterly(String profit, String principal, String date) {
    return 'Imbal hasil $profit setiap tiga bulan, dan $principal kembali pada $date.';
  }

  @override
  String planSummarySip(int count, String amount, String total, String fund) {
    return '$count × $amount ke $fund, total $total.';
  }

  @override
  String planNewKind(String kind) {
    return '$kind baru';
  }

  @override
  String get planName => 'Nama';

  @override
  String get planNameHintEmi => 'mis. Cicilan HP';

  @override
  String get planNameHintLoan => 'mis. Kredit motor';

  @override
  String get planNameHintDps => 'mis. Tabungan berjangka';

  @override
  String get planNameHintFdr => 'mis. Deposito 12 bulan';

  @override
  String get planNameHintInsurance => 'mis. Asuransi jiwa';

  @override
  String get planNameHintBond => 'mis. Obligasi 5 tahun';

  @override
  String get planNameHintSip => 'mis. SIP reksa dana bulanan';

  @override
  String get planSipFund => 'Membeli';

  @override
  String get planSipAmount => 'Setiap SIP';

  @override
  String get planSipNoFund =>
      'Tambahkan dulu reksa dana atau sahamnya di Investasi.';

  @override
  String get planProvider => 'Bank atau perusahaan';

  @override
  String get planReference => 'No. polis atau rekening';

  @override
  String get planSumAssured => 'Uang pertanggungan';

  @override
  String get planPremium => 'Premi';

  @override
  String get planPremiums => 'Premi';

  @override
  String get planTaxLabel => 'Pajak dipotong %';

  @override
  String get planTax => 'Pajak dipotong';

  @override
  String get planFirstPremium => 'Premi pertama';

  @override
  String get planLastPremium => 'Premi terakhir';

  @override
  String get planInsurancePayout => 'Dikembalikan di akhir';

  @override
  String get planNone => 'Tidak ada';

  @override
  String get planHowMany => 'Berapa kali';

  @override
  String get planTerm => 'Jangka waktu';

  @override
  String get planOpenedOn => 'Dibuka pada';

  @override
  String get planFirstDue => 'Cicilan pertama';

  @override
  String get planCategory => 'Kategori';

  @override
  String get planCategoryDefault => 'Bayar Pinjaman';

  @override
  String get planCategoryInsurance => 'Asuransi';

  @override
  String get planLoanReceived => 'Uangnya masuk ke akun ini';

  @override
  String get planLoanReceivedHint =>
      'Matikan kalau langsung dibayarkan ke penjual';

  @override
  String get planStart => 'Mulai';

  @override
  String get aiActionDeleteNote =>
      'Masuk ke Baru dihapus, dan bisa dipulihkan selama 30 hari.';

  @override
  String get aiActionAdd => 'Tambahkan';

  @override
  String get aiActionSave => 'Simpan perubahan';

  @override
  String get aiActionDelete => 'Hapus';

  @override
  String get aiActionCancel => 'Jangan, biarkan';

  @override
  String get aiActionAmount => 'Jumlah';

  @override
  String get aiActionKind => 'Jenis';

  @override
  String get aiActionTitle => 'Judul';

  @override
  String get aiActionCategory => 'Kategori';

  @override
  String get aiActionAccount => 'Akun';

  @override
  String get aiActionDate => 'Tanggal';

  @override
  String get aiActionNotes => 'Catatan';

  @override
  String get aiReport => 'Laporkan masalah';

  @override
  String get aiReportWrongAnswer => 'Coach memberi jawaban yang salah';

  @override
  String get aiReportWrongAnswerHint =>
      'Angka keliru, fakta karangan, atau perubahan yang tidak kamu minta';

  @override
  String get aiReportWrongAnswerSubject => 'Coach keuangan: jawaban salah';

  @override
  String get aiReportBug => 'Laporkan bug';

  @override
  String get aiReportBugHint => 'Ada yang rusak, macet, atau tidak dimuat';

  @override
  String get aiReportBugSubject => 'Coach keuangan: laporan bug';

  @override
  String get aiAboutCoach => 'Cara kerja coach';

  @override
  String get aiDisclaimerTitle => 'Sebelum bertanya ke coach';

  @override
  String get aiDisclaimerMistakes =>
      'Coach ini adalah AI. Bisa saja angkanya keliru, pertanyaanmu disalahpahami, atau jawabannya tidak benar, jadi cocokkan hal penting dengan transaksimu sendiri.';

  @override
  String get aiDisclaimerData =>
      'Angka-angkamu dibaca di HP-mu. Untuk menjawab, aplikasi mengirim pertanyaanmu dan angka yang diperlukan ke server kami dan model AI-nya.';

  @override
  String get aiDisclaimerChanges =>
      'Coach tidak pernah mengubah uangmu sendiri. Setiap penambahan, perubahan, atau penghapusan ditunjukkan dulu dan hanya terjadi kalau kamu konfirmasi.';

  @override
  String get aiDisclaimerReport =>
      'Kalau jawabannya terasa salah, ketuk bendera di atas untuk memberi tahu kami.';

  @override
  String get aiDisclaimerAccept => 'Aku mengerti';

  @override
  String get aiOutOfRequestsTitle => 'Permintaan gratis bulan ini sudah habis';

  @override
  String get aiOutOfRequestsBody =>
      'Tonton iklan pendek untuk menanyakan yang ini, atau ambil Premium untuk jawaban tanpa batas dan tanpa iklan. Permintaan gratis kembali tanggal 1.';

  @override
  String get ocrNoCamera => 'Kamera tidak bisa dibuka.';

  @override
  String get ocrNoGallery => 'Galeri tidak bisa dibuka.';

  @override
  String get ocrScanTitle => 'Pindai struk';

  @override
  String get ocrScanAnother => 'Pindai lagi';

  @override
  String get ocrScanBody =>
      'Ambil foto atau pilih satu. Aplikasi membacanya dan AI mengisi rinciannya.';

  @override
  String get ocrReadingWithAi => 'AI sedang membaca strukmu…';

  @override
  String get ocrNothingRead =>
      'Tidak ada teks yang terbaca dari foto itu. Coba lagi dengan cahaya lebih terang dan seluruh struk terlihat.';

  @override
  String get ocrAiOfferTitle => 'Biar AI yang membacanya';

  @override
  String get ocrAiOfferBody =>
      'AI menemukan total sebenarnya, tanggal, setiap barang, dan kategori yang pas, bahkan di struk yang berantakan.';

  @override
  String get ocrReadWithAi => 'Baca dengan AI';

  @override
  String get ocrReadByAi => 'Dibaca oleh AI. Periksa dulu sebelum disimpan.';

  @override
  String get ocrItems => 'Barang';

  @override
  String get quickAddTitle => 'Ceritakan saja';

  @override
  String get quickAddSubtitle =>
      'Ketik seperti kamu mengucapkannya. AI mengisi formulirnya untuk kamu periksa.';

  @override
  String get quickAddHint =>
      'mis. makan siang 25.000 kemarin pakai dompet digital';

  @override
  String get quickAddFill => 'Isikan';

  @override
  String get summaryTitle => 'Ringkasan bulanan';

  @override
  String get summarySpent => 'Pengeluaran bulan ini';

  @override
  String summaryEarned(String amount) {
    return 'Pemasukan $amount';
  }

  @override
  String summaryLessThanLast(int percent) {
    return '$percent% lebih sedikit dari bulan lalu';
  }

  @override
  String summaryMoreThanLast(int percent) {
    return '$percent% lebih banyak dari bulan lalu';
  }

  @override
  String get summaryAiTitle => 'Bulanmu, secara singkat';

  @override
  String get summaryAiBody =>
      'AI membandingkan bulan ini dengan bulan lalu dan memilih yang paling menonjol, plus satu hal untuk dicoba.';

  @override
  String get summaryWrite => 'Tulis ringkasanku';

  @override
  String get summaryOutdated =>
      'Transaksimu sudah berubah sejak ringkasan ini ditulis.';

  @override
  String get summaryUpdate => 'Perbarui ringkasanku';

  @override
  String get summaryWriting => 'Menulis ringkasanmu…';

  @override
  String get summaryByCategory => 'Per kategori';

  @override
  String get summaryNoSpending =>
      'Belum ada pengeluaran yang dicatat bulan ini.';

  @override
  String themeTrialUntil(String time) {
    return 'Tema premium terbuka sampai $time';
  }

  @override
  String get zakatTitle => 'Zakat';

  @override
  String get zakatSubtitle =>
      'Hitung zakat dari hartamu, dan catat yang kamu bayar';

  @override
  String get zakatSubtitleOff =>
      'Kamu tidak membayar zakat. Ketuk kalau tetap ingin mengeceknya';

  @override
  String get zakatAskTitle => 'Apakah kamu membayar zakat?';

  @override
  String get zakatAskBody =>
      'Tidak semua orang membayarnya. Kalau tidak, zakat tidak akan mengganggumu: tidak ada tagihan dan tidak ada pengingat.';

  @override
  String get zakatIPay => 'Aku membayar zakat';

  @override
  String get zakatIDontPay => 'Aku tidak membayar zakat';

  @override
  String get zakatOffTitle => 'Kamu tidak membayar zakat';

  @override
  String get zakatOffBody =>
      'Jadi tidak ada zakat yang tampil sebagai kewajiban, dan tidak ada pengingat zakat. Kamu tetap bisa melihat berapa jumlahnya kapan saja; melihat tidak mengubah jawabanmu.';

  @override
  String get zakatOffPeek => 'Lihat berapa jumlahnya';

  @override
  String get zakatPeekBanner =>
      'Sekadar melihat. Kamu bilang tidak membayar zakat.';

  @override
  String get zakatOptOutTitle => 'Berhenti memantau zakat?';

  @override
  String get zakatOptOutBody =>
      'Tidak ada yang tampil sebagai kewajiban dan tidak ada pengingat zakat. Angka-angkamu tetap disimpan, dan bisa dicek di sini kapan saja.';

  @override
  String get zakatDue => 'Zakat wajib dibayar';

  @override
  String zakatAboveNisab(String amount) {
    return 'Di atas nisab: 2,5% dari harta bersih $amount';
  }

  @override
  String zakatBelowNisab(String amount) {
    return 'Kurang $amount dari nisab, jadi belum wajib zakat';
  }

  @override
  String get zakatNeedPrice => 'Masukkan harga per gram untuk mengecek nisab';

  @override
  String get zakatPaidSoFar => 'Dibayar tahun ini';

  @override
  String get zakatLeftToPay => 'Sisa yang harus dibayar';

  @override
  String zakatNextDate(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tanggal zakat $date, $days hari lagi',
      one: 'Tanggal zakat besok, $date',
      zero: 'Tanggal zakatmu hari ini',
    );
    return '$_temp0';
  }

  @override
  String get zakatNoDate =>
      'Atur tanggal zakatmu untuk memantau haul dan mendapat pengingat';

  @override
  String get zakatPay => 'Bayar zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatBasisGold => 'Emas';

  @override
  String get zakatBasisSilver => 'Perak';

  @override
  String get zakatBasisHint =>
      'Perak memberi nisab yang lebih rendah dan pilihan yang lebih hati-hati kalau hartamu kebanyakan uang tunai. Masukkan harga lokal hari ini untuk satu gram.';

  @override
  String zakatPricePerGram(String metal) {
    return 'Harga per gram ($metal)';
  }

  @override
  String zakatNisabWeight(String grams) {
    return '$grams g dengan harga itu';
  }

  @override
  String get zakatGroupCash => 'Tunai dan bank';

  @override
  String get zakatGroupDeposits => 'Simpanan berjangka';

  @override
  String get zakatGroupInvestments => 'Investasi';

  @override
  String get zakatGroupMetals => 'Emas dan perak';

  @override
  String get zakatGroupLent => 'Uang yang dipinjamkan';

  @override
  String get zakatGroupOtherAssets => 'Aset lain';

  @override
  String get zakatGroupPaid => 'Zakat yang dibayar tahun ini';

  @override
  String get zakatGroupManual => 'Kamu tambahkan sendiri';

  @override
  String get zakatGroupBorrowed => 'Dikurangi: utangmu';

  @override
  String get zakatGroupCards => 'Dikurangi: tagihan kartu kredit';

  @override
  String get zakatOtherAssetsNote =>
      'Tanah, rumah, atau mobil yang kamu pakai tidak kena zakat. Nyalakan hanya kalau kamu menyimpannya untuk diperdagangkan.';

  @override
  String get zakatPaidNote =>
      'Ditambahkan kembali, karena keluar dari akunmu setelah harta tahun ini dihitung.';

  @override
  String get zakatNoMetals =>
      'Belum ada emas atau perak yang dicatat. Tambahkan sebagai aset, atau masukkan nilainya di bawah.';

  @override
  String get zakatAddAmount => 'Tambah jumlah';

  @override
  String get zakatAmountLabel => 'Apa ini?';

  @override
  String get zakatAmountHint => 'Stok usaha, uang tunai di rumah…';

  @override
  String get zakatAmountDeduct => 'Ini utang yang sudah jatuh tempo';

  @override
  String get zakatWealth => 'Harta wajib zakat';

  @override
  String get zakatDeductions => 'Utang jatuh tempo';

  @override
  String get zakatNet => 'Harta bersih';

  @override
  String get zakatRate => '2,5% dari harta bersih';

  @override
  String get zakatYear => 'Tahun zakat (haul)';

  @override
  String get zakatDate => 'Tanggal zakat';

  @override
  String get zakatDateHint =>
      'Hari saat haul zakatmu genap. Berulang setiap tahun hijriah, 354 hari.';

  @override
  String get zakatRemind => 'Ingatkan aku';

  @override
  String get zakatRemindHint => '3 hari sebelumnya, dan pada harinya';

  @override
  String get zakatDisclaimer =>
      'Ini panduan untuk membantumu menghitung zakat, bukan fatwa. Ulama berbeda pendapat dalam beberapa hal; kalau ragu, tanyakan ke ulama setempat.';

  @override
  String get zakatPayNote =>
      'Dicatat sebagai pengeluaran di Zakat, dan dihitung untuk tahun ini.';

  @override
  String get zakatPayRecord => 'Catat pembayaran';

  @override
  String get zakatPaidSnack => 'Zakat dicatat';

  @override
  String get aiToolZakat => 'Menghitung zakat…';

  @override
  String get voiceButton => 'Ucapkan transaksi';

  @override
  String get voiceTitle => 'Ucapkan';

  @override
  String get voiceUnlimited => 'Tanpa batas';

  @override
  String get voiceTapToTalk => 'Ketuk bulatannya dan sebutkan pengeluaranmu';

  @override
  String get voiceListening => 'Mendengarkan…';

  @override
  String get voiceStop => 'Berhenti mendengarkan';

  @override
  String get voiceTypeInstead => 'Ketik';

  @override
  String get voiceSpeakInstead => 'Bicara';

  @override
  String get voiceSend => 'Selesai';

  @override
  String get voiceTrySaying => 'Coba ucapkan';

  @override
  String get voiceExample1 => 'Makan siang 25.000, ojek 15.000';

  @override
  String get voiceExample2 => 'Gajian, 5 juta';

  @override
  String get voiceExample3 => 'Teh kemarin 5.000, bukan 4.000';

  @override
  String get voiceExample4 => 'Hapus makan siang hari ini';

  @override
  String get voiceTypeHint =>
      'Makan siang 25.000 dan ojek 15.000 pakai dompet digital';

  @override
  String get voiceThinking => 'Memproses…';

  @override
  String get voiceTryAgain => 'Lagi';

  @override
  String get voiceSaving => 'Menyimpan…';

  @override
  String get voiceEdit => 'Ubah';

  @override
  String get voiceNeedsYou => 'Perlu diisi';

  @override
  String get voiceNew => 'Baru';

  @override
  String get voiceChange => 'Ubah';

  @override
  String get voiceRemove => 'Hapus';

  @override
  String get voiceNeedsAmount =>
      'Jumlahnya belum disebut. Isi dulu untuk menambahkan yang ini.';

  @override
  String get voiceAdjust => 'Sesuaikan';

  @override
  String get voiceFillIn => 'Isi';

  @override
  String get voiceTime => 'Waktu';

  @override
  String get voiceUndo => 'Urungkan';

  @override
  String get voiceUndone => 'Dikembalikan seperti semula';

  @override
  String get voiceNoSpeech =>
      'Belum terdengar jelas. Coba lagi, atau ketik saja.';

  @override
  String get voiceNeedsConnection =>
      'Fitur suara perlu koneksi. Kamu bisa mengetik saja.';

  @override
  String get voiceMicOff =>
      'Akses mikrofon mati. Izinkan di Pengaturan, atau ketik saja.';

  @override
  String get voiceUnavailable =>
      'Fitur suara tidak tersedia di HP ini. Kamu bisa mengetik saja.';

  @override
  String get voiceSomethingWrong => 'Ada yang salah. Coba lagi.';

  @override
  String get voiceFabSetting => 'Mikrofon melayang di Hari ini';

  @override
  String get amountHidden => 'Jumlah disembunyikan';

  @override
  String get privacyShowAmounts => 'Tampilkan jumlah';

  @override
  String get privacyHideAmounts => 'Sembunyikan jumlah';

  @override
  String get privacyAmounts => 'Jumlah di layar';

  @override
  String get privacyAmountsFooter =>
      'Saldo dan total diburamkan supaya orang di dekatmu tidak bisa membacanya. Transaksi satuan tetap terlihat. Ikon mata di Hari ini juga menampilkan atau menyembunyikannya.';

  @override
  String get privacyHideTitle => 'Sembunyikan saldo dan total';

  @override
  String get privacyHideSub => 'Buramkan sampai kamu memilih menampilkannya';

  @override
  String get privacyTapTitle => 'Ketuk jumlah tersembunyi untuk melihatnya';

  @override
  String get privacyTapSub =>
      'Kalau tidak, hanya ikon mata di Hari ini yang menampilkannya';

  @override
  String get privacyStartTitle => 'Saat aplikasi dibuka';

  @override
  String get privacyStartHidden => 'Disembunyikan';

  @override
  String get privacyStartHiddenSub =>
      'Selalu dibuka dengan saldo dan total tersembunyi';

  @override
  String get privacyStartShown => 'Ditampilkan';

  @override
  String get privacyStartShownSub =>
      'Selalu dibuka dengan saldo dan total terlihat';

  @override
  String get privacyStartRemember => 'Seperti terakhir';

  @override
  String get privacyStartRememberSub =>
      'Mengikuti posisi ikon mata yang terakhir';

  @override
  String get privacyIntroTitle => 'Baru: sembunyikan saldomu';

  @override
  String get privacyIntroBody =>
      'Saldo dan total sekarang disembunyikan, jadi orang di dekatmu tidak bisa membacanya. Ketuk ikon mata di Hari ini untuk menampilkan atau menyembunyikannya; aplikasi mengingat pilihan terakhirmu. Tampilan saat aplikasi dibuka bisa diatur di Pengaturan.';

  @override
  String get privacyIntroOk => 'Oke';

  @override
  String get privacyIntroSettings => 'Atur di Pengaturan';

  @override
  String get ppTitle => 'Perlindungan frasa sandi';

  @override
  String get ppRowOn => 'Aktif';

  @override
  String get ppRowOff => 'Mati';

  @override
  String get ppRowLocked => 'Terkunci di HP ini';

  @override
  String get ppIntro =>
      'Datamu sudah dienkripsi di HP ini dan di cadanganmu. Frasa sandi menambah satu kunci lagi, jadi hanya kamu yang bisa membuka data tersinkron dan cadanganmu — kami pun tidak bisa.';

  @override
  String get ppWithoutTitle => 'Tanpa frasa sandi (seperti sekarang)';

  @override
  String get ppWithout1 => 'Semua yang ada di HP ini dienkripsi.';

  @override
  String get ppWithout2 =>
      'Cadangan dan data tersinkron dienkripsi dengan kunci yang terikat ke akunmu.';

  @override
  String get ppWithout3 =>
      'Masuk di HP baru dan semuanya kembali, tanpa perlu mengingat apa pun.';

  @override
  String get ppWithout4 =>
      'Server kami menyimpan kunci itu, jadi pada prinsipnya kami bisa membuka data tersinkronmu.';

  @override
  String get ppWithTitle => 'Dengan frasa sandi';

  @override
  String get ppWith1 =>
      'Hanya frasa sandi atau kode pemulihanmu yang bisa membuka data tersinkron dan cadanganmu.';

  @override
  String get ppWith2 =>
      'Server kami hanya menyimpan salinan kuncimu yang terkunci. Kami tidak bisa membaca datamu, begitu juga siapa pun yang membobol server kami.';

  @override
  String get ppWith3 =>
      'Di HP baru, atau setelah memasang ulang, kamu mengetik frasa sandi satu kali.';

  @override
  String get ppWith4 =>
      'HP ini tetap berfungsi persis seperti sekarang, bahkan saat offline.';

  @override
  String get ppCatchTitle => 'Risikonya';

  @override
  String get ppCatchBody =>
      'Kalau kamu lupa frasa sandi dan juga kehilangan kode pemulihan, tidak ada yang bisa memulihkan data tersinkron atau cadanganmu — kami tidak, siapa pun tidak. Yang sudah ada di HP ini tetap bisa dibaca di sini.';

  @override
  String get ppAiNote =>
      'Fitur AI tetap mengirim ringkasan keuanganmu supaya bisa menjawabmu. Frasa sandi tidak mengubah hal itu.';

  @override
  String get ppSetButton => 'Buat frasa sandi';

  @override
  String get ppSetTitle => 'Pilih frasa sandi';

  @override
  String get ppSetHint =>
      'Pakai minimal 10 karakter. Beberapa kata yang tidak berhubungan mudah diingat dan sulit ditebak.';

  @override
  String get ppPassphraseLabel => 'Frasa sandi';

  @override
  String get ppConfirmLabel => 'Ketik sekali lagi';

  @override
  String get ppTooShort => 'Pakai minimal 10 karakter.';

  @override
  String get ppMismatch => 'Kedua frasa sandi tidak sama.';

  @override
  String get ppUnderstand =>
      'Aku mengerti bahwa kalau frasa sandi dan kode pemulihanku sama-sama hilang, data tersinkron dan cadanganku tidak bisa dipulihkan.';

  @override
  String get ppTurnOn => 'Aktifkan perlindungan';

  @override
  String get ppWorking => 'Mengunci kuncimu. Perlu beberapa detik…';

  @override
  String get ppMaybeSaved =>
      'Koneksi terputus, jadi server mungkin sudah menyimpannya. Ulangi sampai kamu melihat kode pemulihan, lalu simpan yang itu.';

  @override
  String get ppRecoveryTitle => 'Kode pemulihanmu';

  @override
  String get ppRecoveryBody =>
      'Ini satu-satunya jalan lain ke datamu kalau kamu lupa frasa sandi. Tulis atau simpan di pengelola kata sandi — di tempat selain HP ini.';

  @override
  String get ppCopy => 'Salin';

  @override
  String get ppCopied => 'Kode pemulihan disalin';

  @override
  String get ppSavedIt => 'Aku sudah menyimpan kode pemulihan di tempat aman';

  @override
  String get ppDone => 'Selesai';

  @override
  String get ppOnTitle => 'Perlindungan aktif';

  @override
  String get ppOnBody =>
      'Hanya frasa sandi atau kode pemulihanmu yang bisa membuka data tersinkron dan cadanganmu.';

  @override
  String get ppChange => 'Ganti frasa sandi';

  @override
  String get ppNewCode => 'Dapatkan kode pemulihan baru';

  @override
  String get ppNewCodeWarn =>
      'Kode pemulihanmu yang sekarang tidak akan berlaku lagi. Pastikan kamu menyimpan yang baru.';

  @override
  String get ppTurnOff => 'Matikan perlindungan';

  @override
  String get ppTurnOffBody =>
      'Server kami akan menyimpan kuncimu lagi, seperti sebelumnya. Datamu tetap dienkripsi, tapi pada prinsipnya kami bisa membuka data tersinkronmu.';

  @override
  String get ppLockedTitle => 'Buka kunci datamu';

  @override
  String get ppLockedBody =>
      'Datamu dilindungi frasa sandi. Masukkan sekali di HP ini untuk membuka data tersinkron dan cadanganmu.';

  @override
  String get ppUnlock => 'Buka kunci';

  @override
  String get ppUseRecovery => 'Pakai kode pemulihan saja';

  @override
  String get ppUsePassphrase => 'Pakai frasa sandi saja';

  @override
  String get ppRecoveryLabel => 'Kode pemulihan';

  @override
  String get ppWrongPassphrase => 'Frasa sandinya salah.';

  @override
  String get ppWrongRecovery => 'Kode pemulihannya salah.';

  @override
  String get ppUnlocked => 'Terbuka di HP ini';

  @override
  String get ppChanged => 'Frasa sandi diganti';

  @override
  String get ppTurnedOn => 'Perlindungan aktif';

  @override
  String get ppTurnedOff => 'Perlindungan dimatikan';

  @override
  String get encIntroTitle => 'Datamu sekarang dienkripsi';

  @override
  String get encIntroBody =>
      'Semua yang ada di HP ini disimpan terenkripsi, dan cadangan serta data tersinkronmu dienkripsi sebelum keluar dari sini. Kamu tidak perlu melakukan apa-apa.';

  @override
  String get encIntroPassphrase =>
      'Mau kunci tambahan? Buat frasa sandi dan hanya kamu yang bisa membuka data tersinkron dan cadanganmu — kami pun tidak bisa. Ini opsional, dan kalau frasa sandi dan kode pemulihannya sama-sama hilang, data itu tidak bisa dipulihkan.';

  @override
  String get encIntroSetUp => 'Buat frasa sandi';

  @override
  String get encIntroNotNow => 'Nanti saja';

  @override
  String get voiceFabSettingSub =>
      'Mikrofon yang melayang di atas Hari ini, untuk mengucapkan transaksi';

  @override
  String get voiceFabAskTitle => 'Tambah mikrofon ke layar Hari ini?';

  @override
  String get voiceFabAskBody =>
      'Ketuk dan sebutkan pengeluaranmu, misalnya “makan siang 25.000 dan ojek 15.000”. Semuanya kamu periksa sebelum disimpan. Seret ke mana pun kamu suka.';

  @override
  String get voiceFabAskYes => 'Ya, tambahkan';

  @override
  String get voiceFabAskNo => 'Nanti saja';

  @override
  String get voiceFabAskLater =>
      'Bisa dinyalakan atau dimatikan kapan saja di Lainnya.';

  @override
  String get voiceFabHideTitle => 'Sembunyikan mikrofon melayang?';

  @override
  String get voiceFabHideBody =>
      'Mikrofon di bagian atas Hari ini tetap ada. Yang ini bisa kamu munculkan lagi di Lainnya.';

  @override
  String get voiceFabHide => 'Sembunyikan';

  @override
  String voiceReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SIAP DISIMPAN',
      one: '1 SIAP DISIMPAN',
      zero: 'BELUM ADA YANG SIAP',
    );
    return '$_temp0';
  }

  @override
  String voiceSaveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Simpan $count',
      one: 'Simpan 1',
      zero: 'Belum ada yang dipilih',
    );
    return '$_temp0';
  }

  @override
  String voiceSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi disimpan',
      one: '1 transaksi disimpan',
    );
    return '$_temp0';
  }

  @override
  String get ppNeedsConnection =>
      'Pengaturan frasa sandi perlu koneksi internet. Sambungkan ke jaringan lalu buka lagi.';

  @override
  String get offlineToast =>
      'Kamu sedang offline. Semua yang kamu tambahkan disimpan di HP ini dan disinkronkan saat online lagi.';

  @override
  String get backupLockedTitle => 'Buka kunci cadangan ini';

  @override
  String get backupLockedBody =>
      'Cadangan ini dilindungi frasa sandi. Masukkan frasa sandinya, atau kode pemulihanmu, untuk membukanya. Ini bisa dilakukan tanpa koneksi internet.';

  @override
  String get settingsSupportDescribeFirst => 'Jelaskan masalahmu dulu, ya';

  @override
  String get settingsSupportSent => 'Terima kasih! Pesanmu sudah dikirim.';

  @override
  String get settingsSupportSendFailed =>
      'Belum bisa dikirim. Coba lagi atau email kami langsung.';

  @override
  String get settingsSupportSubjectHint => 'Tentang apa?';

  @override
  String get settingsSupportMessageHint =>
      'Jelaskan pertanyaan, masalah, atau masukanmu…';

  @override
  String get settingsSupportHeroBody =>
      'Pertanyaan, bug, atau masukan — kirim saja dan kami akan membalasmu.';

  @override
  String get settingsSupportTipDescription =>
      'Penjelasan yang jelas tentang masalahmu';

  @override
  String get settingsSupportTipSteps =>
      'Langkah untuk mengulanginya (kalau itu bug)';

  @override
  String get settingsSupportTipDevice => 'Model perangkat dan versi Android-mu';

  @override
  String settingsSupportPreferEmail(String email) {
    return 'Lebih suka email? $email';
  }

  @override
  String get settingsSupportEmailCopied => 'Email disalin ke papan klip';

  @override
  String get settingsAboutTagline => 'Teman keuangan pribadimu';

  @override
  String settingsAboutVersion(String version) {
    return 'Versi: $version';
  }

  @override
  String get settingsAboutDescription =>
      'Aplikasi keuangan pribadi yang mengutamakan\nprivasi dan tampilan yang indah.';

  @override
  String settingsBaseCurrencyLabel(String currency) {
    return 'Mata uang dasar: $currency';
  }

  @override
  String settingsRatesLastUpdated(String when) {
    return 'Terakhir diperbarui: $when';
  }

  @override
  String settingsEditRateTitle(String base, String target) {
    return 'Ubah kurs: $base → $target';
  }

  @override
  String settingsCurrentApiRate(String rate) {
    return 'Kurs API saat ini: $rate';
  }

  @override
  String settingsMinutesAgo(int count) {
    return '$count menit lalu';
  }

  @override
  String settingsHoursAgo(int count) {
    return '$count jam lalu';
  }

  @override
  String settingsDaysAgo(int count) {
    return '$count hari lalu';
  }

  @override
  String get settingsExportSectionDateRange => 'RENTANG TANGGAL';

  @override
  String get settingsExportSectionFormat => 'FORMAT';

  @override
  String get settingsExportSectionInclude => 'SERTAKAN';

  @override
  String get settingsExportAllTime => 'Semua waktu';

  @override
  String get settingsExportThisMonth => 'Bulan ini';

  @override
  String get settingsExportLastMonth => 'Bulan lalu';

  @override
  String get settingsExportLast3Months => '3 bulan terakhir';

  @override
  String get settingsExportThisYear => 'Tahun ini';

  @override
  String get settingsExportPdfPremiumBody =>
      'Ekspor CSV gratis — datamu selalu milikmu. Laporan PDF yang rapi, dengan ringkasan serta rincian kategori & dompet, adalah fitur Premium.';

  @override
  String settingsExportButton(String format) {
    return 'Ekspor $format';
  }

  @override
  String settingsExportFailed(String error) {
    return 'Ekspor gagal: $error';
  }

  @override
  String get settingsExportShareSubject => 'The Accountant - Ekspor';

  @override
  String settingsExportedCount(int count) {
    return '$count transaksi diekspor';
  }

  @override
  String get settingsExportPdfShareSubject =>
      'The Accountant - Laporan Keuangan';

  @override
  String settingsExportPdfGenerated(int count) {
    return 'Laporan PDF dibuat dengan $count transaksi';
  }

  @override
  String get settingsNumberFormatCommaThousands => 'Koma untuk ribuan';

  @override
  String get settingsNumberFormatDotThousands => 'Titik untuk ribuan';

  @override
  String get settingsNumberFormatSpaceThousands => 'Spasi untuk ribuan';

  @override
  String get settingsNumberFormatNoSeparator => 'Tanpa pemisah';

  @override
  String get settingsAutoLockImmediately => 'Langsung';

  @override
  String settingsAutoLockMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoLockNever => 'Tidak pernah';

  @override
  String get settingsBiometricUnavailable =>
      'Autentikasi biometrik tidak tersedia di perangkat ini';

  @override
  String get settingsSetPassword => 'Buat kata sandi';

  @override
  String get settingsChangePassword => 'Ganti kata sandi';

  @override
  String get settingsAddPasswordSubtitle => 'Tambah kata sandi ke akunmu';

  @override
  String get settingsPasswordChanged => 'Kata sandi berhasil diganti';

  @override
  String get settingsPasswordSet => 'Kata sandi berhasil dibuat';

  @override
  String get settingsClearCacheBody =>
      'Ini menghapus data cache dan menyinkronkan ulang saat aplikasi dibuka lagi. Datamu tidak akan dihapus.';

  @override
  String get settingsClearingCache => 'Menghapus cache...';

  @override
  String get settingsCacheCleared => 'Cache dihapus dan sinkronisasi dimulai';

  @override
  String get settingsClearCacheFailed => 'Cache gagal dihapus';

  @override
  String get settingsClearAllDataBody =>
      'Ini akan menghapus permanen SEMUA transaksi, anggaran, dompet, kategori, dan pengaturanmu. Tindakan ini tidak bisa dibatalkan!';

  @override
  String get settingsClearAllDataConfirmBody =>
      'Semua data keuanganmu akan dihapus permanen.';

  @override
  String get settingsClearingAllData => 'Menghapus semua data...';

  @override
  String get settingsAllDataCleared => 'Semua data berhasil dihapus';

  @override
  String settingsClearDataFailed(String error) {
    return 'Data gagal dihapus: $error';
  }

  @override
  String get settingsDeleteAccountBody =>
      'Kamu akan dibawa ke formulir untuk meminta penghapusan akun. Prosesnya perlu beberapa hari. Setelah selesai, semua data di server dihapus permanen.';

  @override
  String get settingsLockAuthFailed => 'Autentikasi gagal. Coba lagi.';

  @override
  String get settingsLockError => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get settingsLockAuthenticating => 'Memverifikasi...';

  @override
  String get settingsProfileNameEmpty => 'Nama tidak boleh kosong';

  @override
  String get settingsProfileUpdated => 'Profil berhasil diperbarui';

  @override
  String get settingsProfileUpdateFailed => 'Profil gagal diperbarui';

  @override
  String get settingsProfileSaveChanges => 'Simpan perubahan';

  @override
  String get settingsProfileSaved => 'Tersimpan';

  @override
  String get settingsProfilePhotoSoon => 'Unggah foto segera hadir';

  @override
  String get settingsProfileAccountInformation => 'Informasi akun';

  @override
  String get settingsProfileMemberSince => 'Anggota sejak';

  @override
  String get settingsProfileUnknown => 'Tidak diketahui';

  @override
  String get settingsProfileFree => 'Gratis';

  @override
  String get settingsProfileUserId => 'ID pengguna';

  @override
  String get settingsProfileUserIdCopied => 'ID pengguna disalin';

  @override
  String get settingsPremiumMonthly => 'Premium Bulanan';

  @override
  String get settingsPremiumYearly => 'Premium Tahunan';

  @override
  String get settingsPremiumLifetime => 'Premium Seumur Hidup';

  @override
  String get settingsUnsavedChangesBody =>
      'Ada perubahan yang belum disimpan. Yakin mau keluar?';

  @override
  String settingsShareAppText(String url) {
    return 'Coba The Accountant - aplikasi keuangan pribadi yang indah!\n\n$url';
  }

  @override
  String get settingsShareAppSubject =>
      'The Accountant - Aplikasi Keuangan Pribadi';

  @override
  String get settingsCloudSyncGateBody =>
      'Jaga data keuanganmu tetap sama di semua perangkat. Jangan sampai kehilangan data lagi.';

  @override
  String settingsSyncPushed(int count) {
    return '$count dikirim';
  }

  @override
  String settingsSyncPulled(int count) {
    return '$count diterima';
  }

  @override
  String settingsSyncConflicts(int count) {
    return '$count konflik';
  }

  @override
  String get settingsSyncNowSubtitle => 'Kirim dan ambil semua perubahan';

  @override
  String settingsSyncComplete(int pushed, int pulled) {
    return 'Sinkronisasi selesai — $pushed dikirim, $pulled diterima';
  }

  @override
  String settingsSyncIncomplete(int count, String details) {
    return 'Sinkronisasi belum lengkap — $count catatan tidak bisa disimpan dan akan dicoba lagi. $details';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'Sinkronisasi gagal: $error';
  }

  @override
  String get settingsRestoreFromCloudSubtitle =>
      'Ganti data di perangkat ini dengan data cloud-mu';

  @override
  String get settingsRestoreFromCloudBody =>
      'Ini menghapus SEMUA data di perangkat ini dan menggantinya dengan data cloud-mu. Perubahan di perangkat ini yang belum disinkronkan akan hilang. Ini tidak bisa dibatalkan.';

  @override
  String settingsRestoredFromCloud(int count) {
    return '$count item dipulihkan dari cloud';
  }

  @override
  String settingsRestoreCancelled(String details) {
    return 'Pemulihan dibatalkan — data di perangkatmu tidak berubah. $details';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'Pemulihan gagal: $error';
  }

  @override
  String get settingsSyncInfoBody =>
      'Datamu disinkronkan otomatis setiap 15 menit dan saat kamu membuka aplikasi. Jumlah, nama, dan catatan dienkripsi di HP ini sebelum disinkronkan, jadi server kami tidak bisa membacanya.';

  @override
  String settingsSyncCompletedSeconds(int seconds) {
    return 'Selesai dalam $seconds dtk';
  }

  @override
  String settingsSyncCompletedMinutes(int minutes, int seconds) {
    return 'Selesai dalam $minutes mnt $seconds dtk';
  }

  @override
  String settingsReconcileQuestion(String name) {
    return 'Apakah ini kategori “$name” kamu?';
  }

  @override
  String get settingsReconcileSavedPending =>
      'Disimpan. Ini diterapkan saat sinkronisasi berikutnya.';

  @override
  String settingsReconcileBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Akunmu sudah punya $count kategori bernama “$name”. Beri tahu kami apakah salah satunya mau dipakai sebagai kategori bawaan, atau dibiarkan terpisah. Tidak ada yang berubah sampai kamu memilih.',
      one:
          'Akunmu sudah punya kategori bernama “$name”. Beri tahu kami apakah mau dipakai sebagai kategori bawaan, atau dibiarkan terpisah. Tidak ada yang berubah sampai kamu memilih.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepMine =>
      'Bukan — simpan punyaku dan tambah yang terpisah';

  @override
  String get settingsReconcileNoneOfThese =>
      'Bukan semuanya — tambah yang terpisah';

  @override
  String settingsReconcileKeepSeparateBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kategori-kategori “$name” milikmu tetap persis seperti sekarang, dengan semua transaksinya. Kategori bawaan “$name” yang baru akan ditambahkan di sampingnya.',
      one:
          'Kategori “$name” milikmu tetap persis seperti sekarang, dengan semua transaksinya. Kategori bawaan “$name” yang baru akan ditambahkan di sampingnya.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepSeparate => 'Biarkan terpisah';

  @override
  String settingsReconcileTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
      zero: 'Tidak ada transaksi',
    );
    return '$_temp0';
  }

  @override
  String settingsReconcileUseTitle(String name) {
    return 'Pakai “$name”?';
  }

  @override
  String settingsReconcileUseBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kategori ini menjadi kategori bawaan “$name” dan menyimpan semua $count transaksinya, beserta subkategorinya. Tidak ada yang dihapus.',
      zero:
          'Kategori ini menjadi kategori bawaan “$name” dan menyimpan semua isinya, beserta subkategorinya. Tidak ada yang dihapus.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileUseThisOne => 'Pakai yang ini';

  @override
  String settingsReconcileWillUse(String name) {
    return 'Akan memakai “$name”.';
  }

  @override
  String settingsReconcileWillAdd(String name) {
    return 'Akan menambah “$name” yang terpisah.';
  }

  @override
  String get settingsChangePasswordSubtitle =>
      'Masukkan kata sandi saat ini dan pilih yang baru';

  @override
  String get settingsSetPasswordSubtitle =>
      'Tambah kata sandi ke akunmu supaya lebih aman';

  @override
  String get settingsEnterCurrentPassword => 'Masukkan kata sandimu saat ini';

  @override
  String get settingsEnterNewPassword => 'Masukkan kata sandi baru';

  @override
  String get settingsPasswordMinLength => 'Kata sandi minimal 8 karakter';

  @override
  String get settingsConfirmYourPassword => 'Konfirmasi kata sandimu';

  @override
  String get settingsPasswordsDoNotMatch => 'Kata sandi tidak sama';

  @override
  String get settingsPleaseWait => 'Mohon tunggu...';

  @override
  String settingsTypeToConfirm(String word) {
    return 'Ketik \"$word\" untuk konfirmasi';
  }

  @override
  String settingsPercentOfBudget(int percent) {
    return '$percent% dari anggaran';
  }

  @override
  String get authTooManyAttempts =>
      'Terlalu banyak percobaan. Tunggu satu menit lalu coba lagi.';

  @override
  String get authServerDown =>
      'Server kami tidak bisa dihubungi. Ini masalah di pihak kami — coba lagi dalam beberapa menit.';

  @override
  String get authInitFailed => 'Autentikasi gagal disiapkan';

  @override
  String get authSignInError => 'Terjadi kesalahan saat masuk';

  @override
  String get authSignUpError => 'Terjadi kesalahan saat mendaftar';

  @override
  String get authGoogleCancelled => 'Masuk dengan Google dibatalkan atau gagal';

  @override
  String get authFirebaseTokenFailed => 'Token ID Firebase gagal didapatkan';

  @override
  String get authGoogleSignInError =>
      'Terjadi kesalahan saat masuk dengan Google';

  @override
  String get authAccountExistsDifferentCredential =>
      'Sudah ada akun dengan alamat email yang sama tapi cara masuknya berbeda.';

  @override
  String get authInvalidCredential =>
      'Kredensial masuk tidak valid atau sudah kedaluwarsa.';

  @override
  String get authGoogleDisabled => 'Masuk dengan Google dinonaktifkan.';

  @override
  String get authUserDisabled => 'Akun pengguna ini sudah dinonaktifkan.';

  @override
  String get authAppleSignInError =>
      'Terjadi kesalahan saat masuk dengan Apple';

  @override
  String get authAppleDisabled => 'Masuk dengan Apple dinonaktifkan.';

  @override
  String get authNoPendingLink => 'Tidak ada akun yang menunggu ditautkan';

  @override
  String get authLinkFailed => 'Akun gagal ditautkan';

  @override
  String get authIncorrectPassword => 'Kata sandi salah. Coba lagi.';

  @override
  String get authSignOutError => 'Terjadi kesalahan saat keluar';

  @override
  String get authLinkSubtitle =>
      'Sudah ada akun dengan email ini. Masukkan kata sandimu untuk menautkan akun Google.';

  @override
  String get authEnterYourPasswordHint => 'Masukkan kata sandimu';

  @override
  String get authEnterYourPassword => 'Masukkan kata sandimu';

  @override
  String get authLinkInfo =>
      'Setelah ditautkan, kamu bisa masuk dengan email/kata sandi atau Google.';

  @override
  String get authEnterYourEmail => 'Masukkan emailmu';

  @override
  String get authEnterValidEmail => 'Masukkan email yang benar';

  @override
  String get authPasswordMin6 => 'Kata sandi minimal 6 karakter';

  @override
  String get authNoAccountPrompt => 'Belum punya akun? ';

  @override
  String get authForgotPasswordTitle => 'Lupa kata sandi';

  @override
  String get authCheckYourEmail => 'Cek emailmu';

  @override
  String get authForgotPasswordSubtitle =>
      'Masukkan emailmu dan kami kirim kode untuk mereset kata sandi.';

  @override
  String authCodeSentSubtitle(String email) {
    return 'Kami mengirim kode 6 digit ke $email. Masukkan di bawah beserta kata sandi barumu.';
  }

  @override
  String get authEnterYourEmailHint => 'Masukkan emailmu';

  @override
  String get authSixDigitCodeHint => 'Kode 6 digit';

  @override
  String get authEnterTheCode => 'Masukkan kodenya';

  @override
  String get authCodeIsSixDigits => 'Kodenya 6 digit';

  @override
  String get authCreateNewPasswordHint => 'Buat kata sandi baru';

  @override
  String get authReenterNewPasswordHint => 'Masukkan lagi kata sandi barumu';

  @override
  String get authEnterYourNameHint => 'Masukkan namamu';

  @override
  String get authEnterFullName => 'Masukkan nama lengkapmu';

  @override
  String get authNameMin2 => 'Nama minimal 2 karakter';

  @override
  String get authCreatePasswordHint => 'Buat kata sandi';

  @override
  String get authPasswordComplexity =>
      'Harus ada huruf besar, huruf kecil, dan angka';

  @override
  String get authReenterPasswordHint => 'Masukkan lagi kata sandimu';

  @override
  String get authStrengthWeak => 'Lemah';

  @override
  String get authStrengthFair => 'Cukup';

  @override
  String get authStrengthGood => 'Baik';

  @override
  String get authStrengthStrong => 'Kuat';

  @override
  String authAgreeToTerms(String terms, String privacy) {
    return 'Aku setuju dengan $terms dan $privacy';
  }

  @override
  String get authDefaultUserName => 'Pengguna';

  @override
  String authMemberSince(String date) {
    return 'Anggota sejak $date';
  }

  @override
  String get authFieldRequired => 'Wajib diisi';

  @override
  String authSignOutFailed(String error) {
    return 'Gagal keluar: $error';
  }

  @override
  String authPickImageFailed(String error) {
    return 'Gambar gagal dipilih: $error';
  }

  @override
  String authUpdateProfileFailed(String error) {
    return 'Profil gagal diperbarui: $error';
  }

  @override
  String get premiumSaveAbout44 => 'Hemat ~44%';

  @override
  String get premiumBestValue => 'Paling hemat';

  @override
  String get premiumIapUnavailable => 'Pembelian dalam aplikasi tidak tersedia';

  @override
  String get premiumProductNotFound => 'Produk tidak ditemukan';

  @override
  String get premiumPlanUnavailable =>
      'Paket ini belum tersedia di akunmu saat ini';

  @override
  String get premiumRestoreFailed => 'Pembelian gagal dipulihkan';

  @override
  String get premiumPurchaseFailed => 'Pembelian gagal';

  @override
  String get premiumVerificationFailed => 'Verifikasi gagal';

  @override
  String premiumPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      one: '1 hari',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu',
      one: '1 minggu',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan',
      one: '1 bulan',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun',
      one: '1 tahun',
    );
    return '$_temp0';
  }

  @override
  String premiumLimitUsed(int count, int limit, String items) {
    return 'Kamu sudah memakai $count dari $limit $items gratis.';
  }

  @override
  String premiumLimitUpgrade(String items) {
    return 'Upgrade ke Premium untuk $items tanpa batas dan banyak lagi!';
  }

  @override
  String premiumFreeLimitMessage(int limit, String items) {
    return 'Kamu sudah mencapai batas gratis, yaitu $limit $items. Upgrade ke Premium untuk $items tanpa batas.';
  }

  @override
  String get premiumLimitWallets => 'dompet';

  @override
  String get premiumLimitCategories => 'kategori buatan sendiri';

  @override
  String get premiumLimitBudgets => 'anggaran aktif';

  @override
  String get premiumLimitObjectives => 'target aktif';

  @override
  String get premiumLimitPaymentMethods => 'metode pembayaran';

  @override
  String get backupErrNotJson =>
      'File ini bukan cadangan — tidak bisa dibaca sebagai JSON.';

  @override
  String get backupErrNotOurs => 'File ini bukan cadangan dari The Accountant.';

  @override
  String get backupErrNewerVersion =>
      'Cadangan ini dibuat oleh versi aplikasi yang lebih baru. Perbarui The Accountant lalu coba lagi.';

  @override
  String backupErrTooOld(int version, int oldest) {
    return 'Cadangan ini dari versi aplikasi yang terlalu lama untuk dibaca versi ini (basis data $version, paling lama yang didukung $oldest).';
  }

  @override
  String get backupErrNoData => 'Cadangan ini tidak berisi data.';

  @override
  String backupErrSectionDamaged(String section) {
    return 'Bagian “$section” di cadangan ini rusak.';
  }

  @override
  String get backupErrNoHeader =>
      'Cadangan ini tidak punya header yang menjelaskan isinya.';

  @override
  String get backupErrNoSchemaVersion =>
      'Cadangan ini tidak menyebutkan versi basis data asalnya, jadi tidak bisa dipulihkan dengan aman.';

  @override
  String get backupErrNoDate => 'Cadangan ini tidak menyebutkan kapan dibuat.';

  @override
  String get backupErrDamaged => 'File cadangan ini rusak.';

  @override
  String get backupErrWrongKey =>
      'Cadangan ini milik akun lain, atau filenya sudah diubah. Masuk dengan akun yang membuatnya untuk memulihkan.';

  @override
  String get backupErrNoPassphraseLock =>
      'Cadangan ini tidak bisa dibuka dengan frasa sandi.';

  @override
  String get backupErrNeedsSecret =>
      'Cadangan ini dilindungi frasa sandi. Masukkan frasa sandinya, atau kode pemulihannya, untuk memulihkan.';

  @override
  String get backupErrWrongSecret =>
      'Frasa sandi atau kode pemulihan itu tidak bisa membuka cadangan ini.';

  @override
  String backupErrNewerSchema(int version, int supported) {
    return 'Cadangan ini dibuat oleh versi aplikasi yang lebih baru (basis data $version, versi ini membaca sampai $supported). Perbarui The Accountant lalu coba lagi.';
  }

  @override
  String backupDriveUnreachable(String error) {
    return 'Google Drive tidak bisa dihubungi: $error';
  }

  @override
  String get backupDriveNotAllowed =>
      'The Accountant belum diizinkan memakai Google Drive.';

  @override
  String get backupDriveNoFolder =>
      'Google Drive tidak bisa membuat folder untuk menyimpan cadangan.';

  @override
  String get backupDriveNoFileId =>
      'Google Drive menerima cadangannya tapi tidak memberi tahu lokasinya.';

  @override
  String get backupDriveTimeout =>
      'Google Drive terlalu lama menjawab. Coba lagi nanti.';

  @override
  String get backupDriveOffline =>
      'Tidak ada koneksi ke Google Drive. Coba lagi saat kamu online.';

  @override
  String get backupDriveDenied =>
      'Google Drive menolak permintaannya. Beri akses lagi lalu coba ulang.';

  @override
  String get backupDriveFileGone =>
      'Cadangan itu sudah tidak ada di Google Drive.';

  @override
  String backupDriveHttpError(int status, String reason) {
    return 'Google Drive menjawab $status. $reason';
  }

  @override
  String get backupDriveTryAgainSoon => 'Coba lagi sebentar lagi.';

  @override
  String backupTakeFailed(String error) {
    return 'Cadangan gagal dibuat: $error';
  }

  @override
  String get backupUnrestorableNewer =>
      'Dibuat oleh versi aplikasi yang lebih baru.';

  @override
  String get backupUnrestorableOlder =>
      'Terlalu lama untuk dibaca versi aplikasi ini.';

  @override
  String get backupKeyUnusable =>
      'Server mengirim kunci enkripsi yang tidak bisa dipakai. Coba lagi nanti.';

  @override
  String get backupKeyNeedsSignIn =>
      'Masuk untuk membuat atau memulihkan cadangan — cadangan dienkripsi dengan akunmu.';

  @override
  String get backupKeyNeedsInternet =>
      'Sambungkan ke internet sekali supaya datamu bisa dienkripsi, lalu coba lagi.';

  @override
  String get backupKeyLocked =>
      'Datamu dilindungi frasa sandi. Buka kuncinya di perangkat ini dulu.';

  @override
  String get backupFrequencyManual => 'Hanya saat kuminta';

  @override
  String get backupFrequencyDaily => 'Setiap hari';

  @override
  String get backupFrequencyWeekly => 'Setiap minggu';

  @override
  String get backupFrequencyMonthly => 'Setiap bulan';

  @override
  String get backupIntro =>
      'Cadangan adalah satu file berisi semua yang ada di perangkat ini — setiap transaksi, akun, anggaran, dan target. Simpan satu di tempat aman dan tidak ada yang hilang selamanya.';

  @override
  String get backupSectionOnDevice => 'DI PERANGKAT INI';

  @override
  String get backupSectionGoogleDrive => 'Google Drive';

  @override
  String get backupSectionInDrive => 'Cadangan di Drive';

  @override
  String backupBackedUpCount(int count) {
    return '$count catatan dicadangkan.';
  }

  @override
  String get backupSaveDialogTitle => 'Simpan cadangan';

  @override
  String get backupChooseFileTitle => 'Pilih file cadangan';

  @override
  String backupFileUnreadable(String error) {
    return 'File itu tidak bisa dibaca: $error';
  }

  @override
  String backupTakenOn(String date) {
    return 'Dibuat $date.';
  }

  @override
  String backupTakenOnDevice(String date, String device) {
    return 'Dibuat $date di $device.';
  }

  @override
  String backupBelongedTo(String email) {
    return 'Milik $email.';
  }

  @override
  String get backupDifferentAccountWarning =>
      'Itu bukan akun yang masuk di sini. Kalau dipulihkan, catatan orang lain akan masuk ke perangkat ini.';

  @override
  String get backupRestoreEraseWarning =>
      'Semua yang ada di perangkat ini dihapus dan diganti. Yang belum disinkronkan akan hilang. Ini tidak bisa dibatalkan.';

  @override
  String backupRestoredCount(int count) {
    return '$count catatan dipulihkan.';
  }

  @override
  String backupRestoredPartial(int count) {
    return '$count catatan dipulihkan. Sebagian isi file tidak cocok dengan versi ini dan tidak disertakan.';
  }

  @override
  String backupRestoreFailed(String error) {
    return 'Tidak ada yang berubah — pemulihan gagal: $error';
  }

  @override
  String get backupConnectDriveSubtitle =>
      'Cadangan masuk ke folder pribadi yang hanya bisa dibuka aplikasi ini. File lainmu tidak pernah dibaca.';

  @override
  String get backupDriveConnectedTitle => 'Google Drive terhubung';

  @override
  String backupDriveFolderFirst(String folder) {
    return 'Cadangan dari perangkat ini akan masuk ke folder bernama “$folder” di Drive-mu.';
  }

  @override
  String backupDriveFolder(String folder) {
    return 'Cadangan masuk ke “$folder” di Drive-mu.';
  }

  @override
  String get backupNoneYet => 'Belum ada cadangan dari perangkat ini';

  @override
  String backupLastBackedUp(String date) {
    return 'Terakhir dicadangkan $date';
  }

  @override
  String backupKeepSubtitle(int count) {
    return '$count cadangan — yang lebih lama dihapus setelah yang baru masuk';
  }

  @override
  String get backupDisconnectSubtitle =>
      'Menghentikan cadangan otomatis. Yang sudah disimpan tidak dihapus.';

  @override
  String backupListFailed(String error) {
    return 'Daftar cadanganmu gagal dimuat: $error';
  }

  @override
  String get backupDriveNotGranted => 'Akses Google Drive tidak diberikan.';

  @override
  String get backupDriveConnected => 'Google Drive terhubung.';

  @override
  String backupDriveConnectFailed(String error) {
    return 'Google Drive gagal dihubungkan: $error';
  }

  @override
  String get backupDisconnectBody =>
      'Cadangan otomatis berhenti. Cadangan yang sudah ada di Drive tetap di tempatnya, dan kamu bisa menghubungkan lagi kapan saja.';

  @override
  String backupSavedToDrive(String name) {
    return '$name disimpan ke Google Drive.';
  }

  @override
  String backupCopyFailed(String error) {
    return 'Cadangan itu gagal disimpan: $error';
  }

  @override
  String get backupDeleteBody =>
      'Cadangan ini dihapus permanen dari Google Drive.';

  @override
  String get backupRefresh => 'Segarkan';

  @override
  String get ppErrKdfParams =>
      'Parameter penurunan kunci tidak dapat diterima.';

  @override
  String get ppErrKdfAlgorithm => 'Algoritma penurunan kunci tidak dikenal.';

  @override
  String get onboardingIntroAccountsTitle => 'Semua akun, satu saldo';

  @override
  String get onboardingIntroAccountsBody =>
      'Lihat uang tunai, kartu, dan tabungan berdampingan, dan ketahui uang yang benar-benar tersisa.';

  @override
  String get onboardingIntroBudgetsTitle =>
      'Anggaran yang mengingatkan lebih awal';

  @override
  String get onboardingIntroBudgetsBody =>
      'Tentukan batas per kategori. Aplikasi memantau totalnya dan mengingatkanmu sebelum lewat, bukan sesudahnya.';

  @override
  String get onboardingIntroAskTitle => 'Tanya soal pengeluaranmu sendiri';

  @override
  String get onboardingIntroAskBody =>
      'Pindai struk, atau tanya ke mana uangmu bulan lalu, dan dapatkan jawaban dari catatanmu.';

  @override
  String get onboardingIntroThemeTitle => 'Tampil sesuai gayamu';

  @override
  String get onboardingIntroThemeBody =>
      'Pilih tema sekarang, atau ganti kapan saja di pengaturan.';

  @override
  String get onboardingCreateYourAccount => 'Buat akunmu';

  @override
  String get onboardingNext => 'Lanjut';

  @override
  String get onboardingCurrencyInfo =>
      'Ini akan jadi mata uang utamamu. Akun dengan mata uang lain bisa ditambahkan nanti.';

  @override
  String get onboardingTypeCash => 'Tunai';

  @override
  String get onboardingTypeBank => 'Rekening bank';

  @override
  String get onboardingTypeCard => 'Kartu kredit';

  @override
  String get onboardingTypeDeposit => 'Simpanan';

  @override
  String get onboardingTypeInvestment => 'Investasi';

  @override
  String get onboardingTypeAsset => 'Aset';

  @override
  String onboardingDayN(int day) {
    return 'Tanggal $day';
  }

  @override
  String get onboardingAllSet => 'Kamu sudah siap!';

  @override
  String onboardingCompleteFailed(String error) {
    return 'Persiapan awal gagal diselesaikan: $error';
  }

  @override
  String get onboardingSkipFailed => 'Persiapan awal gagal dilewati';

  @override
  String get startupOfflineConfirmBody =>
      'Datamu tetap di tempatnya — tidak ada yang dihapus di perangkat ini maupun di cloud.\n\nTapi kalau akun ini memang punya data tersimpan, yang kamu tambahkan sekarang akan berdampingan dengannya setelah dipulihkan — mungkin ada catatan ganda yang perlu dirapikan.';

  @override
  String get startupDataInCloudTitle => 'Datamu menunggu di cloud';

  @override
  String get startupLoadFailedTitle => 'Akunmu belum selesai dimuat';

  @override
  String get startupGenericReason => 'Ada yang salah saat memeriksa akun ini.';

  @override
  String get startupUseWithoutRestoring => 'Pakai aplikasi tanpa memulihkan';

  @override
  String get legalTermsTab => 'Ketentuan';

  @override
  String get legalConsent =>
      'Aku sudah membaca dan menyetujui Kebijakan Privasi serta Syarat & Ketentuan';

  @override
  String get walkthroughGotIt => 'Oke!';

  @override
  String get settingsFaqSectionGettingStarted => 'Mulai dari sini';

  @override
  String get settingsFaq01Question => 'Bagaimana cara menambah transaksi?';

  @override
  String get settingsFaq01Answer =>
      'Ketuk tombol + di bagian bawah layar utama. Isi jumlahnya, pilih kategori, pilih dompet, dan tambahkan catatan kalau perlu. Ketuk Simpan untuk mencatat transaksimu.';

  @override
  String get settingsFaq02Question => 'Apa bedanya dompet dan kategori?';

  @override
  String get settingsFaq02Answer =>
      'Dompet adalah tempat uangmu disimpan (mis. Tunai, Rekening bank, Kartu kredit). Kategori menjelaskan uang itu dipakai untuk apa atau datang dari mana (mis. Makanan, Gaji, Hiburan).';

  @override
  String get settingsFaq03Question =>
      'Bagaimana cara mengubah format tanggal dan angka?';

  @override
  String get settingsFaq03Answer =>
      'Buka Pengaturan > Pengaturan wilayah. Kamu bisa mengubah mata uang utama, format tanggal (mis. DD/MM/YYYY atau MM/DD/YYYY), dan format angka (mis. 1,234.56 atau 1.234,56). Pratinjau langsung menunjukkan hasilnya.';

  @override
  String get settingsFaqSectionTransactions => 'Transaksi';

  @override
  String get settingsFaq04Question =>
      'Bisakah aku mencatat transaksi berulang?';

  @override
  String get settingsFaq04Answer =>
      'Bisa! Saat menambah transaksi, aktifkan opsi “Berulang”. Kamu bisa mengaturnya berulang harian, mingguan, bulanan, atau tahunan. Aplikasi akan membuat transaksinya otomatis untukmu.';

  @override
  String get settingsFaq05Question =>
      'Bagaimana cara memindahkan uang antar dompet?';

  @override
  String get settingsFaq05Answer =>
      'Saat menambah transaksi, pilih jenis “Transfer”. Pilih dompet asal, dompet tujuan, lalu masukkan jumlahnya. Aplikasi otomatis mengurangi yang satu dan menambah yang lain.';

  @override
  String get settingsFaq06Question => 'Apa itu transaksi mendatang?';

  @override
  String get settingsFaq06Answer =>
      'Transaksi mendatang adalah pengeluaran atau pemasukan yang kamu perkirakan tapi belum dibayar. Saldo dompetmu tidak berubah sampai kamu menandainya sudah dibayar. Yang terlambat dan mendatang bisa dilihat di bagian transaksi.';

  @override
  String get settingsFaq07Question => 'Bagaimana cara memantau langganan?';

  @override
  String get settingsFaq07Answer =>
      'Saat menambah transaksi, atur jenis khususnya ke Langganan. Ini menandainya sebagai pembayaran layanan yang berulang. Kamu bisa melihat semua langganan di satu tempat dan memantau biaya langganan bulananmu.';

  @override
  String get settingsFaq08Question =>
      'Bagaimana cara kerja pencatatan utang piutang?';

  @override
  String get settingsFaq08Answer =>
      'Pakai Piutang untuk uang yang kamu pinjamkan ke orang lain, dan Utang untuk uang yang kamu pinjam. Setiap catatan menyimpan jumlahnya, siapa berutang ke siapa, dan perkembangan pembayarannya. Kamu bisa mencatat pembayaran sebagian dan menandai lunas setelah semuanya dibayar.';

  @override
  String get settingsFaq09Question =>
      'Bisakah aku menambah catatan atau struk ke transaksi?';

  @override
  String get settingsFaq09Answer =>
      'Bisa! Saat menambah atau mengubah transaksi, kamu bisa menulis di kolom catatan. Kamu juga bisa memindai struk; jumlah, tanggal, dan nama toko terisi, tinggal kamu periksa.';

  @override
  String get settingsFaqSectionWalletsCurrencies => 'Dompet & mata uang';

  @override
  String get settingsFaq10Question =>
      'Bagaimana cara mengelola beberapa dompet?';

  @override
  String get settingsFaq10Answer =>
      'Buka Lainnya > Dompet, atau ketuk Dompet di kartu kekayaan bersih pada Hari ini. Tambahkan sebanyak yang kamu mau: tunai, rekening bank, kartu kredit, dan lainnya. Masing-masing punya nama, ikon, warna, dan mata uang sendiri. Kartu kredit juga punya limit dan tanggal tagihan, jadi kamu tahu sisa yang tersedia.';

  @override
  String get settingsFaq11Question => 'Bisakah aku memakai beberapa mata uang?';

  @override
  String get settingsFaq11Answer =>
      'Bisa! Setiap dompet bisa punya mata uang sendiri. Aplikasi mendukung konversi otomatis dengan kurs terkini. Kamu juga bisa mengatur kurs sendiri di Pengaturan > Pengaturan wilayah.';

  @override
  String get settingsFaq12Question =>
      'Bagaimana cara kerja konversi mata uang?';

  @override
  String get settingsFaq12Answer =>
      'Setiap dompet bisa punya mata uang berbeda, dan aplikasi otomatis mengonversi jumlahnya dengan kurs terkini yang diperbarui setiap beberapa jam. Kamu juga bisa mengatur kurs sendiri untuk pasangan mata uang apa pun di Pengaturan > Pengaturan wilayah. Aplikasi mendukung lebih dari 150 mata uang dengan kurs yang diambil otomatis.';

  @override
  String get settingsFaq13Question =>
      'Apa yang terjadi kalau aku menghapus kategori yang punya transaksi?';

  @override
  String get settingsFaq13Answer =>
      'Transaksinya dipindahkan ke “Tanpa kategori”. Setelah itu kamu bisa memindahkannya ke kategori lain atau membiarkannya tanpa kategori.';

  @override
  String get settingsFaq14Question =>
      'Apa itu subkategori dan bagaimana cara memakainya?';

  @override
  String get settingsFaq14Answer =>
      'Kamu bisa membuat subkategori di bawah kategori utama mana pun untuk catatan yang lebih rinci. Misalnya, di bawah “Makanan” ada “Belanja dapur”, “Restoran”, dan “Kopi”. Subkategori membantumu melihat persis ke mana uangmu pergi.';

  @override
  String get settingsFaq15Question => 'Apa itu koreksi saldo?';

  @override
  String get settingsFaq15Answer =>
      'Koreksi saldo menyesuaikan saldo dompet kalau tidak cocok dengan jumlah sebenarnya. Ini membuat transaksi khusus yang menyamakan saldo catatanmu dengan kenyataan, tanpa perlu menambah pemasukan atau pengeluaran secara manual.';

  @override
  String get settingsFaqSectionBudgetsGoals => 'Anggaran & target';

  @override
  String get settingsFaq16Question => 'Bagaimana cara membuat anggaran?';

  @override
  String get settingsFaq16Answer =>
      'Buka Lainnya > Anggaran lalu buat satu. Pilih nama, batas, periode (harian, mingguan, bulanan, tahunan, atau sendiri), dan kategori. Kamu diberi tahu saat mendekati batas, dan sekali lagi kalau melewatinya.';

  @override
  String get settingsFaq17Question => 'Apa itu target tabungan?';

  @override
  String get settingsFaq17Answer =>
      'Target tabungan adalah jumlah yang ingin kamu kumpulkan. Buat target di bagian Target, tentukan jumlahnya, dan hubungkan transaksi untuk memantau perkembangannya. Aplikasi menampilkan bilah kemajuan dan persentase menuju targetmu.';

  @override
  String get settingsFaq18Question => 'Bagaimana cara memantau pinjaman?';

  @override
  String get settingsFaq18Answer =>
      'Buat target Pinjaman di bagian Target dengan total utangnya. Setiap kali membayar, hubungkan transaksinya ke pinjaman itu untuk memantau pelunasannya. Aplikasi menunjukkan berapa yang sudah dibayar dan berapa sisanya.';

  @override
  String get settingsFaqSectionDataSync => 'Data & sinkronisasi';

  @override
  String get settingsFaq19Question =>
      'Bagaimana cara kerja sinkronisasi cloud?';

  @override
  String get settingsFaq19Answer =>
      'Sinkronisasi cloud menjaga datamu tetap sama di semua perangkat. Buka Pengaturan > Kelola data > Sinkronisasi cloud untuk mengaktifkannya. Sinkronisasi berjalan otomatis setiap 15 menit dan saat kamu membuka aplikasi. Kamu juga bisa mengetuk “Sinkronkan sekarang” untuk langsung menyinkronkan. Ini fitur Premium.';

  @override
  String get settingsFaq20Question => 'Bagaimana cara mengekspor dataku?';

  @override
  String get settingsFaq20Answer =>
      'Buka Lainnya > Ekspor data. Pilih tanggal lalu ketuk Ekspor. CSV untuk spreadsheet gratis. Laporan PDF termasuk Premium, atau buka satu dengan menonton iklan singkat.';

  @override
  String get settingsFaq21Question =>
      'Apa yang terjadi kalau aku menghapus dataku?';

  @override
  String get settingsFaq21Answer =>
      'Buka Pengaturan > Privasi & keamanan. “Hapus cache” membuang data sementara dan menyinkronkan ulang tanpa menghapus transaksimu. “Hapus semua data” menghapus semuanya secara permanen — kamu perlu mengetik DELETE untuk konfirmasi. Tindakan ini tidak bisa dibatalkan.';

  @override
  String get settingsFaqSectionPremiumAiFeatures => 'Premium & fitur AI';

  @override
  String get settingsFaq22Question => 'Apa saja yang termasuk di Premium?';

  @override
  String get settingsFaq22Answer =>
      'Premium memberimu AI tanpa batas (coach, ringkasan bulanan, baca struk, dan tambah lewat deskripsi), sinkronisasi cloud di semua perangkat, laporan PDF, dan semua tema premium, tanpa iklan.';

  @override
  String get settingsFaq23Question => 'Apa saja batas versi gratis?';

  @override
  String get settingsFaq23Answer =>
      'Tidak ada batas untuk dompet, kategori, anggaran, target, atau metode pembayaran. Pencadangan dan ekspor CSV juga gratis. Versi gratis mendapat 10 permintaan AI per bulan, dan kamu bisa dapat lagi dengan menonton iklan singkat.';

  @override
  String get settingsFaq24Question => 'Apa yang bisa dilakukan asisten AI?';

  @override
  String get settingsFaq24Answer =>
      'Coach keuangan menjawab pertanyaan tentang uangmu sendiri: ke mana perginya, apakah anggaran dan targetmu aman, tagihan apa yang akan datang, dan bagaimana caranya lebih hemat atau menabung lebih banyak. Coach melihat ringkasan angkamu (total, kategori, anggaran, target, tagihan, dan transaksi terbaru) sehingga jawabannya memakai angka aslimu, dan menyarankan pertanyaan lanjutan setelah setiap jawaban. Isinya panduan umum, bukan nasihat keuangan profesional. Percakapanmu disimpan supaya bisa dilanjutkan, dan bisa kamu hapus kapan saja.';

  @override
  String get settingsFaq25Question => 'Bagaimana cara kerja analisis AI?';

  @override
  String get settingsFaq25Answer =>
      'Ringkasan bulanan (Statistik > Analisis pengeluaran) membandingkan bulan ini dengan bulan lalu: pemasukan dan pengeluaranmu, dan perubahan setiap kategori. Ketuk Tulis ringkasanku dan AI memilih yang paling menonjol serta menyarankan satu hal untuk dicoba. Angkanya gratis untuk semua orang; tulisan AI memakai satu permintaan AI.';

  @override
  String get settingsFaq26Question => 'Apa itu kategorisasi pintar?';

  @override
  String get settingsFaq26Answer =>
      'Saat kamu mengategorikan transaksi secara manual, aplikasi mengingat kategori untuk judul itu dan memilihkannya lain kali (bisa kamu lihat dan ubah di Aturan nama). Untuk yang baru, ketuk tombol kilau di layar tambah lalu Ceritakan saja: ketik misalnya “makan siang 25.000 kemarin pakai dompet digital” dan AI mengisi jumlah, tanggal, kategori, dan akunnya untuk kamu periksa.';

  @override
  String get settingsFaq27Question => 'Bagaimana cara kerja pemindai struk AI?';

  @override
  String get settingsFaq27Answer =>
      'Ambil atau pilih foto struk. HP-mu membaca teksnya langsung di perangkat dan menyarankan toko serta totalnya. Ketuk Baca dengan AI dan AI mencari total sebenarnya, tanggal, setiap barang, dan kategori yang pas, bahkan di struk yang berantakan; hanya teksnya yang dikirim, fotonya tidak pernah. Kamu bisa memeriksa dan mengubahnya sebelum disimpan. Membaca dengan AI memakai satu permintaan AI.';

  @override
  String get settingsFaq28Question =>
      'Berapa permintaan AI yang kudapat, dan iklannya untuk apa?';

  @override
  String get settingsFaq28Answer =>
      'Semua orang dapat 10 permintaan AI gratis per bulan, dan kembali lagi tanggal 1. Kalau mau lebih, kamu bisa memilih menonton iklan pendek untuk satu permintaan tambahan, sampai 10 lagi per bulan. Iklan juga bisa membuka uji coba tema premium 24 jam atau ekspor PDF. Iklan hanya diputar setelah kamu mengetuk tombol dan mengonfirmasi; tidak ada iklan banner dan tidak ada yang muncul sendiri. Anggota Premium dapat AI tanpa batas dan semua yang lain tanpa iklan sama sekali.';

  @override
  String get settingsFaq29Question =>
      'Bagaimana cara mengelola pembelian Premium?';

  @override
  String get settingsFaq29Answer =>
      'Paketmu ditagih oleh toko aplikasi tempat kamu mengunduh aplikasi ini. Buka pengaturan langganan di toko itu untuk melihat, mengubah, atau membatalkannya. Premium tersedia bulanan, tahunan, atau sekali bayar seumur hidup.';

  @override
  String get settingsFaqSectionPrivacySecurity => 'Privasi & keamanan';

  @override
  String get settingsFaq30Question =>
      'Bagaimana cara mengatur kunci biometrik?';

  @override
  String get settingsFaq30Answer =>
      'Buka Pengaturan > Privasi & keamanan dan aktifkan Kunci biometrik. Setelah aktif, kamu perlu sidik jari atau wajah untuk membuka aplikasi. Kamu juga bisa mengatur jeda kunci otomatis supaya aplikasi terkunci setelah tidak dipakai beberapa saat.';

  @override
  String get settingsFaq31Question => 'Apakah data keuanganku aman?';

  @override
  String get settingsFaq31Answer =>
      'Ya. Semua datamu disimpan di perangkatmu. Kalau kamu mengaktifkan sinkronisasi cloud, datamu dienkripsi saat dikirim. Kami tidak pernah membagikan data keuanganmu ke pihak ketiga. Kebijakan Privasi kami bisa dibaca di Pengaturan > Tentang.';

  @override
  String get txnLoadPaymentMethodsFailed => 'Metode pembayaran gagal dimuat';

  @override
  String get txnAddPaymentMethodFailed => 'Metode pembayaran gagal ditambahkan';

  @override
  String get txnPaymentMethodNotFound => 'Metode pembayaran tidak ditemukan';

  @override
  String get txnUpdatePaymentMethodFailed =>
      'Metode pembayaran gagal diperbarui';

  @override
  String get txnDeletePaymentMethodFailed => 'Metode pembayaran gagal dihapus';

  @override
  String txnLoadFailed(String error) {
    return 'Transaksi gagal dimuat: $error';
  }

  @override
  String get txnAddFailed => 'Transaksi gagal ditambahkan';

  @override
  String txnAddFailedWithError(String error) {
    return 'Transaksi gagal ditambahkan: $error';
  }

  @override
  String get txnNotFound => 'Transaksi tidak ditemukan';

  @override
  String get txnUpdateFailed => 'Transaksi gagal diperbarui';

  @override
  String txnNotATransfer(String id) {
    return 'Transaksi $id bukan transfer';
  }

  @override
  String txnUpdateTransferFailed(String error) {
    return 'Transfer gagal diperbarui: $error';
  }

  @override
  String get txnDeleteFailed => 'Transaksi gagal dihapus';

  @override
  String txnLoadTransfersFailed(String error) {
    return 'Transfer gagal dimuat: $error';
  }

  @override
  String txnCreateTransferFailed(String error) {
    return 'Transfer gagal dibuat: $error';
  }

  @override
  String txnDeleteTransferFailed(String error) {
    return 'Transfer gagal dihapus: $error';
  }

  @override
  String txnLoadDataFailed(String error) {
    return 'Data gagal dimuat: $error';
  }

  @override
  String txnMarkPaidFailed(String error) {
    return 'Gagal menandai sudah dibayar: $error';
  }

  @override
  String txnMarkUnpaidFailed(String error) {
    return 'Gagal menandai belum dibayar: $error';
  }

  @override
  String txnSkipFailed(String error) {
    return 'Transaksi gagal dilewati: $error';
  }

  @override
  String creditReceivedTitle(String title) {
    return 'Diterima: $title';
  }

  @override
  String creditPaidTitle(String title) {
    return 'Dibayar: $title';
  }

  @override
  String creditReversedTitle(String title) {
    return 'Dibatalkan: $title';
  }

  @override
  String creditMarkSettledFailed(String error) {
    return 'Gagal menandai lunas: $error';
  }

  @override
  String get creditPaymentMustBePositive =>
      'Jumlah pembayaran harus lebih dari nol';

  @override
  String creditRecordPaymentFailed(String error) {
    return 'Pembayaran gagal dicatat: $error';
  }

  @override
  String creditMarkPendingFailed(String error) {
    return 'Gagal menandai belum lunas: $error';
  }

  @override
  String creditRemaining(String amount) {
    return 'Sisa: $amount';
  }

  @override
  String creditPaymentRecorded(String amount) {
    return 'Pembayaran $amount dicatat';
  }

  @override
  String creditMarkedCollected(String title) {
    return '“$title” ditandai sudah diterima';
  }

  @override
  String get importFieldDescription => 'Keterangan';

  @override
  String get importFieldDirection => 'Jenis (kredit/debit)';

  @override
  String get importMissingDate => 'kolom tanggal';

  @override
  String get importMissingAmount => 'kolom jumlah';

  @override
  String importColumnN(int index) {
    return 'Kolom $index';
  }

  @override
  String get importNoDate => 'Tidak ada tanggal';

  @override
  String importDateMismatch(String date, String format) {
    return 'Tanggal “$date” tidak cocok dengan $format';
  }

  @override
  String get importAnyKnownFormat => 'format apa pun yang dikenal';

  @override
  String get importNoAmount => 'Tidak ada jumlah';

  @override
  String get importIntro =>
      'Ekspor CSV dari bankmu lalu buka di sini. Kolomnya dikenali otomatis, dan tidak ada yang ditambahkan sebelum kamu melihat persis hasilnya.';

  @override
  String get importSavedBanks => 'BANK TERSIMPAN';

  @override
  String get importChooseStatement => 'Pilih mutasi rekening';

  @override
  String get importNoRows => 'Tidak ada baris di file itu.';

  @override
  String importUsingSavedMapping(String name) {
    return 'Memakai pencocokan tersimpan untuk $name.';
  }

  @override
  String importCouldNotRead(String error) {
    return 'File itu tidak bisa dibaca: $error';
  }

  @override
  String importForgetTitle(String name) {
    return 'Lupakan $name?';
  }

  @override
  String get importForgetBody =>
      'Lain kali kamu akan diminta mencocokkan kolomnya lagi.';

  @override
  String get importColumnsHeader => 'KOLOM';

  @override
  String get importHowToRead => 'CARA MEMBACA NILAINYA';

  @override
  String get importWhereItGoes => 'MASUK KE MANA';

  @override
  String get importWhatWillBeAdded => 'YANG AKAN DITAMBAHKAN';

  @override
  String importRowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0';
  }

  @override
  String importColumnsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolom',
      one: '1 kolom',
    );
    return '$_temp0';
  }

  @override
  String importSeparatedBy(String separator) {
    return 'dipisahkan $separator';
  }

  @override
  String importMappedAs(String name) {
    return 'dicocokkan sebagai $name';
  }

  @override
  String get importDelimCommas => 'koma';

  @override
  String get importDelimSemicolons => 'titik koma';

  @override
  String get importDelimTabs => 'tab';

  @override
  String get importDelimPipes => 'garis tegak';

  @override
  String get importRequired => 'Wajib';

  @override
  String get importNotImported => 'Tidak diimpor';

  @override
  String get importEmptySample => 'kosong';

  @override
  String get importPickDateColumnFirst => 'Pilih kolom tanggal dulu.';

  @override
  String importDateDoesNotFit(String sample) {
    return '“$sample” tidak cocok dengan format ini.';
  }

  @override
  String importDateReadsAs(String sample, String date) {
    return '“$sample” dibaca sebagai $date';
  }

  @override
  String get importDecimalAuto => 'Dikenali dari filenya';

  @override
  String get importDecimalFullStop => 'Titik, seperti 1,234.56';

  @override
  String get importDecimalComma => 'Koma, seperti 1.234,56';

  @override
  String get importDuplicatesHint =>
      'Dicocokkan dari hari, jumlah, dan keterangan, jadi mengimpor mutasi yang tumpang tindih tidak membuat catatan ganda';

  @override
  String importStillNeeds(String item) {
    return 'Masih perlu $item.';
  }

  @override
  String importStillNeedsBoth(String first, String second) {
    return 'Masih perlu $first dan $second.';
  }

  @override
  String get importNothingReadable =>
      'Tidak ada isi file yang bisa dibaca dengan pengaturan ini. Periksa format tanggal dan kolom mana yang berisi jumlah.';

  @override
  String importTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
    );
    return '$_temp0';
  }

  @override
  String importAmountIn(String amount) {
    return '$amount masuk';
  }

  @override
  String importAmountOut(String amount) {
    return '$amount keluar';
  }

  @override
  String importAndMore(int count) {
    return 'dan $count lagi';
  }

  @override
  String importLinesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris akan dilewati',
      one: '1 baris akan dilewati',
    );
    return '$_temp0';
  }

  @override
  String importLinesSkippedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris akan dilewati.',
      one: '1 baris akan dilewati.',
    );
    return '$_temp0';
  }

  @override
  String importLineProblem(int line, String problem) {
    return 'Baris $line: $problem';
  }

  @override
  String get importAddAccountFirst => 'Tambah akun dulu';

  @override
  String importImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impor $count transaksi',
      one: 'Impor 1 transaksi',
    );
    return '$_temp0';
  }

  @override
  String importConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impor $count transaksi?',
      one: 'Impor 1 transaksi?',
    );
    return '$_temp0';
  }

  @override
  String get importConfirmBody =>
      'Semuanya ditambahkan ke catatanmu dan diunggah saat sinkronisasi berikutnya.';

  @override
  String get importConfirmDuplicates =>
      'Yang sudah ada di hari yang sama, dengan jumlah dan keterangan yang sama, dibiarkan saja.';

  @override
  String importFailed(String error) {
    return 'Impor gagal: $error';
  }

  @override
  String importImportedTitle(int count) {
    return '$count diimpor';
  }

  @override
  String importSkippedDuplicates(int count) {
    return '$count sudah ada di sini dan dibiarkan saja.';
  }

  @override
  String importUnreadableLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris tidak bisa dibaca.',
      one: '1 baris tidak bisa dibaca.',
    );
    return '$_temp0';
  }

  @override
  String importNewCategories(String names) {
    return 'Kategori baru: $names.';
  }

  @override
  String importUnmatchedAccounts(String names) {
    return 'Nama akun ini tidak ada yang cocok di sini, jadi barisnya masuk ke akun yang kamu pilih: $names.';
  }

  @override
  String get importRememberBody =>
      'File berikutnya dengan kolom yang sama akan dicocokkan seperti ini tanpa bertanya.';

  @override
  String get importNoHeaderCannotSave =>
      'File tanpa judul kolom tidak bisa dikenali lagi, jadi tidak ada yang bisa dicocokkan.';

  @override
  String get importTemplateSaved =>
      'Disimpan. File dengan kolom ini akan memakainya mulai sekarang.';

  @override
  String get txnTransferSameWallet => 'Dompet asal dan tujuan harus berbeda';

  @override
  String get txnTransferAmountPositive =>
      'Jumlah transfer harus lebih dari nol';

  @override
  String get txnTransferFeeNegative => 'Biaya transfer tidak boleh negatif';

  @override
  String txnSourceWalletNotFound(String id) {
    return 'Dompet asal tidak ditemukan: $id';
  }

  @override
  String txnDestinationWalletNotFound(String id) {
    return 'Dompet tujuan tidak ditemukan: $id';
  }

  @override
  String txnTransferTitle(String from, String to) {
    return 'Transfer: $from → $to';
  }

  @override
  String txnTransferWalletsMissing(String source, String destination) {
    return 'Kedua dompet harus ada untuk transfer di antaranya (asal: $source, tujuan: $destination).';
  }

  @override
  String txnTransferSameCurrencyReceived(
    String source,
    String destination,
    String currency,
  ) {
    return 'Transfer dalam satu mata uang memakai satu angka: $source dan $destination sama-sama dalam $currency, jadi jumlah yang diterima tidak bisa berbeda.';
  }

  @override
  String txnTransferNoRate(String from, String to, String destination) {
    return 'Kurs antara $from dan $to tidak diketahui, jadi masukkan jumlah yang benar-benar masuk ke $destination.';
  }

  @override
  String txnTransferReceivedPositive(String destination) {
    return 'Jumlah yang diterima harus lebih dari nol. Masukkan jumlah yang benar-benar masuk ke $destination.';
  }

  @override
  String txnFeeTitle(String title) {
    return 'Biaya: $title';
  }

  @override
  String txnNotFoundWithId(String id) {
    return 'Transaksi tidak ditemukan: $id';
  }

  @override
  String get txnNotATransferNoPair =>
      'Transaksi ini bukan transfer (tidak ada pasangannya)';

  @override
  String txnPairedNotFound(String id) {
    return 'Transaksi pasangan $id tidak ditemukan; setengah transfer tidak bisa diubah.';
  }

  @override
  String walletNoSuchAccount(String id) {
    return 'Akun tidak ditemukan: $id';
  }

  @override
  String get walletCorrectionTitle => 'Koreksi saldo';

  @override
  String walletCorrectionNote(String name) {
    return '$name disesuaikan dengan saldo sebenarnya.';
  }

  @override
  String get walletMergeIntoItself =>
      'Akun tidak bisa digabungkan ke dirinya sendiri.';

  @override
  String get walletMergeBothMustExist =>
      'Kedua akun harus ada untuk digabungkan.';

  @override
  String walletMergeNoRate(String from, String to) {
    return 'Kurs antara $from dan $to tidak diketahui, jadi akun-akun ini belum bisa digabungkan.';
  }

  @override
  String get walletMergeAdjustmentTitle => 'Penyesuaian penggabungan';

  @override
  String walletMergeAdjustmentNote(String name) {
    return 'Kurs transfer di antara kedua akun ini berbeda dari kurs saat $name digabungkan. Selisihnya dicatat di sini supaya totalnya tidak berubah.';
  }

  @override
  String get splitErrNoTotal => 'Masukkan jumlah tagihannya.';

  @override
  String get splitErrNoPeople => 'Tambahkan orang untuk berbagi.';

  @override
  String splitErrPayerNotOnBill(String name) {
    return '$name tidak ikut di tagihan ini.';
  }

  @override
  String get splitErrNothingToRecord =>
      'Orang lain yang membayar dan kamu tidak punya bagian, jadi tidak ada yang perlu dicatat.';

  @override
  String get splitErrGiveOwnShare => 'Isi bagianmu sendiri.';

  @override
  String splitErrGiveShare(String name) {
    return 'Isi bagian $name.';
  }

  @override
  String get splitErrNegativeShare => 'Bagian tidak boleh negatif.';

  @override
  String splitErrSharesSum(String sum, String total) {
    return 'Jumlah semua bagian $sum, bukan $total.';
  }

  @override
  String splitErrPercentSum(String sum) {
    return 'Jumlah persentasenya $sum%, bukan 100%.';
  }

  @override
  String get splitErrNameTooLong => 'Nama harus di bawah 100 karakter.';

  @override
  String splitErrDuplicateName(String name) {
    return '$name ada dua kali di tagihan ini.';
  }

  @override
  String get splitErrTitleTooLong => 'Judul harus di bawah 200 karakter.';

  @override
  String get splitErrChooseAccount => 'Pilih akun yang dipakai membayar.';

  @override
  String get splitErrOrdinaryAccount => 'Pilih akun biasa.';

  @override
  String get splitErrYourShareNothing => 'Bagianmu nol, jadi tidak ada utang.';

  @override
  String get splitErrEveryShareNothing => 'Semua bagian nol.';

  @override
  String get recurringDaily => 'Harian';

  @override
  String recurringEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count hari',
      one: 'Setiap hari',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count minggu',
      one: 'Setiap minggu',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count bulan',
      one: 'Setiap bulan',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count tahun',
      one: 'Setiap tahun',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryOther(int count, String unit) {
    return 'Setiap $count $unit';
  }

  @override
  String get recurringUntitled => 'Transaksi berulang';

  @override
  String recurringInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lagi',
      one: '1 hari lagi',
    );
    return '$_temp0';
  }

  @override
  String get recurringNextWeek => 'Minggu depan';

  @override
  String recurringInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu lagi',
      one: '1 minggu lagi',
    );
    return '$_temp0';
  }

  @override
  String get txnPmKindCard => 'Kartu';

  @override
  String get txnPmKindDigitalWallet => 'Dompet digital';

  @override
  String get txnPmEmptyHint =>
      'Tambahkan kartu dan akun yang kamu pakai membayar, lalu pilih salah satunya di transaksi.';

  @override
  String get txnPmDeleteBody =>
      'Transaksi yang memakainya tetap tercatat. Hanya saja, metode pembayarannya tidak lagi disebutkan.';

  @override
  String get txnPmNew => 'Metode pembayaran baru';

  @override
  String get txnPmEdit => 'Ubah metode pembayaran';

  @override
  String get txnRecentlyDeletedFooter =>
      'Transaksi yang dihapus disimpan tiga puluh hari, lalu hilang selamanya.';

  @override
  String get txnUnknownCategory => 'Tidak diketahui';

  @override
  String txnRuleSubtitle(String match, String category) {
    return '$match → $category';
  }

  @override
  String get txnRuleExactly => 'Sama persis';

  @override
  String get txnRuleContaining => 'Apa pun yang berisi ini';

  @override
  String get txnRulesFooter =>
      'Aturan cocok di bagian mana pun dari judul, kecuali kamu buat harus sama persis. Aplikasi menambahkan satu setiap kali kamu mengategorikan sesuatu secara manual.';

  @override
  String get txnRulesEmptyHint =>
      'Ajari aplikasi sekali saja suatu transaksi masuk ke mana, dan seterusnya akan begitu.';

  @override
  String get txnRuleNew => 'Aturan baru';

  @override
  String get txnRuleEdit => 'Ubah aturan';

  @override
  String get txnRuleExactHint => 'Hanya judul yang sama persis';

  @override
  String get txnRuleContainingHint => 'Semua judul yang berisi ini';

  @override
  String get txnKindTransfer => 'Transfer antar akun';

  @override
  String get txnKindRecurring => 'Dari catatan berulang';

  @override
  String get txnMoneyIn => 'Uang masuk';

  @override
  String get txnMoneyOut => 'Uang keluar';

  @override
  String get txnNotYetPaid => 'Belum dibayar';

  @override
  String get txnLentOut => 'Dipinjamkan';

  @override
  String get txnSettledInFull => 'Sudah lunas.';

  @override
  String txnLoanProgress(String paid, String owed) {
    return '$paid kembali, $owed belum dibayar.';
  }

  @override
  String get txnUncategorised => 'Tanpa kategori';

  @override
  String get txnUnknownAccount => 'Tidak diketahui';

  @override
  String get txnTransferCannotCopy => 'Transfer tidak bisa disalin sendirian.';

  @override
  String get txnCopied => 'Disalin.';

  @override
  String get txnDeleteOneBody =>
      'Saldo akun dihitung ulang. Kalau ini bagian dari transfer, pasangannya ikut terhapus.';

  @override
  String txnUpcomingTab(int count) {
    return 'Mendatang ($count)';
  }

  @override
  String txnOverdueTab(int count) {
    return 'Terlambat ($count)';
  }

  @override
  String get txnNoOverdue => 'Tidak ada transaksi terlambat';

  @override
  String get txnNoUpcoming => 'Tidak ada transaksi mendatang';

  @override
  String get txnNoOverdueBody => 'Semua pembayaranmu tepat waktu!';

  @override
  String get txnNoUpcomingBody => 'Tidak ada pembayaran yang dijadwalkan';

  @override
  String get txnTotalOverdue => 'Total terlambat';

  @override
  String get txnTotalUpcoming => 'Total mendatang';

  @override
  String txnItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String txnDaysOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Terlambat $count hari',
      one: 'Terlambat 1 hari',
    );
    return '$_temp0';
  }

  @override
  String txnMarkedPaid(String title) {
    return '“$title” ditandai sudah dibayar';
  }

  @override
  String txnSkippedTitle(String title) {
    return '“$title” dilewati';
  }

  @override
  String txnDateHeaderToday(String date) {
    return 'Hari ini, $date';
  }

  @override
  String txnDateHeaderYesterday(String date) {
    return 'Kemarin, $date';
  }

  @override
  String txnDateHeaderTomorrow(String date) {
    return 'Besok, $date';
  }

  @override
  String txnDeleteError(String error) {
    return 'Transaksi gagal dihapus: $error';
  }

  @override
  String txnFilterTitle(String title) {
    return 'Filter $title';
  }

  @override
  String get txnMonthlyIncome => 'Pemasukan bulanan';

  @override
  String get txnMonthlyExpenses => 'Pengeluaran bulanan';

  @override
  String txnStatTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'transaksi',
      one: 'transaksi',
    );
    return '$_temp0';
  }

  @override
  String get txnAvgPerTransaction => 'rata-rata per transaksi';

  @override
  String get txnNoPlannedIncome => 'Tidak ada pemasukan terencana';

  @override
  String get txnNoPlannedExpenses => 'Tidak ada pengeluaran terencana';

  @override
  String txnAddFutureIncome(String month) {
    return 'Tambah pemasukan mendatang untuk $month';
  }

  @override
  String txnAddFutureExpenses(String month) {
    return 'Tambah pengeluaran mendatang untuk $month';
  }

  @override
  String get txnNoIncomeYet => 'Belum ada pemasukan bulan ini';

  @override
  String get txnNoExpensesYet => 'Belum ada pengeluaran bulan ini';

  @override
  String get txnStartTrackingIncome => 'Mulai catat pemasukanmu bulan ini';

  @override
  String get txnStartTrackingExpenses => 'Mulai catat pengeluaranmu bulan ini';

  @override
  String txnNoIncomeIn(String month) {
    return 'Tidak ada pemasukan di $month';
  }

  @override
  String txnNoExpensesIn(String month) {
    return 'Tidak ada pengeluaran di $month';
  }

  @override
  String txnNoRecordsFor(String month) {
    return 'Tidak ada catatan untuk $month';
  }

  @override
  String get txnOtherCategory => 'Lainnya';

  @override
  String get txnSearchIncome => 'Cari pemasukan';

  @override
  String get txnSearchExpenses => 'Cari pengeluaran';

  @override
  String txnErrorWith(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get txnTapToEditAmount => 'Ketuk untuk mengubah jumlah';

  @override
  String get txnTapToEnterAmount => 'Ketuk untuk mengisi jumlah';

  @override
  String get txnSpecialDefault => 'Biasa';

  @override
  String get txnSpecialRepetitive => 'Berulang';

  @override
  String get txnRepeatSettings => 'Pengaturan pengulangan';

  @override
  String get txnSubscriptionSettings => 'Pengaturan langganan';

  @override
  String txnEndsOn(String date) {
    return 'Berakhir: $date';
  }

  @override
  String get txnNoEndDate => 'Tanpa tanggal akhir';

  @override
  String get txnEditTransaction => 'Ubah transaksi';

  @override
  String get txnNewTransaction => 'Transaksi baru';

  @override
  String get txnFromAccount => 'Dari akun';

  @override
  String get txnToAccount => 'Ke akun';

  @override
  String get txnAmountReceived => 'Jumlah diterima';

  @override
  String txnAmountReceivedHint(String account) {
    return 'Kedua akun ini memakai mata uang berbeda. Masukkan jumlah yang benar-benar masuk ke $account, atau kosongkan untuk memakai kurs aplikasi.';
  }

  @override
  String txnInCurrency(String currency) {
    return 'Dalam $currency';
  }

  @override
  String get txnTransferTitleHint => 'mis. Pindah ke tabungan (opsional)';

  @override
  String get txnTitleHint => 'Untuk apa?';

  @override
  String get txnUpdate => 'Perbarui';

  @override
  String get txnSelectCategory => 'Pilih kategori';

  @override
  String get txnSearchTransactions => 'Cari transaksi';

  @override
  String get txnSpecialRegular => 'Biasa';

  @override
  String get txnSpecialLend => 'Pinjamkan';

  @override
  String get txnSpecialBorrow => 'Pinjam';

  @override
  String get txnSpecialRegularDesc => 'Transaksi biasa';

  @override
  String get txnSpecialUpcomingDesc => 'Pembayaran mendatang untuk dipantau';

  @override
  String get txnSpecialSubscriptionDesc => 'Pembayaran layanan berulang';

  @override
  String get txnSpecialRepetitiveDesc => 'Transaksi yang berulang';

  @override
  String get txnSpecialLendDesc =>
      'Uang yang kamu pinjamkan (mereka berutang padamu)';

  @override
  String get txnSpecialBorrowDesc =>
      'Uang yang kamu pinjam (kamu berutang ke mereka)';

  @override
  String txnFilterBoundsInverted(String min, String max) {
    return 'Batas bawah lebih besar dari batas atas, jadi tidak ada yang cocok. $min sampai $max.';
  }

  @override
  String get walletMyWallet => 'Dompetku';

  @override
  String walletCreateFailed(String error) {
    return 'Dompet gagal dibuat: $error';
  }

  @override
  String get walletTypeBankAccount => 'Rekening bank';

  @override
  String get walletTypeCreditCard => 'Kartu kredit';

  @override
  String get walletTypeSubscription => 'Langganan';

  @override
  String get walletTypeDeposit => 'Simpanan';

  @override
  String get walletTypeInvestment => 'Investasi';

  @override
  String get walletTypeAsset => 'Aset';

  @override
  String get walletEnterAccountName => 'Masukkan nama akun';

  @override
  String get walletCreditLimitRequired => 'Limit kredit wajib diisi';

  @override
  String get walletEnterValidCreditLimit => 'Masukkan limit kredit yang benar';

  @override
  String get walletEnterValidCreditLimitAboveZero =>
      'Masukkan limit kredit yang lebih besar dari 0';

  @override
  String get walletEditWallet => 'Ubah dompet';

  @override
  String get walletAddNewWallet => 'Tambah dompet baru';

  @override
  String get walletEnterWalletNameError => 'Masukkan nama dompet';

  @override
  String get walletEnterValidNumber => 'Masukkan angka yang benar';

  @override
  String get walletShowCents => 'Tampilkan sen (mis. \$1,234.56)';

  @override
  String get walletWholeNumbersOnly => 'Hanya angka bulat (mis. \$1,235)';

  @override
  String get walletCreateWallet => 'Buat dompet';

  @override
  String get walletClosedPill =>
      'Ditutup. Riwayatnya disimpan, tapi tidak ditawarkan atau dihitung.';

  @override
  String get walletExcludedPill => 'Tidak masuk total semua akun.';

  @override
  String get walletReopen => 'Buka lagi';

  @override
  String get walletCloseAccount => 'Tutup akun';

  @override
  String get walletReopenSubtitle => 'Tampilkan lagi dan hitung';

  @override
  String get walletCloseAccountSubtitle =>
      'Simpan riwayatnya, berhenti menghitungnya';

  @override
  String get walletIncludeInTotal => 'Masukkan ke total';

  @override
  String get walletLeaveOutOfTotal => 'Keluarkan dari total';

  @override
  String get walletAlreadyTheBalance => 'Saldonya memang sudah segitu.';

  @override
  String get walletCorrectionRecorded => 'Selisihnya dicatat sebagai koreksi.';

  @override
  String walletMergeConfirmBody(String name) {
    return 'Semua catatan di $name ikut pindah, dan $name ditutup. Tidak ada yang dihapus.';
  }

  @override
  String walletMergeConfirmBodyConverted(String name, String from, String to) {
    return 'Jumlahnya dikonversi dari $from ke $to saat dipindahkan. Tidak ada yang dihapus, dan $name ditutup, bukan dibuang.';
  }

  @override
  String walletCardInCredit(String amount, String available) {
    return 'Lebih bayar $amount · tersedia $available';
  }

  @override
  String walletCardOwed(String amount, String available) {
    return 'Utang $amount · masih tersedia $available';
  }

  @override
  String walletCorrectBalanceBody(String name) {
    return 'Masukkan isi $name yang sebenarnya. Selisihnya dicatat sebagai transaksi, jadi akunnya tetap cocok dengan riwayatnya.';
  }

  @override
  String get apiUpdateRequired =>
      'Perbarui The Accountant untuk terus menyinkronkan. Semuanya tetap di HP ini sampai kamu memperbaruinya.';

  @override
  String get apiAccountExistsLink =>
      'Sudah ada akun dengan email ini. Tautkan akunmu.';

  @override
  String get apiServerTrouble =>
      'Server kami sedang bermasalah. Semuanya aman di HP ini; coba lagi dalam beberapa menit.';

  @override
  String apiRequestFailedHttp(String status) {
    return 'Permintaan gagal (HTTP $status).';
  }

  @override
  String get apiServerTimeout =>
      'Server kami terlalu lama menjawab. Periksa koneksimu, atau coba lagi dalam beberapa menit.';

  @override
  String get apiCannotReachServer =>
      'Server kami tidak bisa dihubungi. Periksa koneksimu; kalau kamu sudah online, coba lagi dalam beberapa menit.';

  @override
  String get apiSomethingWentWrong =>
      'Ada masalah saat menghubungi server kami. Coba lagi.';

  @override
  String get syncAlreadyInProgress => 'Sinkronisasi sedang berjalan';

  @override
  String get syncRequiresPremium =>
      'Sinkronisasi cloud perlu langganan Premium';

  @override
  String get syncNoInternet => 'Tidak ada koneksi internet';

  @override
  String get syncNotAuthenticated => 'Kamu belum masuk';

  @override
  String get syncCouldNotFetchCloud =>
      'Data cloud-mu tidak bisa diambil. Data di perangkat ini tidak berubah.';

  @override
  String get syncAccountUnknown =>
      'Akun yang sedang masuk tidak bisa dikenali; sinkronisasi dibatalkan.';

  @override
  String get syncStoreOtherAccount =>
      'Data di perangkat ini milik akun lain. Masuk dengan akun itu, atau hapus data di perangkat ini, sebelum menyinkronkan.';

  @override
  String syncRecordsNotSaved(String record) {
    return 'Sebagian catatan cloud tidak bisa disimpan di perangkat ini: $record. Akan dicoba lagi saat sinkronisasi berikutnya.';
  }

  @override
  String syncRecordsNotSavedMore(String record, int count) {
    return 'Sebagian catatan cloud tidak bisa disimpan di perangkat ini: $record (dan $count lagi). Akan dicoba lagi saat sinkronisasi berikutnya.';
  }

  @override
  String notifCardStatementReady(String name) {
    return 'Tagihan $name sudah terbit';
  }

  @override
  String notifCardStatementPaid(String amount) {
    return 'Totalnya $amount, sudah dibayar. Tidak ada lagi yang perlu dibayar.';
  }

  @override
  String notifCardDueBy(String amount, String date) {
    return '$amount harus dibayar sebelum $date.';
  }

  @override
  String notifCardPaidSoFar(String paid, String owed) {
    return '$paid dari $owed sudah dibayar.';
  }

  @override
  String notifCardDueTomorrow(String name) {
    return 'Tagihan $name jatuh tempo besok';
  }

  @override
  String notifCardDueInDays(String name, int days) {
    return 'Tagihan $name jatuh tempo $days hari lagi';
  }

  @override
  String notifPayBy(String amount, String date) {
    return 'Bayar $amount sebelum $date.';
  }

  @override
  String notifCardDueToday(String name) {
    return 'Tagihan $name jatuh tempo hari ini';
  }

  @override
  String notifCardStillUnpaid(String amount, String paidSoFar) {
    return '$amount belum dibayar.$paidSoFar Bayar hari ini supaya tidak kena denda.';
  }

  @override
  String get notifWhenToday => 'hari ini';

  @override
  String get notifWhenTomorrow => 'besok';

  @override
  String notifWhenInDays(int days) {
    return '$days hari lagi';
  }

  @override
  String notifPlanPaysOut(String name, String when) {
    return '$name dibayarkan $when';
  }

  @override
  String notifPlanPayoutBody(String amount, String account, String date) {
    return '$amount akan masuk ke $account pada $date.';
  }

  @override
  String notifPlanMatures(String name, String when) {
    return '$name jatuh tempo $when';
  }

  @override
  String notifPlanMaturityBody(String amount, String account, String date) {
    return '$amount kembali ke $account pada $date.';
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
      'dps': 'setoran',
      'insurance': 'premi',
      'sip': 'SIP',
      'other': 'cicilan',
    });
    return '$name: $_temp0 $number dari $total jatuh tempo $when';
  }

  @override
  String notifInvestBy(String amount, String date) {
    return 'Investasikan $amount sebelum $date.';
  }

  @override
  String notifWillBeInvested(String amount, String account, String date) {
    return '$amount akan diinvestasikan dari $account pada $date.';
  }

  @override
  String notifWillBeRecorded(String amount, String account, String date) {
    return '$amount akan dicatat dari $account pada $date.';
  }

  @override
  String get notifYourAccount => 'akunmu';

  @override
  String get notifPlansUpdatedTitle => 'EMI dan tabungan diperbarui';

  @override
  String notifPlansUpdatedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catatan rencana dicatat pada harinya.',
      one: '1 catatan rencana dicatat pada harinya.',
    );
    return '$_temp0';
  }

  @override
  String get notifRecurringRecordedTitle => 'Transaksi berulang dicatat';

  @override
  String notifRecurringRecordedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi berulang dicatat.',
      one: '1 transaksi berulang dicatat.',
    );
    return '$_temp0';
  }

  @override
  String notifPaymentsToConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pembayaran perlu dikonfirmasi',
      one: '1 pembayaran perlu dikonfirmasi',
    );
    return '$_temp0';
  }

  @override
  String get notifPaymentsToConfirmBody =>
      'Konfirmasi jumlah yang ditagih, atau lewati, di Mendatang.';

  @override
  String notifPaymentsToConfirmBodyNames(String names) {
    return '$names — konfirmasi jumlah yang ditagih, atau lewati, di Mendatang.';
  }

  @override
  String get notifUpcomingFallbackTitle => 'Transaksi mendatang';

  @override
  String notifUpcomingTitle(String title) {
    return 'Mendatang: $title';
  }

  @override
  String notifUpcomingIncomeBody(String amount) {
    return 'Pemasukan $amount akan segera masuk.';
  }

  @override
  String notifUpcomingExpenseBody(String amount) {
    return 'Pengeluaran $amount akan segera jatuh tempo.';
  }

  @override
  String get notifCreditFallback => 'Piutang';

  @override
  String get notifDebtFallback => 'Utang';

  @override
  String notifOverdueCreditTitle(String title) {
    return 'Piutang terlambat: $title';
  }

  @override
  String notifOverdueDebtTitle(String title) {
    return 'Utang terlambat: $title';
  }

  @override
  String notifOutstandingBody(String amount) {
    return '$amount belum dibayar. Ketuk untuk melihat.';
  }

  @override
  String get notifRecurringFallbackTitle => 'Transaksi berulang';

  @override
  String notifUpcomingRecurringTitle(String title) {
    return 'Berulang mendatang: $title';
  }

  @override
  String notifDueOnBody(String amount, String date) {
    return '$amount jatuh tempo pada $date.';
  }

  @override
  String notifCreditDueTitle(String title) {
    return 'Piutang jatuh tempo: $title';
  }

  @override
  String notifDebtDueTitle(String title) {
    return 'Utang jatuh tempo: $title';
  }

  @override
  String notifSubscriptionDueTitle(String title) {
    return 'Langganan jatuh tempo: $title';
  }

  @override
  String notifBillDueTitle(String title) {
    return 'Tagihan jatuh tempo: $title';
  }

  @override
  String notifDueSoonTitle(String title) {
    return 'Segera jatuh tempo: $title';
  }

  @override
  String get notifRepetitiveBillFallback => 'Tagihan berulang';

  @override
  String notifDueSoonBody(String amount) {
    return '$amount segera jatuh tempo. Ketuk untuk melihat.';
  }

  @override
  String get notifChannelRecurring => 'Transaksi berulang';

  @override
  String get notifChannelRecurringDesc =>
      'Notifikasi untuk transaksi berulang yang dibuat otomatis';

  @override
  String get notifChannelUpcoming => 'Pengingat mendatang';

  @override
  String get notifChannelUpcomingDesc => 'Pengingat untuk transaksi mendatang';

  @override
  String get notifChannelLoan => 'Pengingat pinjaman';

  @override
  String get notifChannelLoanDesc =>
      'Pengingat untuk utang piutang yang terlambat';

  @override
  String get notifChannelDueDate => 'Pengingat jatuh tempo';

  @override
  String get notifChannelDueDateDesc =>
      'Pengingat sekali untuk jatuh tempo transaksi tertentu';

  @override
  String get notifChannelBillsDesc =>
      'Tagihan kartu kredit dan cicilan rencana yang akan jatuh tempo';

  @override
  String get notifOffset1Hour => '1 jam sebelumnya';

  @override
  String get notifOffset1Day => '1 hari sebelumnya';

  @override
  String get notifOffset3Days => '3 hari sebelumnya';

  @override
  String get notifOffset1Week => '1 minggu sebelumnya';

  @override
  String notifOffsetMinutes(int minutes) {
    return '$minutes menit sebelumnya';
  }

  @override
  String get notifChannelGeneral => 'Umum';

  @override
  String get notifChannelGeneralDesc => 'Notifikasi akun dan aplikasi';

  @override
  String get notifChannelReminders => 'Pengingat harian';

  @override
  String get notifChannelRemindersDesc =>
      'Pengingat untuk mencatat pengeluaran hari ini';

  @override
  String get notifChannelBillsStatementsDesc =>
      'Lembar tagihan dan jatuh tempo kartu kredit';

  @override
  String get notifChannelBudgets => 'Peringatan anggaran';

  @override
  String get notifChannelBudgetsDesc => 'Saat anggaran hampir atau sudah habis';

  @override
  String notifOverBudgetTitle(String name) {
    return 'Lewat anggaran: $name';
  }

  @override
  String notifBudgetAlertTitle(String name) {
    return 'Peringatan anggaran: $name';
  }

  @override
  String notifOverBudgetBody(String percent, String name) {
    return 'Kamu sudah menghabiskan $percent% anggaran $name untuk periode ini.';
  }

  @override
  String notifBudgetAlertBody(String percent, String name) {
    return 'Kamu sudah memakai $percent% anggaran $name.';
  }

  @override
  String get notifPremiumEndingTitle => 'Premium segera berakhir';

  @override
  String get notifPremiumEndsTomorrow =>
      'Premium-mu berakhir besok. Perpanjang untuk tetap memakai fitur Premium.';

  @override
  String notifPremiumEndsInDays(int days) {
    return 'Premium-mu berakhir $days hari lagi. Perpanjang untuk tetap memakai fitur Premium.';
  }

  @override
  String get notifLargeIncomeTitle => 'Pemasukan besar';

  @override
  String get notifLargeExpenseTitle => 'Pengeluaran besar';

  @override
  String notifLargeIncomeBodyTitled(String amount, String title) {
    return 'Pemasukan $amount dicatat: $title';
  }

  @override
  String notifLargeIncomeBody(String amount) {
    return 'Pemasukan $amount dicatat';
  }

  @override
  String notifLargeExpenseBodyTitled(String amount, String title) {
    return 'Pengeluaran $amount dicatat: $title';
  }

  @override
  String notifLargeExpenseBody(String amount) {
    return 'Pengeluaran $amount dicatat';
  }

  @override
  String get notifChannelDailyRemindersDesc =>
      'Notifikasi pengingat pengeluaran harian';

  @override
  String get notifDailyReminderTitle => 'Pengingat pengeluaran harian';

  @override
  String get notifDailyReminderBody =>
      'Jangan lupa catat pengeluaranmu hari ini! Pantau terus ke mana uangmu pergi.';

  @override
  String get notifTestTitle => 'Notifikasi percobaan';

  @override
  String get notifTestBody =>
      'Kalau kamu melihat ini, notifikasinya berfungsi!';

  @override
  String get notifActionSnooze1Day => 'Tunda 1 hr';

  @override
  String get notifActionSnooze1Week => 'Tunda 1 mgg';

  @override
  String get notifGroupThisWeek => 'Minggu ini';

  @override
  String get notifGroupThisMonth => 'Bulan ini';

  @override
  String notifDateAtTime(String date, String time) {
    return '$date pukul $time';
  }

  @override
  String notifMinutesAgo(int count) {
    return '$count mnt lalu';
  }

  @override
  String notifHoursAgo(int count) {
    return '$count jam lalu';
  }

  @override
  String notifDaysAgo(int count) {
    return '$count hr lalu';
  }

  @override
  String get notifPrimerSheetBody =>
      'Nyalakan notifikasi dan kami akan memberi tahu hal-hal yang penting.';

  @override
  String get notifPrimerBudgetsBody => 'Tahu sebelum anggaranmu kebablasan.';

  @override
  String get notifPrimerBillsTitle => 'Pengingat tagihan & langganan';

  @override
  String get notifPrimerBillsBody =>
      'Tidak ada lagi pembayaran berulang yang terlewat.';

  @override
  String get notifPrimerLargeTitle => 'Transaksi besar';

  @override
  String get notifPrimerLargeBody =>
      'Dapat kabar kalau ada aktivitas yang tidak biasa.';

  @override
  String get notifLoadFailed => 'Notifikasi gagal dimuat';

  @override
  String get startupReasonSomethingWrong =>
      'Ada yang salah saat memulai aplikasi. Datamu aman di perangkat ini.';

  @override
  String get startupReasonCouldNotOpenLocal =>
      'Data akun ini di perangkat tidak bisa dibuka.';

  @override
  String get startupReasonSetupFailed =>
      'Akun ini belum selesai disiapkan di perangkat ini. Tidak ada yang dihapus.';

  @override
  String get startupReasonOffline =>
      'Akunmu tidak bisa dihubungi, dan perangkat ini belum punya datanya. Kalau kamu pernah memakai The Accountant, sambungkan ke internet dan kami kembalikan datamu. Baru di sini? Kamu bisa langsung mulai di perangkat ini.';

  @override
  String get startupReasonNeedsSubscription =>
      'Akun ini punya data yang tersimpan di cloud. Memulihkannya perlu langganan aktif. Tidak ada yang dihapus.';

  @override
  String get startupReasonConfirmingSubscription =>
      'Akun ini punya data di cloud. Kami masih mengonfirmasi langgananmu supaya datanya bisa dipulihkan.';

  @override
  String startupReasonRestoreFailed(String error) {
    return 'Pemulihan gagal: $error';
  }

  @override
  String get startupReasonNotRestoredYet =>
      'Akun ini punya data di cloud tapi belum bisa dipulihkan.';

  @override
  String get commonBiometricReason => 'Verifikasi untuk membuka The Accountant';

  @override
  String get commonLoadCurrenciesFailed => 'Mata uang gagal dimuat';

  @override
  String get commonLoadRatesFailed => 'Kurs gagal dimuat';

  @override
  String get commonRefreshRatesFailed => 'Kurs gagal diperbarui';

  @override
  String get commonAllCategories => 'Semua kategori';

  @override
  String commonCategoryCount(int count) {
    return '$count kategori';
  }

  @override
  String get commonTierFree => 'Gratis';

  @override
  String get commonTierMonthly => 'Premium Bulanan';

  @override
  String get commonTierYearly => 'Premium Tahunan';

  @override
  String get commonTierLifetime => 'Premium Seumur Hidup';

  @override
  String get commonCategoryMergeSelf =>
      'Kategori tidak bisa digabungkan ke dirinya sendiri.';

  @override
  String get commonCategoryMergeMissing =>
      'Kedua kategori harus ada untuk digabungkan.';

  @override
  String get commonCategoryMergeSystem =>
      'Kategori bawaan aplikasi tidak bisa digabungkan.';

  @override
  String get commonCategoryMergeKinds =>
      'Kategori pemasukan dan pengeluaran tidak bisa digabungkan.';

  @override
  String get commonCategoryOneLevel =>
      'Kategori itu ada di dalam kategori lain, dan kategori hanya bisa satu tingkat.';

  @override
  String get commonCategoryMoveSame => 'Pilih kategori lain sebagai tujuan.';

  @override
  String get commonCategoryMoveMissing =>
      'Kedua kategori harus ada untuk memindahkan transaksinya.';

  @override
  String get commonCategoryMoveSystem =>
      'Transaksi tidak bisa dipindahkan dari atau ke kategori bawaan aplikasi.';

  @override
  String get commonCategoryMoveKinds =>
      'Transaksi pemasukan dan pengeluaran tidak bisa bertukar kategori.';

  @override
  String get commonCategoryGone => 'Kategori itu sudah tidak ada.';

  @override
  String get commonCategoryParentSystem =>
      'Kategori bawaan aplikasi tidak bisa dipindahkan.';

  @override
  String get commonCategoryParentSelf =>
      'Kategori tidak bisa ada di dalam dirinya sendiri.';

  @override
  String get commonCategoryParentIntoSystem =>
      'Tidak ada yang bisa dimasukkan ke kategori bawaan aplikasi.';

  @override
  String get commonCategoryParentKinds =>
      'Kategori pemasukan dan pengeluaran tidak bisa disatukan.';

  @override
  String get commonCategoryHasChildren =>
      'Kategori ini punya subkategori sendiri, jadi tetap di tingkat teratas.';

  @override
  String get commonTapToChange => 'Ketuk untuk mengubah';

  @override
  String get commonSelectColor => 'Pilih warna';

  @override
  String get commonShowPalette => 'Tampilkan palet';

  @override
  String get commonCustomColor => 'Warna sendiri';

  @override
  String get commonSelectCurrency => 'Pilih mata uang';

  @override
  String get commonEnableCryptoHint =>
      'Aktifkan “Sertakan mata uang kripto” untuk mencari token kripto.';

  @override
  String get commonSearchHint => 'Cari...';

  @override
  String get aiLoadConversationsFailed => 'Percakapan gagal dimuat.';

  @override
  String get aiLoadHistoryFailed => 'Riwayat chat gagal dimuat.';

  @override
  String get aiPremiumRequired => 'Asisten AI perlu langganan Premium';

  @override
  String get aiUnexpectedError => 'Terjadi kesalahan tak terduga. Coba lagi.';

  @override
  String get aiResponseFailed => 'Jawaban AI gagal didapatkan. Coba lagi.';

  @override
  String get aiServiceNotAnswering => 'Layanan AI tidak menjawab.';

  @override
  String get aiReplyCutOff => 'Jawabannya terputus. Coba lagi.';

  @override
  String get aiCouldNotReachServer =>
      'Server tidak bisa dihubungi. Periksa koneksimu lalu coba lagi.';

  @override
  String get aiSomethingWentWrong => 'Ada yang salah.';

  @override
  String get aiOpenConversationFailed => 'Percakapan gagal dibuka.';

  @override
  String aiChangesSavedReplyLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count perubahanmu sudah disimpan, tapi coach tidak sempat menyelesaikan jawabannya. Periksa di catatanmu sebelum bertanya lagi.',
      one:
          'Perubahanmu sudah disimpan, tapi coach tidak sempat menyelesaikan jawabannya. Periksa di catatanmu sebelum bertanya lagi.',
    );
    return '$_temp0';
  }

  @override
  String get aiServiceNotAnsweringNow =>
      'Layanan AI sedang tidak menjawab. Coba lagi.';

  @override
  String aiMinutesShort(int count) {
    return '$count mnt';
  }

  @override
  String aiHoursShort(int count) {
    return '$count jam';
  }

  @override
  String aiDaysShort(int count) {
    return '$count hr';
  }

  @override
  String get aiOcrTextFailed => 'Teks dari gambar gagal dibaca';

  @override
  String get aiOcrReceiptFailed => 'Data struk dari gambar gagal dibaca';

  @override
  String get coachYes => 'ya';

  @override
  String get coachNo => 'tidak';

  @override
  String get coachTradeBuy => 'beli';

  @override
  String get coachTradeSell => 'jual';

  @override
  String get coachTradeDividend => 'dividen';

  @override
  String get planAccountGone => 'Akun itu sudah tidak ada.';

  @override
  String get planPaidFromOrdinary =>
      'Rencana dibayar dari akun biasa, bukan dari simpanan.';

  @override
  String get planSipChooseHolding =>
      'Pilih reksa dana atau saham yang dibeli SIP ini.';

  @override
  String get planSipPayFromOther => 'Bayar SIP dari akun lain.';

  @override
  String get planNeedNameError => 'Beri nama rencananya.';

  @override
  String get planInstallmentCountRange => 'Jumlah cicilan harus 1 sampai 1200.';

  @override
  String get planIntervalMin => 'Jaraknya minimal 1.';

  @override
  String get planRateRange => 'Bunganya harus antara 0 dan 100 persen.';

  @override
  String get planTaxRange => 'Pajaknya harus antara 0 dan 100 persen.';

  @override
  String get planProviderTooLong =>
      'Nama perusahaan dan nomornya harus di bawah 100 karakter.';

  @override
  String get planNeedPremium => 'Masukkan preminya.';

  @override
  String get planNeedInstallmentAmount => 'Masukkan jumlah setiap cicilan.';

  @override
  String get planNeedDeposited => 'Masukkan jumlah yang disimpan.';

  @override
  String get planTermMonthsOrYears => 'Jangka waktunya dalam bulan atau tahun.';

  @override
  String get planAmountNotNegative => 'Jumlahnya tidak boleh negatif.';

  @override
  String planMaturesOnCloseEarly(String name, String date) {
    return '$name jatuh tempo pada $date. Untuk mengambil uangnya sebelum itu, tutup lebih awal.';
  }

  @override
  String get planNoLongerExists => 'Rencana itu sudah tidak ada.';

  @override
  String get planReminderDaysRange =>
      'Pengingat bisa 0 (mati) sampai 30 hari sebelumnya.';

  @override
  String planStillHoldsMoney(String name, String account) {
    return '$name masih berisi uang. Tutup dulu, supaya uangnya kembali ke $account.';
  }

  @override
  String get planItsAccount => 'akunnya';

  @override
  String planAlreadyEnded(String name) {
    return '$name sudah berakhir.';
  }

  @override
  String get investNeedName => 'Beri nama investasinya.';

  @override
  String get investNameTooLong => 'Nama harus di bawah 100 karakter.';

  @override
  String get investSymbolTooLong => 'Simbol harus di bawah 20 karakter.';

  @override
  String get investPriceNotNegative => 'Harga tidak boleh negatif.';

  @override
  String investAlreadyTracked(String name) {
    return '$name sudah dipantau.';
  }

  @override
  String get investNeedPaid => 'Masukkan jumlah yang dibayar.';

  @override
  String get investUnitsBoughtPositive =>
      'Unit yang dibeli harus lebih dari nol.';

  @override
  String get investPayFromOther => 'Bayar dari akun lain.';

  @override
  String get investNeedSaleAmount => 'Masukkan hasil penjualannya.';

  @override
  String get investUnitsSoldPositive =>
      'Unit yang dijual harus lebih dari nol.';

  @override
  String get investSellIntoOther => 'Masukkan hasil jualnya ke akun lain.';

  @override
  String investOnlyUnitsHeld(String units, String name) {
    return 'Kamu hanya punya $units unit $name.';
  }

  @override
  String get investNeedDividend => 'Masukkan dividen yang diterima.';

  @override
  String get investReceiveIntoOrdinary => 'Terima ke akun biasa.';

  @override
  String get investPricePositive => 'Harga harus lebih dari nol.';

  @override
  String get investUnitsPositive => 'Unit harus lebih dari nol.';

  @override
  String get investNotATrade => 'Itu bukan jual beli investasi.';

  @override
  String investStillHoldsUnits(String name) {
    return '$name masih punya unit. Jual dulu.';
  }

  @override
  String get investNoLongerExists => 'Investasi itu sudah tidak ada.';

  @override
  String get networthNeedAssetName => 'Beri nama asetnya.';

  @override
  String get networthValueNotNegative => 'Nilai tidak boleh negatif.';

  @override
  String get networthNeedPaidFor => 'Masukkan harga belinya.';

  @override
  String get networthPayFromOrdinary => 'Bayar dari akun biasa.';

  @override
  String get networthNeedWorth => 'Masukkan nilainya.';

  @override
  String get networthNeedSoldFor => 'Masukkan harga jualnya.';

  @override
  String get networthReceiveIntoOrdinary => 'Terima uangnya ke akun biasa.';

  @override
  String networthStillWorth(String name) {
    return '$name masih punya nilai. Jual dulu, atau ubah nilainya jadi nol.';
  }

  @override
  String get networthAssetGone => 'Aset itu sudah tidak dipantau.';

  @override
  String get zakatNeedAmountPaid => 'Masukkan jumlah yang dibayar.';

  @override
  String get zakatPayFromOrdinary => 'Bayar dari akun biasa.';

  @override
  String get zakatReminderTitleToday => 'Zakatmu jatuh tempo hari ini';

  @override
  String zakatReminderTitleIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zakat jatuh tempo $count hari lagi',
      one: 'Zakat jatuh tempo 1 hari lagi',
    );
    return '$_temp0';
  }

  @override
  String get zakatReminderBodyToday =>
      'Haul zakatmu genap hari ini. Ketuk untuk melihat yang harus dibayar.';

  @override
  String zakatReminderBodyOn(String date) {
    return 'Haul zakatmu genap pada $date. Ketuk untuk melihat yang harus dibayar.';
  }

  @override
  String get budgetLoadFailed => 'Anggaran gagal dimuat';

  @override
  String get budgetAddFailed => 'Anggaran gagal ditambahkan';

  @override
  String get budgetNotFound => 'Anggaran tidak ditemukan';

  @override
  String get budgetUpdateFailed => 'Anggaran gagal diperbarui';

  @override
  String get budgetDeleteFailed => 'Anggaran gagal dihapus';

  @override
  String get budgetEdit => 'Ubah anggaran';

  @override
  String get budgetNeedName => 'Beri nama anggarannya';

  @override
  String get budgetEnterAmount => 'Masukkan jumlah';

  @override
  String get budgetAmountMoreThanZero => 'Jumlahnya harus lebih dari nol';

  @override
  String get budgetTrackingEarnings => 'Memantau pemasukan';

  @override
  String get budgetTrackingSpending => 'Memantau pengeluaran';

  @override
  String get budgetRepeats => 'Berulang';

  @override
  String get budgetTooBig => 'Terlalu besar';

  @override
  String get budgetStarts => 'Mulai';

  @override
  String get budgetEnds => 'Berakhir';

  @override
  String get budgetStopsRepeating => 'Berhenti berulang';

  @override
  String get budgetNever => 'Tidak pernah';

  @override
  String get budgetCategoriesAll => 'Kategori: semuanya';

  @override
  String budgetCategoriesSelected(int count) {
    return 'Kategori: $count dipilih';
  }

  @override
  String get budgetNoIncomeCategories => 'Belum ada kategori pemasukan.';

  @override
  String get budgetNoExpenseCategories => 'Belum ada kategori pengeluaran.';

  @override
  String get budgetCategoriesHint =>
      'Kosongkan untuk memantau semua kategori. Semua yang ada di dalam kategori pilihan ikut dihitung.';

  @override
  String get budgetAccountsAll => 'Akun: semuanya';

  @override
  String budgetAccountsSelected(int count) {
    return 'Akun: $count dipilih';
  }

  @override
  String get budgetRolloverHint =>
      'Yang tidak terpakai ditambahkan ke periode berikutnya. Kalau kelebihan, kekurangannya tidak dibawa.';

  @override
  String get budgetPeriodDaily => 'Harian';

  @override
  String get budgetPeriodFortnightly => 'Dua mingguan';

  @override
  String get budgetPeriodOneOff => 'Sekali saja';

  @override
  String get budgetUnitDays => 'hari';

  @override
  String get budgetUnitWeeks => 'minggu';

  @override
  String get budgetUnitFortnights => 'dua minggu';

  @override
  String get budgetUnitMonths => 'bulan';

  @override
  String get budgetUnitYears => 'tahun';

  @override
  String get budgetOneOffNeedsEnd =>
      'Anggaran sekali saja perlu tanggal akhir.';

  @override
  String get budgetEndAfterStart =>
      'Tanggal akhir harus setelah tanggal mulai.';

  @override
  String get budgetSaveFailed => 'Anggaran tidak bisa disimpan.';

  @override
  String get budgetThisPeriod => 'Periode ini';

  @override
  String budgetPeriodsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count periode lalu',
      one: '1 periode lalu',
    );
    return '$_temp0';
  }

  @override
  String budgetDateRange(String start, String end) {
    return '$start sampai $end';
  }

  @override
  String budgetOfLimit(String limit) {
    return 'dari $limit';
  }

  @override
  String budgetOfLimitCarried(String limit, String carried) {
    return 'dari $limit, termasuk $carried dari periode lalu';
  }

  @override
  String get budgetUncategorised => 'Tanpa kategori';

  @override
  String budgetOverTheLimit(String amount) {
    return 'Lewat $amount dari batas.';
  }

  @override
  String budgetLeftPerDay(String left, String daily) {
    return 'Sisa $left, sekitar $daily per hari.';
  }

  @override
  String budgetLeftPlain(String left) {
    return 'Sisa $left.';
  }

  @override
  String budgetAveraging(String amount) {
    return 'Rata-rata $amount per periode.';
  }

  @override
  String budgetHeadingOver(String amount) {
    return 'Kemungkinan lewat $amount';
  }

  @override
  String budgetForecastScheduled(String scheduled) {
    return 'Dengan laju ini, ditambah $scheduled yang sudah terjadwal sebelum periode berakhir.';
  }

  @override
  String get budgetForecastPlain => 'Dengan laju ini, sampai akhir periode.';

  @override
  String get budgetCapsExplain =>
      'Anggaran memberi tahu apakah periode ini boros. Batas memberi tahu di mana: anggaran makan yang aman secara total bisa saja sebagian besar habis untuk pesan antar.';

  @override
  String get budgetPercentOfBudget => 'Persen dari anggaran';

  @override
  String get budgetArchivedTitle => 'Anggaran diarsipkan';

  @override
  String get budgetShowActive => 'Tampilkan yang aktif';

  @override
  String get budgetShowArchived => 'Tampilkan arsip';

  @override
  String get budgetUnpin => 'Lepas sematan';

  @override
  String get budgetPinToTop => 'Sematkan di atas';

  @override
  String get budgetStartCounting => 'Mulai menghitungnya lagi';

  @override
  String get budgetStopCounting => 'Simpan riwayatnya, berhenti menghitungnya';

  @override
  String get budgetDeleteBody =>
      'Anggarannya hilang, transaksimu tetap ada. Yang sudah kamu catat tidak dihapus.';

  @override
  String get budgetNothingArchived => 'Arsip kosong';

  @override
  String get budgetNoneYet => 'Belum ada anggaran';

  @override
  String get budgetArchivedEmptyHint =>
      'Anggaran yang kamu arsipkan disimpan di sini.';

  @override
  String get budgetEmptyHint =>
      'Tentukan batas untuk satu kategori dan lihat jalannya bulan ini.';

  @override
  String dashLoadFailed(String error) {
    return 'Data keuangan gagal dimuat: $error';
  }

  @override
  String get categoryUnknown => 'Tidak diketahui';

  @override
  String dashCardAvailable(String amount) {
    return 'Tersedia: $amount';
  }

  @override
  String dashCardInCreditAvailable(String amount) {
    return 'Lebih bayar · Tersedia: $amount';
  }

  @override
  String get dashTypeBank => 'Bank';

  @override
  String get dashTypeCredit => 'Kredit';

  @override
  String get dashTypeSubs => 'Langganan';

  @override
  String get dashTypeDeposit => 'Simpanan';

  @override
  String get dashTypeInvest => 'Investasi';

  @override
  String get dashTypeAsset => 'Aset';

  @override
  String get dashAddAccountTile => 'Tambah\nakun';

  @override
  String get categoryLoadFailed => 'Kategori gagal dimuat';

  @override
  String get categoryAddFailed => 'Kategori gagal ditambahkan';

  @override
  String get categoryNotFound => 'Kategori tidak ditemukan';

  @override
  String get categoryUpdateFailed => 'Kategori gagal diperbarui';

  @override
  String get categoryCannotDeleteSystem =>
      'Kategori bawaan aplikasi tidak bisa dihapus';

  @override
  String get categoryCannotDeleteWithTransactions =>
      'Kategori yang punya transaksi tidak bisa dihapus; pindahkan atau hapus dulu transaksinya';

  @override
  String get categoryDeleteFailed => 'Kategori gagal dihapus';

  @override
  String categorySaveFailed(String error) {
    return 'Kategori gagal disimpan: $error';
  }

  @override
  String get categoryEditTitle => 'Ubah kategori';

  @override
  String get categoryNewTitle => 'Kategori baru';

  @override
  String get categoryPartOf => 'Bagian dari';

  @override
  String get categoryNamePlaceholder => 'Nama kategori';

  @override
  String get categoryUpdate => 'Perbarui kategori';

  @override
  String get categoryCreate => 'Buat kategori';

  @override
  String reportLoadFailed(String error) {
    return 'Laporan gagal dimuat: $error';
  }

  @override
  String get goalEdit => 'Ubah target';

  @override
  String get goalNeedName => 'Beri nama targetnya';

  @override
  String get goalTargetMoreThanZero => 'Jumlah target harus lebih dari nol';

  @override
  String get goalNoDeadline => 'Tanpa tenggat';

  @override
  String get goalTargetDateAfterStart =>
      'Tanggal target harus setelah tanggal mulai.';

  @override
  String get goalSaveFailed => 'Target tidak bisa disimpan.';

  @override
  String get goalArchivedTitle => 'Target diarsipkan';

  @override
  String get goalHideFromHome => 'Sembunyikan dari beranda';

  @override
  String get goalShowOnHome => 'Tampilkan di beranda';

  @override
  String get goalReached => 'Tercapai';

  @override
  String goalToGo(String amount) {
    return 'Kurang $amount';
  }

  @override
  String get goalNoneYet => 'Belum ada target';

  @override
  String get goalArchivedEmptyHint =>
      'Target yang kamu arsipkan disimpan di sini.';

  @override
  String get goalEmptyHint =>
      'Beri nama sesuatu yang ingin kamu capai dengan menabung, lalu hubungkan transaksi yang menuju ke sana.';

  @override
  String goalSavedOfTarget(String saved, String target) {
    return '$saved dari $target';
  }

  @override
  String goalOfTarget(String target) {
    return 'dari $target';
  }

  @override
  String get goalReachedNicelyDone => 'Tercapai. Hebat!';

  @override
  String goalStillToGo(String amount) {
    return 'Kurang $amount lagi.';
  }

  @override
  String goalDailyToArrive(String amount) {
    return '$amount per hari supaya tercapai tepat waktu.';
  }

  @override
  String get goalNothingLinked =>
      'Belum ada yang terhubung. Pilih target ini di sebuah transaksi dan akan muncul di sini.';

  @override
  String get goalDeleteBody =>
      'Targetnya hilang, transaksimu tetap ada. Hanya saja tidak lagi dihitung ke sana.';

  @override
  String goalPaymentsOf(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pembayaran sebesar $amount',
      one: '1 pembayaran sebesar $amount',
    );
    return '$_temp0';
  }

  @override
  String goalFinishingAround(String date) {
    return 'Selesai sekitar $date.';
  }

  @override
  String goalNotFound(String id) {
    return 'Target tidak ditemukan: $id';
  }

  @override
  String get goalPaidOff => 'Lunas!';

  @override
  String get goalCompleted => 'Selesai!';

  @override
  String goalPercentComplete(String percent) {
    return '$percent% selesai';
  }

  @override
  String goalWeeksLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu lagi',
      one: '1 minggu lagi',
    );
    return '$_temp0';
  }

  @override
  String goalMonthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan lagi',
      one: '1 bulan lagi',
    );
    return '$_temp0';
  }

  @override
  String goalYearsLeft(String years) {
    return '$years tahun lagi';
  }

  @override
  String get subRecurringBill => 'Tagihan berulang';

  @override
  String subEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count hari',
      one: 'Setiap 1 hari',
    );
    return '$_temp0';
  }

  @override
  String subEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count minggu',
      one: 'Setiap 1 minggu',
    );
    return '$_temp0';
  }

  @override
  String subEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count bulan',
      one: 'Setiap 1 bulan',
    );
    return '$_temp0';
  }

  @override
  String subEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count tahun',
      one: 'Setiap 1 tahun',
    );
    return '$_temp0';
  }

  @override
  String subEveryOther(int count, String unit) {
    return 'Setiap $count $unit';
  }

  @override
  String subLoadFailed(String error) {
    return 'Langganan gagal dimuat: $error';
  }

  @override
  String subPauseFailed(String error) {
    return 'Langganan gagal dijeda: $error';
  }

  @override
  String subResumeFailed(String error) {
    return 'Langganan gagal dilanjutkan: $error';
  }

  @override
  String subUpdateFailed(String error) {
    return 'Langganan gagal diperbarui: $error';
  }

  @override
  String subCancelFailed(String error) {
    return 'Langganan gagal dibatalkan: $error';
  }

  @override
  String subActiveCount(int count) {
    return 'Aktif ($count)';
  }

  @override
  String subPausedCount(int count) {
    return 'Dijeda ($count)';
  }

  @override
  String get subEmptyTitle => 'Belum ada langganan atau tagihan';

  @override
  String get subEmptyBody =>
      'Tambahkan transaksi langganan atau tagihan berulang untuk memantaunya di sini';

  @override
  String get subRecurringCost => 'Biaya berulang';

  @override
  String subPerYear(String amount) {
    return '$amount / tahun';
  }

  @override
  String get subActive => 'Aktif';

  @override
  String subNext(String date) {
    return 'Berikutnya $date';
  }

  @override
  String get subResume => 'Lanjutkan';

  @override
  String get subPause => 'Jeda';

  @override
  String get subCancelBillTitle => 'Batalkan tagihan berulang';

  @override
  String get subCancelSubTitle => 'Batalkan langganan';

  @override
  String subCancelConfirm(String name) {
    return 'Yakin mau membatalkan “$name”? Semua pembayaran berulang berikutnya akan berhenti.';
  }

  @override
  String subCancelled(String name) {
    return '“$name” dibatalkan';
  }

  @override
  String subSaveError(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get subEditBill => 'Ubah tagihan berulang';

  @override
  String get subEditSub => 'Ubah langganan';

  @override
  String subUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari',
      one: 'hari',
    );
    return '$_temp0';
  }

  @override
  String subUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minggu',
      one: 'minggu',
    );
    return '$_temp0';
  }

  @override
  String subUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bulan',
      one: 'bulan',
    );
    return '$_temp0';
  }

  @override
  String subUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tahun',
      one: 'tahun',
    );
    return '$_temp0';
  }

  @override
  String subEndsOn(String date) {
    return 'Berakhir: $date';
  }

  @override
  String get subNoEndDate => 'Tanpa tanggal akhir';

  @override
  String get themeAccentAlpine => 'Alpen';

  @override
  String get themeDisplayMode => 'Mode tampilan';

  @override
  String get themeColorTheme => 'Tema warna';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeDefaultLabel => 'Bawaan';

  @override
  String get themeReset => 'Atur ulang';

  @override
  String get themeAllIncluded => 'Semua tema termasuk dalam Premium';

  @override
  String get themeNetWorthPreview => 'Pratinjau tema di Hari ini';

  @override
  String get walkthroughTransactionsTitle => 'Transaksimu';

  @override
  String get walkthroughTransactionsBody =>
      'Semua transaksi, bulan demi bulan. Cari dan filter untuk menemukan apa pun.';

  @override
  String get paywallHeadline => 'Lihat ke mana uangmu pergi setiap bulan.';

  @override
  String get paywallHeadlineMember => 'Premium sudah jadi milikmu.';

  @override
  String get paywallRestorePurchases => 'Pulihkan pembelian';

  @override
  String get paywallChoosePlan => 'Pilih paket';

  @override
  String paywallMonthlyEquivalent(Object price) {
    return '$price/bln ditagih tahunan';
  }

  @override
  String paywallSavePercent(Object percent) {
    return 'Hemat $percent%';
  }

  @override
  String get paywallWhatElse => 'Apa lagi yang termasuk?';

  @override
  String get paywallYourBenefits => 'Keuntunganmu';

  @override
  String get paywallFaqSaveQ => 'Seberapa hemat paket tahunan?';

  @override
  String paywallFaqSaveA(Object monthlyTotal, Object saved, Object yearly) {
    return 'Dua belas pembayaran bulanan totalnya $monthlyTotal. Paket tahunan $yearly, jadi kamu hemat $saved dalam setahun.';
  }

  @override
  String get paywallFaqCancelQ => 'Bisa batal kapan saja?';

  @override
  String get paywallFaqCancelA =>
      'Bisa. Matikan perpanjangan di pengaturan langganan toko aplikasimu, dan aksesmu tetap berlaku sampai periode yang sudah dibayar berakhir. Akses seumur hidup tidak pernah diperpanjang.';

  @override
  String get holdToConfirm => 'Tekan dan tahan untuk konfirmasi';
}
