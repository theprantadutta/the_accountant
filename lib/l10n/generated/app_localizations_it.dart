// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class L10nIt extends L10n {
  L10nIt([String locale = 'it']) : super(locale);

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionConfirm => 'Conferma';

  @override
  String get dateToday => 'Oggi';

  @override
  String get dateYesterday => 'Ieri';

  @override
  String get dateTomorrow => 'Domani';

  @override
  String get navTransactions => 'Movimenti';

  @override
  String get settingsRegionalTitle => 'Impostazioni regionali';

  @override
  String get settingsSectionCurrency => 'VALUTA';

  @override
  String get settingsSectionDisplayFormat => 'FORMATO';

  @override
  String get settingsSectionLanguage => 'LINGUA';

  @override
  String get settingsDefaultCurrency => 'Valuta predefinita';

  @override
  String get settingsExchangeRates => 'Tassi di cambio';

  @override
  String get settingsExchangeRatesSubtitle => 'Gestisci i tassi di conversione';

  @override
  String get settingsDateFormat => 'Formato data';

  @override
  String get settingsNumberFormat => 'Formato numeri';

  @override
  String get settingsCurrencySymbol => 'Simbolo della valuta';

  @override
  String get settingsTimeFormat => 'Formato ora';

  @override
  String get settingsFirstDayOfWeek => 'Primo giorno della settimana';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsPreview => 'Anteprima';

  @override
  String get previewDate => 'Data';

  @override
  String get previewTime => 'Ora';

  @override
  String get previewAmount => 'Importo';

  @override
  String get previewWeekStarts => 'Questa settimana inizia';

  @override
  String get choiceMatchMyPhone => 'Come il telefono';

  @override
  String get symbolBeforeAmount => 'Prima dell’importo';

  @override
  String get symbolAfterAmount => 'Dopo l’importo';

  @override
  String get time12Hour => '12 ore (1:30 PM)';

  @override
  String get time24Hour => '24 ore (13:30)';

  @override
  String get weekdayMonday => 'Lunedì';

  @override
  String get weekdaySaturday => 'Sabato';

  @override
  String get weekdaySunday => 'Domenica';

  @override
  String get selectDateFormat => 'Scegli il formato data';

  @override
  String get selectNumberFormat => 'Scegli il formato numeri';

  @override
  String get selectCurrency => 'Scegli la valuta';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get languageSystem => 'Come il telefono';

  @override
  String get sectionAccount => 'ACCOUNT';

  @override
  String get sectionDataManagement => 'GESTIONE DATI';

  @override
  String get sectionHelpSupport => 'AIUTO E ASSISTENZA';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsBackupRestore => 'Backup e ripristino';

  @override
  String get settingsBackupRestoreSubtitle =>
      'Un file da conservare o copie automatiche su Google Drive';

  @override
  String get settingsImportStatement => 'Importa un estratto conto';

  @override
  String get settingsImportStatementSubtitle =>
      'Carica un CSV della tua banca: abbini le colonne una volta sola';

  @override
  String get settingsExportData => 'Esporta dati';

  @override
  String get settingsRecentlyDeleted => 'Eliminati di recente';

  @override
  String get settingsRecentlyDeletedSubtitle =>
      'Recupera ciò che hai eliminato negli ultimi trenta giorni';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get dashCreditDebt => 'Crediti e debiti';

  @override
  String get dashSubscriptions => 'Abbonamenti';

  @override
  String get moneyIncome => 'Entrate';

  @override
  String get dashExpenses => 'Spese';

  @override
  String get dashSpendingOverview => 'Panoramica spese';

  @override
  String get dashBudgetProgress => 'Andamento budget';

  @override
  String get actionDelete => 'Elimina';

  @override
  String txDeleteManyTitle(int count) {
    return 'Eliminare $count movimenti?';
  }

  @override
  String get txDeleteManyBody =>
      'I saldi vengono ricalcolati. Se c’è un trasferimento, viene eliminata anche l’altra metà.';

  @override
  String get txMoveToAccount => 'Sposta in un altro conto';

  @override
  String get txDeleted => 'Movimento eliminato';

  @override
  String txDeleteFailed(String error) {
    return 'Impossibile eliminare il movimento: $error';
  }

  @override
  String txSelectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String get txActions => 'Azioni';

  @override
  String get txChangeCategory => 'Cambia categoria';

  @override
  String get txChangeDate => 'Cambia data';

  @override
  String get txMarkAsPaid => 'Segna come pagato';

  @override
  String get txMarkAsCorrection => 'Segna come correzione del saldo';

  @override
  String get txMarkAsCorrectionTitle => 'Non è né un’entrata né una spesa?';

  @override
  String get txMarkAsCorrectionBody =>
      'Usalo per denaro che non hai guadagnato né speso, come l’aumento del limite di una carta. Il saldo resta uguale: semplicemente non conta più come entrata o spesa.';

  @override
  String get txMarkedAsCorrection => 'Ora è una correzione del saldo.';

  @override
  String get txMarkAsCorrectionFailed =>
      'Questo movimento non può essere una correzione.';

  @override
  String get txDuplicate => 'Duplica';

  @override
  String get filterTitle => 'Filtra';

  @override
  String get filterDirection => 'Direzione';

  @override
  String get filterState => 'Stato';

  @override
  String get filterKind => 'Tipo';

  @override
  String get filterTransfers => 'Trasferimenti';

  @override
  String get filterAccounts => 'Conti';

  @override
  String get filterCategories => 'Categorie';

  @override
  String get filterDates => 'Date';

  @override
  String get filterBudget => 'Budget';

  @override
  String get filterGoal => 'Obiettivo';

  @override
  String get filterNone => 'Nessuno';

  @override
  String get filterThisMonth => 'Questo mese';

  @override
  String get filterLastMonth => 'Mese scorso';

  @override
  String get filterLast3Months => 'Ultimi 3 mesi';

  @override
  String get filterThisYear => 'Quest’anno';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostra $count movimenti',
      one: 'Mostra 1 movimento',
      zero: 'Nessun movimento trovato',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'Azzera';

  @override
  String get filterNoMatches => 'Nessun risultato';

  @override
  String get filterAny => 'Tutti';

  @override
  String get filterSpent => 'Spese';

  @override
  String get filterEarned => 'Entrate';

  @override
  String get filterHidden => 'Nascosti';

  @override
  String get filterIncluded => 'Inclusi';

  @override
  String get filterOnly => 'Solo questi';

  @override
  String get filterFrom => 'Da';

  @override
  String get filterTo => 'A';

  @override
  String get actionApply => 'Applica';

  @override
  String get filterPaid => 'Pagati';

  @override
  String get filterNotYet => 'Non ancora';

  @override
  String get filterSkipped => 'Saltati';

  @override
  String get filterAmount => 'Importo';

  @override
  String get actionEdit => 'Modifica';

  @override
  String get entityBudget => 'Budget';

  @override
  String get budgetGone => 'Questo budget non esiste più.';

  @override
  String get budgetEarlier => 'Prima';

  @override
  String get budgetLater => 'Dopo';

  @override
  String get budgetWhereItWent => 'Dove sono finiti';

  @override
  String get budgetRecentPeriods => 'Periodi recenti';

  @override
  String get budgetCaps => 'Tetti';

  @override
  String get actionAdd => 'Aggiungi';

  @override
  String get budgetNoCategoriesToCap =>
      'Questo budget non ha ancora categorie a cui dare un tetto.';

  @override
  String get budgetCapACategory => 'Dai un tetto a una categoria';

  @override
  String get entityCategory => 'Categoria';

  @override
  String get budgetAsShare => 'Come quota del budget';

  @override
  String get budgetAsShareHint => 'Si aggiorna quando cambi il budget';

  @override
  String get actionSet => 'Imposta';

  @override
  String get budgetAcrossPeriod => 'Nel periodo';

  @override
  String get budgetPreviousPeriod => 'Periodo precedente';

  @override
  String get budgetEvenPace => 'Ritmo costante';

  @override
  String get budgetNew => 'Nuovo budget';

  @override
  String get budgetCreate => 'Crea un budget';

  @override
  String budgetDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get entityAccount => 'Conto';

  @override
  String get entityTransaction => 'Movimento';

  @override
  String get walletGone => 'Questo conto non esiste più.';

  @override
  String get walletCorrectBalance => 'Correggi il saldo';

  @override
  String get walletCorrectBalanceSubtitle =>
      'Registra la differenza rispetto alla cifra reale';

  @override
  String get walletMergeInto => 'Unisci a un altro conto';

  @override
  String get walletInThisMonth => 'Entrate del mese';

  @override
  String get walletOutThisMonth => 'Uscite del mese';

  @override
  String get walletRecentActivity => 'Attività recente';

  @override
  String get walletNoOtherAccount => 'Non c’è un altro conto a cui unirlo.';

  @override
  String get walletMergeIntoTitle => 'Unisci a';

  @override
  String get walletMergeAction => 'Unisci';

  @override
  String walletMerged(int count, String target) {
    return 'Movimenti spostati in $target: $count.';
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
      other: '$removed trasferimenti tra i due conti sono stati rimossi',
      one: 'Un trasferimento tra i due conti è stato rimosso',
    );
    return 'Movimenti spostati in $target: $count. $_temp0, perché non aveva più due estremi.';
  }

  @override
  String get walletRealBalance => 'Saldo reale';

  @override
  String get walletCorrectAction => 'Correggi';

  @override
  String get txGone => 'Questo movimento non esiste più.';

  @override
  String get txKind => 'Tipo';

  @override
  String get txState => 'Stato';

  @override
  String get txWasDue => 'Scadeva il';

  @override
  String get txNotes => 'Note';

  @override
  String get txDeleteOneTitle => 'Eliminare questo movimento?';

  @override
  String get rulesTitle => 'Regole sui titoli';

  @override
  String get rulesAdd => 'Aggiungi regola';

  @override
  String rulesRemoved(String title) {
    return 'Regola per $title rimossa';
  }

  @override
  String get rulesWhenTitleSays => 'Quando il titolo dice';

  @override
  String get rulesMatchExactly => 'Corrispondenza esatta';

  @override
  String get rulesChooseCategory => 'Scegli la categoria';

  @override
  String get actionSave => 'Salva';

  @override
  String get goalNew => 'Nuovo obiettivo';

  @override
  String get goalLoadFailed => 'Impossibile caricare i tuoi obiettivi.';

  @override
  String get goalCreate => 'Crea un obiettivo';

  @override
  String get trashTitle => 'Eliminati di recente';

  @override
  String get trashRestore => 'Ripristina';

  @override
  String get trashRestored => 'Ripristinato.';

  @override
  String get payTitle => 'Metodi di pagamento';

  @override
  String get payDefault => 'Predefinito';

  @override
  String get payAddOne => 'Aggiungine uno';

  @override
  String payDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get payName => 'Nome';

  @override
  String get payNameHint => 'Bancomat di tutti i giorni';

  @override
  String get payKind => 'Tipo';

  @override
  String get payBankOrIssuer => 'Banca o emittente';

  @override
  String get payLastFour => 'Ultime quattro cifre';

  @override
  String get payUseByDefault => 'Usa come predefinito';

  @override
  String get backupChecking => 'Controllo…';

  @override
  String get backupLoading => 'Caricamento…';

  @override
  String get backupSaveACopy => 'Salva una copia';

  @override
  String get backupAutomaticBackups => 'Backup automatici';

  @override
  String get backupHowManyBackupsToKeep => 'Quanti backup conservare';

  @override
  String get backupSaveABackupFile => 'Salva un file di backup';

  @override
  String get backupShareItToFilesEmail =>
      'Condividilo su File, via email o dove preferisci';

  @override
  String get backupRestoreFromAFile => 'Ripristina da un file';

  @override
  String get backupReplacesEverythingCurrentlyOnThis =>
      'Sostituisce tutto ciò che c’è ora su questo dispositivo';

  @override
  String get backupRestoreThisBackup => 'Ripristinare questo backup?';

  @override
  String get backupEraseRestore => 'Cancella e ripristina';

  @override
  String get backupGoogleDriveIsUnavailable => 'Google Drive non è disponibile';

  @override
  String get backupConnectGoogleDrive => 'Collega Google Drive';

  @override
  String get backupBackUpNow => 'Esegui backup ora';

  @override
  String get backupKeep => 'Conserva';

  @override
  String get backupTheLastAutomaticBackupDid =>
      'L’ultimo backup automatico non è stato eseguito';

  @override
  String get backupDisconnectGoogleDrive => 'Scollega Google Drive';

  @override
  String get backupDisconnectGoogleDrive2 => 'Scollegare Google Drive?';

  @override
  String get backupDisconnect => 'Scollega';

  @override
  String get backupDeleteThisBackup => 'Eliminare questo backup?';

  @override
  String get importChooseACsvFile => 'Scegli un file CSV';

  @override
  String get importRememberTheseSettingsForThis =>
      'Ricorda queste impostazioni per questa banca';

  @override
  String get importChange => 'Cambia';

  @override
  String get importAuto => 'Auto';

  @override
  String get importDone => 'Fatto';

  @override
  String get importRememberThisBank => 'Ricorda questa banca';

  @override
  String get importForget => 'Dimentica';

  @override
  String get importImport => 'Importa';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsTermsOfService => 'Termini di servizio';

  @override
  String get settingsRefundPolicy => 'Politica di rimborso';

  @override
  String get settingsOpenSourceLicenses => 'Licenze open source';

  @override
  String get settingsMeetTheDeveloper => 'Conosci lo sviluppatore';

  @override
  String get settingsContactSupport => 'Contatta l’assistenza';

  @override
  String get settingsSubject => 'Oggetto';

  @override
  String get settingsMessage => 'Messaggio';

  @override
  String get settingsSendMessage => 'Invia messaggio';

  @override
  String get settingsUseApiRate => 'Usa il tasso API';

  @override
  String get settingsRefreshRates => 'Aggiorna i tassi';

  @override
  String get settingsSearchCurrencies => 'Cerca valute...';

  @override
  String get settingsCustomRate => 'Tasso personalizzato';

  @override
  String get settingsSetCustomRate => 'Imposta un tasso personalizzato';

  @override
  String get settingsNotNow => 'Non ora';

  @override
  String get settingsGoPremium => 'Passa a Premium';

  @override
  String get settingsCsv => 'CSV';

  @override
  String get settingsSpreadsheetFormatForExcelGoogle =>
      'Formato per fogli di calcolo, come Excel e Google Sheets';

  @override
  String get settingsPdfReport => 'Report PDF';

  @override
  String get settingsFormattedSummaryWithBreakdowns =>
      'Riepilogo impaginato con i dettagli';

  @override
  String get settingsAllIncomeAndExpenseRecords =>
      'Tutte le entrate e le spese registrate';

  @override
  String get settingsCategories => 'Categorie';

  @override
  String get settingsCategoryBreakdownAndTotals =>
      'Dettagli e totali per categoria';

  @override
  String get settingsWallets => 'Portafogli';

  @override
  String get settingsWalletBalancesAndHistory =>
      'Saldi e storico dei portafogli';

  @override
  String get settingsHelpFaq => 'Aiuto e FAQ';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsLargeTransactionThreshold =>
      'Soglia per i movimenti importanti';

  @override
  String get settingsRemindMeBeforeDueDate => 'Avvisami prima della scadenza';

  @override
  String get settingsDailyReminders => 'PROMEMORIA GIORNALIERI';

  @override
  String get settingsDailyReminders2 => 'Promemoria giornalieri';

  @override
  String get settingsGetRemindedToTrackYour =>
      'Ricevi un promemoria per annotare le spese';

  @override
  String get settingsBudgetAlerts => 'AVVISI SUL BUDGET';

  @override
  String get settingsBudgetAlerts2 => 'Avvisi sul budget';

  @override
  String get settingsNotifyWhenApproachingBudgetLimit =>
      'Avvisa quando ti avvicini al limite del budget';

  @override
  String get settingsWarningThreshold => 'Soglia di avviso';

  @override
  String get settingsTransactionAlerts => 'AVVISI SUI MOVIMENTI';

  @override
  String get settingsLargeTransactionAlerts =>
      'Avvisi per movimenti importanti';

  @override
  String get settingsNotifyForTransactionsAboveThreshold =>
      'Avvisa per i movimenti sopra la soglia';

  @override
  String get settingsRecurringTransactionReminders =>
      'Promemoria per movimenti ricorrenti';

  @override
  String get settingsRemindAboutUpcomingRecurringPayments =>
      'Ricorda i prossimi pagamenti ricorrenti';

  @override
  String get settingsOtherNotifications => 'ALTRE NOTIFICHE';

  @override
  String get settingsSubscriptionExpiryAlerts =>
      'Avvisi di scadenza abbonamento';

  @override
  String get settingsGetNotifiedBeforeYourPremium =>
      'Ricevi un avviso prima che scada il tuo Premium';

  @override
  String get settingsPromotionalNotifications => 'Notifiche promozionali';

  @override
  String get settingsReceiveOffersAndFeatureUpdates =>
      'Ricevi offerte e novità sulle funzioni';

  @override
  String get settingsTurnOnDailyReminders =>
      'Attivare i promemoria giornalieri?';

  @override
  String get settingsEnterAmount => 'Inserisci l’importo';

  @override
  String get settingsReminderTime => 'Ora del promemoria';

  @override
  String get settingsPrivacySecurity => 'Privacy e sicurezza';

  @override
  String get settingsSecurity => 'SICUREZZA';

  @override
  String get settingsBiometricLock => 'Blocco biometrico';

  @override
  String get settingsUseFingerprintOrFaceTo =>
      'Sblocca con l’impronta o il volto';

  @override
  String get settingsAutoLock => 'Blocco automatico';

  @override
  String get settingsDataPrivacy => 'PRIVACY DEI DATI';

  @override
  String get settingsClearCache => 'Svuota cache';

  @override
  String get settingsClearCachedDataAndForce =>
      'Svuota la cache e sincronizza di nuovo';

  @override
  String get settingsClearAllData => 'Cancella tutti i dati';

  @override
  String get settingsDeleteAllTransactionsBudgetsAnd =>
      'Elimina tutti i movimenti, i budget e le impostazioni';

  @override
  String get settingsDangerZone => 'ZONA PERICOLOSA';

  @override
  String get settingsDeleteAccount => 'Elimina account';

  @override
  String get settingsPermanentlyDeleteYourAccountAnd =>
      'Elimina per sempre il tuo account e tutti i dati';

  @override
  String get settingsAutoLockTimeout => 'Tempo per il blocco automatico';

  @override
  String get settingsDeleteEverything => 'Elimina tutto';

  @override
  String get settingsAreYouAbsolutelySure => 'Vuoi davvero procedere?';

  @override
  String get settingsYesDeleteAll => 'Sì, elimina tutto';

  @override
  String get settingsContinue => 'Continua';

  @override
  String get settingsEditProfile => 'Modifica profilo';

  @override
  String get settingsDisplayName => 'Nome visualizzato';

  @override
  String get settingsEmailAddress => 'Indirizzo email';

  @override
  String get settingsUnsavedChanges => 'Modifiche non salvate';

  @override
  String get settingsStay => 'Resta';

  @override
  String get settingsLeave => 'Esci';

  @override
  String get settingsSearchByCodeOrName => 'Cerca per codice o nome...';

  @override
  String get settingsSearchSettings => 'Cerca nelle impostazioni...';

  @override
  String get settingsSubscription => 'Abbonamento';

  @override
  String get settingsSignOut => 'Esci';

  @override
  String get settingsGoals => 'Obiettivi';

  @override
  String get settingsCardsInNetWorth =>
      'Conta le carte di credito nel patrimonio';

  @override
  String get settingsCardsInNetWorthSub =>
      'Se disattivo, conta solo il denaro che hai, non i saldi delle carte.';

  @override
  String get settingsSaveTowardSomethingAndTrack =>
      'Risparmia per qualcosa e guarda a che punto sei';

  @override
  String get settingsBudgets => 'Budget';

  @override
  String get settingsSetLimitsAndSeeHow =>
      'Imposta dei limiti e guarda come va il periodo';

  @override
  String get settingsUpcomingAndOverdue => 'In arrivo e scaduti';

  @override
  String get settingsWhatIsDueAndWhat =>
      'Cosa c’è da pagare e cosa ti è sfuggito';

  @override
  String get settingsAddReorderAndEditYour =>
      'Aggiungi, riordina e modifica i tuoi conti';

  @override
  String get settingsTheCardsAndAccountsYou =>
      'Le carte e i conti con cui paghi';

  @override
  String get settingsWhereSomethingGoesBasedOn =>
      'In quale categoria va un movimento, in base al titolo';

  @override
  String get settingsNotificationSettings => 'Impostazioni notifiche';

  @override
  String get settingsCloudSync => 'Sincronizzazione cloud';

  @override
  String get settingsSyncYourDataAcrossDevices =>
      'Sincronizza i dati su tutti i dispositivi';

  @override
  String get settingsCsvIsFreePdfReport =>
      'CSV gratis · Report PDF con Premium';

  @override
  String get settingsQuestionsComplaintsOrFeedback =>
      'Domande, reclami o suggerimenti';

  @override
  String get settingsRateTheApp => 'Valuta l’app';

  @override
  String get settingsShareWithFriends => 'Condividi con gli amici';

  @override
  String get settingsReplayAppTour => 'Rivedi il tour dell’app';

  @override
  String get settingsSeeTheFeatureWalkthroughAgain =>
      'Guarda di nuovo la guida alle funzioni';

  @override
  String get settingsAboutTheAccountant => 'Informazioni su The Accountant';

  @override
  String get settingsVersionLicensesAndMore => 'Versione, licenze e altro';

  @override
  String get settingsTestCrash => 'Prova un crash';

  @override
  String get settingsTriggerATestExceptionFor =>
      'Genera un errore di prova per Crashlytics';

  @override
  String get settingsDeveloper => 'SVILUPPATORE';

  @override
  String get settingsRestoreFromCloud => 'Ripristinare dal cloud?';

  @override
  String get settingsSyncing => 'Sincronizzazione...';

  @override
  String get settingsSynced => 'Sincronizzato';

  @override
  String get settingsSyncError => 'Non sincronizzato';

  @override
  String get syncBackgroundFailed =>
      'Sincronizzazione non riuscita. Le tue modifiche sono al sicuro su questo dispositivo e verranno sincronizzate più tardi.';

  @override
  String get settingsOffline => 'Offline';

  @override
  String get settingsReady => 'Pronto';

  @override
  String get settingsYesUseThis => 'Sì, usa questa';

  @override
  String get settingsKeepThemSeparate => 'Tenerle separate?';

  @override
  String get settingsCurrentPassword => 'Password attuale';

  @override
  String get settingsNewPassword => 'Nuova password';

  @override
  String get settingsConfirmPassword => 'Conferma password';

  @override
  String get walletEGPersonalSavingsBusiness =>
      'es. Personale, Risparmi, Lavoro';

  @override
  String get walletEnterCreditLimit => 'Inserisci il limite di credito';

  @override
  String get walletSelectBillingDay => 'Scegli il giorno di chiusura';

  @override
  String get walletCreateAccount => 'Crea conto';

  @override
  String get walletWalletCreatedSuccessfully => 'Portafoglio creato';

  @override
  String get walletAccountUpdatedSuccessfully => 'Conto aggiornato';

  @override
  String get walletEditAccount => 'Modifica conto';

  @override
  String get walletSetAsDefault => 'Imposta come predefinito';

  @override
  String get walletUseDecimals => 'Usa i decimali';

  @override
  String get walletEnterWalletName => 'Inserisci il nome del portafoglio';

  @override
  String get walletCurrency => 'Valuta';

  @override
  String get walletIcon => 'Icona';

  @override
  String get walletColor => 'Colore';

  @override
  String get walletWalletName => 'Nome del portafoglio';

  @override
  String get walletInitialBalance => 'Saldo iniziale';

  @override
  String get txAddATransferFee => 'Aggiungi una commissione';

  @override
  String get txRemove => 'Rimuovi';

  @override
  String get txPaymentMethod => 'Metodo di pagamento';

  @override
  String get txObjective => 'Obiettivo';

  @override
  String get txTitle => 'Titolo';

  @override
  String get txTesco => 'Supermercato';

  @override
  String get txAll => 'Tutti';

  @override
  String get txSkip => 'Salta';

  @override
  String get txMarkAsPaid2 => 'Segna come pagato';

  @override
  String get txConfirmPayment => 'Conferma pagamento';

  @override
  String get txAmountCharged => 'Importo addebitato';

  @override
  String get txUndo => 'Annulla';

  @override
  String get txNoLoan => 'Nessun prestito';

  @override
  String get txLentMoney => 'Denaro prestato';

  @override
  String get txBorrowedMoney => 'Denaro ricevuto in prestito';

  @override
  String get goalShowOnTheHomeScreen => 'Mostra nella schermata iniziale';

  @override
  String get goalWhatAreYouSavingFor => 'Per cosa stai risparmiando?';

  @override
  String get goalNewLaptop => 'Nuovo portatile';

  @override
  String get goalTarget => 'Traguardo';

  @override
  String get goalColour => 'Colore';

  @override
  String get goalClear => 'Cancella';

  @override
  String get goalGoal => 'Obiettivo';

  @override
  String get goalThisGoalNoLongerExists => 'Questo obiettivo non esiste più.';

  @override
  String get goalAddToGoal => 'Aggiungi all’obiettivo';

  @override
  String get goalUnlink => 'Scollega';

  @override
  String get reportUpgrade => 'Passa a Premium';

  @override
  String get budgetSpending => 'Spese';

  @override
  String get budgetEarnings => 'Entrate';

  @override
  String get budgetEvery => 'Ogni';

  @override
  String get budgetCarryOverWhatIsLeft => 'Riporta ciò che avanza';

  @override
  String get budgetGroceries => 'Spesa alimentare';

  @override
  String get authLinkYourAccount => 'Collega il tuo account';

  @override
  String get authPassword => 'Password';

  @override
  String get authLinkAccount => 'Collega account';

  @override
  String get authEmailAddress => 'Indirizzo email';

  @override
  String get authSendResetCode => 'Invia il codice';

  @override
  String get authResetCode => 'Codice di reimpostazione';

  @override
  String get authResetPassword => 'Reimposta password';

  @override
  String get authWelcomeBack => 'Che bello rivederti';

  @override
  String get authSignInToContinueYour =>
      'Accedi per continuare a gestire le tue finanze';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authJoinUsToStartYour =>
      'Unisciti a noi e inizia a gestire le tue finanze';

  @override
  String get authFullName => 'Nome e cognome';

  @override
  String get premiumPremium => 'Premium';

  @override
  String get premiumMonthly => 'Mensile';

  @override
  String get premiumYearly => 'Annuale';

  @override
  String get premiumLifetime => 'A vita';

  @override
  String get premiumNotNow => 'Non ora';

  @override
  String get aiRename => 'Rinomina';

  @override
  String get aiRenameChat => 'Rinomina chat';

  @override
  String get aiDeleteChat => 'Eliminare la chat?';

  @override
  String get aiChatName => 'Nome della chat';

  @override
  String get aiScanReceipt => 'Scansiona scontrino';

  @override
  String get aiCamera => 'Fotocamera';

  @override
  String get aiGallery => 'Galleria';

  @override
  String get aiMerchantTitle => 'Negozio / titolo';

  @override
  String get aiSaveAsTransaction => 'Salva come movimento';

  @override
  String get onboardBrowseThemes => 'Sfoglia i temi';

  @override
  String get onboardBack => 'Indietro';

  @override
  String get onboardGetStarted => 'Inizia';

  @override
  String get onboardMainAccount => 'Conto principale';

  @override
  String get creditRecordPayment => 'Registra pagamento';

  @override
  String get creditPleaseEnterAValidAmount => 'Inserisci un importo valido';

  @override
  String get creditAmountExceedsRemainingBalance =>
      'L’importo supera quanto resta da saldare';

  @override
  String get creditPaymentAmount => 'Importo del pagamento';

  @override
  String get creditPaidOn => 'Pagato il';

  @override
  String get creditFullAmount => 'Importo intero';

  @override
  String get subSubscriptionName => 'Nome dell’abbonamento';

  @override
  String get subAskBeforeEachPayment =>
      'Chiedi prima di registrare ogni pagamento';

  @override
  String get subAskBeforeEachPaymentHint =>
      'Ogni pagamento resta tra quelli in arrivo finché non confermi quanto ti è stato addebitato, o lo salti. Ideale per gli importi che variano, come una carta pagata in un’altra valuta.';

  @override
  String get subChangesApplyFromNext =>
      'Il nuovo importo o conto vale dal prossimo pagamento. I pagamenti già fatti restano com’erano.';

  @override
  String get catPleaseEnterACategoryName =>
      'Inserisci un nome per la categoria';

  @override
  String get catEnterCategoryName => 'Nome della categoria';

  @override
  String get catSearch => 'Cerca categorie';

  @override
  String get catNoMatch => 'Nessuna categoria corrisponde.';

  @override
  String get catUseEmoji => 'Usa un’emoji';

  @override
  String get catEmojiHint => 'Scrivi o scegli un’emoji';

  @override
  String get catArchive => 'Archivia';

  @override
  String get catMergeInto => 'Unisci a…';

  @override
  String catMergeIntoTitle(String name) {
    return 'Unisci $name a';
  }

  @override
  String get catMergeBuiltIn => 'Dell’app';

  @override
  String get catMergeNoTargets =>
      'Non c’è un’altra categoria dello stesso tipo a cui unirla.';

  @override
  String catMergeConfirmTitle(String from, String to) {
    return 'Unire $from a $to?';
  }

  @override
  String catMergeConfirmBody(String from, String to) {
    return 'Tutti i movimenti, i budget e le sottocategorie di $from passano a $to, e $from viene rimossa. La modifica si sincronizza sugli altri tuoi dispositivi.';
  }

  @override
  String get catMergeAction => 'Unisci';

  @override
  String catMerged(String from, String to) {
    return '$from unita a $to.';
  }

  @override
  String get catExpenseSection => 'Categorie di spesa';

  @override
  String get catIncomeSection => 'Categorie di entrata';

  @override
  String get catSectionEmpty => 'Ancora nessuna';

  @override
  String catSubcategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sottocategorie',
      one: '1 sottocategoria',
    );
    return '$_temp0';
  }

  @override
  String catTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti',
      one: '1 movimento',
      zero: 'Nessun movimento',
    );
    return '$_temp0';
  }

  @override
  String catInParent(String name) {
    return 'In $name';
  }

  @override
  String get catAddSubcategory => 'Aggiungi sottocategoria';

  @override
  String get catNoSubcategoriesYet =>
      'Ancora nessuna sottocategoria. Aggiungine una';

  @override
  String get catMoveTo => 'Sposta in…';

  @override
  String catMoveToTitle(String name) {
    return 'Sposta $name in';
  }

  @override
  String get catTopLevel => 'Primo livello';

  @override
  String get catTopLevelHint => 'Fuori da ogni altra categoria';

  @override
  String catMovedInto(String name, String parent) {
    return '$name ora è in $parent.';
  }

  @override
  String catMovedToTop(String name) {
    return '$name ora è una categoria di primo livello.';
  }

  @override
  String get catMoveNoParents => 'Non c’è una categoria in cui inserirla.';

  @override
  String get catMoveTransactions => 'Sposta movimenti…';

  @override
  String catMoveTransactionsTitle(String name) {
    return 'Sposta i movimenti di $name in';
  }

  @override
  String catMoveTransactionsConfirmTitle(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spostare $count movimenti in $to?',
      one: 'Spostare 1 movimento in $to?',
    );
    return '$_temp0';
  }

  @override
  String catMoveTransactionsConfirmBody(String from, String to) {
    return 'Si spostano solo i movimenti. $from resta, con i suoi budget e le sue sottocategorie. La modifica si sincronizza sugli altri tuoi dispositivi.';
  }

  @override
  String get catMoveAction => 'Sposta';

  @override
  String catMovedTransactions(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti spostati in $to.',
      one: '1 movimento spostato in $to.',
    );
    return '$_temp0';
  }

  @override
  String catNoTransactionsToMove(String name) {
    return '$name non ha movimenti da spostare.';
  }

  @override
  String get catNoMoveTargets =>
      'Non c’è un’altra categoria dello stesso tipo in cui spostarli.';

  @override
  String catDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get catDeleteEmptyBody =>
      'Non ha movimenti, quindi non cambia nient’altro.';

  @override
  String get catDeleteChildrenNote =>
      'Le sue sottocategorie passano al primo livello.';

  @override
  String catDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contiene $count movimenti. Cosa vuoi farne?',
      one: 'Contiene 1 movimento. Cosa vuoi farne?',
    );
    return '$_temp0';
  }

  @override
  String get catDeleteMoveThem => 'Sposta in un’altra categoria';

  @override
  String catDeleteMoveThemHint(String name) {
    return 'Poi $name viene eliminata. Si spostano anche i budget che la usavano.';
  }

  @override
  String get catDeleteThemToo => 'Elimina anche i movimenti';

  @override
  String get catDeleteThemTooHint =>
      'Vanno in Eliminati di recente, dove puoi ripristinarli per 30 giorni.';

  @override
  String catDeleted(String name) {
    return '$name eliminata.';
  }

  @override
  String get catActionFailed => 'Operazione non riuscita. Riprova.';

  @override
  String get catStaysTopLevel =>
      'Questa categoria ha delle sottocategorie, quindi resta al primo livello.';

  @override
  String get catUnarchive => 'Togli dall’archivio';

  @override
  String get catArchivedSection => 'Archiviate';

  @override
  String get catArchivedHint =>
      'Restano per il loro storico, ma non compaiono quando aggiungi un movimento.';

  @override
  String get catNothingItsOwnCategory => 'Nessuna: è una categoria a sé';

  @override
  String get notifEnableNotifications => 'Attiva le notifiche';

  @override
  String get startupContinueWithoutChecking => 'Continuare senza controllare?';

  @override
  String get startupContinueOffline => 'Continua offline';

  @override
  String get startupViewSubscriptionOptions => 'Vedi le opzioni di abbonamento';

  @override
  String get sharedWelcomeBack => 'Che bello rivederti';

  @override
  String get sharedRestoringYourDataFromThe =>
      'Ripristino dei tuoi dati dal cloud…';

  @override
  String walletMergeConfirmTitle(String source, String target) {
    return 'Unire $source a $target?';
  }

  @override
  String get backupNothingHereYet => 'Ancora niente qui.';

  @override
  String get importAppliedAutomaticallyWhenAFile =>
      'Applicate da sole quando un file ha queste colonne';

  @override
  String get importDateFormat => 'Formato data';

  @override
  String get importChooseOne => 'Scegli';

  @override
  String get importDecimalPoint => 'Separatore decimale';

  @override
  String get importFlipTheSigns => 'Inverti i segni';

  @override
  String get importForExportsThatWriteA =>
      'Per i file che indicano le spese come positive';

  @override
  String get importWhereRowsGoWhenThe =>
      'Dove vanno le righe quando il file non indica un tuo conto';

  @override
  String get importSkipWhatIsAlreadyHere => 'Salta ciò che c’è già';

  @override
  String get importCreateCategoriesTheFileNames =>
      'Crea le categorie indicate nel file';

  @override
  String get importOtherwiseThoseRowsArriveUncategorised =>
      'Altrimenti quelle righe arrivano senza categoria';

  @override
  String get importCategoriesInThisFile => 'Categorie in questo file';

  @override
  String get settingsMadeWithLoveForPersonal =>
      'Fatta con amore per le finanze personali';

  @override
  String get settingsTheAccountant => 'The Accountant';

  @override
  String get settingsDevelopedMaintainedBy => 'Sviluppata e curata da:';

  @override
  String get settingsPrantaDutta => 'Pranta Dutta';

  @override
  String get settingsClose => 'Chiudi';

  @override
  String get settingsGetInTouch => 'Scrivici';

  @override
  String get settingsAsAPremiumMemberYour =>
      'Hai Premium: la tua richiesta avrà la priorità.';

  @override
  String get settingsWhatToInclude => 'Cosa includere';

  @override
  String get settingsNoCurrenciesFound => 'Nessuna valuta trovata';

  @override
  String get settingsExportYourFinancialDataTo =>
      'Esporta i tuoi dati finanziari per analizzarli in altre app o tenerli come backup.';

  @override
  String get settingsDateRange => 'Intervallo di date';

  @override
  String get settingsPremium => 'PREMIUM';

  @override
  String get settingsPdfReports => 'Report PDF';

  @override
  String get settingsGettingStarted => 'Primi passi';

  @override
  String get settingsStillNeedHelp => 'Ti serve ancora aiuto?';

  @override
  String get settingsOurSupportTeamIsHere =>
      'Il nostro team di assistenza è qui per aiutarti';

  @override
  String get settingsAppLocked => 'App bloccata';

  @override
  String get settingsUnlockToAccessTheAccountant =>
      'Sblocca per accedere a The Accountant';

  @override
  String get settingsConfigureWhenAndHowThe =>
      'Scegli quando e come The Accountant deve ricordarti di annotare le spese.';

  @override
  String get settingsYourEmailIsUsedTo =>
      'La tua email serve per accedere e non si può cambiare qui.';

  @override
  String get settingsYourDataIsOnThis =>
      'I tuoi dati sono solo su questo dispositivo';

  @override
  String get settingsUpgradeForCloudSync =>
      'Passa a Premium per la sincronizzazione cloud';

  @override
  String get settingsNoSettingsFound => 'Nessuna impostazione trovata';

  @override
  String get settingsTryADifferentSearchTerm => 'Prova con un’altra parola';

  @override
  String get settingsSyncStatus => 'STATO SINCRONIZZAZIONE';

  @override
  String get settingsSyncNow => 'Sincronizza ora';

  @override
  String get settingsRestoreFromCloud2 => 'Ripristina dal cloud';

  @override
  String get settingsPro => 'PRO';

  @override
  String get settingsNeedsYourConfirmation => 'SERVE LA TUA CONFERMA';

  @override
  String get walletCreateYourFirstAccount => 'Crea il tuo primo conto';

  @override
  String get walletYouNeedAtLeastOne =>
      'Ti serve almeno un conto per iniziare a seguire le tue finanze';

  @override
  String get walletAccountType => 'Tipo di conto';

  @override
  String get walletAccountName => 'Nome del conto';

  @override
  String get walletCreditLimit => 'Limite di credito';

  @override
  String get walletCreditLimitHelp =>
      'Il limite è aumentato? Cambialo qui. Un nuovo limite non è un’entrata.';

  @override
  String get walletAmountOwed => 'Importo dovuto';

  @override
  String get walletAmountOwedHelp =>
      'Quanto devi ora sulla carta. Metti 0 se è tutto pagato.';

  @override
  String get walletCurrentBalance => 'Saldo attuale';

  @override
  String get walletCurrentBalanceHelp =>
      'Ogni modifica viene salvata come correzione del saldo, così lo storico torna sempre.';

  @override
  String walletCardBalanceQuestion(String amount) {
    return 'Cosa sono i $amount su questa carta?';
  }

  @override
  String get walletCardBalanceCreditLeft => 'Credito che mi resta';

  @override
  String get walletCardBalanceOwed => 'Quanto devo';

  @override
  String get walletCardBalanceChoose =>
      'Scegli cosa rappresenta l’importo, così il debito viene calcolato bene.';

  @override
  String get walletBillingCycleDayOptional =>
      'Giorno di chiusura (facoltativo)';

  @override
  String get walletThisWillBeYourDefault =>
      'Questo sarà il tuo conto predefinito';

  @override
  String get walletNothingRecordedAgainstThisAccount =>
      'Ancora nessun movimento su questo conto.';

  @override
  String get walletAddAccount => 'Aggiungi conto';

  @override
  String get walletYourAccounts => 'I tuoi conti';

  @override
  String get walletNoAccountsYet => 'Ancora nessun conto';

  @override
  String get walletOutstanding => 'Da pagare';

  @override
  String get walletAvailable => 'Disponibile';

  @override
  String get walletLimit => 'Limite';

  @override
  String get walletBalance => 'Saldo';

  @override
  String get walletUseThisWalletForNew =>
      'Usa questo portafoglio per i nuovi movimenti';

  @override
  String get walletSelectIcon => 'Scegli l’icona';

  @override
  String get walletSelectColor => 'Scegli il colore';

  @override
  String get txYouNeedAtLeast2 =>
      'Ti servono almeno 2 conti per fare un trasferimento';

  @override
  String get txNoAccountTitle => 'Nessun conto su cui registrarlo';

  @override
  String get txNoAccountBody =>
      'Aggiungi un conto, o riaprine uno chiuso, e potrai compilare questo modulo.';

  @override
  String get txNoAccountAction => 'Gestisci i conti';

  @override
  String get txDeleteTransaction => 'Elimina movimento';

  @override
  String get txAreYouSureYouWant => 'Vuoi davvero eliminare questo movimento?';

  @override
  String get txTransactionType => 'Tipo di movimento';

  @override
  String get txTransferFee => 'Commissione';

  @override
  String get txChargedSeparatelySoTheTransfer =>
      'Addebitata a parte, così il trasferimento resta in pari.';

  @override
  String get txDeductedFrom => 'Prelevata da';

  @override
  String get txNoPaymentMethods => 'Nessun metodo di pagamento';

  @override
  String get txNothingDeletedRecently => 'Niente eliminato di recente';

  @override
  String get txAnythingYouDeleteShowsUp =>
      'Ciò che elimini resta qui per trenta giorni.';

  @override
  String get txNoRulesYet => 'Ancora nessuna regola';

  @override
  String get txClearAll => 'Azzera tutto';

  @override
  String get txApplyFilters => 'Applica filtri';

  @override
  String get txUpcomingOverdue => 'In arrivo e scaduti';

  @override
  String get txnScheduledSection => 'Programmati';

  @override
  String get txnScheduledHint =>
      'Dai tuoi pagamenti ricorrenti, registrati nel giorno previsto';

  @override
  String get txNew => 'Nuovo';

  @override
  String get txLoan => 'Prestito';

  @override
  String get goalStarted => 'Iniziato';

  @override
  String get goalTargetDate => 'Data prevista';

  @override
  String get goalWithADateTheGoal =>
      'Con una data, l’obiettivo calcola quanto mettere da parte ogni giorno.';

  @override
  String get goalCountedTowardThisGoal => 'Contati per questo obiettivo';

  @override
  String get goalGettingThere => 'Come arrivarci';

  @override
  String get goalSetATargetDateAnd =>
      'Imposta una data e saprai quanto mettere da parte.';

  @override
  String get reportSpendingInsights => 'Andamento spese';

  @override
  String get reportNoSpendingDataForThis => 'Nessuna spesa in questo periodo';

  @override
  String get reportNoCategorySpendingData => 'Nessuna spesa per categoria';

  @override
  String get reportNoSpendingDataAvailable => 'Nessun dato sulle spese';

  @override
  String get reportBudgetVsActual => 'Budget e spese reali';

  @override
  String get reportNoActiveBudgets => 'Nessun budget attivo';

  @override
  String get reportCreateABudgetToTrack =>
      'Crea un budget per tenere d’occhio le spese';

  @override
  String get budgetSpendingFasterThanThePeriod =>
      'Stai spendendo più in fretta di quanto passi il periodo.';

  @override
  String get budgetNothingRecordedInThisPeriod =>
      'Niente registrato in questo periodo.';

  @override
  String budgetCardSemantics(String name, String spent, String limit) {
    return '$name, usati $spent di $limit';
  }

  @override
  String budgetAmountLeft(String amount) {
    return 'Restano $amount';
  }

  @override
  String budgetAmountOver(String amount) {
    return '$amount oltre';
  }

  @override
  String budgetDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Restano $days giorni',
      one: 'Resta 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get authPasswordResetSuccessfullyPleaseSign =>
      'Password reimpostata. Ora accedi.';

  @override
  String get authResendCode => 'Invia di nuovo il codice';

  @override
  String get authForgotPassword => 'Password dimenticata?';

  @override
  String get authOrContinueWith => 'Oppure continua con';

  @override
  String get authContinueWithGoogle => 'Continua con Google';

  @override
  String get authContinueWithApple => 'Continua con Apple';

  @override
  String get authSignUp => 'Registrati';

  @override
  String get authPleaseAcceptTheTermsAnd => 'Accetta i termini e le condizioni';

  @override
  String get authPasswordStrength => 'Sicurezza della password';

  @override
  String get authAlreadyHaveAnAccount => 'Hai già un account? ';

  @override
  String get authPersonalInformation => 'Informazioni personali';

  @override
  String get authUpgradeToPremium => 'Passa a Premium';

  @override
  String get authUnlockUnlimitedBudgetsAdvancedAnalytics =>
      'Sblocca budget illimitati, analisi avanzate e altro!';

  @override
  String get authUpgradeNow => 'Passa a Premium ora';

  @override
  String get authPremiumMember => 'Utente Premium';

  @override
  String get authEnjoyingAllPremiumFeatures => 'Hai tutte le funzioni Premium';

  @override
  String get authSaveChanges => 'Salva modifiche';

  @override
  String get authAreYouSureYouWant => 'Vuoi davvero uscire dal tuo account?';

  @override
  String get authChangeProfilePhoto => 'Cambia foto del profilo';

  @override
  String get authTakePhoto => 'Scatta una foto';

  @override
  String get authUseYourCamera => 'Usa la fotocamera';

  @override
  String get authChooseFromGallery => 'Scegli dalla galleria';

  @override
  String get authSelectAnExistingPhoto => 'Scegli una foto che hai già';

  @override
  String get authPhotoSelectedUploadFeatureComing =>
      'Foto selezionata! Presto potrai caricarla.';

  @override
  String get authNameCannotBeEmpty => 'Il nome non può essere vuoto';

  @override
  String get authProfileUpdatedSuccessfully => 'Profilo aggiornato!';

  @override
  String get authTheAccountant => 'The Accountant';

  @override
  String get legalPrivacyTerms => 'Privacy e termini';

  @override
  String get legalReviewTheseBeforeYouContinue =>
      'Leggili prima di continuare.';

  @override
  String get premiumLimitReached => 'Limite raggiunto';

  @override
  String get aiChats => 'Chat';

  @override
  String get aiNewChat => 'Nuova chat';

  @override
  String get aiNoConversationsYet => 'Ancora nessuna conversazione';

  @override
  String get aiStartChattingAndYourThreads =>
      'Inizia a scrivere e troverai qui le tue conversazioni.';

  @override
  String get aiScanAReceipt => 'Scansiona uno scontrino';

  @override
  String get aiReadingYourReceipt => 'Lettura dello scontrino…';

  @override
  String get aiReviewSave => 'Controlla e salva';

  @override
  String get aiWeReadThisFromYour =>
      'Abbiamo letto questi dati dallo scontrino: controllali e correggi ciò che serve prima di salvare.';

  @override
  String get dashErrorLoadingFinancialData =>
      'Errore nel caricamento dei dati finanziari';

  @override
  String get dashNoSpendingDataYet => 'Ancora nessuna spesa';

  @override
  String get dashManage => 'Gestisci';

  @override
  String get dashAvailable => 'Disponibile: ****';

  @override
  String get onboardWelcome => 'Ciao!';

  @override
  String get onboardSelectYourDefaultCurrency =>
      'Scegli la tua valuta predefinita';

  @override
  String get onboardLoadingCurrencies => 'Caricamento valute...';

  @override
  String get onboardSetUpYourPrimaryWallet =>
      'Imposta il tuo portafoglio principale';

  @override
  String get onboardInitialBalanceOptional => 'Saldo iniziale (facoltativo)';

  @override
  String get onboardYourAccountIsReadyTo => 'Il tuo conto è pronto';

  @override
  String get onboardTipYouCanAddMore =>
      'Consiglio: puoi aggiungere altri conti in valute diverse quando vuoi, dalla sezione Portafogli.';

  @override
  String get creditSettled => 'Saldato';

  @override
  String get creditOverdue => 'Scaduto';

  @override
  String creditTabCredit(int count) {
    return 'Prestati ($count)';
  }

  @override
  String creditTabDebt(int count) {
    return 'Ricevuti ($count)';
  }

  @override
  String get creditNetOutstanding => 'Saldo tra crediti e debiti';

  @override
  String get creditAllSettled => 'Tutto saldato';

  @override
  String get creditOthersOweYou => 'Ti devono';

  @override
  String get creditYouOweOthers => 'Devi ad altri';

  @override
  String creditOverdueCount(int count) {
    return '$count scaduti';
  }

  @override
  String get creditEmptyAll => 'Nessun prestito dato o ricevuto';

  @override
  String get creditEmptyLent => 'Nessun denaro prestato';

  @override
  String get creditEmptyBorrowed => 'Nessun prestito ricevuto';

  @override
  String get creditEmptyAllSettled => 'È tutto saldato.';

  @override
  String get creditEmptyHint =>
      'Aggiungi il denaro che hai prestato o ricevuto in prestito, per sapere sempre chi deve a chi.';

  @override
  String get creditShowAll => 'Mostra tutti';

  @override
  String get creditShowUnpaid => 'Solo quelli da saldare';

  @override
  String get creditMoneyLent => 'Denaro prestato';

  @override
  String get creditMoneyBorrowed => 'Denaro ricevuto in prestito';

  @override
  String get creditTheyOweYou => 'Ti devono';

  @override
  String get creditYouOwe => 'Devi';

  @override
  String get creditMarkCollected => 'Segna restituito';

  @override
  String creditPaidOf(String paid, String total) {
    return 'Pagati $paid di $total';
  }

  @override
  String get creditRecord => 'Registra';

  @override
  String get subRecurring => 'Ricorrente';

  @override
  String get subPaused => 'In pausa';

  @override
  String get subAsksFirst => 'Chiede prima';

  @override
  String get subFrequency => 'Frequenza';

  @override
  String get notifMarkAllRead => 'Segna tutte come lette';

  @override
  String get notifTryAgain => 'Riprova';

  @override
  String get notifStayOnTopOfYour => 'Tieni d’occhio il tuo denaro';

  @override
  String get notifNoNotificationsYet => 'Ancora nessuna notifica';

  @override
  String get notifWhenYouReceiveNotificationsThey =>
      'Quando riceverai delle notifiche, le troverai qui.';

  @override
  String get startupNothingHasBeenChangedOr =>
      'Niente è stato modificato o eliminato.';

  @override
  String get sharedIncludeCryptoCurrencies => 'Includi le criptovalute';

  @override
  String get sharedTotalBalance => 'Saldo totale';

  @override
  String get heatmapTitle => 'Ritmo giornaliero';

  @override
  String get heatmapSpentMore => 'Più spese';

  @override
  String get heatmapEarnedMore => 'Più entrate';

  @override
  String amountsLeftOutNoRate(int count, String currency) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count movimenti non sono mostrati: manca il tasso di cambio tra le valute dei loro conti e $currency',
      one:
          'Un movimento non è mostrato: manca il tasso di cambio tra la valuta del suo conto e $currency',
    );
    return '$_temp0.';
  }

  @override
  String get heatmapNothingYet => 'Ancora niente registrato in questo periodo.';

  @override
  String get heatmapNetForRange => 'Netto del periodo';

  @override
  String get layoutTitle => 'Schermata iniziale';

  @override
  String get layoutSubtitle =>
      'Riordina la schermata iniziale o nascondi ciò che non usi';

  @override
  String get layoutExplain =>
      'Trascina per riordinare. Ciò che disattivi mantiene il suo posto, così quando lo riattivi torna dov’era.';

  @override
  String get layoutReset => 'Ripristina l’ordine predefinito';

  @override
  String get layoutAllHidden =>
      'Tutte le sezioni sono nascoste. La schermata iniziale sarà vuota.';

  @override
  String get layoutSectionGreeting => 'Saluto';

  @override
  String get layoutSectionAccounts => 'Conti';

  @override
  String get layoutSectionQuickStats => 'Entrate e spese';

  @override
  String get layoutSectionQuickLinks => 'Scorciatoie';

  @override
  String get layoutSectionSpendingChart => 'Panoramica spese';

  @override
  String get layoutSectionRecent => 'Movimenti recenti';

  @override
  String get layoutSectionBudgets => 'Andamento budget';

  @override
  String get layoutSectionGoals => 'Obiettivi in evidenza';

  @override
  String get shortcutAddExpense => 'Aggiungi spesa';

  @override
  String get shortcutAddIncome => 'Aggiungi entrata';

  @override
  String get shortcutScanReceipt => 'Scansiona scontrino';

  @override
  String get shortcutTransactions => 'Movimenti';

  @override
  String get backupBusySyncing =>
      'Sincronizzazione in corso. Aspetta che finisca prima di ripristinare.';

  @override
  String get appearanceTitle => 'Aspetto';

  @override
  String get themeSunriseLight => 'Alba chiaro';

  @override
  String get themeSunriseDark => 'Alba scuro';

  @override
  String get themeUnlockAll => 'Sblocca tutti i temi';

  @override
  String get themeAccentSunrise => 'Alba';

  @override
  String get themeAccentSapphire => 'Zaffiro';

  @override
  String get themeAccentEmerald => 'Smeraldo';

  @override
  String get themeAccentRuby => 'Rubino';

  @override
  String get themeAccentAmethyst => 'Ametista';

  @override
  String get themeAccentGraphite => 'Grafite';

  @override
  String themeAppearanceValue(String accent, String mode) {
    return '$accent $mode';
  }

  @override
  String get navToday => 'Oggi';

  @override
  String get navAdd => 'Aggiungi';

  @override
  String get navStats => 'Analisi';

  @override
  String get navMore => 'Altro';

  @override
  String get walkthroughAddTitle => 'Aggiungi in pochi secondi';

  @override
  String get walkthroughAddBody =>
      'Tocca Aggiungi per registrare una spesa, un’entrata o un trasferimento.';

  @override
  String get walkthroughStatsTitle => 'Guarda dove vanno i soldi';

  @override
  String get walkthroughStatsBody =>
      'Grafici per settimana, mese e anno, divisi per categoria.';

  @override
  String get walkthroughMoreTitle => 'Il resto è in Altro';

  @override
  String get walkthroughMoreBody =>
      'Budget, obiettivi, prestiti, abbonamenti, il coach del denaro e le impostazioni. È tutto pronto!';

  @override
  String get walkthroughBalanceTitle => 'Patrimonio e portafogli';

  @override
  String get walkthroughBalanceBody =>
      'Tocca la scheda per il quadro completo, o Portafogli per vedere ogni conto e il suo saldo.';

  @override
  String get txTransfer => 'Trasferimento';

  @override
  String get txUncategorized => 'Senza categoria';

  @override
  String todayGoodMorning(String name) {
    return 'Buongiorno, $name';
  }

  @override
  String todayGoodAfternoon(String name) {
    return 'Buon pomeriggio, $name';
  }

  @override
  String todayGoodEvening(String name) {
    return 'Buonasera, $name';
  }

  @override
  String get todayGoodMorningPlain => 'Buongiorno';

  @override
  String get todayGoodAfternoonPlain => 'Buon pomeriggio';

  @override
  String get todayGoodEveningPlain => 'Buonasera';

  @override
  String get todayNetWorth => 'Patrimonio';

  @override
  String todayThisMonthDelta(String amount) {
    return '$amount questo mese';
  }

  @override
  String get todayEarned => 'Entrate';

  @override
  String get todaySpent => 'Spese';

  @override
  String get todayTitle => 'Oggi';

  @override
  String get todayRecent => 'Recenti';

  @override
  String get todayAllActivity => 'Tutti i movimenti';

  @override
  String get todayNothingYet => 'Ancora niente per oggi';

  @override
  String get todayNothingYetBody => 'Tocca Aggiungi per registrare il primo.';

  @override
  String get todayCoachTitle => 'Chiedi al coach del denaro';

  @override
  String get todayCoachBody => 'Risposte e consigli basati sulle tue spese';

  @override
  String get todayNotifications => 'Notifiche';

  @override
  String get todayWithinBudget => 'Nel budget';

  @override
  String get todayOverBudget => 'Oltre il budget';

  @override
  String get todayNetCredit => 'Credito netto';

  @override
  String get todayNetDebt => 'Debito netto';

  @override
  String get todayMonthly => 'Al mese';

  @override
  String get walletsTitle => 'Portafogli';

  @override
  String get walletsAddHint => 'Aggiungi banca, contanti, risparmi…';

  @override
  String get walletsPlanning => 'Pianificazione';

  @override
  String get walletsUpcoming => 'In arrivo';

  @override
  String walletsUpcomingSub(int count, String amount) {
    return '$count in scadenza · $amount';
  }

  @override
  String get walletsUpcomingNone => 'Niente in scadenza a breve';

  @override
  String get walletsLendBorrow => 'Prestiti e debiti';

  @override
  String get splitTitle => 'Dividi una spesa';

  @override
  String get splitSubtitle =>
      'Dividi una spesa con gli amici: quello che ti devono va in Prestiti e debiti';

  @override
  String get splitWhatFor => 'Per cosa era';

  @override
  String get splitTotal => 'Totale';

  @override
  String get splitPeople => 'Persone';

  @override
  String get splitYou => 'Tu';

  @override
  String get splitIncludeMe => 'C’è anche la mia parte';

  @override
  String get splitIncludeMeSub => 'Disattiva se hai pagato solo per gli altri';

  @override
  String get splitAddPerson => 'Aggiungi una persona';

  @override
  String get splitPersonName => 'Nome';

  @override
  String get splitKnownPeople => 'Da Prestiti e debiti';

  @override
  String get splitRemove => 'Rimuovi';

  @override
  String get splitPaidBy => 'Pagato da';

  @override
  String get splitHow => 'Come dividere';

  @override
  String get splitEqual => 'Parti uguali';

  @override
  String get splitExact => 'Importi';

  @override
  String get splitPercent => 'Percentuale';

  @override
  String get splitShares => 'Quote';

  @override
  String get splitYourShare => 'La tua parte';

  @override
  String get splitOwesYou => 'Ti deve';

  @override
  String splitYouOwe(String name) {
    return 'Devi a $name';
  }

  @override
  String get splitPaidTheBill => 'Ha pagato tutto';

  @override
  String splitSettlesWith(String name) {
    return 'Regola i conti con $name';
  }

  @override
  String splitSummaryIPaid(String total, String owed) {
    return '$total dal tuo conto; ti devono $owed';
  }

  @override
  String splitSummaryTheyPaid(String name, String amount) {
    return 'Per ora non esce niente dal tuo conto; devi $amount a $name';
  }

  @override
  String get splitPercentLabel => 'Percentuale della spesa';

  @override
  String get splitSave => 'Dividi';

  @override
  String get splitSaved => 'Divisione registrata';

  @override
  String get splitNeedCategory => 'Prima scegli una categoria.';

  @override
  String get splitThisBill => 'Dividi questa spesa';

  @override
  String get splitThisBillSub =>
      'Con gli amici: quello che ti devono va in Prestiti e debiti';

  @override
  String get splitPartOf => 'Spesa divisa';

  @override
  String walletsOwedToYou(String amount) {
    return 'Ti devono $amount';
  }

  @override
  String walletsYouOwe(String amount) {
    return 'Devi $amount';
  }

  @override
  String get walletsAllSettled => 'Tutto saldato';

  @override
  String get walletsGoals => 'Obiettivi';

  @override
  String walletsGoalsSub(int count) {
    return '$count attivi';
  }

  @override
  String get walletsBudgets => 'Budget';

  @override
  String get walletsSubscriptions => 'Abbonamenti';

  @override
  String get walletsTransfer => 'Trasferisci tra portafogli';

  @override
  String get walletsArchived => 'Archiviati';

  @override
  String walletsDeleteMessage(String name) {
    return 'Eliminare “$name”? Verranno eliminati anche tutti i movimenti di questo conto.';
  }

  @override
  String walletsDeleted(String name) {
    return '$name eliminato';
  }

  @override
  String walletsSetDefaultDone(String name) {
    return '$name ora è il tuo conto predefinito';
  }

  @override
  String get walletsCreateFailed => 'Impossibile creare il conto. Riprova.';

  @override
  String get walletsEmptyBody => 'Crea il tuo primo conto per iniziare.';

  @override
  String get walletsTypeBank => 'Conto bancario';

  @override
  String get walletsTypeCard => 'Carta di credito';

  @override
  String get walletsTypeCash => 'Contanti';

  @override
  String get walletsTypeOther => 'Conto';

  @override
  String get moreTitle => 'Altro';

  @override
  String get moreGoPremium => 'Passa a Premium';

  @override
  String get moreGoPremiumBody => 'Assistente AI, sincronizzazione cloud, temi';

  @override
  String get moreUnlock => 'Sblocca';

  @override
  String get morePremiumActive => 'Premium è attivo';

  @override
  String get sectionPreferences => 'PREFERENZE';

  @override
  String get sectionTools => 'STRUMENTI';

  @override
  String get moreAiAssistant => 'Assistente AI';

  @override
  String get moreAiAssistantSub => 'Fai domande sul tuo denaro';

  @override
  String get moreSignOutConfirm =>
      'Uscire dal tuo account su questo dispositivo?';

  @override
  String get moreSignOutFailed => 'Impossibile uscire. Riprova.';

  @override
  String get moreDeviceOnlyBody =>
      'Gli account gratuiti non vengono salvati nel cloud: se reinstalli l’app o cambi telefono puoi perdere i dati. Passa a Premium per la sincronizzazione cloud, oppure esporta spesso un backup.';

  @override
  String get moreUpgradeToPremium => 'Passa a Premium';

  @override
  String get moreUser => 'Tu';

  @override
  String get statsTitle => 'Analisi';

  @override
  String get statsWeek => 'Settimana';

  @override
  String get statsMonth => 'Mese';

  @override
  String get statsYear => 'Anno';

  @override
  String get statsSpending => 'Spese';

  @override
  String get statsIncome => 'Entrate';

  @override
  String get statsCategories => 'Categorie';

  @override
  String get statsSpent => 'Spese';

  @override
  String get statsEarned => 'Entrate';

  @override
  String get statsNet => 'Netto';

  @override
  String get statsThisMonth => 'Questo mese';

  @override
  String statsVsLastMonth(String change) {
    return '$change rispetto al mese scorso';
  }

  @override
  String get statsInsightsSub => 'Riepilogo del mese, tendenze e consigli';

  @override
  String get statsAskCoach => 'Chiedi al coach AI';

  @override
  String statsOverBy(String amount) {
    return 'Oltre di $amount';
  }

  @override
  String statsRemaining(String percent) {
    return 'Resta il $percent%';
  }

  @override
  String get activityAll => 'Tutti';

  @override
  String get activitySpent => 'Spese';

  @override
  String get activityEarned => 'Entrate';

  @override
  String get activityTransfers => 'Trasferimenti';

  @override
  String activitySoFar(String month) {
    return '$month finora';
  }

  @override
  String activityNet(String amount) {
    return '$amount netti';
  }

  @override
  String activitySearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati in tutti i mesi',
      one: '1 risultato in tutti i mesi',
    );
    return '$_temp0';
  }

  @override
  String get statsPeriodLast7Days => 'Ultimi 7 giorni';

  @override
  String get statsPeriodThisMonth => 'Questo mese';

  @override
  String get statsPeriodThisYear => 'Quest’anno';

  @override
  String statsCategoryCount(String period, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti',
      one: '1 movimento',
    );
    return '$period · $_temp0';
  }

  @override
  String activitySearchNothingTitle(String query) {
    return 'Nessun risultato per “$query”';
  }

  @override
  String get activitySearchNothingBody =>
      'Abbiamo cercato in tutti i mesi. Prova con meno parole, un’altra grafia o togli un filtro.';

  @override
  String get activityIn => 'Entrate';

  @override
  String get activityOut => 'Uscite';

  @override
  String get activityToday => 'Oggi';

  @override
  String get activityYesterday => 'Ieri';

  @override
  String get activityTomorrow => 'Domani';

  @override
  String get activityEmptyFutureTitle => 'Nessun movimento previsto';

  @override
  String activityEmptyFutureBody(String month) {
    return 'Aggiungi i pagamenti futuri di $month';
  }

  @override
  String get activityEmptyNowTitle => 'Ancora nessun movimento';

  @override
  String get activityEmptyNowBody =>
      'Inizia ad annotare le spese di questo mese';

  @override
  String get activityEmptyPastTitle => 'Nessun movimento trovato';

  @override
  String activityEmptyPastBody(String month) {
    return 'Niente registrato per $month';
  }

  @override
  String activityDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti eliminati',
      one: '1 movimento eliminato',
    );
    return '$_temp0';
  }

  @override
  String activityMovedToCategory(int count, String name) {
    return 'Spostati in $name: $count';
  }

  @override
  String get activityMixedCurrencies =>
      'Questi movimenti sono in valute diverse, quindi non c’è un unico conto in cui spostarli tutti. Selezionane di una sola valuta.';

  @override
  String activityMovedPartial(int count) {
    return 'Spostati: $count. I trasferimenti sono rimasti dov’erano';
  }

  @override
  String activityMoved(int count) {
    return 'Spostati in un altro conto: $count';
  }

  @override
  String activityRedated(int count) {
    return 'Data cambiata: $count';
  }

  @override
  String get activityNothingToPay => 'Non c’era niente da pagare';

  @override
  String activityMarkedPaid(int count) {
    return 'Segnati come pagati: $count';
  }

  @override
  String activityCopiedPartial(int count) {
    return 'Copiati: $count. I trasferimenti non si possono copiare da soli';
  }

  @override
  String activityCopied(int count) {
    return 'Copiati: $count';
  }

  @override
  String get activityDeleteOneBody =>
      'Verrà rimosso dai tuoi movimenti e il saldo verrà ricalcolato.';

  @override
  String get activitySearch => 'Cerca';

  @override
  String get addNewExpense => 'Nuova spesa';

  @override
  String get addNewIncome => 'Nuova entrata';

  @override
  String get addNewTransfer => 'Nuovo trasferimento';

  @override
  String get addEditTitle => 'Modifica movimento';

  @override
  String get addAmount => 'Importo';

  @override
  String get addCategory => 'Categoria';

  @override
  String get addMore => 'Altro';

  @override
  String get addWallet => 'Portafoglio';

  @override
  String addChangeDate(String date) {
    return 'Cambia data, $date';
  }

  @override
  String addChangeTime(String time) {
    return 'Cambia ora, $time';
  }

  @override
  String get addSwapAccounts => 'Inverti i due conti';

  @override
  String get notifCheckTitle => 'Controlla le notifiche';

  @override
  String get notifAllowed => 'Le notifiche sono consentite';

  @override
  String get notifAllowedHint =>
      'I promemoria possono arrivare su questo telefono';

  @override
  String get notifBlocked => 'Le notifiche sono disattivate';

  @override
  String get notifBlockedHint =>
      'Tocca per consentirle, altrimenti non riceverai niente';

  @override
  String get notifSendTest => 'Invia una notifica di prova';

  @override
  String get notifSendTestHint => 'Parte dal nostro server, come i promemoria';

  @override
  String get notifSending => 'Invio…';

  @override
  String get notifTestSent =>
      'Inviata. Dovrebbe comparire tra pochi secondi, anche nelle tue notifiche in app.';

  @override
  String notifTestFailed(String reason) {
    return 'Invio non riuscito: $reason';
  }

  @override
  String get notifTestOffline => 'nessuna connessione al server';

  @override
  String get notifDailyPrimerBody =>
      'The Accountant ti manderà ogni giorno un piccolo promemoria per annotare le spese, all’ora che scegli. Serve il permesso di mostrare le notifiche.';

  @override
  String get notifPrimerShow => 'Mostrare i promemoria';

  @override
  String get notifPrimerTime => 'Arrivare all’ora che scegli';

  @override
  String get notifPrimerOff => 'Puoi disattivarli quando vuoi';

  @override
  String get notifPrimerAllow => 'Consenti';

  @override
  String get cardBillsTitle => 'Estratti conto carte';

  @override
  String get cardBillsSubtitle =>
      'Estratti conto delle carte di credito, scadenze e promemoria';

  @override
  String get cardBillsEmptyTitle => 'Ancora nessuna carta di credito';

  @override
  String get cardBillsEmptyBody =>
      'Aggiungi un conto di tipo Carta di credito, imposta il giorno di chiusura e quello di scadenza, e qui troverai i suoi estratti conto.';

  @override
  String get cardBillsAddCard => 'Aggiungi una carta';

  @override
  String get cardStatementDay => 'Giorno di chiusura';

  @override
  String get cardStatementDayHint =>
      'Il giorno del mese in cui viene emesso l’estratto conto. Include tutto fino alla fine di quel giorno.';

  @override
  String get cardDueDay => 'Giorno di scadenza';

  @override
  String get cardDueDayHint =>
      'L’ultimo giorno per pagare: la prima volta che quel giorno arriva dopo la chiusura.';

  @override
  String get cardRemindTitle => 'Avvisami';

  @override
  String get cardRemindHint =>
      'Prima della scadenza, se resta qualcosa da pagare. Arriva verso le 9.';

  @override
  String get cardRemindOff => 'No';

  @override
  String cardRemindDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni prima',
      one: 'Il giorno prima',
    );
    return '$_temp0';
  }

  @override
  String get cardNotSet => 'Non impostato';

  @override
  String cardDayOfMonth(int day) {
    return 'Giorno $day';
  }

  @override
  String get cardSetUpBody =>
      'Imposta il giorno di chiusura e quello di scadenza per vedere gli estratti conto di questa carta e ricevere un avviso prima che scadano.';

  @override
  String get cardSetUp => 'Imposta le date';

  @override
  String cardDueBy(String date) {
    return 'Da pagare entro il $date';
  }

  @override
  String get cardLeftToPay => 'Resta da pagare';

  @override
  String cardStatementClosed(String date) {
    return 'Estratto conto del $date';
  }

  @override
  String get cardPaidSince => 'Pagato da allora';

  @override
  String cardThisCycle(String date) {
    return 'Speso da allora, prossima chiusura $date';
  }

  @override
  String cardPaymentTitle(String card) {
    return 'Pagamento estratto conto $card';
  }

  @override
  String get cardEdit => 'Modifica carta';

  @override
  String get cardEarlierStatements => 'ESTRATTI CONTO PRECEDENTI';

  @override
  String get cardPaidShort => 'pagato';

  @override
  String cardUnpaidShort(String amount) {
    return '$amount da pagare';
  }

  @override
  String get cardStatusNotSetUp => 'Date non impostate';

  @override
  String get cardStatusNothingDue => 'Niente da pagare';

  @override
  String get cardStatusPaid => 'Pagato';

  @override
  String cardStatusDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Scade tra $days giorni',
      one: 'Scade domani',
    );
    return '$_temp0';
  }

  @override
  String get cardStatusDueToday => 'Scade oggi';

  @override
  String get cardStatusOverdue => 'Scaduto';

  @override
  String cardPaidOf(String paid, String owed) {
    return 'Pagati $paid di $owed';
  }

  @override
  String get cardPayBill => 'Paga';

  @override
  String cardPayTitle(String card) {
    return 'Paga $card';
  }

  @override
  String get cardPayHint =>
      'Paga tutto o solo una parte. Ciò che paghi viene scalato da questo estratto conto, il resto rimane da pagare.';

  @override
  String cardPayFull(String amount) {
    return 'Paga tutto, $amount';
  }

  @override
  String get cardPayFullHint => 'Tutto ciò che resta su questo estratto conto';

  @override
  String get cardPayOther => 'Paga un altro importo';

  @override
  String get cardPayOtherHint => 'Una parte, o più del dovuto';

  @override
  String get addNoteHint => 'Aggiungi una nota';

  @override
  String get addRepeatMonthly => 'Ripeti ogni mese';

  @override
  String get addMoreOptions => 'Altre opzioni';

  @override
  String get addMoreOptionsHint =>
      'Ripetizione, prestito, divisione, metodo di pagamento, budget, obiettivo';

  @override
  String get addForeign => 'Altra valuta';

  @override
  String get addForeignHint =>
      'Denaro ricevuto o pagato in dollari o in un’altra valuta';

  @override
  String get addForeignIntro =>
      'L’importo qui sopra è quello arrivato su questo conto. Inserisci quanto era nell’altra valuta.';

  @override
  String get addForeignCurrency => 'Valuta';

  @override
  String addForeignAmount(String currency) {
    return 'Importo in $currency';
  }

  @override
  String get addForeignFee => 'Commissione addebitata a parte';

  @override
  String get addForeignFeeHelp =>
      'Lascia vuoto se non c’era, o se è stata trattenuta prima che il denaro arrivasse.';

  @override
  String get addForeignFeeAccount => 'Commissione addebitata su';

  @override
  String get addForeignRemove => 'Rimuovi';

  @override
  String get txnConversion => 'Conversione';

  @override
  String txnRateLine(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String txnFeeLine(String amount) {
    return 'commissione $amount';
  }

  @override
  String get addScanReceipt => 'Scansiona scontrino';

  @override
  String get addDelete => 'Elimina movimento';

  @override
  String get addTypeExpense => 'Spesa';

  @override
  String get addTypeIncome => 'Entrata';

  @override
  String get addTypeTransfer => 'Trasferimento';

  @override
  String get gatePremium => 'Premium';

  @override
  String get gateUnlock => 'Sblocca con Premium';

  @override
  String get gateFootnote =>
      'A vita o in abbonamento · Ripristinabile quando vuoi';

  @override
  String get aiCoachTitle => 'Ecco il tuo coach del denaro';

  @override
  String get aiCoachBody =>
      'Chiedi con parole tue. Ricevi risposte, consigli e piani basati sulle tue spese.';

  @override
  String get aiAssistantTitle => 'Assistente AI';

  @override
  String get aiAskAnything => 'Chiedi del tuo denaro…';

  @override
  String get aiSend => 'Invia';

  @override
  String get aiCopy => 'Copia';

  @override
  String get aiCopied => 'Copiato';

  @override
  String get aiRetry => 'Riprova';

  @override
  String get aiDismiss => 'Ignora';

  @override
  String get aiTyping => 'Il coach sta scrivendo';

  @override
  String aiStarterCategory(String category) {
    return 'Dove sono finiti i soldi di $category?';
  }

  @override
  String get aiStarterBudgets => 'Sto rispettando i miei budget?';

  @override
  String get aiStarterUpcoming => 'Quali scadenze ho in arrivo?';

  @override
  String get aiStarterAnalyze => 'Analizza le mie spese recenti';

  @override
  String get aiStarterBudgetTips =>
      'Dammi consigli per gestire meglio il budget';

  @override
  String get aiStarterSave => 'Come posso risparmiare di più?';

  @override
  String aiDeleteChatBody(String title) {
    return '“$title” verrà eliminata per sempre.';
  }

  @override
  String get aiJustNow => 'Adesso';

  @override
  String get aiErrorTitle => 'Il coach non è riuscito a rispondere';

  @override
  String get paywallActiveTagline => 'Grazie per il tuo sostegno!';

  @override
  String get paywallProcessing => 'Un momento…';

  @override
  String paywallTriggered(String feature) {
    return '$feature è una funzione Premium';
  }

  @override
  String paywallDaysRemaining(int days) {
    return 'Giorni rimanenti: $days';
  }

  @override
  String get paywallFeatSync => 'Sincronizzazione cloud';

  @override
  String get paywallFeatSyncSub => 'Tutti i dispositivi';

  @override
  String get paywallFeatAi => 'Assistente AI';

  @override
  String get paywallFeatAiSub => 'Illimitato, senza annunci';

  @override
  String get paywallFeatOcr => 'Scansione scontrini';

  @override
  String get paywallFeatOcrSub => 'OCR con AI';

  @override
  String get paywallFeatInsights => 'Andamento spese';

  @override
  String get paywallFeatInsightsSub => 'Tendenze mensili';

  @override
  String get paywallFeatThemes => '5 temi';

  @override
  String get paywallFeatThemesSub => 'Esclusivi';

  @override
  String get paywallFeatPdf => 'Report PDF';

  @override
  String get paywallFeatPdfSub => 'CSV resta gratis';

  @override
  String get paywallFeatUnlimited => 'Senza limiti';

  @override
  String get paywallFeatUnlimitedSub => 'Portafogli, budget';

  @override
  String get paywallFeatSupport => 'Aiuto prioritario';

  @override
  String get paywallFeatSupportSub => 'Risposte più rapide';

  @override
  String get paywallPerMonth => '/mese';

  @override
  String get paywallPerYear => '/anno';

  @override
  String get paywallOnce => 'una volta';

  @override
  String get paywallMonthlyDesc => 'Addebito mensile';

  @override
  String get paywallYearlyDesc => 'Addebito annuale';

  @override
  String paywallTrial(String trial, String rest) {
    return '$trial gratis, poi $rest';
  }

  @override
  String get paywallCtaLifetime => 'Ottieni l’accesso a vita';

  @override
  String get paywallCtaYearly => 'Inizia il piano annuale';

  @override
  String get paywallCtaMonthly => 'Inizia il piano mensile';

  @override
  String get paywallFootLifetime => 'Acquisto unico · Nessun abbonamento';

  @override
  String get paywallFootSubscription =>
      'Rinnovo automatico · Disdici quando vuoi dallo store';

  @override
  String get paywallTerms =>
      'Gli abbonamenti vengono addebitati sul tuo account App Store o Google Play e si rinnovano automaticamente, salvo disdetta almeno 24 ore prima della fine del periodo in corso.';

  @override
  String get paywallIapUnavailable =>
      'Gli acquisti in-app non sono disponibili su questo dispositivo. Verifica che Google Play Services sia installato e che l’app provenga dal Play Store.';

  @override
  String get paywallLoadingPlans => 'Caricamento dei piani…';

  @override
  String get paywallPlansFailed =>
      'Impossibile caricare i piani. Controlla la connessione e riprova.';

  @override
  String get paywallTryAgain => 'Riprova';

  @override
  String get paywallRestored => 'Acquisti ripristinati';

  @override
  String get paywallPurchased => 'Ora hai Premium!';

  @override
  String get paywallLifetimeNever => 'L’accesso a vita non scade mai';

  @override
  String get helpSearchQuestions => 'Cerca tra le domande';

  @override
  String get helpStepWallets => 'Aggiungi i portafogli';

  @override
  String get helpStepCategories => 'Scegli le categorie';

  @override
  String get helpStepTrack => 'Annota ogni giorno';

  @override
  String get splashTagline => 'I tuoi soldi, più chiari.';

  @override
  String get introStep1 => 'Contiamo le monetine…';

  @override
  String get introStep2 => 'Svegliamo i portafogli…';

  @override
  String get introStep3 => 'Lucidiamo i grafici…';

  @override
  String get introStep4 => 'Ci siamo quasi…';

  @override
  String get introTipLabel => 'Consiglio';

  @override
  String get introTip1 =>
      'Paga prima te: metti da parte i risparmi il giorno in cui arriva lo stipendio.';

  @override
  String get introTip2 =>
      'Le piccole spese giornaliere si sommano. Annotarle è già metà del lavoro.';

  @override
  String get introTip3 =>
      'Un fondo di emergenza di 3 mesi trasforma gli imprevisti in semplici seccature.';

  @override
  String get introTip4 =>
      'Rivedi gli abbonamenti ogni mese: disdici quelli che non hai usato.';

  @override
  String get introTip5 => 'Dai un compito a ogni euro prima che inizi il mese.';

  @override
  String get introTip6 => 'Aspetta 24 ore prima di ogni acquisto non previsto.';

  @override
  String get introTip7 =>
      'Un budget non è un limite: è il permesso di spendere per ciò che conta.';

  @override
  String get introTip8 =>
      'Festeggia i piccoli traguardi: ogni obiettivo inizia dal primo versamento.';

  @override
  String get adConfirmTitleAiCall => 'Ottieni un’altra richiesta AI';

  @override
  String get adConfirmTitleTheme => 'Prova i temi Premium per 24 ore';

  @override
  String get adConfirmTitlePdf => 'Esporta un report PDF';

  @override
  String get adConfirmBodyAiCall =>
      'Hai usato le richieste AI gratuite di questo mese. Guarda un breve annuncio e ne ottieni un’altra.';

  @override
  String get adConfirmBodyTheme =>
      'Guarda un breve annuncio e tutti i temi Premium sono tuoi per le prossime 24 ore.';

  @override
  String get adConfirmBodyPdf =>
      'Guarda un breve annuncio per esportare un report PDF.';

  @override
  String get adConfirmWarning => 'Stai per guardare un annuncio. Continuare?';

  @override
  String adConfirmLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count annunci disponibili questo mese',
      one: 'Ancora 1 annuncio disponibile questo mese',
    );
    return '$_temp0';
  }

  @override
  String get adPremiumPitch =>
      'Con Premium hai AI illimitata, tutti i temi e i report PDF, senza nessun annuncio.';

  @override
  String get adWatch => 'Guarda l’annuncio';

  @override
  String get adGetPremium => 'Passa a Premium';

  @override
  String get adNotNow => 'Non ora';

  @override
  String get adLoading => 'Caricamento dell’annuncio…';

  @override
  String get adVerifying => 'Conferma del tuo premio…';

  @override
  String get adUnavailable =>
      'Nessun annuncio disponibile al momento. Riprova tra un po’.';

  @override
  String get adSkipped =>
      'L’annuncio è stato chiuso prima della fine, quindi non è stato sbloccato niente.';

  @override
  String get adRewardAiCall => 'Fatto! Hai un’altra richiesta AI.';

  @override
  String get adRewardTheme => 'Temi Premium sbloccati per 24 ore.';

  @override
  String get adRewardPdf => 'Un’esportazione PDF sbloccata.';

  @override
  String get adMonthlyCapReached =>
      'Per questo mese gli annunci sono finiti. Le richieste gratuite tornano il giorno 1, oppure passa a Premium per averle illimitate.';

  @override
  String get adRewardPending =>
      'Grazie! Il tuo premio arriverà tra un momento.';

  @override
  String aiQuotaLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count richieste AI gratuite rimaste questo mese',
      one: '1 richiesta AI gratuita rimasta questo mese',
      zero: 'Nessuna richiesta AI gratuita rimasta questo mese',
    );
    return '$_temp0';
  }

  @override
  String get aiQuotaPremiumUnlimited => 'Premium: illimitate';

  @override
  String get aiToolSearching => 'Cerco tra i tuoi movimenti…';

  @override
  String get aiToolSummarizing => 'Faccio i conti…';

  @override
  String get aiToolAccounts => 'Controllo i tuoi conti…';

  @override
  String get aiToolCategories => 'Guardo le tue categorie…';

  @override
  String get aiToolCards => 'Controllo gli estratti conto…';

  @override
  String get aiToolPlans => 'Controllo rate e risparmi…';

  @override
  String get aiToolSaving => 'Salvo…';

  @override
  String get aiActionAddTitle => 'Aggiungere questo movimento?';

  @override
  String get aiActionUpdateTitle => 'Modificare questo movimento?';

  @override
  String get aiActionDeleteTitle => 'Eliminare questo movimento?';

  @override
  String get aiActionPayCardTitle => 'Paga un estratto conto';

  @override
  String get aiActionCardSettingsTitle => 'Cambia le date della carta';

  @override
  String get aiActionCreatePlanTitle => 'Inizia un piano';

  @override
  String get aiActionPayPlanTitle => 'Registra il pagamento di un piano';

  @override
  String get aiActionClosePlanTitle => 'Chiudi un piano in anticipo';

  @override
  String get aiActionUpdatePlanTitle => 'Modifica un piano';

  @override
  String get aiActionCreateInvestmentTitle => 'Aggiungi un investimento';

  @override
  String get aiActionTradeInvestmentTitle => 'Registra un’operazione';

  @override
  String get aiActionUpdateInvestmentTitle => 'Aggiorna un prezzo';

  @override
  String get aiActionConfirm => 'Conferma';

  @override
  String get aiActionClosePlan => 'Chiudi';

  @override
  String get aiActionFrom => 'Da';

  @override
  String get aiActionTo => 'A';

  @override
  String get aiActionBill => 'Dovuto';

  @override
  String get aiActionLeftAfter => 'Resta dopo';

  @override
  String get aiActionRemindDays => 'Avviso, giorni prima';

  @override
  String get aiActionPay => 'Paga';

  @override
  String get plansTitle => 'Rate, prestiti e risparmi';

  @override
  String get investmentsTitle => 'Investimenti';

  @override
  String get investmentsSubtitle =>
      'Fondi comuni, azioni e SIP, al loro ultimo prezzo';

  @override
  String get forecastTitle => 'Previsione di cassa';

  @override
  String get forecastSubtitle =>
      'Come andranno contanti e banca, e in quali giorni potrebbero non bastare';

  @override
  String forecastRangeDays(int days) {
    return '$days giorni';
  }

  @override
  String get forecastNow => 'Contanti e banca ora';

  @override
  String get forecastMoneyIn => 'In entrata';

  @override
  String get forecastMoneyOut => 'In uscita';

  @override
  String get forecastLowest => 'Minimo';

  @override
  String forecastLowestOn(String date) {
    return 'il $date';
  }

  @override
  String get forecastChartTitle => 'Saldo previsto';

  @override
  String forecastShortfallTitle(String date, String amount) {
    return 'Il $date ti mancherebbero $amount';
  }

  @override
  String get forecastShortfallCause => 'In uscita quel giorno:';

  @override
  String get forecastAlreadyShort =>
      'I tuoi contanti e conti bancari sono già sotto zero.';

  @override
  String forecastAllCoveredTitle(int days) {
    return 'Saldo coperto per i prossimi $days giorni';
  }

  @override
  String get forecastAllCoveredBody =>
      'Contanti e banca coprono tutto ciò che è programmato.';

  @override
  String get forecastScheduledOnly =>
      'Conta solo ciò che è programmato: piani, estratti conto delle carte, abbonamenti, pagamenti ricorrenti e in arrivo, e prestiti con una scadenza. Le spese di tutti i giorni non sono incluse.';

  @override
  String get forecastEventsTitle => 'In arrivo';

  @override
  String forecastDayBalance(String amount) {
    return 'Saldo $amount';
  }

  @override
  String get forecastEmptyTitle => 'Niente in programma';

  @override
  String get forecastEmptyBody =>
      'Piani, estratti conto, abbonamenti e pagamenti in arrivo di questo periodo compaiono qui.';

  @override
  String get forecastOverdue => 'Scaduto';

  @override
  String get forecastExpected => 'Previsto';

  @override
  String get forecastEventWhen => 'Quando';

  @override
  String get forecastEventKind => 'Tipo';

  @override
  String get forecastEventAccount => 'Conto';

  @override
  String get forecastEventOpen => 'Apri';

  @override
  String get forecastEventOverdueNote =>
      'La data è passata ed è ancora aperto, quindi viene contato come in scadenza oggi.';

  @override
  String get forecastKindInstallment => 'Rata';

  @override
  String get forecastKindPremium => 'Premio';

  @override
  String get forecastKindDeposit => 'Versamento';

  @override
  String get forecastKindSipBuy => 'Acquisto SIP';

  @override
  String get forecastKindProfit => 'Rendimento';

  @override
  String get forecastKindMaturity => 'Scadenza';

  @override
  String get forecastKindCardBill => 'Estratto conto';

  @override
  String get forecastKindCardBillNext => 'Prossimo estratto conto, finora';

  @override
  String get forecastKindSubscription => 'Abbonamento';

  @override
  String get forecastKindRecurringBill => 'Pagamento ricorrente';

  @override
  String get forecastKindRecurringIncome => 'Entrata ricorrente';

  @override
  String get forecastKindUpcoming => 'In arrivo';

  @override
  String get forecastKindBorrowed => 'Prestito da restituire';

  @override
  String get forecastKindLent => 'Prestato, da riavere';

  @override
  String forecastHomeWarning(String date, String amount) {
    return 'Il $date potrebbero mancarti $amount';
  }

  @override
  String get forecastHomeWarningBody => 'Guarda cosa c’è in arrivo';

  @override
  String get forecastDismiss => 'Ignora';

  @override
  String forecastNotifTitle(String day) {
    return '$day: i soldi potrebbero non bastare';
  }

  @override
  String get settingsBillReminders => 'Promemoria per scadenze e rate';

  @override
  String get settingsBillRemindersSub =>
      'Estratti conto da pagare e rate o versamenti in arrivo';

  @override
  String get settingsBillRemindersNote =>
      'Estratti conto e rate vengono calcolati dall’app sul tuo telefono, così i tuoi importi restano privati. Se non apri l’app per qualche giorno, un promemoria può arrivare tardi o saltare.';

  @override
  String get forecastNotifNowTitle => 'Oggi i soldi non bastano';

  @override
  String forecastNotifNowBody(String amount) {
    return 'Ciò che devi pagare ora supera di $amount quanto hai sui conti. Tocca per vedere cosa è in arrivo.';
  }

  @override
  String forecastNotifBody(String amount) {
    return 'Con i pagamenti programmati ti mancherebbero $amount. Tocca per vedere cosa è in arrivo.';
  }

  @override
  String get investmentsEmptyTitle => 'Ancora nessun investimento';

  @override
  String get investmentsEmptyBody =>
      'Segui un fondo comune, delle azioni o dell’oro: quanto hai pagato, quanto vale ora e il guadagno.';

  @override
  String get investmentsSold => 'Venduti';

  @override
  String get investmentsWorth => 'Valore attuale';

  @override
  String get investmentNew => 'Nuovo investimento';

  @override
  String get investmentNewHint =>
      'Quote di un fondo, azioni di una società o altro che si compra a unità, come l’oro al grammo.';

  @override
  String get investmentKindFund => 'Fondo';

  @override
  String get investmentKindStock => 'Azioni';

  @override
  String get investmentKindOther => 'Altro';

  @override
  String get investmentNameHintFund => 'es. Fondo obbligazionario';

  @override
  String get investmentNameHintStock => 'es. Azioni della mia banca';

  @override
  String get investmentNameHintOther => 'es. Oro, 18 carati';

  @override
  String get investmentSymbol => 'Simbolo o codice (facoltativo)';

  @override
  String get investmentFirstBuy => 'Cosa hai comprato';

  @override
  String get investmentFirstBuyHint =>
      'Lascia vuoto l’importo per aggiungerlo senza comprare ancora niente.';

  @override
  String get investmentPaid => 'Pagato';

  @override
  String get investmentReceived => 'Ricevuto';

  @override
  String get investmentPaidInto => 'Accreditato su';

  @override
  String get investmentFee => 'Commissione';

  @override
  String get investmentUnits => 'Quote';

  @override
  String get investmentUnitsSold => 'Quote vendute';

  @override
  String investmentUnitsShort(String units) {
    return '$units quote';
  }

  @override
  String investmentPerUnit(String price) {
    return '$price a quota';
  }

  @override
  String get investmentNeedUnits => 'Inserisci quante quote hai comprato.';

  @override
  String get investmentSave => 'Aggiungi investimento';

  @override
  String get investmentAdded => 'Investimento aggiunto';

  @override
  String get investmentGone => 'Questo investimento è stato eliminato.';

  @override
  String get netWorthSubtitle =>
      'Tutto ciò che possiedi, meno ciò che devi, e come è cambiato';

  @override
  String get netWorthToday => 'Il tuo patrimonio';

  @override
  String netWorthSinceLastMonth(String amount) {
    return '$amount dal mese scorso';
  }

  @override
  String get netWorthBreakdown => 'Da cosa è composto';

  @override
  String get netWorthCash => 'Contanti e banca';

  @override
  String get netWorthCards => 'Carte di credito';

  @override
  String get netWorthDeposits => 'Depositi di risparmio';

  @override
  String get netWorthAssets => 'Beni';

  @override
  String get netWorthLent => 'Prestato ad altri';

  @override
  String get netWorthBorrowed => 'Debiti';

  @override
  String get netWorthLoansNote =>
      'Il denaro che hai prestato conta come tuo finché non ti viene restituito; quello ricevuto in prestito conta in meno finché non lo restituisci.';

  @override
  String get netWorthCardsLeftOut =>
      'Le carte di credito non sono contate; puoi cambiarlo nelle Impostazioni.';

  @override
  String get netWorthHistory => 'Alla fine di ogni mese';

  @override
  String get netWorthSixMonths => '6 mesi';

  @override
  String get netWorthOneYear => '1 anno';

  @override
  String get netWorthAllTime => 'Tutto';

  @override
  String get netWorthHistoryEmpty =>
      'La linea parte quando si chiude il primo mese con i tuoi movimenti.';

  @override
  String get assetNew => 'Aggiungi bene';

  @override
  String get assetNewHint =>
      'Un terreno, una casa, un’auto, dell’oro o altro che possiedi. Il suo valore conta nel tuo patrimonio.';

  @override
  String get assetKind => 'Che cos’è';

  @override
  String get assetKindLand => 'Terreno';

  @override
  String get assetKindHome => 'Casa o appartamento';

  @override
  String get assetKindCar => 'Veicolo';

  @override
  String get assetKindGold => 'Oro e gioielli';

  @override
  String get assetKindOther => 'Altro';

  @override
  String get assetNameHintLand => 'es. Terreno in campagna';

  @override
  String get assetNameHintHome => 'es. Appartamento in centro';

  @override
  String get assetNameHintCar => 'es. Auto di famiglia';

  @override
  String get assetNameHintGold => 'es. Gioielli di nozze';

  @override
  String get assetNameHintOther => 'es. Macchina fotografica';

  @override
  String get assetWorthNow => 'Valore attuale';

  @override
  String get assetBoughtNow => 'Pagato da un conto';

  @override
  String get assetBoughtNowHint =>
      'Se disattivo, lo possiedi già e non si muove denaro.';

  @override
  String get assetSave => 'Aggiungi bene';

  @override
  String get assetAdded => 'Bene aggiunto';

  @override
  String get assetsEmptyTitle => 'Ancora nessun bene';

  @override
  String get assetsEmptyBody =>
      'Aggiungi un terreno, una casa, un’auto o dell’oro per vedere tutto ciò che vali.';

  @override
  String get assetsSold => 'Venduti';

  @override
  String assetCostLine(String amount) {
    return 'Costo $amount';
  }

  @override
  String get assetUpdateValue => 'Aggiorna il valore';

  @override
  String get assetSell => 'Vendi';

  @override
  String get assetDelete => 'Rimuovi';

  @override
  String get assetValueUpdated => 'Valore aggiornato';

  @override
  String get assetSold => 'Venduto, e il denaro è registrato';

  @override
  String assetDeleteTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String get assetDeleteBody =>
      'Non verrà più contato. Lo storico resta tra i tuoi dati.';

  @override
  String get assetDeleted => 'Bene rimosso';

  @override
  String get aiActionCreateAssetTitle => 'Aggiungi un bene';

  @override
  String get aiActionUpdateAssetTitle => 'Aggiorna il valore di un bene';

  @override
  String get aiActionSellAssetTitle => 'Vendi un bene';

  @override
  String get investmentWorthNow => 'Valore attuale';

  @override
  String investmentGainLine(String gain) {
    return '$gain in totale';
  }

  @override
  String get investmentPrice => 'Prezzo';

  @override
  String get investmentPutIn => 'Investito';

  @override
  String get investmentTakenOut => 'Ritirato';

  @override
  String get investmentBuy => 'Compra';

  @override
  String get investmentSell => 'Vendi';

  @override
  String investmentBuyTitle(String name) {
    return 'Compra $name';
  }

  @override
  String investmentSellTitle(String name) {
    return 'Vendi $name';
  }

  @override
  String investmentDividendTitle(String name) {
    return 'Dividendo da $name';
  }

  @override
  String get investmentDividend => 'Dividendo';

  @override
  String get investmentRecordDividend => 'Registra un dividendo';

  @override
  String investmentHeldNow(String units) {
    return 'Quote possedute ora: $units.';
  }

  @override
  String get investmentRecorded => 'Registrato';

  @override
  String get investmentUpdatePrice => 'Aggiorna il prezzo';

  @override
  String get investmentUpdatePriceHint =>
      'Il NAV o il prezzo di oggi, per una quota';

  @override
  String get investmentPriceUpdated => 'Prezzo aggiornato';

  @override
  String get investmentStartSip => 'Inizia un SIP';

  @override
  String get investmentStartSipHint =>
      'Compra un importo fisso ogni mese, in automatico';

  @override
  String get investmentHistory => 'Storico';

  @override
  String investmentBought(String units) {
    return 'Comprate $units quote';
  }

  @override
  String investmentSold(String units) {
    return 'Vendute $units quote';
  }

  @override
  String get investmentPriceRose => 'Il prezzo è salito';

  @override
  String get investmentPriceFell => 'Il prezzo è sceso';

  @override
  String get investmentUnitsUnknown =>
      'quote non ancora note, tocca per aggiungerle';

  @override
  String get investmentCorrectUnits => 'Quote di questa operazione';

  @override
  String get investmentCorrectUnitsHint =>
      'Come indicate nel rendiconto del fondo o del broker.';

  @override
  String get investmentUnitsCorrected => 'Quote corrette';

  @override
  String get investmentDelete => 'Elimina questo investimento';

  @override
  String investmentDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get investmentDeleteBody =>
      'Le sue operazioni restano nello storico. Puoi farlo solo dopo aver venduto tutto.';

  @override
  String get investmentDeleted => 'Investimento eliminato';

  @override
  String get plansSubtitle =>
      'EMI, prestiti, DPS, FDR, assicurazioni, obbligazioni e SIP, pagati e incassati in tempo';

  @override
  String get planNew => 'Inizia un piano';

  @override
  String get planNewTitle => 'Cosa vuoi iniziare?';

  @override
  String get plansEmptyTitle => 'Ancora nessuna rata, prestito o risparmio';

  @override
  String get plansEmptyBody =>
      'Segui un acquisto a rate, un prestito, un DPS o un FDR. Le rate vengono registrate nel loro giorno e ricevi un promemoria prima di ognuna.';

  @override
  String get plansEnded => 'Conclusi';

  @override
  String get planKindEmi => 'EMI (rate)';

  @override
  String get planKindLoan => 'Prestito';

  @override
  String get planKindDps => 'DPS';

  @override
  String get planKindFdr => 'FDR';

  @override
  String get planKindInsurance => 'Assicurazione';

  @override
  String get planKindBond => 'Obbligazione o buono';

  @override
  String get planKindSip => 'SIP';

  @override
  String get planKindEmiHint =>
      'Un acquisto a rate, pagato in contanti, da un conto bancario o con una carta';

  @override
  String get planKindLoanHint =>
      'Denaro ricevuto in prestito e restituito a rate, con gli interessi';

  @override
  String get planKindDpsHint =>
      'Versi un importo fisso ogni mese per un tempo stabilito e lo riprendi con il rendimento';

  @override
  String get planKindFdrHint =>
      'Vincoli una somma in banca per un tempo stabilito, con il rendimento ogni mese, ogni tre mesi o alla fine';

  @override
  String get planKindInsuranceHint =>
      'Una polizza con un premio ogni mese, trimestre o anno, e un capitale alla fine se previsto';

  @override
  String get planKindBondHint =>
      'Un’obbligazione o un buono di risparmio: una somma vincolata per anni, con il rendimento ogni mese, ogni tre mesi o alla fine, al netto delle tasse';

  @override
  String get planKindSipHint =>
      'Una somma fissa in un fondo o in azioni ogni mese, all’ultimo prezzo';

  @override
  String get planWeekly => 'Settimanale';

  @override
  String get planMonthly => 'Mensile';

  @override
  String get planQuarterly => 'Trimestrale';

  @override
  String get planHalfYearly => 'Semestrale';

  @override
  String get planYearly => 'Annuale';

  @override
  String get planMonths => 'Mesi';

  @override
  String get planYears => 'Anni';

  @override
  String planFdrLine(String amount, String date) {
    return '$amount fino al $date';
  }

  @override
  String planSavedLine(String saved, String total) {
    return 'Risparmiati $saved di $total';
  }

  @override
  String planPaidLine(String paid, String total) {
    return 'Pagati $paid di $total';
  }

  @override
  String planNextLine(String amount, String date) {
    return 'Prossimo: $amount il $date';
  }

  @override
  String get planStatusCompleted => 'Completato';

  @override
  String get planStatusClosed => 'Chiuso';

  @override
  String get planStatusOverdue => 'Scaduto';

  @override
  String get planStatusRunning => 'In corso';

  @override
  String planInstallmentsDone(int done, int total) {
    return '$done di $total';
  }

  @override
  String get planGone => 'Questo piano è stato eliminato.';

  @override
  String get planAccount => 'Conto';

  @override
  String get planAccountEmi => 'Pagato da';

  @override
  String get planAccountLoan => 'Accreditato su e pagato da';

  @override
  String get planAccountSaving => 'Dal conto';

  @override
  String get planPrice => 'Prezzo';

  @override
  String get planBorrowed => 'Importo ricevuto in prestito';

  @override
  String get planDeposited => 'Importo depositato';

  @override
  String get planDeposit => 'Ogni versamento';

  @override
  String get planInstallment => 'Ogni rata';

  @override
  String get planWorkedOut => 'Calcolata da prezzo, tasso e durata';

  @override
  String get planProgress => 'Fatto';

  @override
  String get planSavedSoFar => 'Risparmiato finora';

  @override
  String get planPaidSoFar => 'Pagato finora';

  @override
  String get planLeft => 'Resta';

  @override
  String get planTotal => 'In tutto';

  @override
  String get planInterestCharges => 'Interessi e spese';

  @override
  String get planRate => 'Tasso';

  @override
  String get planRateLabel => 'Tasso % annuo';

  @override
  String get planRateOptional => 'Facoltativo';

  @override
  String get planPayout => 'Rendimento pagato';

  @override
  String get planPayoutMonthly => 'Ogni mese';

  @override
  String get planPayoutQuarterly => 'Ogni 3 mesi';

  @override
  String get planPayoutAtMaturity => 'Alla fine';

  @override
  String get planMaturesOn => 'Scade il';

  @override
  String get planMaturity => 'Restituito alla fine';

  @override
  String get planEstimated =>
      'Stima basata sul tasso; tocca per inserire la cifra della banca';

  @override
  String get planHolding => 'Nel deposito ora';

  @override
  String get planEnds => 'Ultima rata';

  @override
  String planTakeMaturity(String amount) {
    return 'Ritira il capitale, $amount';
  }

  @override
  String planRecordProfit(String amount) {
    return 'Registra il rendimento, $amount';
  }

  @override
  String planPayNow(int number, String amount) {
    return 'Paga ora la rata $number, $amount';
  }

  @override
  String planPayPremiumNow(int number, String amount) {
    return 'Paga ora il premio $number, $amount';
  }

  @override
  String planDepositNow(int number, String amount) {
    return 'Fai ora il versamento $number, $amount';
  }

  @override
  String get planRecorded => 'Registrato.';

  @override
  String get planSaved => 'Salvato.';

  @override
  String get planPayOff => 'Estingui in anticipo';

  @override
  String get planEncash => 'Svincola in anticipo';

  @override
  String get planSurrender => 'Riscatta la polizza';

  @override
  String planSurrenderTitle(String name) {
    return 'Riscattare $name?';
  }

  @override
  String get planSurrenderBody =>
      'I premi si fermano. Ciò che l’assicurazione ti restituisce viene registrato come entrata.';

  @override
  String get planSurrenderNothing => 'Niente restituito';

  @override
  String get planSurrenderValue => 'Inserisci il valore di riscatto';

  @override
  String get planSurrenderValueLabel => 'Valore di riscatto';

  @override
  String get planStopSip => 'Ferma il SIP';

  @override
  String planStopSipTitle(String name) {
    return 'Fermare $name?';
  }

  @override
  String get planStopSipBody =>
      'Nessun altro acquisto. Ciò che ha comprato resta nell’investimento.';

  @override
  String get planSipStopped => 'SIP fermato';

  @override
  String get planSave => 'Salva';

  @override
  String get planSurrendered => 'Polizza riscattata';

  @override
  String planPayOffTitle(String name) {
    return 'Estinguere $name?';
  }

  @override
  String get planPayOffHint =>
      'Un solo pagamento per ciò che resta, e il piano si chiude.';

  @override
  String planPayOffLeft(String amount) {
    return 'Paga ciò che resta, $amount';
  }

  @override
  String get planPayOffOther => 'Mi hanno indicato un importo diverso';

  @override
  String planEncashTitle(String name) {
    return 'Svincolare $name?';
  }

  @override
  String get planEncashBody =>
      'Ciò che c’è nel deposito torna sul suo conto, e il piano si chiude.';

  @override
  String get planEncashNoProfit => 'Svincola, senza rendimento';

  @override
  String get planEncashWithProfit =>
      'Svincola, con il rendimento pagato dalla banca';

  @override
  String get planEncashed => 'Svincolato. Il denaro è tornato sul suo conto.';

  @override
  String get planPaidOff => 'Estinto.';

  @override
  String get planAutoCollect => 'Registra in automatico';

  @override
  String get planAutoCollectHint =>
      'Ogni rata, rendimento e scadenza viene registrato nel suo giorno';

  @override
  String get planSchedule => 'CALENDARIO';

  @override
  String get planDelete => 'Elimina questo piano';

  @override
  String planDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get planDeleteBody =>
      'Ciò che ha registrato resta tra i tuoi movimenti. Non ci saranno altre registrazioni né promemoria.';

  @override
  String get planDeleted => 'Eliminato.';

  @override
  String planEventInstallment(int number, int total) {
    return 'Rata $number di $total';
  }

  @override
  String planEventPremium(int number, int total) {
    return 'Premio $number di $total';
  }

  @override
  String get planEventPayout => 'La polizza paga';

  @override
  String planEventProfit(int number) {
    return 'Rendimento, mese $number';
  }

  @override
  String get planEventMaturity => 'Scadenza';

  @override
  String get planEventDone => 'Fatto';

  @override
  String get planEventLate => 'Scaduto';

  @override
  String get planEventUpcoming => 'In arrivo';

  @override
  String get planNeedAccount => 'Prima scegli un conto.';

  @override
  String get planCreated =>
      'Iniziato. Ciò che era già in scadenza è stato registrato.';

  @override
  String planSummaryInstallments(
    int count,
    String installment,
    String total,
    String interest,
  ) {
    return '$count × $installment = $total, di cui $interest di interessi e spese.';
  }

  @override
  String planSummaryNoInterest(int count, String installment, String total) {
    return '$count × $installment = $total, senza interessi.';
  }

  @override
  String planSummaryDps(String deposited, String maturity, String date) {
    return 'Versi $deposited e riprendi circa $maturity il $date.';
  }

  @override
  String planSummaryFdr(String principal, String maturity, String date) {
    return '$principal diventano circa $maturity entro il $date.';
  }

  @override
  String planSummaryFdrMonthly(String profit, String principal, String date) {
    return '$profit di rendimento ogni mese, e $principal restituiti il $date.';
  }

  @override
  String planSummaryInsurance(int count, String premium, String total) {
    return '$count premi da $premium, $total in tutto.';
  }

  @override
  String planSummaryInsurancePayout(
    int count,
    String premium,
    String total,
    String payout,
    String date,
  ) {
    return '$count premi da $premium, $total in tutto, e $payout restituiti il $date.';
  }

  @override
  String planSummaryQuarterly(String profit, String principal, String date) {
    return '$profit di rendimento ogni tre mesi, e $principal restituiti il $date.';
  }

  @override
  String planSummarySip(int count, String amount, String total, String fund) {
    return '$count × $amount in $fund, $total in tutto.';
  }

  @override
  String planNewKind(String kind) {
    return 'Nuovo piano: $kind';
  }

  @override
  String get planName => 'Nome';

  @override
  String get planNameHintEmi => 'es. Telefono a rate';

  @override
  String get planNameHintLoan => 'es. Prestito per lo scooter';

  @override
  String get planNameHintDps => 'es. DPS mensile';

  @override
  String get planNameHintFdr => 'es. FDR a 12 mesi';

  @override
  String get planNameHintInsurance => 'es. Polizza vita';

  @override
  String get planNameHintBond => 'es. Buono a 5 anni';

  @override
  String get planNameHintSip => 'es. SIP mensile sul fondo';

  @override
  String get planSipFund => 'Compra';

  @override
  String get planSipAmount => 'Ogni SIP';

  @override
  String get planSipNoFund =>
      'Prima aggiungi il fondo o le azioni in Investimenti.';

  @override
  String get planProvider => 'Banca o società';

  @override
  String get planReference => 'N. di polizza o di conto';

  @override
  String get planSumAssured => 'Capitale assicurato';

  @override
  String get planPremium => 'Premio';

  @override
  String get planPremiums => 'Premi';

  @override
  String get planTaxLabel => 'Ritenuta alla fonte %';

  @override
  String get planTax => 'Ritenuta alla fonte';

  @override
  String get planFirstPremium => 'Primo premio';

  @override
  String get planLastPremium => 'Ultimo premio';

  @override
  String get planInsurancePayout => 'Restituito alla fine';

  @override
  String get planNone => 'Nessuno';

  @override
  String get planHowMany => 'Quante';

  @override
  String get planTerm => 'Durata';

  @override
  String get planOpenedOn => 'Aperto il';

  @override
  String get planFirstDue => 'Prima rata';

  @override
  String get planCategory => 'Categoria';

  @override
  String get planCategoryDefault => 'Rata del prestito';

  @override
  String get planCategoryInsurance => 'Assicurazione';

  @override
  String get planLoanReceived => 'Denaro ricevuto su questo conto';

  @override
  String get planLoanReceivedHint =>
      'Disattiva se è andato direttamente al venditore';

  @override
  String get planStart => 'Inizia';

  @override
  String get aiActionDeleteNote =>
      'Va in Eliminati di recente, dove puoi ripristinarlo per 30 giorni.';

  @override
  String get aiActionAdd => 'Aggiungi';

  @override
  String get aiActionSave => 'Salva modifica';

  @override
  String get aiActionDelete => 'Elimina';

  @override
  String get aiActionCancel => 'No, lascia così';

  @override
  String get aiActionAmount => 'Importo';

  @override
  String get aiActionKind => 'Tipo';

  @override
  String get aiActionTitle => 'Titolo';

  @override
  String get aiActionCategory => 'Categoria';

  @override
  String get aiActionAccount => 'Conto';

  @override
  String get aiActionDate => 'Data';

  @override
  String get aiActionNotes => 'Note';

  @override
  String get aiReport => 'Segnala un problema';

  @override
  String get aiReportWrongAnswer => 'Il coach ha sbagliato qualcosa';

  @override
  String get aiReportWrongAnswerHint =>
      'Un numero errato, un fatto inventato o una modifica che non hai chiesto';

  @override
  String get aiReportWrongAnswerSubject =>
      'Coach del denaro: risposta sbagliata';

  @override
  String get aiReportBug => 'Segnala un bug';

  @override
  String get aiReportBugHint =>
      'Qualcosa si è rotto, bloccato o non si è caricato';

  @override
  String get aiReportBugSubject => 'Coach del denaro: segnalazione di un bug';

  @override
  String get aiAboutCoach => 'Come funziona il coach';

  @override
  String get aiDisclaimerTitle => 'Prima di chiedere al coach';

  @override
  String get aiDisclaimerMistakes =>
      'Il coach è un’AI. Può sbagliare un numero, capire male una domanda o dire qualcosa di non vero: confronta sempre le cose importanti con i tuoi movimenti.';

  @override
  String get aiDisclaimerData =>
      'Le tue cifre vengono lette sul telefono. Per rispondere, l’app invia la tua domanda e le cifre necessarie al nostro server e al suo modello AI.';

  @override
  String get aiDisclaimerChanges =>
      'Non tocca mai i tuoi soldi da solo. Ogni aggiunta, modifica o eliminazione ti viene mostrata prima e avviene solo se la confermi.';

  @override
  String get aiDisclaimerReport =>
      'Se una risposta ti sembra sbagliata, tocca la bandierina in alto per dircelo.';

  @override
  String get aiDisclaimerAccept => 'Ho capito';

  @override
  String get aiOutOfRequestsTitle =>
      'Hai usato le richieste gratuite di questo mese';

  @override
  String get aiOutOfRequestsBody =>
      'Guarda un breve annuncio per fare questa domanda, o passa a Premium per risposte illimitate senza annunci. Le richieste gratuite tornano il giorno 1.';

  @override
  String get ocrNoCamera => 'Impossibile aprire la fotocamera.';

  @override
  String get ocrNoGallery => 'Impossibile aprire la galleria.';

  @override
  String get ocrScanTitle => 'Scansiona uno scontrino';

  @override
  String get ocrScanAnother => 'Scansiona un altro';

  @override
  String get ocrScanBody =>
      'Scatta una foto o scegline una. L’app la legge e l’AI compila i dettagli.';

  @override
  String get ocrReadingWithAi => 'L’AI sta leggendo lo scontrino…';

  @override
  String get ocrNothingRead =>
      'Non siamo riusciti a leggere il testo della foto. Riprova con più luce e con tutto lo scontrino inquadrato.';

  @override
  String get ocrAiOfferTitle => 'Fallo leggere bene all’AI';

  @override
  String get ocrAiOfferBody =>
      'Trova il totale giusto, la data, ogni articolo e la categoria adatta, anche su uno scontrino rovinato.';

  @override
  String get ocrReadWithAi => 'Leggi con l’AI';

  @override
  String get ocrReadByAi => 'Letto dall’AI. Controlla prima di salvare.';

  @override
  String get ocrItems => 'Articoli';

  @override
  String get quickAddTitle => 'Descrivilo';

  @override
  String get quickAddSubtitle =>
      'Scrivilo come lo diresti. L’AI compila il modulo e tu lo controlli.';

  @override
  String get quickAddHint => 'es. pranzo 12 ieri con la carta';

  @override
  String get quickAddFill => 'Compila';

  @override
  String get summaryTitle => 'Riepilogo mensile';

  @override
  String get summarySpent => 'Speso questo mese';

  @override
  String summaryEarned(String amount) {
    return 'Entrate $amount';
  }

  @override
  String summaryLessThanLast(int percent) {
    return '$percent% in meno del mese scorso';
  }

  @override
  String summaryMoreThanLast(int percent) {
    return '$percent% in più del mese scorso';
  }

  @override
  String get summaryAiTitle => 'Il tuo mese, in breve';

  @override
  String get summaryAiBody =>
      'L’AI confronta il tuo mese con quello scorso, coglie ciò che spicca e ti propone una cosa da provare.';

  @override
  String get summaryWrite => 'Scrivi il mio riepilogo';

  @override
  String get summaryOutdated =>
      'I tuoi movimenti sono cambiati da quando è stato scritto questo riepilogo.';

  @override
  String get summaryUpdate => 'Aggiorna il mio riepilogo';

  @override
  String get summaryWriting => 'Scrivo il tuo riepilogo…';

  @override
  String get summaryByCategory => 'Per categoria';

  @override
  String get summaryNoSpending =>
      'Ancora nessuna spesa registrata questo mese.';

  @override
  String themeTrialUntil(String time) {
    return 'Temi Premium sbloccati fino alle $time';
  }

  @override
  String get zakatTitle => 'Zakat';

  @override
  String get zakatSubtitle =>
      'Calcola quanto è dovuto sui tuoi beni e registra ciò che paghi';

  @override
  String get zakatSubtitleOff =>
      'Non paghi la zakat. Tocca per calcolarla comunque';

  @override
  String get zakatAskTitle => 'Paghi la zakat?';

  @override
  String get zakatAskBody =>
      'Non tutti la pagano. Se non la paghi, l’app non te ne parla: nessun importo dovuto e nessun promemoria.';

  @override
  String get zakatIPay => 'Pago la zakat';

  @override
  String get zakatIDontPay => 'Non pago la zakat';

  @override
  String get zakatOffTitle => 'Non paghi la zakat';

  @override
  String get zakatOffBody =>
      'Quindi non compare nessun importo dovuto né promemoria. Puoi comunque vedere a quanto ammonterebbe, quando vuoi: guardare non cambia la tua scelta.';

  @override
  String get zakatOffPeek => 'Vedi a quanto ammonterebbe';

  @override
  String get zakatPeekBanner =>
      'Solo un’occhiata. Hai detto che non paghi la zakat.';

  @override
  String get zakatOptOutTitle => 'Smettere di seguire la zakat?';

  @override
  String get zakatOptOutBody =>
      'Non comparirà più nessun importo dovuto né promemoria. Le tue cifre restano salvate e puoi consultarle qui quando vuoi.';

  @override
  String get zakatDue => 'Zakat dovuta';

  @override
  String zakatAboveNisab(String amount) {
    return 'Sopra il nisab: 2,5% di $amount di patrimonio netto';
  }

  @override
  String zakatBelowNisab(String amount) {
    return 'Sotto il nisab di $amount, quindi non è dovuta alcuna zakat';
  }

  @override
  String get zakatNeedPrice =>
      'Inserisci il prezzo al grammo per verificare il nisab';

  @override
  String get zakatPaidSoFar => 'Pagata quest’anno';

  @override
  String get zakatLeftToPay => 'Resta da pagare';

  @override
  String zakatNextDate(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Data della zakat $date, tra $days giorni',
      one: 'Data della zakat domani, $date',
      zero: 'La tua data della zakat è oggi',
    );
    return '$_temp0';
  }

  @override
  String get zakatNoDate =>
      'Imposta la tua data della zakat per seguire l’anno e ricevere un promemoria';

  @override
  String get zakatPay => 'Paga la zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatBasisGold => 'Oro';

  @override
  String get zakatBasisSilver => 'Argento';

  @override
  String get zakatBasisHint =>
      'L’argento dà il nisab più basso ed è la scelta più prudente quando il patrimonio è soprattutto in contanti. Inserisci il prezzo locale di oggi per un grammo.';

  @override
  String zakatPricePerGram(String metal) {
    return 'Prezzo al grammo ($metal)';
  }

  @override
  String zakatNisabWeight(String grams) {
    return '$grams g a quel prezzo';
  }

  @override
  String get zakatGroupCash => 'Contanti e banca';

  @override
  String get zakatGroupDeposits => 'Depositi di risparmio';

  @override
  String get zakatGroupInvestments => 'Investimenti';

  @override
  String get zakatGroupMetals => 'Oro e argento';

  @override
  String get zakatGroupLent => 'Denaro prestato ad altri';

  @override
  String get zakatGroupOtherAssets => 'Altri beni';

  @override
  String get zakatGroupPaid => 'Zakat pagata quest’anno';

  @override
  String get zakatGroupManual => 'Aggiunti da te';

  @override
  String get zakatGroupBorrowed => 'Meno: denaro che devi';

  @override
  String get zakatGroupCards => 'Meno: debiti sulle carte';

  @override
  String get zakatOtherAssetsNote =>
      'Un terreno, una casa o un’auto che usi non sono soggetti a zakat. Attivane uno solo se lo tieni per rivenderlo.';

  @override
  String get zakatPaidNote =>
      'Riaggiunta, perché è uscita dai tuoi conti dopo il conteggio del patrimonio dell’anno.';

  @override
  String get zakatNoMetals =>
      'Nessun oro o argento registrato. Aggiungilo come bene, o aggiungi il suo valore qui sotto.';

  @override
  String get zakatAddAmount => 'Aggiungi un importo';

  @override
  String get zakatAmountLabel => 'Che cos’è?';

  @override
  String get zakatAmountHint => 'Merce del negozio, contanti in casa…';

  @override
  String get zakatAmountDeduct => 'È un debito da pagare ora';

  @override
  String get zakatWealth => 'Patrimonio soggetto a zakat';

  @override
  String get zakatDeductions => 'Debiti da pagare ora';

  @override
  String get zakatNet => 'Patrimonio netto';

  @override
  String get zakatRate => '2,5% del patrimonio netto';

  @override
  String get zakatYear => 'Anno della zakat';

  @override
  String get zakatDate => 'Data della zakat';

  @override
  String get zakatDateHint =>
      'Il giorno in cui si completa il tuo anno della zakat. Torna ogni anno lunare, 354 giorni.';

  @override
  String get zakatRemind => 'Avvisami';

  @override
  String get zakatRemindHint => '3 giorni prima, e il giorno stesso';

  @override
  String get zakatDisclaimer =>
      'Questa è una guida per aiutarti a calcolare la zakat, non un parere religioso. Gli studiosi hanno opinioni diverse su alcuni dettagli; in caso di dubbio, chiedi a uno studioso della tua zona.';

  @override
  String get zakatPayNote =>
      'Registrata come spesa nella categoria Zakat e contata per quest’anno.';

  @override
  String get zakatPayRecord => 'Registra pagamento';

  @override
  String get zakatPaidSnack => 'Zakat registrata';

  @override
  String get aiToolZakat => 'Calcolo la zakat…';

  @override
  String get voiceButton => 'Detta un movimento';

  @override
  String get voiceTitle => 'Dillo a voce';

  @override
  String get voiceUnlimited => 'Illimitato';

  @override
  String get voiceTapToTalk => 'Tocca la sfera e di’ cosa hai speso';

  @override
  String get voiceListening => 'Ti ascolto…';

  @override
  String get voiceStop => 'Smetti di ascoltare';

  @override
  String get voiceTypeInstead => 'Scrivi';

  @override
  String get voiceSpeakInstead => 'Parla';

  @override
  String get voiceSend => 'Fatto';

  @override
  String get voiceTrySaying => 'Prova a dire';

  @override
  String get voiceExample1 => 'Pranzo 12, autobus 2';

  @override
  String get voiceExample2 => 'È arrivato lo stipendio, 1.600';

  @override
  String get voiceExample3 => 'Il caffè di ieri era 2, non 3';

  @override
  String get voiceExample4 => 'Elimina il pranzo di oggi';

  @override
  String get voiceTypeHint => 'Pranzo 12 e autobus 2 con la carta';

  @override
  String get voiceThinking => 'Ci penso…';

  @override
  String get voiceTryAgain => 'Ancora';

  @override
  String get voiceSaving => 'Salvo…';

  @override
  String get voiceEdit => 'Modifica';

  @override
  String get voiceNeedsYou => 'Tocca a te';

  @override
  String get voiceNew => 'Nuovo';

  @override
  String get voiceChange => 'Modifica';

  @override
  String get voiceRemove => 'Rimuovi';

  @override
  String get voiceNeedsAmount =>
      'Manca l’importo. Inseriscilo per aggiungere questo movimento.';

  @override
  String get voiceAdjust => 'Correggi';

  @override
  String get voiceFillIn => 'Completa';

  @override
  String get voiceTime => 'Ora';

  @override
  String get voiceUndo => 'Annulla';

  @override
  String get voiceUndone => 'Tutto come prima';

  @override
  String get voiceNoSpeech => 'Non ho capito. Riprova, o scrivilo.';

  @override
  String get voiceNeedsConnection =>
      'Per la voce serve una connessione. Intanto puoi scrivere.';

  @override
  String get voiceMicOff =>
      'Il microfono non è consentito. Attivalo nelle Impostazioni, oppure scrivi.';

  @override
  String get voiceUnavailable =>
      'La voce non è disponibile su questo telefono. Puoi scrivere.';

  @override
  String get voiceSomethingWrong => 'Qualcosa è andato storto. Riprova.';

  @override
  String get voiceFabSetting => 'Microfono fluttuante in Oggi';

  @override
  String get amountHidden => 'Importo nascosto';

  @override
  String get privacyShowAmounts => 'Mostra importi';

  @override
  String get privacyHideAmounts => 'Nascondi importi';

  @override
  String get privacyAmounts => 'Importi sullo schermo';

  @override
  String get privacyAmountsFooter =>
      'Saldi e totali vengono sfocati, così chi ti sta vicino non può leggerli. I singoli movimenti restano visibili. Anche l’occhio in Oggi li mostra o li nasconde.';

  @override
  String get privacyHideTitle => 'Nascondi saldi e totali';

  @override
  String get privacyHideSub => 'Sfocati finché non scegli di mostrarli';

  @override
  String get privacyTapTitle => 'Tocca un importo nascosto per mostrarlo';

  @override
  String get privacyTapSub => 'Altrimenti li mostra solo l’occhio in Oggi';

  @override
  String get privacyStartTitle => 'All’apertura dell’app';

  @override
  String get privacyStartHidden => 'Nascosti';

  @override
  String get privacyStartHiddenSub => 'Apri sempre con saldi e totali nascosti';

  @override
  String get privacyStartShown => 'Visibili';

  @override
  String get privacyStartShownSub => 'Apri sempre con saldi e totali visibili';

  @override
  String get privacyStartRemember => 'Come li ho lasciati';

  @override
  String get privacyStartRememberSub => 'Apri con l’occhio come l’hai lasciato';

  @override
  String get privacyIntroTitle => 'Novità: nascondi i tuoi saldi';

  @override
  String get privacyIntroBody =>
      'Ora saldi e totali sono nascosti, così chi ti sta vicino non può leggerli. Tocca l’occhio in Oggi per mostrarli o nasconderli: l’app ricorda come li lasci. Puoi scegliere come si apre l’app nelle Impostazioni.';

  @override
  String get privacyIntroOk => 'Ho capito';

  @override
  String get privacyIntroSettings => 'Scegli in Impostazioni';

  @override
  String get ppTitle => 'Protezione con passphrase';

  @override
  String get ppRowOn => 'Attiva';

  @override
  String get ppRowOff => 'Non attiva';

  @override
  String get ppRowLocked => 'Bloccata su questo telefono';

  @override
  String get ppIntro =>
      'I tuoi dati sono già crittografati su questo telefono e nei tuoi backup. Una passphrase aggiunge un altro lucchetto: solo tu puoi aprire i dati sincronizzati e i backup. Nemmeno noi possiamo farlo.';

  @override
  String get ppWithoutTitle => 'Senza passphrase (come ora)';

  @override
  String get ppWithout1 =>
      'Tutto ciò che è su questo telefono è crittografato.';

  @override
  String get ppWithout2 =>
      'Backup e dati sincronizzati sono crittografati con una chiave legata al tuo account.';

  @override
  String get ppWithout3 =>
      'Accedi da un telefono nuovo e ritrovi tutto, senza niente da ricordare.';

  @override
  String get ppWithout4 =>
      'La chiave è sul nostro server, quindi in teoria potremmo aprire i tuoi dati sincronizzati.';

  @override
  String get ppWithTitle => 'Con una passphrase';

  @override
  String get ppWith1 =>
      'Solo la tua passphrase o il tuo codice di recupero possono aprire i dati sincronizzati e i backup.';

  @override
  String get ppWith2 =>
      'Il nostro server conserva solo copie bloccate della tua chiave. Non possiamo leggere i tuoi dati, e non può farlo nemmeno chi violasse i nostri server.';

  @override
  String get ppWith3 =>
      'Su un telefono nuovo, o dopo aver reinstallato l’app, inserisci la passphrase una volta.';

  @override
  String get ppWith4 =>
      'Questo telefono continua a funzionare esattamente come ora, anche offline.';

  @override
  String get ppCatchTitle => 'A cosa fare attenzione';

  @override
  String get ppCatchBody =>
      'Se dimentichi la passphrase e perdi anche il codice di recupero, nessuno può recuperare i dati sincronizzati o i backup: né noi, né altri. Ciò che è già su questo telefono resta leggibile qui.';

  @override
  String get ppAiNote =>
      'Le funzioni AI inviano comunque un riepilogo delle tue finanze per poterti rispondere. La passphrase non cambia questo.';

  @override
  String get ppSetButton => 'Imposta una passphrase';

  @override
  String get ppSetTitle => 'Scegli una passphrase';

  @override
  String get ppSetHint =>
      'Usa almeno 10 caratteri. Qualche parola senza legami tra loro è facile da ricordare e difficile da indovinare.';

  @override
  String get ppPassphraseLabel => 'Passphrase';

  @override
  String get ppConfirmLabel => 'Scrivila di nuovo';

  @override
  String get ppTooShort => 'Usa almeno 10 caratteri.';

  @override
  String get ppMismatch => 'Le due passphrase non coincidono.';

  @override
  String get ppUnderstand =>
      'Ho capito che, se perdo sia la passphrase sia il codice di recupero, i dati sincronizzati e i backup non si possono recuperare.';

  @override
  String get ppTurnOn => 'Attiva la protezione';

  @override
  String get ppWorking => 'Blocco della tua chiave. Ci vogliono pochi secondi…';

  @override
  String get ppMaybeSaved =>
      'La connessione è caduta, quindi il server potrebbe aver già salvato. Ripeti finché non vedi un codice di recupero, e conserva quello.';

  @override
  String get ppRecoveryTitle => 'Il tuo codice di recupero';

  @override
  String get ppRecoveryBody =>
      'È l’unico altro modo per accedere ai tuoi dati se dimentichi la passphrase. Scrivilo o salvalo in un gestore di password, comunque non su questo telefono.';

  @override
  String get ppCopy => 'Copia';

  @override
  String get ppCopied => 'Codice di recupero copiato';

  @override
  String get ppSavedIt => 'Ho salvato il codice di recupero in un posto sicuro';

  @override
  String get ppDone => 'Fatto';

  @override
  String get ppOnTitle => 'La protezione è attiva';

  @override
  String get ppOnBody =>
      'Solo la tua passphrase o il tuo codice di recupero possono aprire i dati sincronizzati e i backup.';

  @override
  String get ppChange => 'Cambia passphrase';

  @override
  String get ppNewCode => 'Ottieni un nuovo codice di recupero';

  @override
  String get ppNewCodeWarn =>
      'Il codice di recupero attuale smetterà di funzionare. Ricordati di salvare quello nuovo.';

  @override
  String get ppTurnOff => 'Disattiva la protezione';

  @override
  String get ppTurnOffBody =>
      'Il nostro server conserverà di nuovo la tua chiave, come prima. I dati restano crittografati, ma in teoria potremmo aprire quelli sincronizzati.';

  @override
  String get ppLockedTitle => 'Sblocca i tuoi dati';

  @override
  String get ppLockedBody =>
      'I tuoi dati sono protetti da una passphrase. Inseriscila una volta su questo telefono per aprire i dati sincronizzati e i backup.';

  @override
  String get ppUnlock => 'Sblocca';

  @override
  String get ppUseRecovery => 'Usa il codice di recupero';

  @override
  String get ppUsePassphrase => 'Usa la passphrase';

  @override
  String get ppRecoveryLabel => 'Codice di recupero';

  @override
  String get ppWrongPassphrase => 'Questa passphrase non è corretta.';

  @override
  String get ppWrongRecovery => 'Questo codice di recupero non è corretto.';

  @override
  String get ppUnlocked => 'Sbloccato su questo telefono';

  @override
  String get ppChanged => 'Passphrase cambiata';

  @override
  String get ppTurnedOn => 'La protezione è attiva';

  @override
  String get ppTurnedOff => 'Protezione disattivata';

  @override
  String get encIntroTitle => 'Ora i tuoi dati sono crittografati';

  @override
  String get encIntroBody =>
      'Tutto ciò che è su questo telefono viene salvato crittografato, e i backup e i dati sincronizzati vengono crittografati prima di uscirne. Non devi fare niente.';

  @override
  String get encIntroPassphrase =>
      'Vuoi un lucchetto in più? Imposta una passphrase e solo tu potrai aprire i dati sincronizzati e i backup: nemmeno noi potremo farlo. È facoltativa e, se perdi sia la passphrase sia il codice di recupero, quei dati non si possono recuperare.';

  @override
  String get encIntroSetUp => 'Imposta una passphrase';

  @override
  String get encIntroNotNow => 'Non ora';

  @override
  String get voiceFabSettingSub =>
      'Un microfono sempre a portata in Oggi, per dettare un movimento';

  @override
  String get voiceFabAskTitle => 'Aggiungere un microfono alla schermata Oggi?';

  @override
  String get voiceFabAskBody =>
      'Toccalo e di’ cosa hai speso, ad esempio “pranzo 12 e autobus 2”. Controlli tutto prima di salvare. Trascinalo dove vuoi.';

  @override
  String get voiceFabAskYes => 'Sì, aggiungi il microfono';

  @override
  String get voiceFabAskNo => 'Non ora';

  @override
  String get voiceFabAskLater =>
      'Puoi attivarlo o disattivarlo quando vuoi in Altro.';

  @override
  String get voiceFabHideTitle => 'Nascondere il microfono fluttuante?';

  @override
  String get voiceFabHideBody =>
      'Il microfono in alto in Oggi resta. Questo puoi riattivarlo in Altro.';

  @override
  String get voiceFabHide => 'Nascondi';

  @override
  String voiceReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PRONTI DA SALVARE',
      one: '1 PRONTO DA SALVARE',
      zero: 'NIENTE DI PRONTO',
    );
    return '$_temp0';
  }

  @override
  String voiceSaveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva $count',
      one: 'Salva 1',
      zero: 'Niente selezionato',
    );
    return '$_temp0';
  }

  @override
  String voiceSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti salvati',
      one: '1 movimento salvato',
    );
    return '$_temp0';
  }

  @override
  String get ppNeedsConnection =>
      'Per le impostazioni della passphrase serve internet. Connettiti a una rete e riapri questa pagina.';

  @override
  String get offlineToast =>
      'Non c’è connessione. Tutto ciò che aggiungi viene salvato su questo telefono e sincronizzato quando torni online.';

  @override
  String get backupLockedTitle => 'Sblocca questo backup';

  @override
  String get backupLockedBody =>
      'Questo backup è protetto da una passphrase. Inseriscila, o usa il codice di recupero, per aprirlo. Funziona anche senza internet.';

  @override
  String get settingsSupportDescribeFirst => 'Prima descrivi il problema';

  @override
  String get settingsSupportSent => 'Grazie! Il tuo messaggio è stato inviato.';

  @override
  String get settingsSupportSendFailed =>
      'Invio non riuscito. Riprova o scrivici direttamente via email.';

  @override
  String get settingsSupportSubjectHint => 'Di cosa si tratta?';

  @override
  String get settingsSupportMessageHint =>
      'Descrivi la tua domanda, il problema o il suggerimento…';

  @override
  String get settingsSupportHeroBody =>
      'Domande, bug o suggerimenti: scrivici e ti risponderemo.';

  @override
  String get settingsSupportTipDescription =>
      'Una descrizione chiara del problema';

  @override
  String get settingsSupportTipSteps =>
      'I passaggi per riprodurlo (se è un bug)';

  @override
  String get settingsSupportTipDevice =>
      'Il modello del dispositivo e la versione di Android';

  @override
  String settingsSupportPreferEmail(String email) {
    return 'Preferisci l’email? $email';
  }

  @override
  String get settingsSupportEmailCopied => 'Email copiata negli appunti';

  @override
  String get settingsAboutTagline => 'Il tuo compagno per le finanze personali';

  @override
  String settingsAboutVersion(String version) {
    return 'Versione: $version';
  }

  @override
  String get settingsAboutDescription =>
      'Un’app di finanza personale attenta\nalla privacy e bella da usare.';

  @override
  String settingsBaseCurrencyLabel(String currency) {
    return 'Valuta di base: $currency';
  }

  @override
  String settingsRatesLastUpdated(String when) {
    return 'Ultimo aggiornamento: $when';
  }

  @override
  String settingsEditRateTitle(String base, String target) {
    return 'Modifica tasso: $base → $target';
  }

  @override
  String settingsCurrentApiRate(String rate) {
    return 'Tasso API attuale: $rate';
  }

  @override
  String settingsMinutesAgo(int count) {
    return '$count minuti fa';
  }

  @override
  String settingsHoursAgo(int count) {
    return '$count ore fa';
  }

  @override
  String settingsDaysAgo(int count) {
    return '$count giorni fa';
  }

  @override
  String get settingsExportSectionDateRange => 'INTERVALLO DI DATE';

  @override
  String get settingsExportSectionFormat => 'FORMATO';

  @override
  String get settingsExportSectionInclude => 'INCLUDI';

  @override
  String get settingsExportAllTime => 'Tutto il periodo';

  @override
  String get settingsExportThisMonth => 'Questo mese';

  @override
  String get settingsExportLastMonth => 'Mese scorso';

  @override
  String get settingsExportLast3Months => 'Ultimi 3 mesi';

  @override
  String get settingsExportThisYear => 'Quest’anno';

  @override
  String get settingsExportPdfPremiumBody =>
      'L’esportazione CSV è gratuita: i tuoi dati sono sempre tuoi. Il report PDF impaginato, con riepiloghi e dettagli per categoria e portafoglio, è una funzione Premium.';

  @override
  String settingsExportButton(String format) {
    return 'Esporta $format';
  }

  @override
  String settingsExportFailed(String error) {
    return 'Esportazione non riuscita: $error';
  }

  @override
  String get settingsExportShareSubject => 'The Accountant - Esportazione';

  @override
  String settingsExportedCount(int count) {
    return 'Movimenti esportati: $count';
  }

  @override
  String get settingsExportPdfShareSubject =>
      'The Accountant - Report finanziario';

  @override
  String settingsExportPdfGenerated(int count) {
    return 'Report PDF creato. Movimenti inclusi: $count';
  }

  @override
  String get settingsNumberFormatCommaThousands => 'Virgola per le migliaia';

  @override
  String get settingsNumberFormatDotThousands => 'Punto per le migliaia';

  @override
  String get settingsNumberFormatSpaceThousands => 'Spazio per le migliaia';

  @override
  String get settingsNumberFormatNoSeparator => 'Nessun separatore';

  @override
  String get settingsAutoLockImmediately => 'Subito';

  @override
  String settingsAutoLockMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoLockNever => 'Mai';

  @override
  String get settingsBiometricUnavailable =>
      'Autenticazione biometrica non disponibile su questo dispositivo';

  @override
  String get settingsSetPassword => 'Imposta password';

  @override
  String get settingsChangePassword => 'Cambia password';

  @override
  String get settingsAddPasswordSubtitle =>
      'Aggiungi una password al tuo account';

  @override
  String get settingsPasswordChanged => 'Password cambiata';

  @override
  String get settingsPasswordSet => 'Password impostata';

  @override
  String get settingsClearCacheBody =>
      'La cache verrà svuotata e i dati si sincronizzeranno di nuovo alla prossima apertura dell’app. I tuoi dati non verranno eliminati.';

  @override
  String get settingsClearingCache => 'Svuotamento della cache...';

  @override
  String get settingsCacheCleared => 'Cache svuotata, sincronizzazione avviata';

  @override
  String get settingsClearCacheFailed => 'Impossibile svuotare la cache';

  @override
  String get settingsClearAllDataBody =>
      'Verranno eliminati per sempre TUTTI i tuoi movimenti, budget, portafogli, categorie e impostazioni. Non si può annullare!';

  @override
  String get settingsClearAllDataConfirmBody =>
      'Tutti i tuoi dati finanziari verranno cancellati per sempre.';

  @override
  String get settingsClearingAllData => 'Cancellazione di tutti i dati...';

  @override
  String get settingsAllDataCleared => 'Tutti i dati sono stati cancellati';

  @override
  String settingsClearDataFailed(String error) {
    return 'Impossibile cancellare i dati: $error';
  }

  @override
  String get settingsDeleteAccountBody =>
      'Si aprirà un modulo per richiedere l’eliminazione dell’account. Ci vorrà qualche giorno. Al termine, tutti i dati sul server verranno eliminati per sempre.';

  @override
  String get settingsLockAuthFailed => 'Autenticazione non riuscita. Riprova.';

  @override
  String get settingsLockError => 'Si è verificato un errore. Riprova.';

  @override
  String get settingsLockAuthenticating => 'Autenticazione...';

  @override
  String get settingsProfileNameEmpty => 'Il nome non può essere vuoto';

  @override
  String get settingsProfileUpdated => 'Profilo aggiornato';

  @override
  String get settingsProfileUpdateFailed => 'Impossibile aggiornare il profilo';

  @override
  String get settingsProfileSaveChanges => 'Salva modifiche';

  @override
  String get settingsProfileSaved => 'Salvato';

  @override
  String get settingsProfilePhotoSoon => 'Presto potrai caricare una foto';

  @override
  String get settingsProfileAccountInformation => 'Informazioni sull’account';

  @override
  String get settingsProfileMemberSince => 'Con noi da';

  @override
  String get settingsProfileUnknown => 'Sconosciuto';

  @override
  String get settingsProfileFree => 'Gratis';

  @override
  String get settingsProfileUserId => 'ID utente';

  @override
  String get settingsProfileUserIdCopied => 'ID utente copiato';

  @override
  String get settingsPremiumMonthly => 'Premium mensile';

  @override
  String get settingsPremiumYearly => 'Premium annuale';

  @override
  String get settingsPremiumLifetime => 'Premium a vita';

  @override
  String get settingsUnsavedChangesBody =>
      'Hai modifiche non salvate. Vuoi davvero uscire?';

  @override
  String settingsShareAppText(String url) {
    return 'Dai un’occhiata a The Accountant: una bellissima app di finanza personale!\n\n$url';
  }

  @override
  String get settingsShareAppSubject =>
      'The Accountant - App di finanza personale';

  @override
  String get settingsCloudSyncGateBody =>
      'Tieni i tuoi dati finanziari sincronizzati su tutti i dispositivi. Non perderli mai più.';

  @override
  String settingsSyncPushed(int count) {
    return 'Inviati: $count';
  }

  @override
  String settingsSyncPulled(int count) {
    return 'Ricevuti: $count';
  }

  @override
  String settingsSyncConflicts(int count) {
    return 'Conflitti: $count';
  }

  @override
  String get settingsSyncNowSubtitle => 'Invia e ricevi tutte le modifiche';

  @override
  String settingsSyncComplete(int pushed, int pulled) {
    return 'Sincronizzazione completata: $pushed inviati, $pulled ricevuti';
  }

  @override
  String settingsSyncIncomplete(int count, String details) {
    return 'Sincronizzazione incompleta: elementi non salvati, $count. Ci riproveremo. $details';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'Sincronizzazione non riuscita: $error';
  }

  @override
  String get settingsRestoreFromCloudSubtitle =>
      'Sostituisci i dati di questo dispositivo con quelli nel cloud';

  @override
  String get settingsRestoreFromCloudBody =>
      'TUTTI i dati su questo dispositivo verranno cancellati e sostituiti con quelli nel cloud. Le modifiche non ancora sincronizzate andranno perse. Non si può annullare.';

  @override
  String settingsRestoredFromCloud(int count) {
    return 'Elementi ripristinati dal cloud: $count';
  }

  @override
  String settingsRestoreCancelled(String details) {
    return 'Ripristino annullato: i dati su questo dispositivo sono rimasti invariati. $details';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'Ripristino non riuscito: $error';
  }

  @override
  String get settingsSyncInfoBody =>
      'I tuoi dati si sincronizzano ogni 15 minuti e quando apri l’app. Importi, nomi e note vengono crittografati su questo telefono prima della sincronizzazione, quindi il nostro server non può leggerli.';

  @override
  String settingsSyncCompletedSeconds(int seconds) {
    return 'Completata in $seconds s';
  }

  @override
  String settingsSyncCompletedMinutes(int minutes, int seconds) {
    return 'Completata in $minutes min $seconds s';
  }

  @override
  String settingsReconcileQuestion(String name) {
    return 'È questa la tua categoria “$name”?';
  }

  @override
  String get settingsReconcileSavedPending =>
      'Salvato. Verrà applicato alla prossima sincronizzazione.';

  @override
  String settingsReconcileBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Il tuo account ha già $count categorie chiamate “$name”. Dicci se usarne una come categoria dell’app o tenerle separate. Non cambia niente finché non scegli.',
      one:
          'Il tuo account ha già una categoria chiamata “$name”. Dicci se usarla come categoria dell’app o tenerla separata. Non cambia niente finché non scegli.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepMine =>
      'No, tieni la mia e aggiungine una separata';

  @override
  String get settingsReconcileNoneOfThese =>
      'Nessuna di queste, aggiungine una separata';

  @override
  String settingsReconcileKeepSeparateBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Le tue categorie “$name” restano esattamente come sono, con tutti i loro movimenti. Accanto verrà aggiunta una nuova “$name” dell’app.',
      one:
          'La tua categoria “$name” resta esattamente com’è, con tutti i suoi movimenti. Accanto verrà aggiunta una nuova “$name” dell’app.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepSeparate => 'Tieni separate';

  @override
  String settingsReconcileTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti',
      one: '1 movimento',
      zero: 'Nessun movimento',
    );
    return '$_temp0';
  }

  @override
  String settingsReconcileUseTitle(String name) {
    return 'Usare “$name”?';
  }

  @override
  String settingsReconcileUseBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Diventa la categoria “$name” dell’app e mantiene i suoi movimenti ($count) e le sue sottocategorie. Niente viene eliminato.',
      zero:
          'Diventa la categoria “$name” dell’app e mantiene tutto ciò che contiene, comprese le sottocategorie. Niente viene eliminato.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileUseThisOne => 'Usa questa';

  @override
  String settingsReconcileWillUse(String name) {
    return 'Verrà usata “$name”.';
  }

  @override
  String settingsReconcileWillAdd(String name) {
    return 'Verrà aggiunta una “$name” separata.';
  }

  @override
  String get settingsChangePasswordSubtitle =>
      'Inserisci la password attuale e scegline una nuova';

  @override
  String get settingsSetPasswordSubtitle =>
      'Aggiungi una password al tuo account per maggiore sicurezza';

  @override
  String get settingsEnterCurrentPassword => 'Inserisci la password attuale';

  @override
  String get settingsEnterNewPassword => 'Inserisci una nuova password';

  @override
  String get settingsPasswordMinLength =>
      'La password deve avere almeno 8 caratteri';

  @override
  String get settingsConfirmYourPassword => 'Conferma la password';

  @override
  String get settingsPasswordsDoNotMatch => 'Le password non coincidono';

  @override
  String get settingsPleaseWait => 'Attendi...';

  @override
  String settingsTypeToConfirm(String word) {
    return 'Scrivi \"$word\" per confermare';
  }

  @override
  String settingsPercentOfBudget(int percent) {
    return '$percent% del budget';
  }

  @override
  String get authTooManyAttempts =>
      'Troppi tentativi. Aspetta un minuto e riprova.';

  @override
  String get authServerDown =>
      'Non riusciamo a raggiungere i nostri server. Il problema è nostro: riprova tra qualche minuto.';

  @override
  String get authInitFailed => 'Impossibile avviare l’autenticazione';

  @override
  String get authSignInError => 'Si è verificato un errore durante l’accesso';

  @override
  String get authSignUpError =>
      'Si è verificato un errore durante la registrazione';

  @override
  String get authGoogleCancelled =>
      'L’accesso con Google è stato annullato o non è riuscito';

  @override
  String get authFirebaseTokenFailed =>
      'Impossibile ottenere il token ID di Firebase';

  @override
  String get authGoogleSignInError =>
      'Si è verificato un errore durante l’accesso con Google';

  @override
  String get authAccountExistsDifferentCredential =>
      'Esiste già un account con lo stesso indirizzo email ma con un metodo di accesso diverso.';

  @override
  String get authInvalidCredential =>
      'La credenziale di accesso non è valida o è scaduta.';

  @override
  String get authGoogleDisabled => 'L’accesso con Google è disattivato.';

  @override
  String get authUserDisabled => 'Questo account è stato disattivato.';

  @override
  String get authAppleSignInError =>
      'Si è verificato un errore durante l’accesso con Apple';

  @override
  String get authAppleDisabled => 'L’accesso con Apple è disattivato.';

  @override
  String get authNoPendingLink => 'Nessun account da collegare';

  @override
  String get authLinkFailed => 'Impossibile collegare l’account';

  @override
  String get authIncorrectPassword => 'Password errata. Riprova.';

  @override
  String get authSignOutError => 'Si è verificato un errore durante l’uscita';

  @override
  String get authLinkSubtitle =>
      'Esiste già un account con questa email. Inserisci la password per collegare il tuo account Google.';

  @override
  String get authEnterYourPasswordHint => 'Inserisci la password';

  @override
  String get authEnterYourPassword => 'Inserisci la tua password';

  @override
  String get authLinkInfo =>
      'Dopo il collegamento potrai accedere con email e password oppure con Google.';

  @override
  String get authEnterYourEmail => 'Inserisci la tua email';

  @override
  String get authEnterValidEmail => 'Inserisci un’email valida';

  @override
  String get authPasswordMin6 => 'La password deve avere almeno 6 caratteri';

  @override
  String get authNoAccountPrompt => 'Non hai un account? ';

  @override
  String get authForgotPasswordTitle => 'Password dimenticata';

  @override
  String get authCheckYourEmail => 'Controlla la tua email';

  @override
  String get authForgotPasswordSubtitle =>
      'Inserisci la tua email e ti invieremo un codice per reimpostare la password.';

  @override
  String authCodeSentSubtitle(String email) {
    return 'Abbiamo inviato un codice di 6 cifre a $email. Inseriscilo qui sotto con la nuova password.';
  }

  @override
  String get authEnterYourEmailHint => 'Inserisci la tua email';

  @override
  String get authSixDigitCodeHint => 'Codice di 6 cifre';

  @override
  String get authEnterTheCode => 'Inserisci il codice';

  @override
  String get authCodeIsSixDigits => 'Il codice ha 6 cifre';

  @override
  String get authCreateNewPasswordHint => 'Crea una nuova password';

  @override
  String get authReenterNewPasswordHint => 'Ripeti la nuova password';

  @override
  String get authEnterYourNameHint => 'Inserisci il tuo nome';

  @override
  String get authEnterFullName => 'Inserisci nome e cognome';

  @override
  String get authNameMin2 => 'Il nome deve avere almeno 2 caratteri';

  @override
  String get authCreatePasswordHint => 'Crea una password';

  @override
  String get authPasswordComplexity =>
      'Deve contenere una maiuscola, una minuscola e un numero';

  @override
  String get authReenterPasswordHint => 'Ripeti la password';

  @override
  String get authStrengthWeak => 'Debole';

  @override
  String get authStrengthFair => 'Discreta';

  @override
  String get authStrengthGood => 'Buona';

  @override
  String get authStrengthStrong => 'Forte';

  @override
  String authAgreeToTerms(String terms, String privacy) {
    return 'Accetto i $terms e l’$privacy';
  }

  @override
  String get authDefaultUserName => 'Utente';

  @override
  String authMemberSince(String date) {
    return 'Con noi da $date';
  }

  @override
  String get authFieldRequired => 'Questo campo è obbligatorio';

  @override
  String authSignOutFailed(String error) {
    return 'Impossibile uscire: $error';
  }

  @override
  String authPickImageFailed(String error) {
    return 'Impossibile scegliere l’immagine: $error';
  }

  @override
  String authUpdateProfileFailed(String error) {
    return 'Impossibile aggiornare il profilo: $error';
  }

  @override
  String get premiumSaveAbout44 => 'Risparmi ~44%';

  @override
  String get premiumBestValue => 'Più conveniente';

  @override
  String get premiumIapUnavailable => 'Acquisti in-app non disponibili';

  @override
  String get premiumProductNotFound => 'Prodotto non trovato';

  @override
  String get premiumPlanUnavailable =>
      'Questo piano non è disponibile sul tuo account al momento';

  @override
  String get premiumRestoreFailed => 'Impossibile ripristinare gli acquisti';

  @override
  String get premiumPurchaseFailed => 'Acquisto non riuscito';

  @override
  String get premiumVerificationFailed => 'Verifica non riuscita';

  @override
  String premiumPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni',
      one: '1 anno',
    );
    return '$_temp0';
  }

  @override
  String premiumLimitUsed(int count, int limit, String items) {
    return 'Piano gratuito, $items: $count di $limit già in uso.';
  }

  @override
  String premiumLimitUpgrade(String items) {
    return 'Passa a Premium: $items senza limiti e molto altro!';
  }

  @override
  String premiumFreeLimitMessage(int limit, String items) {
    return 'Hai raggiunto il limite del piano gratuito: $limit $items. Con Premium hai $items senza limiti.';
  }

  @override
  String get premiumLimitWallets => 'portafogli';

  @override
  String get premiumLimitCategories => 'categorie personalizzate';

  @override
  String get premiumLimitBudgets => 'budget attivi';

  @override
  String get premiumLimitObjectives => 'obiettivi attivi';

  @override
  String get premiumLimitPaymentMethods => 'metodi di pagamento';

  @override
  String get backupErrNotJson =>
      'Questo file non è un backup: non è leggibile come JSON.';

  @override
  String get backupErrNotOurs =>
      'Questo file non è un backup di The Accountant.';

  @override
  String get backupErrNewerVersion =>
      'Questo backup è stato creato da una versione più recente dell’app. Aggiorna The Accountant e riprova.';

  @override
  String backupErrTooOld(int version, int oldest) {
    return 'Questo backup viene da una versione dell’app troppo vecchia per essere letta (database $version, minimo supportato $oldest).';
  }

  @override
  String get backupErrNoData => 'Questo backup non contiene dati.';

  @override
  String backupErrSectionDamaged(String section) {
    return 'La sezione “$section” di questo backup è danneggiata.';
  }

  @override
  String get backupErrNoHeader =>
      'A questo backup manca l’intestazione che dice che cos’è.';

  @override
  String get backupErrNoSchemaVersion =>
      'Questo backup non indica da quale versione del database proviene, quindi non può essere ripristinato in sicurezza.';

  @override
  String get backupErrNoDate =>
      'Questo backup non indica quando è stato fatto.';

  @override
  String get backupErrDamaged => 'Questo file di backup è danneggiato.';

  @override
  String get backupErrWrongKey =>
      'Questo backup appartiene a un altro account, oppure il file è stato modificato. Per ripristinarlo, accedi con l’account che lo ha creato.';

  @override
  String get backupErrNoPassphraseLock =>
      'Questo backup non si può aprire con una passphrase.';

  @override
  String get backupErrNeedsSecret =>
      'Questo backup è protetto da una passphrase. Inseriscila, o usa il codice di recupero, per ripristinarlo.';

  @override
  String get backupErrWrongSecret =>
      'Questa passphrase o questo codice di recupero non apre il backup.';

  @override
  String backupErrNewerSchema(int version, int supported) {
    return 'Questo backup è stato creato da una versione più recente dell’app (database $version, questa versione legge fino a $supported). Aggiorna The Accountant e riprova.';
  }

  @override
  String backupDriveUnreachable(String error) {
    return 'Impossibile raggiungere Google Drive: $error';
  }

  @override
  String get backupDriveNotAllowed =>
      'The Accountant non ha ancora il permesso di usare Google Drive.';

  @override
  String get backupDriveNoFolder =>
      'Google Drive non ha creato la cartella per i backup.';

  @override
  String get backupDriveNoFileId =>
      'Google Drive ha accettato il backup ma non ha detto dove l’ha messo.';

  @override
  String get backupDriveTimeout =>
      'Google Drive ci sta mettendo troppo a rispondere. Riprova più tardi.';

  @override
  String get backupDriveOffline =>
      'Nessuna connessione a Google Drive. Riprova quando torni online.';

  @override
  String get backupDriveDenied =>
      'Google Drive ha rifiutato la richiesta. Concedi di nuovo l’accesso e riprova.';

  @override
  String get backupDriveFileGone => 'Quel backup non è più su Google Drive.';

  @override
  String backupDriveHttpError(int status, String reason) {
    return 'Google Drive ha risposto $status. $reason';
  }

  @override
  String get backupDriveTryAgainSoon => 'Riprova tra un momento.';

  @override
  String backupTakeFailed(String error) {
    return 'Impossibile eseguire il backup: $error';
  }

  @override
  String get backupUnrestorableNewer =>
      'Creato da una versione più recente dell’app.';

  @override
  String get backupUnrestorableOlder =>
      'Troppo vecchio per questa versione dell’app.';

  @override
  String get backupKeyUnusable =>
      'Il server ha inviato una chiave di crittografia non utilizzabile. Riprova più tardi.';

  @override
  String get backupKeyNeedsSignIn =>
      'Accedi per creare o ripristinare un backup: i backup sono crittografati con il tuo account.';

  @override
  String get backupKeyNeedsInternet =>
      'Connettiti a internet una volta per crittografare i tuoi dati, poi riprova.';

  @override
  String get backupKeyLocked =>
      'I tuoi dati sono protetti da una passphrase. Prima sbloccali su questo dispositivo.';

  @override
  String get backupFrequencyManual => 'Solo quando lo chiedo';

  @override
  String get backupFrequencyDaily => 'Ogni giorno';

  @override
  String get backupFrequencyWeekly => 'Ogni settimana';

  @override
  String get backupFrequencyMonthly => 'Ogni mese';

  @override
  String get backupIntro =>
      'Un backup è un unico file con tutto ciò che c’è su questo dispositivo: ogni movimento, conto, budget e obiettivo. Tienine uno al sicuro e non perderai mai niente per sempre.';

  @override
  String get backupSectionOnDevice => 'SU QUESTO DISPOSITIVO';

  @override
  String get backupSectionGoogleDrive => 'Google Drive';

  @override
  String get backupSectionInDrive => 'Backup su Drive';

  @override
  String backupBackedUpCount(int count) {
    return 'Elementi salvati nel backup: $count.';
  }

  @override
  String get backupSaveDialogTitle => 'Salva backup';

  @override
  String get backupChooseFileTitle => 'Scegli un file di backup';

  @override
  String backupFileUnreadable(String error) {
    return 'Impossibile leggere il file: $error';
  }

  @override
  String backupTakenOn(String date) {
    return 'Creato il $date.';
  }

  @override
  String backupTakenOnDevice(String date, String device) {
    return 'Creato il $date su $device.';
  }

  @override
  String backupBelongedTo(String email) {
    return 'Apparteneva a $email.';
  }

  @override
  String get backupDifferentAccountWarning =>
      'Non è l’account con cui hai effettuato l’accesso qui. Il ripristino metterà i dati di un’altra persona su questo dispositivo.';

  @override
  String get backupRestoreEraseWarning =>
      'Tutto ciò che c’è ora su questo dispositivo verrà cancellato e sostituito. Ciò che non è ancora sincronizzato andrà perso. Non si può annullare.';

  @override
  String backupRestoredCount(int count) {
    return 'Elementi ripristinati: $count.';
  }

  @override
  String backupRestoredPartial(int count) {
    return 'Elementi ripristinati: $count. Una parte del file non era adatta a questa versione ed è stata esclusa.';
  }

  @override
  String backupRestoreFailed(String error) {
    return 'Niente è stato modificato: il ripristino non è riuscito: $error';
  }

  @override
  String get backupConnectDriveSubtitle =>
      'I backup vanno in una cartella privata che solo questa app può aprire. Gli altri tuoi file non vengono mai letti.';

  @override
  String get backupDriveConnectedTitle => 'Google Drive collegato';

  @override
  String backupDriveFolderFirst(String folder) {
    return 'I backup di questo dispositivo andranno in una cartella chiamata “$folder” nel tuo Drive.';
  }

  @override
  String backupDriveFolder(String folder) {
    return 'I backup vanno in “$folder” nel tuo Drive.';
  }

  @override
  String get backupNoneYet =>
      'Ancora nessun backup caricato da questo dispositivo';

  @override
  String backupLastBackedUp(String date) {
    return 'Ultimo backup $date';
  }

  @override
  String backupKeepSubtitle(int count) {
    return '$count backup: i più vecchi vengono rimossi quando ne arriva uno nuovo';
  }

  @override
  String get backupDisconnectSubtitle =>
      'Ferma i backup automatici. Ciò che è già salvato non viene eliminato.';

  @override
  String backupListFailed(String error) {
    return 'Impossibile elencare i tuoi backup: $error';
  }

  @override
  String get backupDriveNotGranted => 'Accesso a Google Drive non concesso.';

  @override
  String get backupDriveConnected => 'Google Drive collegato.';

  @override
  String backupDriveConnectFailed(String error) {
    return 'Impossibile collegare Google Drive: $error';
  }

  @override
  String get backupDisconnectBody =>
      'I backup automatici si fermano. Quelli già su Drive restano dove sono, e puoi ricollegarti quando vuoi.';

  @override
  String backupSavedToDrive(String name) {
    return '$name salvato su Google Drive.';
  }

  @override
  String backupCopyFailed(String error) {
    return 'Impossibile salvare il backup: $error';
  }

  @override
  String get backupDeleteBody => 'Verrà rimosso per sempre da Google Drive.';

  @override
  String get backupRefresh => 'Aggiorna';

  @override
  String get ppErrKdfParams =>
      'Parametri di derivazione della chiave non accettabili.';

  @override
  String get ppErrKdfAlgorithm =>
      'Algoritmo di derivazione della chiave sconosciuto.';

  @override
  String get onboardingIntroAccountsTitle => 'Tutti i conti, un solo saldo';

  @override
  String get onboardingIntroAccountsBody =>
      'Contanti, carte e risparmi fianco a fianco, per vedere quanto ti resta davvero.';

  @override
  String get onboardingIntroBudgetsTitle => 'Budget che ti avvisano in tempo';

  @override
  String get onboardingIntroBudgetsBody =>
      'Imposta un limite per categoria. L’app tiene d’occhio il totale e ti avvisa prima che lo superi, non dopo.';

  @override
  String get onboardingIntroAskTitle => 'Chiedi delle tue spese';

  @override
  String get onboardingIntroAskBody =>
      'Scansiona uno scontrino, o chiedi dove sono finiti i soldi il mese scorso, e ricevi una risposta basata sui tuoi dati.';

  @override
  String get onboardingIntroThemeTitle => 'Rendila tua';

  @override
  String get onboardingIntroThemeBody =>
      'Scegli un tema ora, o cambialo quando vuoi dalle impostazioni.';

  @override
  String get onboardingCreateYourAccount => 'Crea il tuo account';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingCurrencyInfo =>
      'Sarà la tua valuta principale. Più avanti potrai aggiungere conti in altre valute.';

  @override
  String get onboardingTypeCash => 'Contanti';

  @override
  String get onboardingTypeBank => 'Conto bancario';

  @override
  String get onboardingTypeCard => 'Carta di credito';

  @override
  String get onboardingTypeDeposit => 'Deposito';

  @override
  String get onboardingTypeInvestment => 'Investimento';

  @override
  String get onboardingTypeAsset => 'Bene';

  @override
  String onboardingDayN(int day) {
    return 'Giorno $day';
  }

  @override
  String get onboardingAllSet => 'È tutto pronto!';

  @override
  String onboardingCompleteFailed(String error) {
    return 'Impossibile completare la configurazione: $error';
  }

  @override
  String get onboardingSkipFailed => 'Impossibile saltare la configurazione';

  @override
  String get startupOfflineConfirmBody =>
      'I tuoi dati restano esattamente dove sono: niente verrà eliminato, né su questo dispositivo né nel cloud.\n\nMa se l’account ha dei dati salvati, ciò che aggiungi ora si affiancherà a quelli quando li ripristinerai, e potresti ritrovarti con dei doppioni da sistemare.';

  @override
  String get startupDataInCloudTitle => 'I tuoi dati ti aspettano nel cloud';

  @override
  String get startupLoadFailedTitle =>
      'Non siamo riusciti a caricare il tuo account';

  @override
  String get startupGenericReason =>
      'Qualcosa è andato storto durante il controllo di questo account.';

  @override
  String get startupUseWithoutRestoring => 'Usa l’app senza ripristinare';

  @override
  String get legalTermsTab => 'Termini';

  @override
  String get legalConsent =>
      'Ho letto e accetto l’Informativa sulla privacy e i Termini e condizioni';

  @override
  String get walkthroughGotIt => 'Ho capito!';

  @override
  String get settingsFaqSectionGettingStarted => 'Primi passi';

  @override
  String get settingsFaq01Question => 'Come aggiungo un movimento?';

  @override
  String get settingsFaq01Answer =>
      'Tocca il pulsante + in basso nella schermata iniziale. Inserisci l’importo, scegli una categoria e un portafoglio e, se vuoi, aggiungi delle note. Tocca Salva per registrare il movimento.';

  @override
  String get settingsFaq02Question =>
      'Qual è la differenza tra portafogli e categorie?';

  @override
  String get settingsFaq02Answer =>
      'I portafogli indicano dove si trova il tuo denaro (es. Contanti, Conto bancario, Carta di credito). Le categorie descrivono per cosa l’hai speso o da dove arriva (es. Cibo, Stipendio, Svago).';

  @override
  String get settingsFaq03Question =>
      'Come personalizzo il formato di data e numeri?';

  @override
  String get settingsFaq03Answer =>
      'Vai in Impostazioni > Impostazioni regionali. Puoi cambiare la valuta predefinita, il formato della data (es. DD/MM/YYYY o MM/DD/YYYY) e quello dei numeri (es. 1,234.56 o 1.234,56). Un’anteprima ti mostra subito il risultato.';

  @override
  String get settingsFaqSectionTransactions => 'Movimenti';

  @override
  String get settingsFaq04Question => 'Posso seguire i movimenti ricorrenti?';

  @override
  String get settingsFaq04Answer =>
      'Sì! Quando aggiungi un movimento, attiva l’opzione “Ricorrente”. Puoi farlo ripetere ogni giorno, settimana, mese o anno. L’app creerà questi movimenti da sola.';

  @override
  String get settingsFaq05Question => 'Come trasferisco denaro tra portafogli?';

  @override
  String get settingsFaq05Answer =>
      'Quando aggiungi un movimento, scegli “Trasferimento” come tipo. Scegli il portafoglio di partenza, quello di arrivo e inserisci l’importo. L’app lo toglie dal primo e lo aggiunge al secondo.';

  @override
  String get settingsFaq06Question => 'Cosa sono i movimenti in arrivo?';

  @override
  String get settingsFaq06Answer =>
      'Sono spese o entrate future che prevedi ma non hai ancora pagato. Non toccano il saldo del portafoglio finché non li segni come pagati. Trovi quelli scaduti e in arrivo nella sezione dei movimenti.';

  @override
  String get settingsFaq07Question => 'Come seguo gli abbonamenti?';

  @override
  String get settingsFaq07Answer =>
      'Quando aggiungi un movimento, imposta il tipo speciale su Abbonamento. Verrà segnato come pagamento ricorrente per un servizio. Puoi vedere tutti i tuoi abbonamenti in un unico posto e controllare quanto spendi al mese.';

  @override
  String get settingsFaq08Question => 'Come funzionano crediti e debiti?';

  @override
  String get settingsFaq08Answer =>
      'Usa Credito per il denaro che hai prestato e Debito per quello che hai ricevuto in prestito. Ogni voce tiene conto dell’importo, di chi deve a chi e di quanto è già stato pagato. Puoi registrare pagamenti parziali e segnare un debito come saldato quando è restituito per intero.';

  @override
  String get settingsFaq09Question =>
      'Posso aggiungere note o scontrini ai movimenti?';

  @override
  String get settingsFaq09Answer =>
      'Sì! Quando aggiungi o modifichi un movimento puoi scrivere nel campo note. Puoi anche scansionare uno scontrino: importo, data e negozio vengono compilati, tu devi solo controllare.';

  @override
  String get settingsFaqSectionWalletsCurrencies => 'Portafogli e valute';

  @override
  String get settingsFaq10Question => 'Come gestisco più conti?';

  @override
  String get settingsFaq10Answer =>
      'Apri Altro > Portafogli, oppure tocca Portafogli sulla scheda del patrimonio in Oggi. Aggiungine quanti ne vuoi: contanti, conti bancari, carte di credito e altro. Ogni portafoglio ha nome, icona, colore e valuta. Le carte hanno anche un limite e un giorno di fatturazione, così vedi quanto ti resta.';

  @override
  String get settingsFaq11Question => 'Posso usare più valute?';

  @override
  String get settingsFaq11Answer =>
      'Sì! Ogni portafoglio può avere la sua valuta. L’app converte gli importi automaticamente con i tassi di cambio aggiornati. Puoi anche impostare tassi personalizzati in Impostazioni > Impostazioni regionali.';

  @override
  String get settingsFaq12Question => 'Come funziona la conversione di valuta?';

  @override
  String get settingsFaq12Answer =>
      'Ogni portafoglio può avere una valuta diversa e l’app converte gli importi automaticamente con tassi di cambio aggiornati ogni poche ore. Puoi anche impostare tassi personalizzati per qualsiasi coppia di valute in Impostazioni > Impostazioni regionali. L’app supporta più di 150 valute con aggiornamento automatico dei tassi.';

  @override
  String get settingsFaq13Question =>
      'Cosa succede se elimino una categoria che contiene movimenti?';

  @override
  String get settingsFaq13Answer =>
      'Quei movimenti passano a “Senza categoria”. Poi puoi assegnarli a un’altra categoria o lasciarli così.';

  @override
  String get settingsFaq14Question =>
      'Cosa sono le sottocategorie e come si usano?';

  @override
  String get settingsFaq14Answer =>
      'Puoi creare sottocategorie dentro qualsiasi categoria principale per avere più dettaglio. Ad esempio, dentro “Cibo” potresti avere “Spesa alimentare”, “Ristoranti” e “Caffè”. Le sottocategorie ti aiutano a vedere con precisione dove vanno i tuoi soldi.';

  @override
  String get settingsFaq15Question => 'Cos’è una correzione del saldo?';

  @override
  String get settingsFaq15Answer =>
      'Una correzione del saldo ti permette di sistemare il saldo di un portafoglio quando non coincide con la cifra reale. Crea un movimento speciale che riporta il saldo alla realtà, senza dover aggiungere a mano entrate o spese.';

  @override
  String get settingsFaqSectionBudgetsGoals => 'Budget e obiettivi';

  @override
  String get settingsFaq16Question => 'Come imposto un budget?';

  @override
  String get settingsFaq16Answer =>
      'Vai su Altro > Budget e creane uno. Scegli nome, limite, periodo (giornaliero, settimanale, mensile, annuale o personalizzato) e categorie. Ricevi un avviso quando ti avvicini al limite e un altro se lo superi.';

  @override
  String get settingsFaq17Question => 'Cosa sono gli obiettivi di risparmio?';

  @override
  String get settingsFaq17Answer =>
      'Gli obiettivi di risparmio ti permettono di fissare una somma da mettere da parte. Crea un obiettivo nella sezione Obiettivi, imposta il traguardo e collega i movimenti per seguire i progressi. L’app mostra una barra e la percentuale raggiunta.';

  @override
  String get settingsFaq18Question => 'Come seguo un prestito?';

  @override
  String get settingsFaq18Answer =>
      'Crea un obiettivo di tipo Prestito nella sezione Obiettivi con l’importo totale dovuto. Man mano che paghi, collega quei movimenti al prestito per seguire la restituzione. L’app mostra quanto hai pagato e quanto resta.';

  @override
  String get settingsFaqSectionDataSync => 'Dati e sincronizzazione';

  @override
  String get settingsFaq19Question =>
      'Come funziona la sincronizzazione cloud?';

  @override
  String get settingsFaq19Answer =>
      'La sincronizzazione cloud tiene i tuoi dati allineati su tutti i dispositivi. Vai in Impostazioni > Gestione dati > Sincronizzazione cloud per attivarla. Parte da sola ogni 15 minuti e quando apri l’app. Puoi anche toccare “Sincronizza ora” per farlo subito. È una funzione Premium.';

  @override
  String get settingsFaq20Question => 'Come esporto i miei dati?';

  @override
  String get settingsFaq20Answer =>
      'Vai su Altro > Esporta dati. Scegli le date e tocca Esporta. Il CSV, per i fogli di calcolo, è gratis. Il report PDF fa parte di Premium, oppure puoi sbloccarne uno guardando un breve annuncio.';

  @override
  String get settingsFaq21Question => 'Cosa succede se cancello i miei dati?';

  @override
  String get settingsFaq21Answer =>
      'Vai in Impostazioni > Privacy e sicurezza. “Svuota cache” rimuove i dati temporanei e avvia una nuova sincronizzazione senza eliminare i movimenti. “Cancella tutti i dati” elimina tutto per sempre: dovrai scrivere DELETE per confermare. Non si può annullare.';

  @override
  String get settingsFaqSectionPremiumAiFeatures => 'Premium e funzioni AI';

  @override
  String get settingsFaq22Question => 'Quali funzioni sono incluse in Premium?';

  @override
  String get settingsFaq22Answer =>
      'Premium ti dà AI illimitata (il coach, i riepiloghi mensili, la lettura degli scontrini e l’aggiunta con una descrizione), sincronizzazione cloud tra dispositivi, report PDF e tutti i temi premium, senza pubblicità.';

  @override
  String get settingsFaq23Question => 'Quali sono i limiti del piano gratuito?';

  @override
  String get settingsFaq23Answer =>
      'Non ci sono limiti per portafogli, categorie, budget, obiettivi o metodi di pagamento. Anche i backup e l’esportazione CSV sono gratis. La versione gratuita include 10 richieste AI al mese, e puoi averne altre guardando un breve annuncio.';

  @override
  String get settingsFaq24Question => 'Cosa può fare l’assistente AI?';

  @override
  String get settingsFaq24Answer =>
      'Il coach del denaro risponde alle domande sui tuoi soldi: dove sono finiti, se stai rispettando budget e obiettivi, quali scadenze sono in arrivo e come spendere meno o risparmiare di più. Vede un riepilogo delle tue cifre (totali, categorie, budget, obiettivi, scadenze e movimenti recenti), così le risposte usano i tuoi numeri reali, e dopo ogni risposta suggerisce altre domande. Offre indicazioni generali, non una consulenza finanziaria professionale. Le conversazioni vengono salvate, così puoi riprenderle da dove le avevi lasciate, e puoi eliminarle quando vuoi.';

  @override
  String get settingsFaq25Question => 'Come funzionano le analisi AI?';

  @override
  String get settingsFaq25Answer =>
      'Il riepilogo mensile (Analisi > Andamento spese) confronta questo mese con quello scorso: entrate, spese e come è cambiata ogni categoria. Tocca Scrivi il mio riepilogo e l’AI coglie ciò che spicca e ti suggerisce una cosa da provare. I numeri sono gratis per tutti; il testo scritto dall’AI usa una richiesta AI.';

  @override
  String get settingsFaq26Question => 'Cos’è la categorizzazione intelligente?';

  @override
  String get settingsFaq26Answer =>
      'Quando assegni a mano la categoria a un movimento, l’app ricorda a quale categoria appartiene quel titolo e la sceglie per te la volta dopo (puoi vedere e modificare queste scelte in Regole sui titoli). Per qualcosa di nuovo, tocca il pulsante con le stelline nella schermata di aggiunta e usa Descrivilo: scrivi ad esempio “pranzo 12 ieri con la carta” e l’AI compila importo, data, categoria e conto, che poi controlli tu.';

  @override
  String get settingsFaq27Question =>
      'Come funziona lo scanner di scontrini con l’AI?';

  @override
  String get settingsFaq27Answer =>
      'Scatta o scegli la foto di uno scontrino. Il telefono legge il testo sul dispositivo e propone negozio e totale. Tocca Leggi con l’AI e l’AI ricava il totale giusto, la data, ogni articolo e la categoria adatta, anche su uno scontrino rovinato; viene inviato solo il testo, mai la foto. Puoi controllare e correggere prima di salvare. La lettura con l’AI usa una richiesta AI.';

  @override
  String get settingsFaq28Question =>
      'Quante richieste AI ho e a cosa servono gli annunci?';

  @override
  String get settingsFaq28Answer =>
      'Tutti hanno 10 richieste AI gratuite al mese, che si rinnovano il giorno 1. Se ne vuoi di più, puoi scegliere di guardare un breve annuncio per ottenerne un’altra, fino a 10 in più al mese. Gli annunci possono anche sbloccare la prova di 24 ore di un tema Premium o un’esportazione PDF. Un annuncio parte solo dopo che hai toccato un pulsante e confermato; non ci sono banner e niente compare da solo. Con Premium hai AI illimitata e tutto il resto senza nessun annuncio.';

  @override
  String get settingsFaq29Question => 'Come gestisco il mio acquisto Premium?';

  @override
  String get settingsFaq29Answer =>
      'Il tuo piano viene addebitato dallo store da cui hai scaricato l’app. Apri lì le impostazioni degli abbonamenti per vederlo, cambiarlo o annullarlo. Premium è disponibile mensile, annuale o a vita con un pagamento unico.';

  @override
  String get settingsFaqSectionPrivacySecurity => 'Privacy e sicurezza';

  @override
  String get settingsFaq30Question => 'Come imposto il blocco biometrico?';

  @override
  String get settingsFaq30Answer =>
      'Vai in Impostazioni > Privacy e sicurezza e attiva Blocco biometrico. Da quel momento servirà l’impronta o il volto per aprire l’app. Puoi anche impostare il blocco automatico dopo un periodo di inattività.';

  @override
  String get settingsFaq31Question => 'I miei dati finanziari sono al sicuro?';

  @override
  String get settingsFaq31Answer =>
      'Sì. Tutti i tuoi dati sono salvati sul tuo dispositivo. Se attivi la sincronizzazione cloud, vengono crittografati durante il trasferimento. Non condividiamo mai i tuoi dati finanziari con terzi. Puoi leggere la nostra Informativa sulla privacy in Impostazioni > Informazioni.';

  @override
  String get txnLoadPaymentMethodsFailed =>
      'Impossibile caricare i metodi di pagamento';

  @override
  String get txnAddPaymentMethodFailed =>
      'Impossibile aggiungere il metodo di pagamento';

  @override
  String get txnPaymentMethodNotFound => 'Metodo di pagamento non trovato';

  @override
  String get txnUpdatePaymentMethodFailed =>
      'Impossibile aggiornare il metodo di pagamento';

  @override
  String get txnDeletePaymentMethodFailed =>
      'Impossibile eliminare il metodo di pagamento';

  @override
  String txnLoadFailed(String error) {
    return 'Impossibile caricare i movimenti: $error';
  }

  @override
  String get txnAddFailed => 'Impossibile aggiungere il movimento';

  @override
  String txnAddFailedWithError(String error) {
    return 'Impossibile aggiungere il movimento: $error';
  }

  @override
  String get txnNotFound => 'Movimento non trovato';

  @override
  String get txnUpdateFailed => 'Impossibile aggiornare il movimento';

  @override
  String txnNotATransfer(String id) {
    return 'Il movimento $id non è un trasferimento';
  }

  @override
  String txnUpdateTransferFailed(String error) {
    return 'Impossibile aggiornare il trasferimento: $error';
  }

  @override
  String get txnDeleteFailed => 'Impossibile eliminare il movimento';

  @override
  String txnLoadTransfersFailed(String error) {
    return 'Impossibile caricare i trasferimenti: $error';
  }

  @override
  String txnCreateTransferFailed(String error) {
    return 'Impossibile creare il trasferimento: $error';
  }

  @override
  String txnDeleteTransferFailed(String error) {
    return 'Impossibile eliminare il trasferimento: $error';
  }

  @override
  String txnLoadDataFailed(String error) {
    return 'Impossibile caricare i dati: $error';
  }

  @override
  String txnMarkPaidFailed(String error) {
    return 'Impossibile segnare come pagato: $error';
  }

  @override
  String txnMarkUnpaidFailed(String error) {
    return 'Impossibile segnare come non pagato: $error';
  }

  @override
  String txnSkipFailed(String error) {
    return 'Impossibile saltare il movimento: $error';
  }

  @override
  String creditReceivedTitle(String title) {
    return 'Ricevuto: $title';
  }

  @override
  String creditPaidTitle(String title) {
    return 'Pagato: $title';
  }

  @override
  String creditReversedTitle(String title) {
    return 'Stornato: $title';
  }

  @override
  String creditMarkSettledFailed(String error) {
    return 'Impossibile segnare come saldato: $error';
  }

  @override
  String get creditPaymentMustBePositive =>
      'L’importo del pagamento deve essere maggiore di zero';

  @override
  String creditRecordPaymentFailed(String error) {
    return 'Impossibile registrare il pagamento: $error';
  }

  @override
  String creditMarkPendingFailed(String error) {
    return 'Impossibile segnare come da saldare: $error';
  }

  @override
  String creditRemaining(String amount) {
    return 'Resta: $amount';
  }

  @override
  String creditPaymentRecorded(String amount) {
    return 'Pagamento di $amount registrato';
  }

  @override
  String creditMarkedCollected(String title) {
    return '“$title” segnato come restituito';
  }

  @override
  String get importFieldDescription => 'Descrizione';

  @override
  String get importFieldDirection => 'Tipo (entrata/uscita)';

  @override
  String get importMissingDate => 'una colonna per la data';

  @override
  String get importMissingAmount => 'una colonna per l’importo';

  @override
  String importColumnN(int index) {
    return 'Colonna $index';
  }

  @override
  String get importNoDate => 'Nessuna data';

  @override
  String importDateMismatch(String date, String format) {
    return 'La data “$date” non corrisponde a $format';
  }

  @override
  String get importAnyKnownFormat => 'nessun formato conosciuto';

  @override
  String get importNoAmount => 'Nessun importo';

  @override
  String get importIntro =>
      'Esporta un CSV dalla tua banca e aprilo qui. Le colonne vengono riconosciute da sole, e niente viene aggiunto finché non hai visto esattamente come sarà.';

  @override
  String get importSavedBanks => 'BANCHE SALVATE';

  @override
  String get importChooseStatement => 'Scegli un estratto conto';

  @override
  String get importNoRows => 'Il file non contiene righe.';

  @override
  String importUsingSavedMapping(String name) {
    return 'Uso l’abbinamento salvato per $name.';
  }

  @override
  String importCouldNotRead(String error) {
    return 'Impossibile leggere il file: $error';
  }

  @override
  String importForgetTitle(String name) {
    return 'Dimenticare $name?';
  }

  @override
  String get importForgetBody =>
      'La prossima volta dovrai abbinare di nuovo le colonne.';

  @override
  String get importColumnsHeader => 'COLONNE';

  @override
  String get importHowToRead => 'COME LEGGERE I VALORI';

  @override
  String get importWhereItGoes => 'DOVE VA';

  @override
  String get importWhatWillBeAdded => 'COSA VERRÀ AGGIUNTO';

  @override
  String importRowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe',
      one: '1 riga',
    );
    return '$_temp0';
  }

  @override
  String importColumnsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colonne',
      one: '1 colonna',
    );
    return '$_temp0';
  }

  @override
  String importSeparatedBy(String separator) {
    return 'valori separati da $separator';
  }

  @override
  String importMappedAs(String name) {
    return 'abbinato come $name';
  }

  @override
  String get importDelimCommas => 'virgole';

  @override
  String get importDelimSemicolons => 'punti e virgola';

  @override
  String get importDelimTabs => 'tabulazioni';

  @override
  String get importDelimPipes => 'barre verticali';

  @override
  String get importRequired => 'Obbligatorio';

  @override
  String get importNotImported => 'Non importato';

  @override
  String get importEmptySample => 'vuoto';

  @override
  String get importPickDateColumnFirst =>
      'Prima scegli una colonna per la data.';

  @override
  String importDateDoesNotFit(String sample) {
    return '“$sample” non corrisponde a questo formato.';
  }

  @override
  String importDateReadsAs(String sample, String date) {
    return '“$sample” si legge $date';
  }

  @override
  String get importDecimalAuto => 'Ricavato dal file';

  @override
  String get importDecimalFullStop => 'Un punto, come in 1,234.56';

  @override
  String get importDecimalComma => 'Una virgola, come in 1.234,56';

  @override
  String get importDuplicatesHint =>
      'Confronta giorno, importo e descrizione: se reimporti un estratto conto che si sovrappone, niente viene duplicato';

  @override
  String importStillNeeds(String item) {
    return 'Manca ancora $item.';
  }

  @override
  String importStillNeedsBoth(String first, String second) {
    return 'Mancano ancora $first e $second.';
  }

  @override
  String get importNothingReadable =>
      'Con queste impostazioni non si riesce a leggere niente nel file. Controlla il formato della data e quale colonna contiene l’importo.';

  @override
  String importTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti',
      one: '1 movimento',
    );
    return '$_temp0';
  }

  @override
  String importAmountIn(String amount) {
    return '$amount in entrata';
  }

  @override
  String importAmountOut(String amount) {
    return '$amount in uscita';
  }

  @override
  String importAndMore(int count) {
    return 'e altri $count';
  }

  @override
  String importLinesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe verranno saltate',
      one: '1 riga verrà saltata',
    );
    return '$_temp0';
  }

  @override
  String importLinesSkippedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe verranno saltate.',
      one: '1 riga verrà saltata.',
    );
    return '$_temp0';
  }

  @override
  String importLineProblem(int line, String problem) {
    return 'Riga $line: $problem';
  }

  @override
  String get importAddAccountFirst => 'Prima aggiungi un conto';

  @override
  String importImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importa $count movimenti',
      one: 'Importa 1 movimento',
    );
    return '$_temp0';
  }

  @override
  String importConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importare $count movimenti?',
      one: 'Importare 1 movimento?',
    );
    return '$_temp0';
  }

  @override
  String get importConfirmBody =>
      'Verranno aggiunti ai tuoi dati e caricati alla prossima sincronizzazione.';

  @override
  String get importConfirmDuplicates =>
      'Ciò che è già presente nello stesso giorno, con lo stesso importo e la stessa descrizione, non viene toccato.';

  @override
  String importFailed(String error) {
    return 'Importazione non riuscita: $error';
  }

  @override
  String importImportedTitle(int count) {
    return 'Importati: $count';
  }

  @override
  String importSkippedDuplicates(int count) {
    return 'Già presenti e lasciati com’erano: $count.';
  }

  @override
  String importUnreadableLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe non sono leggibili.',
      one: '1 riga non è leggibile.',
    );
    return '$_temp0';
  }

  @override
  String importNewCategories(String names) {
    return 'Nuove categorie: $names.';
  }

  @override
  String importUnmatchedAccounts(String names) {
    return 'Questi nomi di conto non corrispondono a nessuno dei tuoi, quindi le loro righe sono andate nel conto che hai scelto: $names.';
  }

  @override
  String get importRememberBody =>
      'Il prossimo file con queste stesse colonne verrà abbinato così, senza chiedere.';

  @override
  String get importNoHeaderCannotSave =>
      'Un file senza titoli di colonna non può essere riconosciuto di nuovo, quindi non c’è niente da abbinare.';

  @override
  String get importTemplateSaved =>
      'Salvato. D’ora in poi varrà per i file con queste colonne.';

  @override
  String get txnTransferSameWallet =>
      'Il portafoglio di partenza e quello di arrivo devono essere diversi';

  @override
  String get txnTransferAmountPositive =>
      'L’importo del trasferimento deve essere maggiore di zero';

  @override
  String get txnTransferFeeNegative => 'La commissione non può essere negativa';

  @override
  String txnSourceWalletNotFound(String id) {
    return 'Portafoglio di partenza non trovato: $id';
  }

  @override
  String txnDestinationWalletNotFound(String id) {
    return 'Portafoglio di arrivo non trovato: $id';
  }

  @override
  String txnTransferTitle(String from, String to) {
    return 'Trasferimento: $from → $to';
  }

  @override
  String txnTransferWalletsMissing(String source, String destination) {
    return 'Per un trasferimento devono esistere entrambi i portafogli (partenza: $source, arrivo: $destination).';
  }

  @override
  String txnTransferSameCurrencyReceived(
    String source,
    String destination,
    String currency,
  ) {
    return 'Un trasferimento nella stessa valuta sposta una sola cifra: $source e $destination sono entrambi in $currency, quindi l’importo ricevuto non può essere diverso.';
  }

  @override
  String txnTransferNoRate(String from, String to, String destination) {
    return 'Non c’è un tasso di cambio tra $from e $to: inserisci quanto è arrivato davvero su $destination.';
  }

  @override
  String txnTransferReceivedPositive(String destination) {
    return 'L’importo ricevuto deve essere maggiore di zero. Inserisci quanto è arrivato davvero su $destination.';
  }

  @override
  String txnFeeTitle(String title) {
    return 'Commissione: $title';
  }

  @override
  String txnNotFoundWithId(String id) {
    return 'Movimento non trovato: $id';
  }

  @override
  String get txnNotATransferNoPair =>
      'Il movimento non è un trasferimento (nessun movimento abbinato)';

  @override
  String txnPairedNotFound(String id) {
    return 'Movimento abbinato $id non trovato: non è possibile modificare solo metà di un trasferimento.';
  }

  @override
  String walletNoSuchAccount(String id) {
    return 'Conto inesistente: $id';
  }

  @override
  String get walletCorrectionTitle => 'Correzione del saldo';

  @override
  String walletCorrectionNote(String name) {
    return '$name allineato al suo saldo reale.';
  }

  @override
  String get walletMergeIntoItself =>
      'Un conto non può essere unito a se stesso.';

  @override
  String get walletMergeBothMustExist =>
      'Per unire due conti devono esistere entrambi.';

  @override
  String walletMergeNoRate(String from, String to) {
    return 'Non c’è un tasso di cambio tra $from e $to, quindi per ora questi conti non si possono unire.';
  }

  @override
  String get walletMergeAdjustmentTitle => 'Rettifica per unione';

  @override
  String walletMergeAdjustmentNote(String name) {
    return 'Il tasso usato per un trasferimento tra questi conti è diverso da quello usato per unire $name. Questa voce registra la differenza, così il totale non cambia.';
  }

  @override
  String get splitErrNoTotal => 'Inserisci l’importo della spesa.';

  @override
  String get splitErrNoPeople => 'Aggiungi qualcuno con cui dividerla.';

  @override
  String splitErrPayerNotOnBill(String name) {
    return '$name non partecipa alla spesa.';
  }

  @override
  String get splitErrNothingToRecord =>
      'Ha pagato un’altra persona e tu non avevi una parte, quindi non c’è niente da registrare.';

  @override
  String get splitErrGiveOwnShare => 'Indica la tua parte.';

  @override
  String splitErrGiveShare(String name) {
    return 'Indica la parte di $name.';
  }

  @override
  String get splitErrNegativeShare => 'Una parte non può essere negativa.';

  @override
  String splitErrSharesSum(String sum, String total) {
    return 'Le parti sommate danno $sum, non $total.';
  }

  @override
  String splitErrPercentSum(String sum) {
    return 'Le percentuali sommate danno $sum%, non 100%.';
  }

  @override
  String get splitErrNameTooLong =>
      'I nomi devono avere meno di 100 caratteri.';

  @override
  String splitErrDuplicateName(String name) {
    return '$name compare due volte nella spesa.';
  }

  @override
  String get splitErrTitleTooLong =>
      'Il titolo deve avere meno di 200 caratteri.';

  @override
  String get splitErrChooseAccount => 'Scegli il conto da cui è stata pagata.';

  @override
  String get splitErrOrdinaryAccount => 'Scegli un conto normale.';

  @override
  String get splitErrYourShareNothing =>
      'La tua parte è zero, quindi non devi niente.';

  @override
  String get splitErrEveryShareNothing => 'Tutte le parti sono a zero.';

  @override
  String get recurringDaily => 'Ogni giorno';

  @override
  String recurringEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count settimane',
      one: 'Ogni settimana',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count mesi',
      one: 'Ogni mese',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count anni',
      one: 'Ogni anno',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryOther(int count, String unit) {
    return 'Ogni $count $unit';
  }

  @override
  String get recurringUntitled => 'Movimento ricorrente';

  @override
  String recurringInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tra $count giorni',
      one: 'Tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get recurringNextWeek => 'La prossima settimana';

  @override
  String recurringInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tra $count settimane',
      one: 'Tra 1 settimana',
    );
    return '$_temp0';
  }

  @override
  String get txnPmKindCard => 'Carta';

  @override
  String get txnPmKindDigitalWallet => 'Portafoglio digitale';

  @override
  String get txnPmEmptyHint =>
      'Aggiungi le carte e i conti con cui paghi: potrai sceglierli in ogni movimento.';

  @override
  String get txnPmDeleteBody =>
      'I movimenti già registrati restano. Semplicemente non indicheranno più un metodo di pagamento.';

  @override
  String get txnPmNew => 'Nuovo metodo di pagamento';

  @override
  String get txnPmEdit => 'Modifica metodo di pagamento';

  @override
  String get txnRecentlyDeletedFooter =>
      'I movimenti eliminati restano qui per trenta giorni, poi vengono rimossi per sempre.';

  @override
  String get txnUnknownCategory => 'Sconosciuta';

  @override
  String txnRuleSubtitle(String match, String category) {
    return '$match → $category';
  }

  @override
  String get txnRuleExactly => 'Esattamente così';

  @override
  String get txnRuleContaining => 'Tutto ciò che lo contiene';

  @override
  String get txnRulesFooter =>
      'Una regola vale per qualsiasi punto del titolo, a meno che tu non la renda esatta. L’app ne aggiunge una ogni volta che assegni una categoria a mano.';

  @override
  String get txnRulesEmptyHint =>
      'Insegna all’app una volta dove va qualcosa, e da lì in poi lo farà da sola.';

  @override
  String get txnRuleNew => 'Nuova regola';

  @override
  String get txnRuleEdit => 'Modifica regola';

  @override
  String get txnRuleExactHint => 'Solo i titoli esattamente uguali';

  @override
  String get txnRuleContainingHint => 'Qualsiasi titolo che lo contiene';

  @override
  String get txnKindTransfer => 'Trasferimento tra conti';

  @override
  String get txnKindRecurring => 'Da un movimento ricorrente';

  @override
  String get txnMoneyIn => 'Entrata';

  @override
  String get txnMoneyOut => 'Uscita';

  @override
  String get txnNotYetPaid => 'Non ancora pagato';

  @override
  String get txnLentOut => 'Prestato';

  @override
  String get txnSettledInFull => 'Saldato per intero.';

  @override
  String txnLoanProgress(String paid, String owed) {
    return '$paid restituiti, $owed ancora da saldare.';
  }

  @override
  String get txnUncategorised => 'Senza categoria';

  @override
  String get txnUnknownAccount => 'Sconosciuto';

  @override
  String get txnTransferCannotCopy =>
      'Un trasferimento non si può copiare da solo.';

  @override
  String get txnCopied => 'Copiato.';

  @override
  String get txnDeleteOneBody =>
      'Il saldo del conto viene ricalcolato. Se è una metà di un trasferimento, viene eliminata anche l’altra.';

  @override
  String txnUpcomingTab(int count) {
    return 'In arrivo ($count)';
  }

  @override
  String txnOverdueTab(int count) {
    return 'Scaduti ($count)';
  }

  @override
  String get txnNoOverdue => 'Nessun movimento scaduto';

  @override
  String get txnNoUpcoming => 'Nessun movimento in arrivo';

  @override
  String get txnNoOverdueBody => 'Sei in regola con tutti i pagamenti!';

  @override
  String get txnNoUpcomingBody => 'Non hai pagamenti in programma';

  @override
  String get txnTotalOverdue => 'Totale scaduto';

  @override
  String get txnTotalUpcoming => 'Totale in arrivo';

  @override
  String txnItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String txnDaysOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scaduto da $count giorni',
      one: 'Scaduto da 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String txnMarkedPaid(String title) {
    return '“$title” segnato come pagato';
  }

  @override
  String txnSkippedTitle(String title) {
    return '“$title” saltato';
  }

  @override
  String txnDateHeaderToday(String date) {
    return 'Oggi, $date';
  }

  @override
  String txnDateHeaderYesterday(String date) {
    return 'Ieri, $date';
  }

  @override
  String txnDateHeaderTomorrow(String date) {
    return 'Domani, $date';
  }

  @override
  String txnDeleteError(String error) {
    return 'Errore nell’eliminare il movimento: $error';
  }

  @override
  String txnFilterTitle(String title) {
    return 'Filtra: $title';
  }

  @override
  String get txnMonthlyIncome => 'Entrate mensili';

  @override
  String get txnMonthlyExpenses => 'Spese mensili';

  @override
  String txnStatTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'movimenti',
      one: 'movimento',
    );
    return '$_temp0';
  }

  @override
  String get txnAvgPerTransaction => 'media per movimento';

  @override
  String get txnNoPlannedIncome => 'Nessuna entrata prevista';

  @override
  String get txnNoPlannedExpenses => 'Nessuna spesa prevista';

  @override
  String txnAddFutureIncome(String month) {
    return 'Aggiungi le entrate future di $month';
  }

  @override
  String txnAddFutureExpenses(String month) {
    return 'Aggiungi le spese future di $month';
  }

  @override
  String get txnNoIncomeYet => 'Ancora nessuna entrata questo mese';

  @override
  String get txnNoExpensesYet => 'Ancora nessuna spesa questo mese';

  @override
  String get txnStartTrackingIncome =>
      'Inizia ad annotare le entrate di questo mese';

  @override
  String get txnStartTrackingExpenses =>
      'Inizia ad annotare le spese di questo mese';

  @override
  String txnNoIncomeIn(String month) {
    return 'Nessuna entrata a $month';
  }

  @override
  String txnNoExpensesIn(String month) {
    return 'Nessuna spesa a $month';
  }

  @override
  String txnNoRecordsFor(String month) {
    return 'Niente registrato per $month';
  }

  @override
  String get txnOtherCategory => 'Altro';

  @override
  String get txnSearchIncome => 'Cerca entrate';

  @override
  String get txnSearchExpenses => 'Cerca spese';

  @override
  String txnErrorWith(String error) {
    return 'Errore: $error';
  }

  @override
  String get txnTapToEditAmount => 'Tocca per modificare l’importo';

  @override
  String get txnTapToEnterAmount => 'Tocca per inserire l’importo';

  @override
  String get txnSpecialDefault => 'Normale';

  @override
  String get txnSpecialRepetitive => 'Ripetuto';

  @override
  String get txnRepeatSettings => 'Impostazioni di ripetizione';

  @override
  String get txnSubscriptionSettings => 'Impostazioni abbonamento';

  @override
  String txnEndsOn(String date) {
    return 'Termina: $date';
  }

  @override
  String get txnNoEndDate => 'Nessuna data di fine';

  @override
  String get txnEditTransaction => 'Modifica movimento';

  @override
  String get txnNewTransaction => 'Nuovo movimento';

  @override
  String get txnFromAccount => 'Dal conto';

  @override
  String get txnToAccount => 'Al conto';

  @override
  String get txnAmountReceived => 'Importo ricevuto';

  @override
  String txnAmountReceivedHint(String account) {
    return 'Questi conti usano valute diverse. Inserisci quanto è arrivato davvero su $account, o lascia vuoto per usare il tasso dell’app.';
  }

  @override
  String txnInCurrency(String currency) {
    return 'In $currency';
  }

  @override
  String get txnTransferTitleHint => 'es. Metto da parte (facoltativo)';

  @override
  String get txnTitleHint => 'Per cosa era?';

  @override
  String get txnUpdate => 'Aggiorna';

  @override
  String get txnSelectCategory => 'Scegli la categoria';

  @override
  String get txnSearchTransactions => 'Cerca movimenti';

  @override
  String get txnSpecialRegular => 'Normale';

  @override
  String get txnSpecialLend => 'Credito';

  @override
  String get txnSpecialBorrow => 'Debito';

  @override
  String get txnSpecialRegularDesc => 'Movimento normale';

  @override
  String get txnSpecialUpcomingDesc => 'Pagamento futuro da seguire';

  @override
  String get txnSpecialSubscriptionDesc =>
      'Pagamento ricorrente per un servizio';

  @override
  String get txnSpecialRepetitiveDesc => 'Movimento che si ripete';

  @override
  String get txnSpecialLendDesc => 'Denaro che hai prestato (te lo devono)';

  @override
  String get txnSpecialBorrowDesc => 'Denaro ricevuto in prestito (lo devi tu)';

  @override
  String txnFilterBoundsInverted(String min, String max) {
    return 'Il minimo è più alto del massimo, quindi non può esserci nessun risultato. Da $min a $max.';
  }

  @override
  String get walletMyWallet => 'Il mio portafoglio';

  @override
  String walletCreateFailed(String error) {
    return 'Impossibile creare il portafoglio: $error';
  }

  @override
  String get walletTypeBankAccount => 'Conto bancario';

  @override
  String get walletTypeCreditCard => 'Carta di credito';

  @override
  String get walletTypeSubscription => 'Abbonamento';

  @override
  String get walletTypeDeposit => 'Deposito';

  @override
  String get walletTypeInvestment => 'Investimento';

  @override
  String get walletTypeAsset => 'Bene';

  @override
  String get walletEnterAccountName => 'Inserisci un nome per il conto';

  @override
  String get walletCreditLimitRequired => 'Il limite di credito è obbligatorio';

  @override
  String get walletEnterValidCreditLimit =>
      'Inserisci un limite di credito valido';

  @override
  String get walletEnterValidCreditLimitAboveZero =>
      'Inserisci un limite di credito maggiore di 0';

  @override
  String get walletEditWallet => 'Modifica portafoglio';

  @override
  String get walletAddNewWallet => 'Aggiungi portafoglio';

  @override
  String get walletEnterWalletNameError =>
      'Inserisci un nome per il portafoglio';

  @override
  String get walletEnterValidNumber => 'Inserisci un numero valido';

  @override
  String get walletShowCents => 'Mostra i centesimi (es. \$1,234.56)';

  @override
  String get walletWholeNumbersOnly => 'Solo numeri interi (es. \$1,235)';

  @override
  String get walletCreateWallet => 'Crea portafoglio';

  @override
  String get walletClosedPill =>
      'Chiuso. Lo storico resta, ma non viene proposto né contato.';

  @override
  String get walletExcludedPill => 'Escluso dal totale dei conti.';

  @override
  String get walletReopen => 'Riapri';

  @override
  String get walletCloseAccount => 'Chiudi conto';

  @override
  String get walletReopenSubtitle => 'Torna disponibile e viene contato';

  @override
  String get walletCloseAccountSubtitle =>
      'Tieni lo storico, smetti di contarlo';

  @override
  String get walletIncludeInTotal => 'Includi nel totale';

  @override
  String get walletLeaveOutOfTotal => 'Escludi dal totale';

  @override
  String get walletAlreadyTheBalance => 'Il saldo è già questo.';

  @override
  String get walletCorrectionRecorded =>
      'Differenza registrata come correzione.';

  @override
  String walletMergeConfirmBody(String name) {
    return 'Tutto ciò che è registrato su $name si sposta, e $name viene chiuso. Niente viene eliminato.';
  }

  @override
  String walletMergeConfirmBodyConverted(String name, String from, String to) {
    return 'Nello spostamento gli importi vengono convertiti da $from a $to. Niente viene eliminato, e $name viene chiuso, non rimosso.';
  }

  @override
  String walletCardInCredit(String amount, String available) {
    return '$amount a credito · $available disponibili';
  }

  @override
  String walletCardOwed(String amount, String available) {
    return '$amount da pagare · $available ancora disponibili';
  }

  @override
  String walletCorrectBalanceBody(String name) {
    return 'Inserisci quanto c’è davvero su $name. La differenza viene registrata come movimento, così il conto torna sempre con il suo storico.';
  }

  @override
  String get apiUpdateRequired =>
      'Aggiorna The Accountant per continuare a sincronizzare. Fino ad allora tutto resta su questo telefono.';

  @override
  String get apiAccountExistsLink =>
      'Esiste già un account con questa email. Collega i tuoi account.';

  @override
  String get apiServerTrouble =>
      'Il nostro server ha qualche problema. Su questo telefono è tutto al sicuro; riprova tra qualche minuto.';

  @override
  String apiRequestFailedHttp(String status) {
    return 'Richiesta non riuscita (HTTP $status).';
  }

  @override
  String get apiServerTimeout =>
      'Il nostro server ci ha messo troppo a rispondere. Controlla la connessione, o riprova tra qualche minuto.';

  @override
  String get apiCannotReachServer =>
      'Impossibile raggiungere il nostro server. Controlla la connessione; se funziona, riprova tra qualche minuto.';

  @override
  String get apiSomethingWentWrong =>
      'Qualcosa è andato storto nella comunicazione con il server. Riprova.';

  @override
  String get syncAlreadyInProgress => 'Sincronizzazione già in corso';

  @override
  String get syncRequiresPremium =>
      'La sincronizzazione cloud richiede l’abbonamento Premium';

  @override
  String get syncNoInternet => 'Nessuna connessione a internet';

  @override
  String get syncNotAuthenticated => 'Accesso non effettuato';

  @override
  String get syncCouldNotFetchCloud =>
      'Impossibile scaricare i tuoi dati dal cloud. I dati su questo dispositivo sono invariati.';

  @override
  String get syncAccountUnknown =>
      'Impossibile stabilire quale account è in uso; sincronizzazione annullata.';

  @override
  String get syncStoreOtherAccount =>
      'I dati di questo dispositivo appartengono a un altro account. Accedi con quell’account, o cancella i dati locali, prima di sincronizzare.';

  @override
  String syncRecordsNotSaved(String record) {
    return 'Alcuni dati del cloud non sono stati salvati su questo dispositivo: $record. Ci riproveremo alla prossima sincronizzazione.';
  }

  @override
  String syncRecordsNotSavedMore(String record, int count) {
    return 'Alcuni dati del cloud non sono stati salvati su questo dispositivo: $record (e altri $count). Ci riproveremo alla prossima sincronizzazione.';
  }

  @override
  String notifCardStatementReady(String name) {
    return 'L’estratto conto di $name è pronto';
  }

  @override
  String notifCardStatementPaid(String amount) {
    return 'Il totale era $amount, già pagato. Non c’è altro da pagare.';
  }

  @override
  String notifCardDueBy(String amount, String date) {
    return '$amount da pagare entro il $date.';
  }

  @override
  String notifCardPaidSoFar(String paid, String owed) {
    return 'Già pagati $paid di $owed.';
  }

  @override
  String notifCardDueTomorrow(String name) {
    return '$name: l’estratto conto scade domani';
  }

  @override
  String notifCardDueInDays(String name, int days) {
    return '$name: l’estratto conto scade tra $days giorni';
  }

  @override
  String notifPayBy(String amount, String date) {
    return 'Paga $amount entro il $date.';
  }

  @override
  String notifCardDueToday(String name) {
    return '$name: l’estratto conto scade oggi';
  }

  @override
  String notifCardStillUnpaid(String amount, String paidSoFar) {
    return 'Restano da pagare $amount.$paidSoFar Se paghi oggi eviti la mora.';
  }

  @override
  String get notifWhenToday => 'oggi';

  @override
  String get notifWhenTomorrow => 'domani';

  @override
  String notifWhenInDays(int days) {
    return 'tra $days giorni';
  }

  @override
  String notifPlanPaysOut(String name, String when) {
    return '$name paga $when';
  }

  @override
  String notifPlanPayoutBody(String amount, String account, String date) {
    return '$amount in arrivo su $account il $date.';
  }

  @override
  String notifPlanMatures(String name, String when) {
    return '$name scade $when';
  }

  @override
  String notifPlanMaturityBody(String amount, String account, String date) {
    return '$amount tornano su $account il $date.';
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
      'dps': 'versamento',
      'insurance': 'premio',
      'sip': 'SIP',
      'other': 'rata',
    });
    return '$name: $_temp0 $number di $total, scade $when';
  }

  @override
  String notifInvestBy(String amount, String date) {
    return 'Investi $amount entro il $date.';
  }

  @override
  String notifWillBeInvested(String amount, String account, String date) {
    return '$amount verranno investiti da $account il $date.';
  }

  @override
  String notifWillBeRecorded(String amount, String account, String date) {
    return '$amount verranno registrati da $account il $date.';
  }

  @override
  String get notifYourAccount => 'il tuo conto';

  @override
  String get notifPlansUpdatedTitle => 'Rate e risparmi aggiornati';

  @override
  String notifPlansUpdatedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci dei piani registrate nel loro giorno.',
      one: '1 voce dei piani registrata nel suo giorno.',
    );
    return '$_temp0';
  }

  @override
  String get notifRecurringRecordedTitle => 'Movimenti ricorrenti registrati';

  @override
  String notifRecurringRecordedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti ricorrenti registrati.',
      one: '1 movimento ricorrente registrato.',
    );
    return '$_temp0';
  }

  @override
  String notifPaymentsToConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamenti da confermare',
      one: '1 pagamento da confermare',
    );
    return '$_temp0';
  }

  @override
  String get notifPaymentsToConfirmBody =>
      'Conferma quanto è stato addebitato, o salta, nella sezione “In arrivo”.';

  @override
  String notifPaymentsToConfirmBodyNames(String names) {
    return '$names: conferma quanto è stato addebitato, o salta, nella sezione “In arrivo”.';
  }

  @override
  String get notifUpcomingFallbackTitle => 'Movimento in arrivo';

  @override
  String notifUpcomingTitle(String title) {
    return 'In arrivo: $title';
  }

  @override
  String notifUpcomingIncomeBody(String amount) {
    return 'Entrata di $amount in arrivo a breve.';
  }

  @override
  String notifUpcomingExpenseBody(String amount) {
    return 'Spesa di $amount in scadenza a breve.';
  }

  @override
  String get notifCreditFallback => 'Credito';

  @override
  String get notifDebtFallback => 'Debito';

  @override
  String notifOverdueCreditTitle(String title) {
    return 'Credito scaduto: $title';
  }

  @override
  String notifOverdueDebtTitle(String title) {
    return 'Debito scaduto: $title';
  }

  @override
  String notifOutstandingBody(String amount) {
    return 'Restano ancora $amount. Tocca per controllare.';
  }

  @override
  String get notifRecurringFallbackTitle => 'Movimento ricorrente';

  @override
  String notifUpcomingRecurringTitle(String title) {
    return 'Ricorrente in arrivo: $title';
  }

  @override
  String notifDueOnBody(String amount, String date) {
    return '$amount in scadenza il $date.';
  }

  @override
  String notifCreditDueTitle(String title) {
    return 'Credito in scadenza: $title';
  }

  @override
  String notifDebtDueTitle(String title) {
    return 'Debito in scadenza: $title';
  }

  @override
  String notifSubscriptionDueTitle(String title) {
    return 'Abbonamento in scadenza: $title';
  }

  @override
  String notifBillDueTitle(String title) {
    return 'Bolletta in scadenza: $title';
  }

  @override
  String notifDueSoonTitle(String title) {
    return 'Scade a breve: $title';
  }

  @override
  String get notifRepetitiveBillFallback => 'Bolletta ricorrente';

  @override
  String notifDueSoonBody(String amount) {
    return '$amount in scadenza a breve. Tocca per controllare.';
  }

  @override
  String get notifChannelRecurring => 'Movimenti ricorrenti';

  @override
  String get notifChannelRecurringDesc =>
      'Notifiche per i movimenti ricorrenti creati in automatico';

  @override
  String get notifChannelUpcoming => 'Promemoria in arrivo';

  @override
  String get notifChannelUpcomingDesc => 'Promemoria per i movimenti in arrivo';

  @override
  String get notifChannelLoan => 'Promemoria prestiti';

  @override
  String get notifChannelLoanDesc => 'Promemoria per crediti e debiti scaduti';

  @override
  String get notifChannelDueDate => 'Promemoria scadenze';

  @override
  String get notifChannelDueDateDesc =>
      'Promemoria singoli per la scadenza di un movimento';

  @override
  String get notifChannelBillsDesc =>
      'Estratti conto delle carte e rate in scadenza';

  @override
  String get notifOffset1Hour => '1 ora prima';

  @override
  String get notifOffset1Day => '1 giorno prima';

  @override
  String get notifOffset3Days => '3 giorni prima';

  @override
  String get notifOffset1Week => '1 settimana prima';

  @override
  String notifOffsetMinutes(int minutes) {
    return '$minutes minuti prima';
  }

  @override
  String get notifChannelGeneral => 'Generali';

  @override
  String get notifChannelGeneralDesc => 'Notifiche sull’account e sull’app';

  @override
  String get notifChannelReminders => 'Promemoria giornalieri';

  @override
  String get notifChannelRemindersDesc =>
      'Un promemoria per annotare le spese del giorno';

  @override
  String get notifChannelBillsStatementsDesc =>
      'Estratti conto delle carte di credito e scadenze';

  @override
  String get notifChannelBudgets => 'Avvisi sul budget';

  @override
  String get notifChannelBudgetsDesc =>
      'Quando un budget è quasi o del tutto speso';

  @override
  String notifOverBudgetTitle(String name) {
    return 'Oltre il budget: $name';
  }

  @override
  String notifBudgetAlertTitle(String name) {
    return 'Avviso sul budget: $name';
  }

  @override
  String notifOverBudgetBody(String percent, String name) {
    return 'Hai speso il $percent% del budget $name per questo periodo.';
  }

  @override
  String notifBudgetAlertBody(String percent, String name) {
    return 'Hai usato il $percent% del budget $name.';
  }

  @override
  String get notifPremiumEndingTitle => 'Premium sta per scadere';

  @override
  String get notifPremiumEndsTomorrow =>
      'Il tuo Premium scade domani. Rinnovalo per mantenere le funzioni Premium.';

  @override
  String notifPremiumEndsInDays(int days) {
    return 'Il tuo Premium scade tra $days giorni. Rinnovalo per mantenere le funzioni Premium.';
  }

  @override
  String get notifLargeIncomeTitle => 'Entrata importante';

  @override
  String get notifLargeExpenseTitle => 'Spesa importante';

  @override
  String notifLargeIncomeBodyTitled(String amount, String title) {
    return 'Entrata di $amount registrata: $title';
  }

  @override
  String notifLargeIncomeBody(String amount) {
    return 'Entrata di $amount registrata';
  }

  @override
  String notifLargeExpenseBodyTitled(String amount, String title) {
    return 'Spesa di $amount registrata: $title';
  }

  @override
  String notifLargeExpenseBody(String amount) {
    return 'Spesa di $amount registrata';
  }

  @override
  String get notifChannelDailyRemindersDesc =>
      'Promemoria giornalieri per le spese';

  @override
  String get notifDailyReminderTitle => 'Hai annotato le spese di oggi?';

  @override
  String get notifDailyReminderBody =>
      'Non dimenticare di segnare le spese di oggi! Tieni tutto sotto controllo.';

  @override
  String get notifTestTitle => 'Notifica di prova';

  @override
  String get notifTestBody => 'Se la vedi, le notifiche funzionano!';

  @override
  String get notifActionSnooze1Day => 'Tra 1 g';

  @override
  String get notifActionSnooze1Week => 'Tra 1 sett.';

  @override
  String get notifGroupThisWeek => 'Questa settimana';

  @override
  String get notifGroupThisMonth => 'Questo mese';

  @override
  String notifDateAtTime(String date, String time) {
    return '$date alle $time';
  }

  @override
  String notifMinutesAgo(int count) {
    return '$count min fa';
  }

  @override
  String notifHoursAgo(int count) {
    return '$count h fa';
  }

  @override
  String notifDaysAgo(int count) {
    return '$count g fa';
  }

  @override
  String get notifPrimerSheetBody =>
      'Attiva le notifiche e ti avviseremo delle cose che contano.';

  @override
  String get notifPrimerBudgetsBody => 'Lo sai prima di sforare un budget.';

  @override
  String get notifPrimerBillsTitle => 'Promemoria per bollette e abbonamenti';

  @override
  String get notifPrimerBillsBody => 'Non perdere mai un pagamento ricorrente.';

  @override
  String get notifPrimerLargeTitle => 'Movimenti importanti';

  @override
  String get notifPrimerLargeBody =>
      'Ricevi un avviso in caso di attività insolite.';

  @override
  String get notifLoadFailed => 'Impossibile caricare le notifiche';

  @override
  String get startupReasonSomethingWrong =>
      'Qualcosa è andato storto all’avvio. I tuoi dati sono al sicuro su questo dispositivo.';

  @override
  String get startupReasonCouldNotOpenLocal =>
      'Impossibile aprire i dati locali di questo account.';

  @override
  String get startupReasonSetupFailed =>
      'Non siamo riusciti a completare la configurazione di questo account sul dispositivo. Niente è stato eliminato.';

  @override
  String get startupReasonOffline =>
      'Non siamo riusciti a raggiungere il tuo account, e su questo dispositivo non ci sono ancora i suoi dati. Se hai già usato The Accountant, connettiti a internet e li recupereremo. È la prima volta? Puoi iniziare subito su questo dispositivo.';

  @override
  String get startupReasonNeedsSubscription =>
      'Questo account ha dati salvati nel cloud. Per ripristinarli serve un abbonamento attivo. Niente è stato eliminato.';

  @override
  String get startupReasonConfirmingSubscription =>
      'Questo account ha dati nel cloud. Stiamo ancora verificando il tuo abbonamento per poterli ripristinare.';

  @override
  String startupReasonRestoreFailed(String error) {
    return 'Ripristino non riuscito: $error';
  }

  @override
  String get startupReasonNotRestoredYet =>
      'Questo account ha dati nel cloud, ma non è stato ancora possibile ripristinarli.';

  @override
  String get commonBiometricReason =>
      'Conferma la tua identità per sbloccare The Accountant';

  @override
  String get commonLoadCurrenciesFailed => 'Impossibile caricare le valute';

  @override
  String get commonLoadRatesFailed => 'Impossibile caricare i tassi di cambio';

  @override
  String get commonRefreshRatesFailed =>
      'Impossibile aggiornare i tassi di cambio';

  @override
  String get commonAllCategories => 'Tutte le categorie';

  @override
  String commonCategoryCount(int count) {
    return '$count categorie';
  }

  @override
  String get commonTierFree => 'Gratis';

  @override
  String get commonTierMonthly => 'Premium mensile';

  @override
  String get commonTierYearly => 'Premium annuale';

  @override
  String get commonTierLifetime => 'Premium a vita';

  @override
  String get commonCategoryMergeSelf =>
      'Una categoria non può essere unita a se stessa.';

  @override
  String get commonCategoryMergeMissing =>
      'Per unire due categorie devono esistere entrambe.';

  @override
  String get commonCategoryMergeSystem =>
      'Le categorie dell’app non si possono unire.';

  @override
  String get commonCategoryMergeKinds =>
      'Le categorie di entrata e di spesa non si possono unire tra loro.';

  @override
  String get commonCategoryOneLevel =>
      'Quella categoria è già dentro un’altra, e le categorie hanno un solo livello.';

  @override
  String get commonCategoryMoveSame =>
      'Scegli un’altra categoria in cui spostarli.';

  @override
  String get commonCategoryMoveMissing =>
      'Per spostare i movimenti devono esistere entrambe le categorie.';

  @override
  String get commonCategoryMoveSystem =>
      'Non si possono spostare movimenti da o verso le categorie dell’app.';

  @override
  String get commonCategoryMoveKinds =>
      'Entrate e spese non possono scambiarsi le categorie.';

  @override
  String get commonCategoryGone => 'Quella categoria non esiste più.';

  @override
  String get commonCategoryParentSystem =>
      'Le categorie dell’app non si possono spostare.';

  @override
  String get commonCategoryParentSelf =>
      'Una categoria non può stare dentro se stessa.';

  @override
  String get commonCategoryParentIntoSystem =>
      'Non si può inserire niente dentro le categorie dell’app.';

  @override
  String get commonCategoryParentKinds =>
      'Una categoria di entrata e una di spesa non possono stare una dentro l’altra.';

  @override
  String get commonCategoryHasChildren =>
      'Questa categoria ha delle sottocategorie, quindi resta al primo livello.';

  @override
  String get commonTapToChange => 'Tocca per cambiare';

  @override
  String get commonSelectColor => 'Scegli il colore';

  @override
  String get commonShowPalette => 'Mostra tavolozza';

  @override
  String get commonCustomColor => 'Colore personalizzato';

  @override
  String get commonSelectCurrency => 'Scegli la valuta';

  @override
  String get commonEnableCryptoHint =>
      'Attiva “Includi le criptovalute” per cercare i token crypto.';

  @override
  String get commonSearchHint => 'Cerca...';

  @override
  String get aiLoadConversationsFailed =>
      'Impossibile caricare le conversazioni.';

  @override
  String get aiLoadHistoryFailed => 'Impossibile caricare la chat.';

  @override
  String get aiPremiumRequired =>
      'Per l’assistente AI serve l’abbonamento Premium';

  @override
  String get aiUnexpectedError =>
      'Si è verificato un errore imprevisto. Riprova.';

  @override
  String get aiResponseFailed => 'L’AI non ha risposto. Riprova.';

  @override
  String get aiServiceNotAnswering => 'Il servizio AI non risponde.';

  @override
  String get aiReplyCutOff => 'La risposta si è interrotta. Riprova.';

  @override
  String get aiCouldNotReachServer =>
      'Impossibile raggiungere il server. Controlla la connessione e riprova.';

  @override
  String get aiSomethingWentWrong => 'Qualcosa è andato storto.';

  @override
  String get aiOpenConversationFailed => 'Impossibile aprire la conversazione.';

  @override
  String aiChangesSavedReplyLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Le tue $count modifiche sono state salvate, ma il coach non è riuscito a finire la risposta. Controllale tra i tuoi movimenti prima di chiedere di nuovo.',
      one:
          'La modifica è stata salvata, ma il coach non è riuscito a finire la risposta. Controllala tra i tuoi movimenti prima di chiedere di nuovo.',
    );
    return '$_temp0';
  }

  @override
  String get aiServiceNotAnsweringNow =>
      'Il servizio AI non risponde in questo momento. Riprova.';

  @override
  String aiMinutesShort(int count) {
    return '$count min';
  }

  @override
  String aiHoursShort(int count) {
    return '$count h';
  }

  @override
  String aiDaysShort(int count) {
    return '$count g';
  }

  @override
  String get aiOcrTextFailed => 'Impossibile leggere il testo dell’immagine';

  @override
  String get aiOcrReceiptFailed =>
      'Impossibile leggere i dati dello scontrino dall’immagine';

  @override
  String get coachYes => 'sì';

  @override
  String get coachNo => 'no';

  @override
  String get coachTradeBuy => 'acquisto';

  @override
  String get coachTradeSell => 'vendita';

  @override
  String get coachTradeDividend => 'dividendo';

  @override
  String get planAccountGone => 'Quel conto non esiste più.';

  @override
  String get planPaidFromOrdinary =>
      'Un piano si paga da un conto normale, non da un deposito.';

  @override
  String get planSipChooseHolding =>
      'Scegli il fondo o l’azione che il SIP compra.';

  @override
  String get planSipPayFromOther => 'Paga il SIP da un altro conto.';

  @override
  String get planNeedNameError => 'Dai un nome al piano.';

  @override
  String get planInstallmentCountRange =>
      'Il numero di rate deve essere tra 1 e 1200.';

  @override
  String get planIntervalMin => 'L’intervallo deve essere almeno 1.';

  @override
  String get planRateRange => 'Il tasso deve essere tra 0 e 100 per cento.';

  @override
  String get planTaxRange => 'La ritenuta deve essere tra 0 e 100 per cento.';

  @override
  String get planProviderTooLong =>
      'Società e numero devono avere meno di 100 caratteri.';

  @override
  String get planNeedPremium => 'Inserisci il premio.';

  @override
  String get planNeedInstallmentAmount => 'Inserisci l’importo di ogni rata.';

  @override
  String get planNeedDeposited => 'Inserisci l’importo depositato.';

  @override
  String get planTermMonthsOrYears => 'La durata è in mesi o anni.';

  @override
  String get planAmountNotNegative => 'L’importo non può essere negativo.';

  @override
  String planMaturesOnCloseEarly(String name, String date) {
    return '$name scade il $date. Per ritirare il denaro prima, chiudilo in anticipo.';
  }

  @override
  String get planNoLongerExists => 'Quel piano non esiste più.';

  @override
  String get planReminderDaysRange =>
      'I promemoria possono andare da 0 (disattivati) a 30 giorni prima.';

  @override
  String planStillHoldsMoney(String name, String account) {
    return '$name contiene ancora denaro. Prima chiudilo: il denaro tornerà su $account.';
  }

  @override
  String get planItsAccount => 'il suo conto';

  @override
  String planAlreadyEnded(String name) {
    return '$name è già concluso.';
  }

  @override
  String get investNeedName => 'Dai un nome all’investimento.';

  @override
  String get investNameTooLong => 'Il nome deve avere meno di 100 caratteri.';

  @override
  String get investSymbolTooLong =>
      'Il simbolo deve avere meno di 20 caratteri.';

  @override
  String get investPriceNotNegative => 'Il prezzo non può essere negativo.';

  @override
  String investAlreadyTracked(String name) {
    return '$name è già presente.';
  }

  @override
  String get investNeedPaid => 'Inserisci quanto hai pagato.';

  @override
  String get investUnitsBoughtPositive =>
      'Le quote comprate devono essere più di zero.';

  @override
  String get investPayFromOther => 'Pagalo da un altro conto.';

  @override
  String get investNeedSaleAmount =>
      'Inserisci quanto hai ricavato dalla vendita.';

  @override
  String get investUnitsSoldPositive =>
      'Le quote vendute devono essere più di zero.';

  @override
  String get investSellIntoOther => 'Incassa la vendita su un altro conto.';

  @override
  String investOnlyUnitsHeld(String units, String name) {
    return 'Di $name possiedi solo $units quote.';
  }

  @override
  String get investNeedDividend => 'Inserisci il dividendo ricevuto.';

  @override
  String get investReceiveIntoOrdinary => 'Incassalo su un conto normale.';

  @override
  String get investPricePositive => 'Il prezzo deve essere maggiore di zero.';

  @override
  String get investUnitsPositive => 'Le quote devono essere più di zero.';

  @override
  String get investNotATrade => 'Non è un’operazione su un investimento.';

  @override
  String investStillHoldsUnits(String name) {
    return '$name ha ancora delle quote. Prima vendile.';
  }

  @override
  String get investNoLongerExists => 'Quell’investimento non esiste più.';

  @override
  String get networthNeedAssetName => 'Dai un nome al bene.';

  @override
  String get networthValueNotNegative => 'Il valore non può essere negativo.';

  @override
  String get networthNeedPaidFor => 'Inserisci quanto l’hai pagato.';

  @override
  String get networthPayFromOrdinary => 'Pagalo da un conto normale.';

  @override
  String get networthNeedWorth => 'Inserisci quanto vale.';

  @override
  String get networthNeedSoldFor => 'Inserisci a quanto l’hai venduto.';

  @override
  String get networthReceiveIntoOrdinary =>
      'Incassa il denaro su un conto normale.';

  @override
  String networthStillWorth(String name) {
    return '$name vale ancora qualcosa. Prima vendilo, o porta il suo valore a zero.';
  }

  @override
  String get networthAssetGone => 'Quel bene non è più tra i tuoi.';

  @override
  String get zakatNeedAmountPaid => 'Inserisci l’importo pagato.';

  @override
  String get zakatPayFromOrdinary => 'Pagala da un conto normale.';

  @override
  String get zakatReminderTitleToday => 'La tua zakat scade oggi';

  @override
  String zakatReminderTitleIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zakat in scadenza tra $count giorni',
      one: 'Zakat in scadenza tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get zakatReminderBodyToday =>
      'Il tuo anno della zakat si completa oggi. Tocca per vedere quanto è dovuto.';

  @override
  String zakatReminderBodyOn(String date) {
    return 'Il tuo anno della zakat si completa $date. Tocca per vedere quanto è dovuto.';
  }

  @override
  String get budgetLoadFailed => 'Impossibile caricare i budget';

  @override
  String get budgetAddFailed => 'Impossibile aggiungere il budget';

  @override
  String get budgetNotFound => 'Budget non trovato';

  @override
  String get budgetUpdateFailed => 'Impossibile aggiornare il budget';

  @override
  String get budgetDeleteFailed => 'Impossibile eliminare il budget';

  @override
  String get budgetEdit => 'Modifica budget';

  @override
  String get budgetNeedName => 'Dai un nome al budget';

  @override
  String get budgetEnterAmount => 'Inserisci un importo';

  @override
  String get budgetAmountMoreThanZero =>
      'L’importo deve essere maggiore di zero';

  @override
  String get budgetTrackingEarnings => 'Segue le entrate';

  @override
  String get budgetTrackingSpending => 'Segue le spese';

  @override
  String get budgetRepeats => 'Si ripete';

  @override
  String get budgetTooBig => 'Troppo alto';

  @override
  String get budgetStarts => 'Inizio';

  @override
  String get budgetEnds => 'Fine';

  @override
  String get budgetStopsRepeating => 'Smette di ripetersi';

  @override
  String get budgetNever => 'Mai';

  @override
  String get budgetCategoriesAll => 'Categorie: tutte';

  @override
  String budgetCategoriesSelected(int count) {
    return 'Categorie: $count selezionate';
  }

  @override
  String get budgetNoIncomeCategories => 'Ancora nessuna categoria di entrata.';

  @override
  String get budgetNoExpenseCategories => 'Ancora nessuna categoria di spesa.';

  @override
  String get budgetCategoriesHint =>
      'Lascia vuoto per seguire tutte le categorie. Conta anche ciò che si trova dentro una categoria scelta.';

  @override
  String get budgetAccountsAll => 'Conti: tutti';

  @override
  String budgetAccountsSelected(int count) {
    return 'Conti: $count selezionati';
  }

  @override
  String get budgetRolloverHint =>
      'Ciò che non spendi si aggiunge al periodo successivo. Se sfori, il debito non viene riportato.';

  @override
  String get budgetPeriodDaily => 'Giornaliero';

  @override
  String get budgetPeriodFortnightly => 'Ogni 2 settimane';

  @override
  String get budgetPeriodOneOff => 'Una volta';

  @override
  String get budgetUnitDays => 'giorni';

  @override
  String get budgetUnitWeeks => 'settimane';

  @override
  String get budgetUnitFortnights => 'quindicine';

  @override
  String get budgetUnitMonths => 'mesi';

  @override
  String get budgetUnitYears => 'anni';

  @override
  String get budgetOneOffNeedsEnd =>
      'Un budget che non si ripete ha bisogno di una data di fine.';

  @override
  String get budgetEndAfterStart =>
      'La data di fine deve essere successiva a quella di inizio.';

  @override
  String get budgetSaveFailed => 'Impossibile salvare il budget.';

  @override
  String get budgetThisPeriod => 'Questo periodo';

  @override
  String budgetPeriodsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count periodi fa',
      one: '1 periodo fa',
    );
    return '$_temp0';
  }

  @override
  String budgetDateRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String budgetOfLimit(String limit) {
    return 'di $limit';
  }

  @override
  String budgetOfLimitCarried(String limit, String carried) {
    return 'di $limit, inclusi $carried riportati';
  }

  @override
  String get budgetUncategorised => 'Senza categoria';

  @override
  String budgetOverTheLimit(String amount) {
    return '$amount oltre il limite.';
  }

  @override
  String budgetLeftPerDay(String left, String daily) {
    return 'Restano $left, circa $daily al giorno.';
  }

  @override
  String budgetLeftPlain(String left) {
    return 'Restano $left.';
  }

  @override
  String budgetAveraging(String amount) {
    return 'In media $amount a periodo.';
  }

  @override
  String budgetHeadingOver(String amount) {
    return 'Verso uno sforamento di $amount';
  }

  @override
  String budgetForecastScheduled(String scheduled) {
    return 'Con questo ritmo, contando $scheduled già in programma prima della fine del periodo.';
  }

  @override
  String get budgetForecastPlain =>
      'Con questo ritmo, entro la fine del periodo.';

  @override
  String get budgetCapsExplain =>
      'Un budget dice se hai speso troppo nel periodo. Un tetto dice dove: un budget per il cibo in regola può comunque essere quasi tutto da asporto.';

  @override
  String get budgetPercentOfBudget => 'Percentuale del budget';

  @override
  String get budgetArchivedTitle => 'Budget archiviati';

  @override
  String get budgetShowActive => 'Mostra attivi';

  @override
  String get budgetShowArchived => 'Mostra archiviati';

  @override
  String get budgetUnpin => 'Non fissare';

  @override
  String get budgetPinToTop => 'Fissa in alto';

  @override
  String get budgetStartCounting => 'Ricomincia a contarlo';

  @override
  String get budgetStopCounting => 'Tieni lo storico, smetti di contarlo';

  @override
  String get budgetDeleteBody =>
      'Il budget sparisce, i tuoi movimenti restano. Niente di ciò che hai registrato viene rimosso.';

  @override
  String get budgetNothingArchived => 'Niente in archivio';

  @override
  String get budgetNoneYet => 'Ancora nessun budget';

  @override
  String get budgetArchivedEmptyHint => 'I budget che archivi restano qui.';

  @override
  String get budgetEmptyHint =>
      'Imposta un limite per una categoria e guarda come va il mese.';

  @override
  String dashLoadFailed(String error) {
    return 'Impossibile caricare i dati finanziari: $error';
  }

  @override
  String get categoryUnknown => 'Sconosciuta';

  @override
  String dashCardAvailable(String amount) {
    return 'Disponibile: $amount';
  }

  @override
  String dashCardInCreditAvailable(String amount) {
    return 'A credito · Disponibile: $amount';
  }

  @override
  String get dashTypeBank => 'Banca';

  @override
  String get dashTypeCredit => 'Credito';

  @override
  String get dashTypeSubs => 'Abbon.';

  @override
  String get dashTypeDeposit => 'Deposito';

  @override
  String get dashTypeInvest => 'Investim.';

  @override
  String get dashTypeAsset => 'Bene';

  @override
  String get dashAddAccountTile => 'Aggiungi\nconto';

  @override
  String get categoryLoadFailed => 'Impossibile caricare le categorie';

  @override
  String get categoryAddFailed => 'Impossibile aggiungere la categoria';

  @override
  String get categoryNotFound => 'Categoria non trovata';

  @override
  String get categoryUpdateFailed => 'Impossibile aggiornare la categoria';

  @override
  String get categoryCannotDeleteSystem =>
      'Le categorie dell’app non si possono eliminare';

  @override
  String get categoryCannotDeleteWithTransactions =>
      'Non si può eliminare una categoria che contiene movimenti: prima spostali o eliminali';

  @override
  String get categoryDeleteFailed => 'Impossibile eliminare la categoria';

  @override
  String categorySaveFailed(String error) {
    return 'Impossibile salvare la categoria: $error';
  }

  @override
  String get categoryEditTitle => 'Modifica categoria';

  @override
  String get categoryNewTitle => 'Nuova categoria';

  @override
  String get categoryPartOf => 'Fa parte di';

  @override
  String get categoryNamePlaceholder => 'Nome della categoria';

  @override
  String get categoryUpdate => 'Aggiorna categoria';

  @override
  String get categoryCreate => 'Crea categoria';

  @override
  String reportLoadFailed(String error) {
    return 'Impossibile caricare i report: $error';
  }

  @override
  String get goalEdit => 'Modifica obiettivo';

  @override
  String get goalNeedName => 'Dai un nome all’obiettivo';

  @override
  String get goalTargetMoreThanZero =>
      'Il traguardo deve essere maggiore di zero';

  @override
  String get goalNoDeadline => 'Nessuna scadenza';

  @override
  String get goalTargetDateAfterStart =>
      'La data prevista deve essere successiva a quella di inizio.';

  @override
  String get goalSaveFailed => 'Impossibile salvare l’obiettivo.';

  @override
  String get goalArchivedTitle => 'Obiettivi archiviati';

  @override
  String get goalHideFromHome => 'Togli dalla home';

  @override
  String get goalShowOnHome => 'Mostra nella home';

  @override
  String get goalReached => 'Raggiunto';

  @override
  String goalToGo(String amount) {
    return 'Mancano $amount';
  }

  @override
  String get goalNoneYet => 'Ancora nessun obiettivo';

  @override
  String get goalArchivedEmptyHint => 'Gli obiettivi che archivi restano qui.';

  @override
  String get goalEmptyHint =>
      'Dai un nome a ciò per cui stai risparmiando, poi collega i movimenti che ti ci avvicinano.';

  @override
  String goalSavedOfTarget(String saved, String target) {
    return '$saved di $target';
  }

  @override
  String goalOfTarget(String target) {
    return 'di $target';
  }

  @override
  String get goalReachedNicelyDone => 'Raggiunto. Ottimo lavoro!';

  @override
  String goalStillToGo(String amount) {
    return 'Mancano ancora $amount.';
  }

  @override
  String goalDailyToArrive(String amount) {
    return '$amount al giorno per arrivare in tempo.';
  }

  @override
  String get goalNothingLinked =>
      'Ancora niente di collegato. Scegli questo obiettivo in un movimento e lo vedrai qui.';

  @override
  String get goalDeleteBody =>
      'L’obiettivo sparisce, i tuoi movimenti restano. Semplicemente non verranno più contati qui.';

  @override
  String goalPaymentsOf(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versamenti da $amount',
      one: '1 versamento da $amount',
    );
    return '$_temp0';
  }

  @override
  String goalFinishingAround(String date) {
    return 'Fine prevista intorno al $date.';
  }

  @override
  String goalNotFound(String id) {
    return 'Obiettivo non trovato: $id';
  }

  @override
  String get goalPaidOff => 'Estinto!';

  @override
  String get goalCompleted => 'Completato!';

  @override
  String goalPercentComplete(String percent) {
    return 'Completato al $percent%';
  }

  @override
  String goalWeeksLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count settimane',
      one: 'Manca 1 settimana',
    );
    return '$_temp0';
  }

  @override
  String goalMonthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count mesi',
      one: 'Manca 1 mese',
    );
    return '$_temp0';
  }

  @override
  String goalYearsLeft(String years) {
    return 'Mancano $years anni';
  }

  @override
  String get subRecurringBill => 'Bolletta ricorrente';

  @override
  String subEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String subEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count settimane',
      one: 'Ogni settimana',
    );
    return '$_temp0';
  }

  @override
  String subEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count mesi',
      one: 'Ogni mese',
    );
    return '$_temp0';
  }

  @override
  String subEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count anni',
      one: 'Ogni anno',
    );
    return '$_temp0';
  }

  @override
  String subEveryOther(int count, String unit) {
    return 'Ogni $count $unit';
  }

  @override
  String subLoadFailed(String error) {
    return 'Impossibile caricare gli abbonamenti: $error';
  }

  @override
  String subPauseFailed(String error) {
    return 'Impossibile mettere in pausa l’abbonamento: $error';
  }

  @override
  String subResumeFailed(String error) {
    return 'Impossibile riprendere l’abbonamento: $error';
  }

  @override
  String subUpdateFailed(String error) {
    return 'Impossibile aggiornare l’abbonamento: $error';
  }

  @override
  String subCancelFailed(String error) {
    return 'Impossibile annullare l’abbonamento: $error';
  }

  @override
  String subActiveCount(int count) {
    return 'Attivi ($count)';
  }

  @override
  String subPausedCount(int count) {
    return 'In pausa ($count)';
  }

  @override
  String get subEmptyTitle => 'Nessun abbonamento o bolletta';

  @override
  String get subEmptyBody =>
      'Aggiungi abbonamenti o bollette ricorrenti per seguirli qui';

  @override
  String get subRecurringCost => 'Costo ricorrente';

  @override
  String subPerYear(String amount) {
    return '$amount / anno';
  }

  @override
  String get subActive => 'Attivi';

  @override
  String subNext(String date) {
    return 'Prossimo $date';
  }

  @override
  String get subResume => 'Riprendi';

  @override
  String get subPause => 'Pausa';

  @override
  String get subCancelBillTitle => 'Annulla bolletta ricorrente';

  @override
  String get subCancelSubTitle => 'Annulla abbonamento';

  @override
  String subCancelConfirm(String name) {
    return 'Vuoi davvero annullare “$name”? Tutti i futuri pagamenti ricorrenti si fermeranno.';
  }

  @override
  String subCancelled(String name) {
    return '“$name” annullato';
  }

  @override
  String subSaveError(String error) {
    return 'Errore: $error';
  }

  @override
  String get subEditBill => 'Modifica bolletta ricorrente';

  @override
  String get subEditSub => 'Modifica abbonamento';

  @override
  String subUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String subUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'settimane',
      one: 'settimana',
    );
    return '$_temp0';
  }

  @override
  String subUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mesi',
      one: 'mese',
    );
    return '$_temp0';
  }

  @override
  String subUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'anni',
      one: 'anno',
    );
    return '$_temp0';
  }

  @override
  String subEndsOn(String date) {
    return 'Termina: $date';
  }

  @override
  String get subNoEndDate => 'Nessuna data di fine';

  @override
  String get themeAccentAlpine => 'Alpino';

  @override
  String get themeDisplayMode => 'Modalità';

  @override
  String get themeColorTheme => 'Tema colore';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDefaultLabel => 'Predefinito';

  @override
  String get themeReset => 'Reimposta';

  @override
  String get themeAllIncluded => 'Tutti i temi inclusi con Premium';

  @override
  String get themeNetWorthPreview => 'Anteprima del tema in Oggi';

  @override
  String get walkthroughTransactionsTitle => 'I tuoi movimenti';

  @override
  String get walkthroughTransactionsBody =>
      'Tutti i movimenti, mese per mese. Cerca e filtra per trovare qualsiasi cosa.';

  @override
  String get paywallHeadline => 'Guarda dove vanno i tuoi soldi ogni mese.';

  @override
  String get paywallHeadlineMember => 'Premium è tuo.';

  @override
  String get paywallRestorePurchases => 'Ripristina acquisti';

  @override
  String get paywallChoosePlan => 'Scegli un piano';

  @override
  String paywallMonthlyEquivalent(Object price) {
    return '$price/mese con addebito annuale';
  }

  @override
  String paywallSavePercent(Object percent) {
    return 'Risparmi il $percent%';
  }

  @override
  String get paywallWhatElse => 'Cos’altro è incluso?';

  @override
  String get paywallYourBenefits => 'I tuoi vantaggi';

  @override
  String get paywallFaqSaveQ => 'Quanto risparmio con il piano annuale?';

  @override
  String paywallFaqSaveA(Object monthlyTotal, Object saved, Object yearly) {
    return 'Dodici pagamenti mensili fanno $monthlyTotal. Il piano annuale costa $yearly, quindi in un anno risparmi $saved.';
  }

  @override
  String get paywallFaqCancelQ => 'Posso disdire quando voglio?';

  @override
  String get paywallFaqCancelA =>
      'Sì. Disattiva il rinnovo nelle impostazioni degli abbonamenti dello store: mantieni l’accesso fino alla fine del periodo già pagato. L’accesso a vita non si rinnova mai.';

  @override
  String get holdToConfirm => 'Tieni premuto per confermare';
}
