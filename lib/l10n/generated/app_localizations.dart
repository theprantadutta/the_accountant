import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_sw.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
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
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('ms'),
    Locale('pt'),
    Locale('sw'),
  ];

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get actionConfirm;

  /// No description provided for @dateToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dateToday;

  /// No description provided for @dateYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dateYesterday;

  /// No description provided for @dateTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get dateTomorrow;

  /// No description provided for @navTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get navTransactions;

  /// No description provided for @settingsRegionalTitle.
  ///
  /// In en, this message translates to:
  /// **'Regional Settings'**
  String get settingsRegionalTitle;

  /// No description provided for @settingsSectionCurrency.
  ///
  /// In en, this message translates to:
  /// **'CURRENCY'**
  String get settingsSectionCurrency;

  /// No description provided for @settingsSectionDisplayFormat.
  ///
  /// In en, this message translates to:
  /// **'DISPLAY FORMAT'**
  String get settingsSectionDisplayFormat;

  /// No description provided for @settingsSectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get settingsSectionLanguage;

  /// No description provided for @settingsDefaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Default Currency'**
  String get settingsDefaultCurrency;

  /// No description provided for @settingsExchangeRates.
  ///
  /// In en, this message translates to:
  /// **'Exchange Rates'**
  String get settingsExchangeRates;

  /// No description provided for @settingsExchangeRatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage currency conversion rates'**
  String get settingsExchangeRatesSubtitle;

  /// No description provided for @settingsDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date Format'**
  String get settingsDateFormat;

  /// No description provided for @settingsNumberFormat.
  ///
  /// In en, this message translates to:
  /// **'Number Format'**
  String get settingsNumberFormat;

  /// No description provided for @settingsCurrencySymbol.
  ///
  /// In en, this message translates to:
  /// **'Currency Symbol'**
  String get settingsCurrencySymbol;

  /// No description provided for @settingsTimeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time Format'**
  String get settingsTimeFormat;

  /// No description provided for @settingsFirstDayOfWeek.
  ///
  /// In en, this message translates to:
  /// **'First Day of the Week'**
  String get settingsFirstDayOfWeek;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get settingsPreview;

  /// No description provided for @previewDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get previewDate;

  /// No description provided for @previewTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get previewTime;

  /// No description provided for @previewAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get previewAmount;

  /// No description provided for @previewWeekStarts.
  ///
  /// In en, this message translates to:
  /// **'This week starts'**
  String get previewWeekStarts;

  /// Follow the device setting rather than choosing explicitly.
  ///
  /// In en, this message translates to:
  /// **'Match my phone'**
  String get choiceMatchMyPhone;

  /// No description provided for @symbolBeforeAmount.
  ///
  /// In en, this message translates to:
  /// **'Before the amount'**
  String get symbolBeforeAmount;

  /// No description provided for @symbolAfterAmount.
  ///
  /// In en, this message translates to:
  /// **'After the amount'**
  String get symbolAfterAmount;

  /// No description provided for @time12Hour.
  ///
  /// In en, this message translates to:
  /// **'12-hour (1:30 PM)'**
  String get time12Hour;

  /// No description provided for @time24Hour.
  ///
  /// In en, this message translates to:
  /// **'24-hour (13:30)'**
  String get time24Hour;

  /// No description provided for @weekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayMonday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdaySunday;

  /// No description provided for @selectDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Select Date Format'**
  String get selectDateFormat;

  /// No description provided for @selectNumberFormat.
  ///
  /// In en, this message translates to:
  /// **'Select Number Format'**
  String get selectNumberFormat;

  /// No description provided for @selectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get selectCurrency;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Match my phone'**
  String get languageSystem;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get sectionAccount;

  /// No description provided for @sectionDataManagement.
  ///
  /// In en, this message translates to:
  /// **'DATA MANAGEMENT'**
  String get sectionDataManagement;

  /// No description provided for @sectionHelpSupport.
  ///
  /// In en, this message translates to:
  /// **'HELP & SUPPORT'**
  String get sectionHelpSupport;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsBackupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get settingsBackupRestore;

  /// No description provided for @settingsBackupRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A file you keep, or automatic copies in Google Drive'**
  String get settingsBackupRestoreSubtitle;

  /// No description provided for @settingsImportStatement.
  ///
  /// In en, this message translates to:
  /// **'Import a statement'**
  String get settingsImportStatement;

  /// No description provided for @settingsImportStatementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bring in a CSV from your bank, mapped once and remembered'**
  String get settingsImportStatementSubtitle;

  /// No description provided for @settingsExportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get settingsExportData;

  /// No description provided for @settingsRecentlyDeleted.
  ///
  /// In en, this message translates to:
  /// **'Recently deleted'**
  String get settingsRecentlyDeleted;

  /// No description provided for @settingsRecentlyDeletedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Put back something removed in the last thirty days'**
  String get settingsRecentlyDeletedSubtitle;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @dashCreditDebt.
  ///
  /// In en, this message translates to:
  /// **'Credit & Debt'**
  String get dashCreditDebt;

  /// No description provided for @dashSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get dashSubscriptions;

  /// No description provided for @moneyIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get moneyIncome;

  /// No description provided for @dashExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get dashExpenses;

  /// No description provided for @dashSpendingOverview.
  ///
  /// In en, this message translates to:
  /// **'Spending Overview'**
  String get dashSpendingOverview;

  /// No description provided for @dashBudgetProgress.
  ///
  /// In en, this message translates to:
  /// **'Budget Progress'**
  String get dashBudgetProgress;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @txDeleteManyTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} transactions?'**
  String txDeleteManyTitle(int count);

  /// No description provided for @txDeleteManyBody.
  ///
  /// In en, this message translates to:
  /// **'Balances are recalculated. Any transfer among them takes its other half with it.'**
  String get txDeleteManyBody;

  /// No description provided for @txMoveToAccount.
  ///
  /// In en, this message translates to:
  /// **'Move to account'**
  String get txMoveToAccount;

  /// No description provided for @txDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get txDeleted;

  /// No description provided for @txDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete that transaction: {error}'**
  String txDeleteFailed(String error);

  /// No description provided for @txSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String txSelectedCount(int count);

  /// No description provided for @txActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get txActions;

  /// No description provided for @txChangeCategory.
  ///
  /// In en, this message translates to:
  /// **'Change category'**
  String get txChangeCategory;

  /// No description provided for @txChangeDate.
  ///
  /// In en, this message translates to:
  /// **'Change date'**
  String get txChangeDate;

  /// No description provided for @txMarkAsPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get txMarkAsPaid;

  /// No description provided for @txMarkAsCorrection.
  ///
  /// In en, this message translates to:
  /// **'Mark as balance correction'**
  String get txMarkAsCorrection;

  /// No description provided for @txMarkAsCorrectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Not income or spending?'**
  String get txMarkAsCorrectionTitle;

  /// No description provided for @txMarkAsCorrectionBody.
  ///
  /// In en, this message translates to:
  /// **'Use this for money that was neither earned nor spent, like a card\'s limit going up. The balance stays the same; it just stops counting as income or spending.'**
  String get txMarkAsCorrectionBody;

  /// No description provided for @txMarkedAsCorrection.
  ///
  /// In en, this message translates to:
  /// **'Now a balance correction.'**
  String get txMarkedAsCorrection;

  /// No description provided for @txMarkAsCorrectionFailed.
  ///
  /// In en, this message translates to:
  /// **'This one cannot be a correction.'**
  String get txMarkAsCorrectionFailed;

  /// No description provided for @txDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get txDuplicate;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterTitle;

  /// No description provided for @filterDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get filterDirection;

  /// No description provided for @filterState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get filterState;

  /// No description provided for @filterKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get filterKind;

  /// No description provided for @filterTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get filterTransfers;

  /// No description provided for @filterAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get filterAccounts;

  /// No description provided for @filterCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get filterCategories;

  /// No description provided for @filterDates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get filterDates;

  /// No description provided for @filterBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get filterBudget;

  /// No description provided for @filterGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get filterGoal;

  /// No description provided for @filterNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get filterNone;

  /// No description provided for @filterThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get filterThisMonth;

  /// No description provided for @filterLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get filterLastMonth;

  /// No description provided for @filterLast3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get filterLast3Months;

  /// No description provided for @filterThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get filterThisYear;

  /// No description provided for @filterShowCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No transactions match} =1{Show 1 transaction} other{Show {count} transactions}}'**
  String filterShowCount(int count);

  /// No description provided for @filterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get filterClear;

  /// No description provided for @filterNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get filterNoMatches;

  /// No description provided for @filterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filterAny;

  /// No description provided for @filterSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get filterSpent;

  /// No description provided for @filterEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get filterEarned;

  /// No description provided for @filterHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get filterHidden;

  /// No description provided for @filterIncluded.
  ///
  /// In en, this message translates to:
  /// **'Included'**
  String get filterIncluded;

  /// No description provided for @filterOnly.
  ///
  /// In en, this message translates to:
  /// **'Only'**
  String get filterOnly;

  /// No description provided for @filterFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get filterFrom;

  /// No description provided for @filterTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get filterTo;

  /// No description provided for @actionApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get actionApply;

  /// No description provided for @filterPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get filterPaid;

  /// No description provided for @filterNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get filterNotYet;

  /// No description provided for @filterSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get filterSkipped;

  /// No description provided for @filterAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get filterAmount;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @entityBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get entityBudget;

  /// No description provided for @budgetGone.
  ///
  /// In en, this message translates to:
  /// **'This budget no longer exists.'**
  String get budgetGone;

  /// No description provided for @budgetEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get budgetEarlier;

  /// No description provided for @budgetLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get budgetLater;

  /// No description provided for @budgetWhereItWent.
  ///
  /// In en, this message translates to:
  /// **'Where it went'**
  String get budgetWhereItWent;

  /// No description provided for @budgetRecentPeriods.
  ///
  /// In en, this message translates to:
  /// **'Recent periods'**
  String get budgetRecentPeriods;

  /// No description provided for @budgetCaps.
  ///
  /// In en, this message translates to:
  /// **'Caps'**
  String get budgetCaps;

  /// No description provided for @actionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// No description provided for @budgetNoCategoriesToCap.
  ///
  /// In en, this message translates to:
  /// **'This budget has no categories to cap yet.'**
  String get budgetNoCategoriesToCap;

  /// No description provided for @budgetCapACategory.
  ///
  /// In en, this message translates to:
  /// **'Cap a category'**
  String get budgetCapACategory;

  /// No description provided for @entityCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get entityCategory;

  /// No description provided for @budgetAsShare.
  ///
  /// In en, this message translates to:
  /// **'As a share of the budget'**
  String get budgetAsShare;

  /// No description provided for @budgetAsShareHint.
  ///
  /// In en, this message translates to:
  /// **'Moves with the budget when you change it'**
  String get budgetAsShareHint;

  /// No description provided for @actionSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get actionSet;

  /// No description provided for @budgetAcrossPeriod.
  ///
  /// In en, this message translates to:
  /// **'Across the period'**
  String get budgetAcrossPeriod;

  /// No description provided for @budgetPreviousPeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous period'**
  String get budgetPreviousPeriod;

  /// No description provided for @budgetEvenPace.
  ///
  /// In en, this message translates to:
  /// **'Even pace'**
  String get budgetEvenPace;

  /// No description provided for @budgetNew.
  ///
  /// In en, this message translates to:
  /// **'New budget'**
  String get budgetNew;

  /// No description provided for @budgetCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a budget'**
  String get budgetCreate;

  /// No description provided for @budgetDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String budgetDeleteTitle(String name);

  /// No description provided for @entityAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get entityAccount;

  /// No description provided for @entityTransaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get entityTransaction;

  /// No description provided for @walletGone.
  ///
  /// In en, this message translates to:
  /// **'This account no longer exists.'**
  String get walletGone;

  /// No description provided for @walletCorrectBalance.
  ///
  /// In en, this message translates to:
  /// **'Correct the balance'**
  String get walletCorrectBalance;

  /// No description provided for @walletCorrectBalanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record the difference from the real figure'**
  String get walletCorrectBalanceSubtitle;

  /// No description provided for @walletMergeInto.
  ///
  /// In en, this message translates to:
  /// **'Merge into another account'**
  String get walletMergeInto;

  /// No description provided for @walletInThisMonth.
  ///
  /// In en, this message translates to:
  /// **'In this month'**
  String get walletInThisMonth;

  /// No description provided for @walletOutThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Out this month'**
  String get walletOutThisMonth;

  /// No description provided for @walletRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get walletRecentActivity;

  /// No description provided for @walletNoOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'There is no other account to merge into.'**
  String get walletNoOtherAccount;

  /// No description provided for @walletMergeIntoTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge into'**
  String get walletMergeIntoTitle;

  /// No description provided for @walletMergeAction.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get walletMergeAction;

  /// No description provided for @walletMerged.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} into {target}.'**
  String walletMerged(int count, String target);

  /// No description provided for @walletMergedWithTransfersRemoved.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} into {target}. {removed, plural, =1{One transfer between the two accounts was removed} other{{removed} transfers between the two accounts were removed}}, as it no longer had two ends.'**
  String walletMergedWithTransfersRemoved(
    int count,
    String target,
    int removed,
  );

  /// No description provided for @walletRealBalance.
  ///
  /// In en, this message translates to:
  /// **'Real balance'**
  String get walletRealBalance;

  /// No description provided for @walletCorrectAction.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get walletCorrectAction;

  /// No description provided for @txGone.
  ///
  /// In en, this message translates to:
  /// **'This transaction no longer exists.'**
  String get txGone;

  /// No description provided for @txKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get txKind;

  /// No description provided for @txState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get txState;

  /// No description provided for @txWasDue.
  ///
  /// In en, this message translates to:
  /// **'Was due'**
  String get txWasDue;

  /// No description provided for @txNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get txNotes;

  /// No description provided for @txDeleteOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction?'**
  String get txDeleteOneTitle;

  /// No description provided for @rulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Naming rules'**
  String get rulesTitle;

  /// No description provided for @rulesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get rulesAdd;

  /// No description provided for @rulesRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed the rule for {title}'**
  String rulesRemoved(String title);

  /// No description provided for @rulesWhenTitleSays.
  ///
  /// In en, this message translates to:
  /// **'When the title says'**
  String get rulesWhenTitleSays;

  /// No description provided for @rulesMatchExactly.
  ///
  /// In en, this message translates to:
  /// **'Match exactly'**
  String get rulesMatchExactly;

  /// No description provided for @rulesChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get rulesChooseCategory;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @goalNew.
  ///
  /// In en, this message translates to:
  /// **'New goal'**
  String get goalNew;

  /// No description provided for @goalLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your goals.'**
  String get goalLoadFailed;

  /// No description provided for @goalCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a goal'**
  String get goalCreate;

  /// No description provided for @trashTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently deleted'**
  String get trashTitle;

  /// No description provided for @trashRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get trashRestore;

  /// No description provided for @trashRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored.'**
  String get trashRestored;

  /// No description provided for @payTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get payTitle;

  /// No description provided for @payDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get payDefault;

  /// No description provided for @payAddOne.
  ///
  /// In en, this message translates to:
  /// **'Add one'**
  String get payAddOne;

  /// No description provided for @payDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String payDeleteTitle(String name);

  /// No description provided for @payName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get payName;

  /// No description provided for @payNameHint.
  ///
  /// In en, this message translates to:
  /// **'Everyday debit'**
  String get payNameHint;

  /// No description provided for @payKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get payKind;

  /// No description provided for @payBankOrIssuer.
  ///
  /// In en, this message translates to:
  /// **'Bank or issuer'**
  String get payBankOrIssuer;

  /// No description provided for @payLastFour.
  ///
  /// In en, this message translates to:
  /// **'Last four digits'**
  String get payLastFour;

  /// No description provided for @payUseByDefault.
  ///
  /// In en, this message translates to:
  /// **'Use by default'**
  String get payUseByDefault;

  /// No description provided for @backupChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get backupChecking;

  /// No description provided for @backupLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get backupLoading;

  /// No description provided for @backupSaveACopy.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get backupSaveACopy;

  /// No description provided for @backupAutomaticBackups.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups'**
  String get backupAutomaticBackups;

  /// No description provided for @backupHowManyBackupsToKeep.
  ///
  /// In en, this message translates to:
  /// **'How many backups to keep'**
  String get backupHowManyBackupsToKeep;

  /// No description provided for @backupSaveABackupFile.
  ///
  /// In en, this message translates to:
  /// **'Save a backup file'**
  String get backupSaveABackupFile;

  /// No description provided for @backupShareItToFilesEmail.
  ///
  /// In en, this message translates to:
  /// **'Share it to Files, email, or anywhere you like'**
  String get backupShareItToFilesEmail;

  /// No description provided for @backupRestoreFromAFile.
  ///
  /// In en, this message translates to:
  /// **'Restore from a file'**
  String get backupRestoreFromAFile;

  /// No description provided for @backupReplacesEverythingCurrentlyOnThis.
  ///
  /// In en, this message translates to:
  /// **'Replaces everything currently on this device'**
  String get backupReplacesEverythingCurrentlyOnThis;

  /// No description provided for @backupRestoreThisBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get backupRestoreThisBackup;

  /// No description provided for @backupEraseRestore.
  ///
  /// In en, this message translates to:
  /// **'Erase & Restore'**
  String get backupEraseRestore;

  /// No description provided for @backupGoogleDriveIsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Drive is unavailable'**
  String get backupGoogleDriveIsUnavailable;

  /// No description provided for @backupConnectGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive'**
  String get backupConnectGoogleDrive;

  /// No description provided for @backupBackUpNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get backupBackUpNow;

  /// No description provided for @backupKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get backupKeep;

  /// No description provided for @backupTheLastAutomaticBackupDid.
  ///
  /// In en, this message translates to:
  /// **'The last automatic backup did not run'**
  String get backupTheLastAutomaticBackupDid;

  /// No description provided for @backupDisconnectGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Google Drive'**
  String get backupDisconnectGoogleDrive;

  /// No description provided for @backupDisconnectGoogleDrive2.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Google Drive?'**
  String get backupDisconnectGoogleDrive2;

  /// No description provided for @backupDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get backupDisconnect;

  /// No description provided for @backupDeleteThisBackup.
  ///
  /// In en, this message translates to:
  /// **'Delete this backup?'**
  String get backupDeleteThisBackup;

  /// No description provided for @importChooseACsvFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a CSV file'**
  String get importChooseACsvFile;

  /// No description provided for @importRememberTheseSettingsForThis.
  ///
  /// In en, this message translates to:
  /// **'Remember these settings for this bank'**
  String get importRememberTheseSettingsForThis;

  /// No description provided for @importChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get importChange;

  /// No description provided for @importAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get importAuto;

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get importDone;

  /// No description provided for @importRememberThisBank.
  ///
  /// In en, this message translates to:
  /// **'Remember this bank'**
  String get importRememberThisBank;

  /// No description provided for @importForget.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get importForget;

  /// No description provided for @importImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importImport;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsTermsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get settingsTermsOfService;

  /// No description provided for @settingsRefundPolicy.
  ///
  /// In en, this message translates to:
  /// **'Refund Policy'**
  String get settingsRefundPolicy;

  /// No description provided for @settingsOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get settingsOpenSourceLicenses;

  /// No description provided for @settingsMeetTheDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Meet the Developer'**
  String get settingsMeetTheDeveloper;

  /// No description provided for @settingsContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get settingsContactSupport;

  /// No description provided for @settingsSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get settingsSubject;

  /// No description provided for @settingsMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get settingsMessage;

  /// No description provided for @settingsSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get settingsSendMessage;

  /// No description provided for @settingsUseApiRate.
  ///
  /// In en, this message translates to:
  /// **'Use API Rate'**
  String get settingsUseApiRate;

  /// No description provided for @settingsRefreshRates.
  ///
  /// In en, this message translates to:
  /// **'Refresh rates'**
  String get settingsRefreshRates;

  /// No description provided for @settingsSearchCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Search currencies...'**
  String get settingsSearchCurrencies;

  /// No description provided for @settingsCustomRate.
  ///
  /// In en, this message translates to:
  /// **'Custom rate'**
  String get settingsCustomRate;

  /// No description provided for @settingsSetCustomRate.
  ///
  /// In en, this message translates to:
  /// **'Set custom rate'**
  String get settingsSetCustomRate;

  /// No description provided for @settingsNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get settingsNotNow;

  /// No description provided for @settingsGoPremium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get settingsGoPremium;

  /// No description provided for @settingsCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV'**
  String get settingsCsv;

  /// No description provided for @settingsSpreadsheetFormatForExcelGoogle.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet format for Excel, Google Sheets'**
  String get settingsSpreadsheetFormatForExcelGoogle;

  /// No description provided for @settingsPdfReport.
  ///
  /// In en, this message translates to:
  /// **'PDF Report'**
  String get settingsPdfReport;

  /// No description provided for @settingsFormattedSummaryWithBreakdowns.
  ///
  /// In en, this message translates to:
  /// **'Formatted summary with breakdowns'**
  String get settingsFormattedSummaryWithBreakdowns;

  /// No description provided for @settingsAllIncomeAndExpenseRecords.
  ///
  /// In en, this message translates to:
  /// **'All income and expense records'**
  String get settingsAllIncomeAndExpenseRecords;

  /// No description provided for @settingsCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get settingsCategories;

  /// No description provided for @settingsCategoryBreakdownAndTotals.
  ///
  /// In en, this message translates to:
  /// **'Category breakdown and totals'**
  String get settingsCategoryBreakdownAndTotals;

  /// No description provided for @settingsWallets.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get settingsWallets;

  /// No description provided for @settingsWalletBalancesAndHistory.
  ///
  /// In en, this message translates to:
  /// **'Wallet balances and history'**
  String get settingsWalletBalancesAndHistory;

  /// No description provided for @settingsHelpFaq.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get settingsHelpFaq;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsLargeTransactionThreshold.
  ///
  /// In en, this message translates to:
  /// **'Large Transaction Threshold'**
  String get settingsLargeTransactionThreshold;

  /// No description provided for @settingsRemindMeBeforeDueDate.
  ///
  /// In en, this message translates to:
  /// **'Remind Me Before Due Date'**
  String get settingsRemindMeBeforeDueDate;

  /// No description provided for @settingsDailyReminders.
  ///
  /// In en, this message translates to:
  /// **'DAILY REMINDERS'**
  String get settingsDailyReminders;

  /// No description provided for @settingsDailyReminders2.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminders'**
  String get settingsDailyReminders2;

  /// No description provided for @settingsGetRemindedToTrackYour.
  ///
  /// In en, this message translates to:
  /// **'Get reminded to track your expenses'**
  String get settingsGetRemindedToTrackYour;

  /// No description provided for @settingsBudgetAlerts.
  ///
  /// In en, this message translates to:
  /// **'BUDGET ALERTS'**
  String get settingsBudgetAlerts;

  /// No description provided for @settingsBudgetAlerts2.
  ///
  /// In en, this message translates to:
  /// **'Budget Alerts'**
  String get settingsBudgetAlerts2;

  /// No description provided for @settingsNotifyWhenApproachingBudgetLimit.
  ///
  /// In en, this message translates to:
  /// **'Notify when approaching budget limit'**
  String get settingsNotifyWhenApproachingBudgetLimit;

  /// No description provided for @settingsWarningThreshold.
  ///
  /// In en, this message translates to:
  /// **'Warning Threshold'**
  String get settingsWarningThreshold;

  /// No description provided for @settingsTransactionAlerts.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTION ALERTS'**
  String get settingsTransactionAlerts;

  /// No description provided for @settingsLargeTransactionAlerts.
  ///
  /// In en, this message translates to:
  /// **'Large Transaction Alerts'**
  String get settingsLargeTransactionAlerts;

  /// No description provided for @settingsNotifyForTransactionsAboveThreshold.
  ///
  /// In en, this message translates to:
  /// **'Notify for transactions above threshold'**
  String get settingsNotifyForTransactionsAboveThreshold;

  /// No description provided for @settingsRecurringTransactionReminders.
  ///
  /// In en, this message translates to:
  /// **'Recurring Transaction Reminders'**
  String get settingsRecurringTransactionReminders;

  /// No description provided for @settingsRemindAboutUpcomingRecurringPayments.
  ///
  /// In en, this message translates to:
  /// **'Remind about upcoming recurring payments'**
  String get settingsRemindAboutUpcomingRecurringPayments;

  /// No description provided for @settingsOtherNotifications.
  ///
  /// In en, this message translates to:
  /// **'OTHER NOTIFICATIONS'**
  String get settingsOtherNotifications;

  /// No description provided for @settingsSubscriptionExpiryAlerts.
  ///
  /// In en, this message translates to:
  /// **'Subscription Expiry Alerts'**
  String get settingsSubscriptionExpiryAlerts;

  /// No description provided for @settingsGetNotifiedBeforeYourPremium.
  ///
  /// In en, this message translates to:
  /// **'Get notified before your premium expires'**
  String get settingsGetNotifiedBeforeYourPremium;

  /// No description provided for @settingsPromotionalNotifications.
  ///
  /// In en, this message translates to:
  /// **'Promotional Notifications'**
  String get settingsPromotionalNotifications;

  /// No description provided for @settingsReceiveOffersAndFeatureUpdates.
  ///
  /// In en, this message translates to:
  /// **'Receive offers and feature updates'**
  String get settingsReceiveOffersAndFeatureUpdates;

  /// No description provided for @settingsTurnOnDailyReminders.
  ///
  /// In en, this message translates to:
  /// **'Turn on daily reminders?'**
  String get settingsTurnOnDailyReminders;

  /// No description provided for @settingsEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get settingsEnterAmount;

  /// No description provided for @settingsReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get settingsReminderTime;

  /// No description provided for @settingsPrivacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get settingsPrivacySecurity;

  /// No description provided for @settingsSecurity.
  ///
  /// In en, this message translates to:
  /// **'SECURITY'**
  String get settingsSecurity;

  /// No description provided for @settingsBiometricLock.
  ///
  /// In en, this message translates to:
  /// **'Biometric Lock'**
  String get settingsBiometricLock;

  /// No description provided for @settingsUseFingerprintOrFaceTo.
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint or face to unlock'**
  String get settingsUseFingerprintOrFaceTo;

  /// No description provided for @settingsAutoLock.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock'**
  String get settingsAutoLock;

  /// No description provided for @settingsDataPrivacy.
  ///
  /// In en, this message translates to:
  /// **'DATA PRIVACY'**
  String get settingsDataPrivacy;

  /// No description provided for @settingsClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get settingsClearCache;

  /// No description provided for @settingsClearCachedDataAndForce.
  ///
  /// In en, this message translates to:
  /// **'Clear cached data and force re-sync'**
  String get settingsClearCachedDataAndForce;

  /// No description provided for @settingsClearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get settingsClearAllData;

  /// No description provided for @settingsDeleteAllTransactionsBudgetsAnd.
  ///
  /// In en, this message translates to:
  /// **'Delete all transactions, budgets, and settings'**
  String get settingsDeleteAllTransactionsBudgetsAnd;

  /// No description provided for @settingsDangerZone.
  ///
  /// In en, this message translates to:
  /// **'DANGER ZONE'**
  String get settingsDangerZone;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsPermanentlyDeleteYourAccountAnd.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account and all data'**
  String get settingsPermanentlyDeleteYourAccountAnd;

  /// No description provided for @settingsAutoLockTimeout.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock Timeout'**
  String get settingsAutoLockTimeout;

  /// No description provided for @settingsDeleteEverything.
  ///
  /// In en, this message translates to:
  /// **'Delete Everything'**
  String get settingsDeleteEverything;

  /// No description provided for @settingsAreYouAbsolutelySure.
  ///
  /// In en, this message translates to:
  /// **'Are you absolutely sure?'**
  String get settingsAreYouAbsolutelySure;

  /// No description provided for @settingsYesDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Yes, Delete All'**
  String get settingsYesDeleteAll;

  /// No description provided for @settingsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get settingsContinue;

  /// No description provided for @settingsEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get settingsEditProfile;

  /// No description provided for @settingsDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get settingsDisplayName;

  /// No description provided for @settingsEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get settingsEmailAddress;

  /// No description provided for @settingsUnsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get settingsUnsavedChanges;

  /// No description provided for @settingsStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get settingsStay;

  /// No description provided for @settingsLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get settingsLeave;

  /// No description provided for @settingsSearchByCodeOrName.
  ///
  /// In en, this message translates to:
  /// **'Search by code or name...'**
  String get settingsSearchByCodeOrName;

  /// No description provided for @settingsSearchSettings.
  ///
  /// In en, this message translates to:
  /// **'Search settings...'**
  String get settingsSearchSettings;

  /// No description provided for @settingsSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get settingsSubscription;

  /// No description provided for @settingsSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get settingsSignOut;

  /// No description provided for @settingsGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get settingsGoals;

  /// No description provided for @settingsCardsInNetWorth.
  ///
  /// In en, this message translates to:
  /// **'Count credit cards in net worth'**
  String get settingsCardsInNetWorth;

  /// No description provided for @settingsCardsInNetWorthSub.
  ///
  /// In en, this message translates to:
  /// **'Off: only money you have counts, not card balances.'**
  String get settingsCardsInNetWorthSub;

  /// No description provided for @settingsSaveTowardSomethingAndTrack.
  ///
  /// In en, this message translates to:
  /// **'Save toward something and track how far along you are'**
  String get settingsSaveTowardSomethingAndTrack;

  /// No description provided for @settingsBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get settingsBudgets;

  /// No description provided for @settingsSetLimitsAndSeeHow.
  ///
  /// In en, this message translates to:
  /// **'Set limits and see how the period is going'**
  String get settingsSetLimitsAndSeeHow;

  /// No description provided for @settingsUpcomingAndOverdue.
  ///
  /// In en, this message translates to:
  /// **'Upcoming and overdue'**
  String get settingsUpcomingAndOverdue;

  /// No description provided for @settingsWhatIsDueAndWhat.
  ///
  /// In en, this message translates to:
  /// **'What is due, and what was missed'**
  String get settingsWhatIsDueAndWhat;

  /// No description provided for @settingsAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get settingsAccounts;

  /// No description provided for @settingsAddReorderAndEditYour.
  ///
  /// In en, this message translates to:
  /// **'Add, reorder, and edit your accounts'**
  String get settingsAddReorderAndEditYour;

  /// No description provided for @settingsTheCardsAndAccountsYou.
  ///
  /// In en, this message translates to:
  /// **'The cards and accounts you pay with'**
  String get settingsTheCardsAndAccountsYou;

  /// No description provided for @settingsWhereSomethingGoesBasedOn.
  ///
  /// In en, this message translates to:
  /// **'Where something goes, based on what it is called'**
  String get settingsWhereSomethingGoesBasedOn;

  /// No description provided for @settingsNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get settingsNotificationSettings;

  /// No description provided for @settingsCloudSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync'**
  String get settingsCloudSync;

  /// No description provided for @settingsSyncYourDataAcrossDevices.
  ///
  /// In en, this message translates to:
  /// **'Sync your data across devices'**
  String get settingsSyncYourDataAcrossDevices;

  /// No description provided for @settingsCsvIsFreePdfReport.
  ///
  /// In en, this message translates to:
  /// **'CSV is free · PDF report is Premium'**
  String get settingsCsvIsFreePdfReport;

  /// No description provided for @settingsQuestionsComplaintsOrFeedback.
  ///
  /// In en, this message translates to:
  /// **'Questions, complaints, or feedback'**
  String get settingsQuestionsComplaintsOrFeedback;

  /// No description provided for @settingsRateTheApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the App'**
  String get settingsRateTheApp;

  /// No description provided for @settingsShareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'Share with Friends'**
  String get settingsShareWithFriends;

  /// No description provided for @settingsReplayAppTour.
  ///
  /// In en, this message translates to:
  /// **'Replay App Tour'**
  String get settingsReplayAppTour;

  /// No description provided for @settingsSeeTheFeatureWalkthroughAgain.
  ///
  /// In en, this message translates to:
  /// **'See the feature walkthrough again'**
  String get settingsSeeTheFeatureWalkthroughAgain;

  /// No description provided for @settingsAboutTheAccountant.
  ///
  /// In en, this message translates to:
  /// **'About The Accountant'**
  String get settingsAboutTheAccountant;

  /// No description provided for @settingsVersionLicensesAndMore.
  ///
  /// In en, this message translates to:
  /// **'Version, licenses, and more'**
  String get settingsVersionLicensesAndMore;

  /// No description provided for @settingsTestCrash.
  ///
  /// In en, this message translates to:
  /// **'Test Crash'**
  String get settingsTestCrash;

  /// No description provided for @settingsTriggerATestExceptionFor.
  ///
  /// In en, this message translates to:
  /// **'Trigger a test exception for Crashlytics'**
  String get settingsTriggerATestExceptionFor;

  /// No description provided for @settingsDeveloper.
  ///
  /// In en, this message translates to:
  /// **'DEVELOPER'**
  String get settingsDeveloper;

  /// No description provided for @settingsRestoreFromCloud.
  ///
  /// In en, this message translates to:
  /// **'Restore from Cloud?'**
  String get settingsRestoreFromCloud;

  /// No description provided for @settingsSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get settingsSyncing;

  /// No description provided for @settingsSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get settingsSynced;

  /// No description provided for @settingsSyncError.
  ///
  /// In en, this message translates to:
  /// **'Sync Error'**
  String get settingsSyncError;

  /// No description provided for @syncBackgroundFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync. Your changes are safe on this device and will sync later.'**
  String get syncBackgroundFailed;

  /// No description provided for @settingsOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get settingsOffline;

  /// No description provided for @settingsReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get settingsReady;

  /// No description provided for @settingsYesUseThis.
  ///
  /// In en, this message translates to:
  /// **'Yes, use this'**
  String get settingsYesUseThis;

  /// No description provided for @settingsKeepThemSeparate.
  ///
  /// In en, this message translates to:
  /// **'Keep them separate?'**
  String get settingsKeepThemSeparate;

  /// No description provided for @settingsCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get settingsCurrentPassword;

  /// No description provided for @settingsNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get settingsNewPassword;

  /// No description provided for @settingsConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get settingsConfirmPassword;

  /// No description provided for @walletEGPersonalSavingsBusiness.
  ///
  /// In en, this message translates to:
  /// **'e.g., Personal, Savings, Business'**
  String get walletEGPersonalSavingsBusiness;

  /// No description provided for @walletEnterCreditLimit.
  ///
  /// In en, this message translates to:
  /// **'Enter credit limit'**
  String get walletEnterCreditLimit;

  /// No description provided for @walletSelectBillingDay.
  ///
  /// In en, this message translates to:
  /// **'Select billing day'**
  String get walletSelectBillingDay;

  /// No description provided for @walletCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get walletCreateAccount;

  /// No description provided for @walletWalletCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Wallet created successfully'**
  String get walletWalletCreatedSuccessfully;

  /// No description provided for @walletAccountUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account updated successfully'**
  String get walletAccountUpdatedSuccessfully;

  /// No description provided for @walletEditAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get walletEditAccount;

  /// No description provided for @walletSetAsDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as Default'**
  String get walletSetAsDefault;

  /// No description provided for @walletUseDecimals.
  ///
  /// In en, this message translates to:
  /// **'Use Decimals'**
  String get walletUseDecimals;

  /// No description provided for @walletEnterWalletName.
  ///
  /// In en, this message translates to:
  /// **'Enter wallet name'**
  String get walletEnterWalletName;

  /// No description provided for @walletCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get walletCurrency;

  /// No description provided for @walletIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get walletIcon;

  /// No description provided for @walletColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get walletColor;

  /// No description provided for @walletWalletName.
  ///
  /// In en, this message translates to:
  /// **'Wallet Name'**
  String get walletWalletName;

  /// No description provided for @walletInitialBalance.
  ///
  /// In en, this message translates to:
  /// **'Initial Balance'**
  String get walletInitialBalance;

  /// No description provided for @txAddATransferFee.
  ///
  /// In en, this message translates to:
  /// **'Add a transfer fee'**
  String get txAddATransferFee;

  /// No description provided for @txRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get txRemove;

  /// No description provided for @txPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get txPaymentMethod;

  /// No description provided for @txObjective.
  ///
  /// In en, this message translates to:
  /// **'Objective'**
  String get txObjective;

  /// No description provided for @txTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get txTitle;

  /// No description provided for @txTesco.
  ///
  /// In en, this message translates to:
  /// **'Tesco'**
  String get txTesco;

  /// No description provided for @txAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get txAll;

  /// No description provided for @txSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get txSkip;

  /// No description provided for @txMarkAsPaid2.
  ///
  /// In en, this message translates to:
  /// **'Mark as Paid'**
  String get txMarkAsPaid2;

  /// No description provided for @txConfirmPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm payment'**
  String get txConfirmPayment;

  /// No description provided for @txAmountCharged.
  ///
  /// In en, this message translates to:
  /// **'Amount charged'**
  String get txAmountCharged;

  /// No description provided for @txUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get txUndo;

  /// No description provided for @txNoLoan.
  ///
  /// In en, this message translates to:
  /// **'No loan'**
  String get txNoLoan;

  /// No description provided for @txLentMoney.
  ///
  /// In en, this message translates to:
  /// **'Lent Money'**
  String get txLentMoney;

  /// No description provided for @txBorrowedMoney.
  ///
  /// In en, this message translates to:
  /// **'Borrowed Money'**
  String get txBorrowedMoney;

  /// No description provided for @goalShowOnTheHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Show on the home screen'**
  String get goalShowOnTheHomeScreen;

  /// No description provided for @goalWhatAreYouSavingFor.
  ///
  /// In en, this message translates to:
  /// **'What are you saving for?'**
  String get goalWhatAreYouSavingFor;

  /// No description provided for @goalNewLaptop.
  ///
  /// In en, this message translates to:
  /// **'New laptop'**
  String get goalNewLaptop;

  /// No description provided for @goalTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get goalTarget;

  /// No description provided for @goalColour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get goalColour;

  /// No description provided for @goalClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get goalClear;

  /// No description provided for @goalGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goalGoal;

  /// No description provided for @goalThisGoalNoLongerExists.
  ///
  /// In en, this message translates to:
  /// **'This goal no longer exists.'**
  String get goalThisGoalNoLongerExists;

  /// No description provided for @goalAddToGoal.
  ///
  /// In en, this message translates to:
  /// **'Add to goal'**
  String get goalAddToGoal;

  /// No description provided for @goalUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get goalUnlink;

  /// No description provided for @reportUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get reportUpgrade;

  /// No description provided for @budgetSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get budgetSpending;

  /// No description provided for @budgetEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get budgetEarnings;

  /// No description provided for @budgetEvery.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get budgetEvery;

  /// No description provided for @budgetCarryOverWhatIsLeft.
  ///
  /// In en, this message translates to:
  /// **'Carry over what is left'**
  String get budgetCarryOverWhatIsLeft;

  /// No description provided for @budgetGroceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get budgetGroceries;

  /// No description provided for @authLinkYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Link Your Account'**
  String get authLinkYourAccount;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authLinkAccount.
  ///
  /// In en, this message translates to:
  /// **'Link Account'**
  String get authLinkAccount;

  /// No description provided for @authEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get authEmailAddress;

  /// No description provided for @authSendResetCode.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Code'**
  String get authSendResetCode;

  /// No description provided for @authResetCode.
  ///
  /// In en, this message translates to:
  /// **'Reset Code'**
  String get authResetCode;

  /// No description provided for @authResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get authResetPassword;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get authWelcomeBack;

  /// No description provided for @authSignInToContinueYour.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your financial journey'**
  String get authSignInToContinueYour;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignIn;

  /// No description provided for @authJoinUsToStartYour.
  ///
  /// In en, this message translates to:
  /// **'Join us to start your financial journey'**
  String get authJoinUsToStartYour;

  /// No description provided for @authFullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get authFullName;

  /// No description provided for @premiumPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumPremium;

  /// No description provided for @premiumMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get premiumMonthly;

  /// No description provided for @premiumYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get premiumYearly;

  /// No description provided for @premiumLifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get premiumLifetime;

  /// No description provided for @premiumNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get premiumNotNow;

  /// No description provided for @aiRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get aiRename;

  /// No description provided for @aiRenameChat.
  ///
  /// In en, this message translates to:
  /// **'Rename chat'**
  String get aiRenameChat;

  /// No description provided for @aiDeleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete chat?'**
  String get aiDeleteChat;

  /// No description provided for @aiChatName.
  ///
  /// In en, this message translates to:
  /// **'Chat name'**
  String get aiChatName;

  /// No description provided for @aiScanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan Receipt'**
  String get aiScanReceipt;

  /// No description provided for @aiCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get aiCamera;

  /// No description provided for @aiGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get aiGallery;

  /// No description provided for @aiMerchantTitle.
  ///
  /// In en, this message translates to:
  /// **'Merchant / title'**
  String get aiMerchantTitle;

  /// No description provided for @aiSaveAsTransaction.
  ///
  /// In en, this message translates to:
  /// **'Save as transaction'**
  String get aiSaveAsTransaction;

  /// No description provided for @onboardBrowseThemes.
  ///
  /// In en, this message translates to:
  /// **'Browse themes'**
  String get onboardBrowseThemes;

  /// No description provided for @onboardBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardBack;

  /// No description provided for @onboardGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardGetStarted;

  /// No description provided for @onboardMainAccount.
  ///
  /// In en, this message translates to:
  /// **'Main Account'**
  String get onboardMainAccount;

  /// No description provided for @creditRecordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get creditRecordPayment;

  /// No description provided for @creditPleaseEnterAValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get creditPleaseEnterAValidAmount;

  /// No description provided for @creditAmountExceedsRemainingBalance.
  ///
  /// In en, this message translates to:
  /// **'Amount exceeds remaining balance'**
  String get creditAmountExceedsRemainingBalance;

  /// No description provided for @creditPaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Payment Amount'**
  String get creditPaymentAmount;

  /// No description provided for @creditPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on'**
  String get creditPaidOn;

  /// No description provided for @creditFullAmount.
  ///
  /// In en, this message translates to:
  /// **'Full amount'**
  String get creditFullAmount;

  /// No description provided for @subSubscriptionName.
  ///
  /// In en, this message translates to:
  /// **'Subscription name'**
  String get subSubscriptionName;

  /// No description provided for @subAskBeforeEachPayment.
  ///
  /// In en, this message translates to:
  /// **'Ask before recording each payment'**
  String get subAskBeforeEachPayment;

  /// No description provided for @subAskBeforeEachPaymentHint.
  ///
  /// In en, this message translates to:
  /// **'Each payment waits in Upcoming until you confirm what was charged, or skip it. Best for charges that vary, like a card paid in another currency.'**
  String get subAskBeforeEachPaymentHint;

  /// No description provided for @subChangesApplyFromNext.
  ///
  /// In en, this message translates to:
  /// **'A new amount or account applies from the next payment. Payments already made stay as they were.'**
  String get subChangesApplyFromNext;

  /// No description provided for @catPleaseEnterACategoryName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a category name'**
  String get catPleaseEnterACategoryName;

  /// No description provided for @catEnterCategoryName.
  ///
  /// In en, this message translates to:
  /// **'Enter category name'**
  String get catEnterCategoryName;

  /// No description provided for @catSearch.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get catSearch;

  /// No description provided for @catNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No category matches that.'**
  String get catNoMatch;

  /// No description provided for @catUseEmoji.
  ///
  /// In en, this message translates to:
  /// **'Use an emoji'**
  String get catUseEmoji;

  /// No description provided for @catEmojiHint.
  ///
  /// In en, this message translates to:
  /// **'Type or pick one emoji'**
  String get catEmojiHint;

  /// No description provided for @catArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get catArchive;

  /// No description provided for @catMergeInto.
  ///
  /// In en, this message translates to:
  /// **'Merge into…'**
  String get catMergeInto;

  /// No description provided for @catMergeIntoTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {name} into'**
  String catMergeIntoTitle(String name);

  /// No description provided for @catMergeBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get catMergeBuiltIn;

  /// No description provided for @catMergeNoTargets.
  ///
  /// In en, this message translates to:
  /// **'There is no other category of the same kind to merge into.'**
  String get catMergeNoTargets;

  /// No description provided for @catMergeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {from} into {to}?'**
  String catMergeConfirmTitle(String from, String to);

  /// No description provided for @catMergeConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Every transaction, budget and subcategory in {from} moves to {to}, and {from} is removed. This syncs to your other devices.'**
  String catMergeConfirmBody(String from, String to);

  /// No description provided for @catMergeAction.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get catMergeAction;

  /// No description provided for @catMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged {from} into {to}.'**
  String catMerged(String from, String to);

  /// No description provided for @catExpenseSection.
  ///
  /// In en, this message translates to:
  /// **'Expense categories'**
  String get catExpenseSection;

  /// No description provided for @catIncomeSection.
  ///
  /// In en, this message translates to:
  /// **'Income categories'**
  String get catIncomeSection;

  /// No description provided for @catSectionEmpty.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get catSectionEmpty;

  /// No description provided for @catSubcategoryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 subcategory} other{{count} subcategories}}'**
  String catSubcategoryCount(int count);

  /// No description provided for @catTransactionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No transactions} =1{1 transaction} other{{count} transactions}}'**
  String catTransactionCount(int count);

  /// No description provided for @catInParent.
  ///
  /// In en, this message translates to:
  /// **'In {name}'**
  String catInParent(String name);

  /// No description provided for @catAddSubcategory.
  ///
  /// In en, this message translates to:
  /// **'Add subcategory'**
  String get catAddSubcategory;

  /// No description provided for @catNoSubcategoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No subcategories yet. Add one'**
  String get catNoSubcategoriesYet;

  /// No description provided for @catMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to…'**
  String get catMoveTo;

  /// No description provided for @catMoveToTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {name} to'**
  String catMoveToTitle(String name);

  /// No description provided for @catTopLevel.
  ///
  /// In en, this message translates to:
  /// **'Top level'**
  String get catTopLevel;

  /// No description provided for @catTopLevelHint.
  ///
  /// In en, this message translates to:
  /// **'Not inside any category'**
  String get catTopLevelHint;

  /// No description provided for @catMovedInto.
  ///
  /// In en, this message translates to:
  /// **'{name} is now in {parent}.'**
  String catMovedInto(String name, String parent);

  /// No description provided for @catMovedToTop.
  ///
  /// In en, this message translates to:
  /// **'{name} is now a top-level category.'**
  String catMovedToTop(String name);

  /// No description provided for @catMoveNoParents.
  ///
  /// In en, this message translates to:
  /// **'There is no category it can go inside.'**
  String get catMoveNoParents;

  /// No description provided for @catMoveTransactions.
  ///
  /// In en, this message translates to:
  /// **'Move transactions…'**
  String get catMoveTransactions;

  /// No description provided for @catMoveTransactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {name}\'s transactions to'**
  String catMoveTransactionsTitle(String name);

  /// No description provided for @catMoveTransactionsConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move 1 transaction to {to}?} other{Move {count} transactions to {to}?}}'**
  String catMoveTransactionsConfirmTitle(int count, String to);

  /// No description provided for @catMoveTransactionsConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Only the transactions move. {from} stays, with its budgets and subcategories. This syncs to your other devices.'**
  String catMoveTransactionsConfirmBody(String from, String to);

  /// No description provided for @catMoveAction.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get catMoveAction;

  /// No description provided for @catMovedTransactions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Moved 1 transaction to {to}.} other{Moved {count} transactions to {to}.}}'**
  String catMovedTransactions(int count, String to);

  /// No description provided for @catNoTransactionsToMove.
  ///
  /// In en, this message translates to:
  /// **'{name} has no transactions to move.'**
  String catNoTransactionsToMove(String name);

  /// No description provided for @catNoMoveTargets.
  ///
  /// In en, this message translates to:
  /// **'There is no other category of the same kind to move them to.'**
  String get catNoMoveTargets;

  /// No description provided for @catDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String catDeleteTitle(String name);

  /// No description provided for @catDeleteEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'It has no transactions, so nothing else changes.'**
  String get catDeleteEmptyBody;

  /// No description provided for @catDeleteChildrenNote.
  ///
  /// In en, this message translates to:
  /// **'Its subcategories move to the top level.'**
  String get catDeleteChildrenNote;

  /// No description provided for @catDeleteWithTransactions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction is filed under it. What should happen to it?} other{{count} transactions are filed under it. What should happen to them?}}'**
  String catDeleteWithTransactions(int count);

  /// No description provided for @catDeleteMoveThem.
  ///
  /// In en, this message translates to:
  /// **'Move to another category'**
  String get catDeleteMoveThem;

  /// No description provided for @catDeleteMoveThemHint.
  ///
  /// In en, this message translates to:
  /// **'Then {name} is deleted. Budgets that used it move too.'**
  String catDeleteMoveThemHint(String name);

  /// No description provided for @catDeleteThemToo.
  ///
  /// In en, this message translates to:
  /// **'Delete the transactions too'**
  String get catDeleteThemToo;

  /// No description provided for @catDeleteThemTooHint.
  ///
  /// In en, this message translates to:
  /// **'They go to Recently deleted, where you can restore them for 30 days.'**
  String get catDeleteThemTooHint;

  /// No description provided for @catDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted {name}.'**
  String catDeleted(String name);

  /// No description provided for @catActionFailed.
  ///
  /// In en, this message translates to:
  /// **'That could not be done. Try again.'**
  String get catActionFailed;

  /// No description provided for @catStaysTopLevel.
  ///
  /// In en, this message translates to:
  /// **'This category has subcategories of its own, so it stays at the top level.'**
  String get catStaysTopLevel;

  /// No description provided for @catUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get catUnarchive;

  /// No description provided for @catArchivedSection.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get catArchivedSection;

  /// No description provided for @catArchivedHint.
  ///
  /// In en, this message translates to:
  /// **'Kept for their history, but not offered when you add a transaction.'**
  String get catArchivedHint;

  /// No description provided for @catNothingItsOwnCategory.
  ///
  /// In en, this message translates to:
  /// **'Nothing — its own category'**
  String get catNothingItsOwnCategory;

  /// No description provided for @notifEnableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get notifEnableNotifications;

  /// No description provided for @startupContinueWithoutChecking.
  ///
  /// In en, this message translates to:
  /// **'Continue without checking?'**
  String get startupContinueWithoutChecking;

  /// No description provided for @startupContinueOffline.
  ///
  /// In en, this message translates to:
  /// **'Continue offline'**
  String get startupContinueOffline;

  /// No description provided for @startupViewSubscriptionOptions.
  ///
  /// In en, this message translates to:
  /// **'View subscription options'**
  String get startupViewSubscriptionOptions;

  /// No description provided for @sharedWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get sharedWelcomeBack;

  /// No description provided for @sharedRestoringYourDataFromThe.
  ///
  /// In en, this message translates to:
  /// **'Restoring your data from the cloud…'**
  String get sharedRestoringYourDataFromThe;

  /// No description provided for @walletMergeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {source} into {target}?'**
  String walletMergeConfirmTitle(String source, String target);

  /// No description provided for @backupNothingHereYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get backupNothingHereYet;

  /// No description provided for @importAppliedAutomaticallyWhenAFile.
  ///
  /// In en, this message translates to:
  /// **'Applied automatically when a file has these columns'**
  String get importAppliedAutomaticallyWhenAFile;

  /// No description provided for @importDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get importDateFormat;

  /// No description provided for @importChooseOne.
  ///
  /// In en, this message translates to:
  /// **'Choose one'**
  String get importChooseOne;

  /// No description provided for @importDecimalPoint.
  ///
  /// In en, this message translates to:
  /// **'Decimal point'**
  String get importDecimalPoint;

  /// No description provided for @importFlipTheSigns.
  ///
  /// In en, this message translates to:
  /// **'Flip the signs'**
  String get importFlipTheSigns;

  /// No description provided for @importForExportsThatWriteA.
  ///
  /// In en, this message translates to:
  /// **'For exports that write a spend as positive'**
  String get importForExportsThatWriteA;

  /// No description provided for @importWhereRowsGoWhenThe.
  ///
  /// In en, this message translates to:
  /// **'Where rows go when the file does not name an account of yours'**
  String get importWhereRowsGoWhenThe;

  /// No description provided for @importSkipWhatIsAlreadyHere.
  ///
  /// In en, this message translates to:
  /// **'Skip what is already here'**
  String get importSkipWhatIsAlreadyHere;

  /// No description provided for @importCreateCategoriesTheFileNames.
  ///
  /// In en, this message translates to:
  /// **'Create categories the file names'**
  String get importCreateCategoriesTheFileNames;

  /// No description provided for @importOtherwiseThoseRowsArriveUncategorised.
  ///
  /// In en, this message translates to:
  /// **'Otherwise those rows arrive uncategorised'**
  String get importOtherwiseThoseRowsArriveUncategorised;

  /// No description provided for @importCategoriesInThisFile.
  ///
  /// In en, this message translates to:
  /// **'Categories in this file'**
  String get importCategoriesInThisFile;

  /// No description provided for @settingsMadeWithLoveForPersonal.
  ///
  /// In en, this message translates to:
  /// **'Made with love for personal finance'**
  String get settingsMadeWithLoveForPersonal;

  /// No description provided for @settingsTheAccountant.
  ///
  /// In en, this message translates to:
  /// **'The Accountant'**
  String get settingsTheAccountant;

  /// No description provided for @settingsDevelopedMaintainedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed & Maintained By:'**
  String get settingsDevelopedMaintainedBy;

  /// No description provided for @settingsPrantaDutta.
  ///
  /// In en, this message translates to:
  /// **'Pranta Dutta'**
  String get settingsPrantaDutta;

  /// No description provided for @settingsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get settingsClose;

  /// No description provided for @settingsGetInTouch.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get settingsGetInTouch;

  /// No description provided for @settingsAsAPremiumMemberYour.
  ///
  /// In en, this message translates to:
  /// **'As a Premium member, your request is flagged for priority.'**
  String get settingsAsAPremiumMemberYour;

  /// No description provided for @settingsWhatToInclude.
  ///
  /// In en, this message translates to:
  /// **'What to include'**
  String get settingsWhatToInclude;

  /// No description provided for @settingsNoCurrenciesFound.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get settingsNoCurrenciesFound;

  /// No description provided for @settingsExportYourFinancialDataTo.
  ///
  /// In en, this message translates to:
  /// **'Export your financial data to analyze in other apps or keep as a backup.'**
  String get settingsExportYourFinancialDataTo;

  /// No description provided for @settingsDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date Range'**
  String get settingsDateRange;

  /// No description provided for @settingsPremium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM'**
  String get settingsPremium;

  /// No description provided for @settingsPdfReports.
  ///
  /// In en, this message translates to:
  /// **'PDF Reports'**
  String get settingsPdfReports;

  /// No description provided for @settingsGettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting Started'**
  String get settingsGettingStarted;

  /// No description provided for @settingsStillNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Still need help?'**
  String get settingsStillNeedHelp;

  /// No description provided for @settingsOurSupportTeamIsHere.
  ///
  /// In en, this message translates to:
  /// **'Our support team is here to help you'**
  String get settingsOurSupportTeamIsHere;

  /// No description provided for @settingsAppLocked.
  ///
  /// In en, this message translates to:
  /// **'App Locked'**
  String get settingsAppLocked;

  /// No description provided for @settingsUnlockToAccessTheAccountant.
  ///
  /// In en, this message translates to:
  /// **'Unlock to access The Accountant'**
  String get settingsUnlockToAccessTheAccountant;

  /// No description provided for @settingsConfigureWhenAndHowThe.
  ///
  /// In en, this message translates to:
  /// **'Configure when and how The Accountant should remind you to track your expenses.'**
  String get settingsConfigureWhenAndHowThe;

  /// No description provided for @settingsYourEmailIsUsedTo.
  ///
  /// In en, this message translates to:
  /// **'Your email is used to sign in and can’t be changed here.'**
  String get settingsYourEmailIsUsedTo;

  /// No description provided for @settingsYourDataIsOnThis.
  ///
  /// In en, this message translates to:
  /// **'Your data is on this device only'**
  String get settingsYourDataIsOnThis;

  /// No description provided for @settingsUpgradeForCloudSync.
  ///
  /// In en, this message translates to:
  /// **'Upgrade for cloud sync'**
  String get settingsUpgradeForCloudSync;

  /// No description provided for @settingsNoSettingsFound.
  ///
  /// In en, this message translates to:
  /// **'No settings found'**
  String get settingsNoSettingsFound;

  /// No description provided for @settingsTryADifferentSearchTerm.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term'**
  String get settingsTryADifferentSearchTerm;

  /// No description provided for @settingsSyncStatus.
  ///
  /// In en, this message translates to:
  /// **'SYNC STATUS'**
  String get settingsSyncStatus;

  /// No description provided for @settingsSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get settingsSyncNow;

  /// No description provided for @settingsRestoreFromCloud2.
  ///
  /// In en, this message translates to:
  /// **'Restore from Cloud'**
  String get settingsRestoreFromCloud2;

  /// No description provided for @settingsPro.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get settingsPro;

  /// No description provided for @settingsNeedsYourConfirmation.
  ///
  /// In en, this message translates to:
  /// **'NEEDS YOUR CONFIRMATION'**
  String get settingsNeedsYourConfirmation;

  /// No description provided for @walletCreateYourFirstAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Your First Account'**
  String get walletCreateYourFirstAccount;

  /// No description provided for @walletYouNeedAtLeastOne.
  ///
  /// In en, this message translates to:
  /// **'You need at least one account to start tracking your finances'**
  String get walletYouNeedAtLeastOne;

  /// No description provided for @walletAccountType.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get walletAccountType;

  /// No description provided for @walletAccountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get walletAccountName;

  /// No description provided for @walletCreditLimit.
  ///
  /// In en, this message translates to:
  /// **'Credit Limit'**
  String get walletCreditLimit;

  /// No description provided for @walletCreditLimitHelp.
  ///
  /// In en, this message translates to:
  /// **'Limit went up? Change it here. A new limit is not income.'**
  String get walletCreditLimitHelp;

  /// No description provided for @walletAmountOwed.
  ///
  /// In en, this message translates to:
  /// **'Amount owed'**
  String get walletAmountOwed;

  /// No description provided for @walletAmountOwedHelp.
  ///
  /// In en, this message translates to:
  /// **'What you owe on the card right now. Use 0 if it is paid off.'**
  String get walletAmountOwedHelp;

  /// No description provided for @walletCurrentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current balance'**
  String get walletCurrentBalance;

  /// No description provided for @walletCurrentBalanceHelp.
  ///
  /// In en, this message translates to:
  /// **'A change is saved as a balance correction, so your history still adds up.'**
  String get walletCurrentBalanceHelp;

  /// No description provided for @walletCardBalanceQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is {amount} on this card?'**
  String walletCardBalanceQuestion(String amount);

  /// No description provided for @walletCardBalanceCreditLeft.
  ///
  /// In en, this message translates to:
  /// **'Credit I have left'**
  String get walletCardBalanceCreditLeft;

  /// No description provided for @walletCardBalanceOwed.
  ///
  /// In en, this message translates to:
  /// **'What I owe'**
  String get walletCardBalanceOwed;

  /// No description provided for @walletCardBalanceChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose what this amount is, so the debt is worked out right.'**
  String get walletCardBalanceChoose;

  /// No description provided for @walletBillingCycleDayOptional.
  ///
  /// In en, this message translates to:
  /// **'Billing Cycle Day (optional)'**
  String get walletBillingCycleDayOptional;

  /// No description provided for @walletThisWillBeYourDefault.
  ///
  /// In en, this message translates to:
  /// **'This will be your default account'**
  String get walletThisWillBeYourDefault;

  /// No description provided for @walletNothingRecordedAgainstThisAccount.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded against this account yet.'**
  String get walletNothingRecordedAgainstThisAccount;

  /// No description provided for @walletAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get walletAddAccount;

  /// No description provided for @walletYourAccounts.
  ///
  /// In en, this message translates to:
  /// **'Your Accounts'**
  String get walletYourAccounts;

  /// No description provided for @walletNoAccountsYet.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get walletNoAccountsYet;

  /// No description provided for @walletOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get walletOutstanding;

  /// No description provided for @walletAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get walletAvailable;

  /// No description provided for @walletLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get walletLimit;

  /// No description provided for @walletBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get walletBalance;

  /// No description provided for @walletUseThisWalletForNew.
  ///
  /// In en, this message translates to:
  /// **'Use this wallet for new transactions'**
  String get walletUseThisWalletForNew;

  /// No description provided for @walletSelectIcon.
  ///
  /// In en, this message translates to:
  /// **'Select Icon'**
  String get walletSelectIcon;

  /// No description provided for @walletSelectColor.
  ///
  /// In en, this message translates to:
  /// **'Select Color'**
  String get walletSelectColor;

  /// No description provided for @txYouNeedAtLeast2.
  ///
  /// In en, this message translates to:
  /// **'You need at least 2 accounts to make a transfer'**
  String get txYouNeedAtLeast2;

  /// No description provided for @txNoAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'No account to record this against'**
  String get txNoAccountTitle;

  /// No description provided for @txNoAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Add an account, or reopen a closed one, and this form is ready to use.'**
  String get txNoAccountBody;

  /// No description provided for @txNoAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Manage accounts'**
  String get txNoAccountAction;

  /// No description provided for @txDeleteTransaction.
  ///
  /// In en, this message translates to:
  /// **'Delete Transaction'**
  String get txDeleteTransaction;

  /// No description provided for @txAreYouSureYouWant.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this transaction?'**
  String get txAreYouSureYouWant;

  /// No description provided for @txTransactionType.
  ///
  /// In en, this message translates to:
  /// **'Transaction Type'**
  String get txTransactionType;

  /// No description provided for @txTransferFee.
  ///
  /// In en, this message translates to:
  /// **'Transfer fee'**
  String get txTransferFee;

  /// No description provided for @txChargedSeparatelySoTheTransfer.
  ///
  /// In en, this message translates to:
  /// **'Charged separately, so the transfer itself stays balanced.'**
  String get txChargedSeparatelySoTheTransfer;

  /// No description provided for @txDeductedFrom.
  ///
  /// In en, this message translates to:
  /// **'Deducted from'**
  String get txDeductedFrom;

  /// No description provided for @txNoPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'No payment methods'**
  String get txNoPaymentMethods;

  /// No description provided for @txNothingDeletedRecently.
  ///
  /// In en, this message translates to:
  /// **'Nothing deleted recently'**
  String get txNothingDeletedRecently;

  /// No description provided for @txAnythingYouDeleteShowsUp.
  ///
  /// In en, this message translates to:
  /// **'Anything you delete shows up here for thirty days.'**
  String get txAnythingYouDeleteShowsUp;

  /// No description provided for @txNoRulesYet.
  ///
  /// In en, this message translates to:
  /// **'No rules yet'**
  String get txNoRulesYet;

  /// No description provided for @txClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get txClearAll;

  /// No description provided for @txApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get txApplyFilters;

  /// No description provided for @txUpcomingOverdue.
  ///
  /// In en, this message translates to:
  /// **'Upcoming & Overdue'**
  String get txUpcomingOverdue;

  /// No description provided for @txnScheduledSection.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get txnScheduledSection;

  /// No description provided for @txnScheduledHint.
  ///
  /// In en, this message translates to:
  /// **'From your repeating payments, recorded on the day'**
  String get txnScheduledHint;

  /// No description provided for @txNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get txNew;

  /// No description provided for @txLoan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get txLoan;

  /// No description provided for @goalStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get goalStarted;

  /// No description provided for @goalTargetDate.
  ///
  /// In en, this message translates to:
  /// **'Target date'**
  String get goalTargetDate;

  /// No description provided for @goalWithADateTheGoal.
  ///
  /// In en, this message translates to:
  /// **'With a date, the goal works out how much to put aside each day.'**
  String get goalWithADateTheGoal;

  /// No description provided for @goalCountedTowardThisGoal.
  ///
  /// In en, this message translates to:
  /// **'Counted toward this goal'**
  String get goalCountedTowardThisGoal;

  /// No description provided for @goalGettingThere.
  ///
  /// In en, this message translates to:
  /// **'Getting there'**
  String get goalGettingThere;

  /// No description provided for @goalSetATargetDateAnd.
  ///
  /// In en, this message translates to:
  /// **'Set a target date and this works out what to put aside.'**
  String get goalSetATargetDateAnd;

  /// No description provided for @reportSpendingInsights.
  ///
  /// In en, this message translates to:
  /// **'Spending Insights'**
  String get reportSpendingInsights;

  /// No description provided for @reportNoSpendingDataForThis.
  ///
  /// In en, this message translates to:
  /// **'No spending data for this period'**
  String get reportNoSpendingDataForThis;

  /// No description provided for @reportNoCategorySpendingData.
  ///
  /// In en, this message translates to:
  /// **'No category spending data'**
  String get reportNoCategorySpendingData;

  /// No description provided for @reportNoSpendingDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No spending data available'**
  String get reportNoSpendingDataAvailable;

  /// No description provided for @reportBudgetVsActual.
  ///
  /// In en, this message translates to:
  /// **'Budget vs Actual'**
  String get reportBudgetVsActual;

  /// No description provided for @reportNoActiveBudgets.
  ///
  /// In en, this message translates to:
  /// **'No active budgets'**
  String get reportNoActiveBudgets;

  /// No description provided for @reportCreateABudgetToTrack.
  ///
  /// In en, this message translates to:
  /// **'Create a budget to track your spending'**
  String get reportCreateABudgetToTrack;

  /// No description provided for @budgetSpendingFasterThanThePeriod.
  ///
  /// In en, this message translates to:
  /// **'Spending faster than the period is passing.'**
  String get budgetSpendingFasterThanThePeriod;

  /// No description provided for @budgetNothingRecordedInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded in this period.'**
  String get budgetNothingRecordedInThisPeriod;

  /// No description provided for @budgetCardSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, {spent} of {limit} used'**
  String budgetCardSemantics(String name, String spent, String limit);

  /// No description provided for @budgetAmountLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String budgetAmountLeft(String amount);

  /// No description provided for @budgetAmountOver.
  ///
  /// In en, this message translates to:
  /// **'{amount} over'**
  String budgetAmountOver(String amount);

  /// No description provided for @budgetPeriodEnded.
  ///
  /// In en, this message translates to:
  /// **'Period ended'**
  String get budgetPeriodEnded;

  /// No description provided for @budgetPaceOver.
  ///
  /// In en, this message translates to:
  /// **'Over'**
  String get budgetPaceOver;

  /// No description provided for @budgetDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day left} other{{days} days left}}'**
  String budgetDaysLeft(int days);

  /// No description provided for @authPasswordResetSuccessfullyPleaseSign.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully. Please sign in.'**
  String get authPasswordResetSuccessfullyPleaseSign;

  /// No description provided for @authResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get authResendCode;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get authForgotPassword;

  /// No description provided for @authOrContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get authOrContinueWith;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get authSignUp;

  /// No description provided for @authPleaseAcceptTheTermsAnd.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms and conditions'**
  String get authPleaseAcceptTheTermsAnd;

  /// No description provided for @authPasswordStrength.
  ///
  /// In en, this message translates to:
  /// **'Password Strength'**
  String get authPasswordStrength;

  /// No description provided for @authAlreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get authAlreadyHaveAnAccount;

  /// No description provided for @authPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get authPersonalInformation;

  /// No description provided for @authUpgradeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get authUpgradeToPremium;

  /// No description provided for @authUnlockUnlimitedBudgetsAdvancedAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Unlock unlimited budgets, advanced analytics, and more!'**
  String get authUnlockUnlimitedBudgetsAdvancedAnalytics;

  /// No description provided for @authUpgradeNow.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Now'**
  String get authUpgradeNow;

  /// No description provided for @authPremiumMember.
  ///
  /// In en, this message translates to:
  /// **'Premium Member'**
  String get authPremiumMember;

  /// No description provided for @authEnjoyingAllPremiumFeatures.
  ///
  /// In en, this message translates to:
  /// **'Enjoying all premium features'**
  String get authEnjoyingAllPremiumFeatures;

  /// No description provided for @authSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get authSaveChanges;

  /// No description provided for @authAreYouSureYouWant.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out of your account?'**
  String get authAreYouSureYouWant;

  /// No description provided for @authChangeProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Profile Photo'**
  String get authChangeProfilePhoto;

  /// No description provided for @authTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get authTakePhoto;

  /// No description provided for @authUseYourCamera.
  ///
  /// In en, this message translates to:
  /// **'Use your camera'**
  String get authUseYourCamera;

  /// No description provided for @authChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get authChooseFromGallery;

  /// No description provided for @authSelectAnExistingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Select an existing photo'**
  String get authSelectAnExistingPhoto;

  /// No description provided for @authPhotoSelectedUploadFeatureComing.
  ///
  /// In en, this message translates to:
  /// **'Photo selected! Upload feature coming soon.'**
  String get authPhotoSelectedUploadFeatureComing;

  /// No description provided for @authNameCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get authNameCannotBeEmpty;

  /// No description provided for @authProfileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get authProfileUpdatedSuccessfully;

  /// No description provided for @authTheAccountant.
  ///
  /// In en, this message translates to:
  /// **'THE ACCOUNTANT'**
  String get authTheAccountant;

  /// No description provided for @legalPrivacyTerms.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Terms'**
  String get legalPrivacyTerms;

  /// No description provided for @legalReviewTheseBeforeYouContinue.
  ///
  /// In en, this message translates to:
  /// **'Review these before you continue.'**
  String get legalReviewTheseBeforeYouContinue;

  /// No description provided for @premiumLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Limit Reached'**
  String get premiumLimitReached;

  /// No description provided for @aiChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get aiChats;

  /// No description provided for @aiNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get aiNewChat;

  /// No description provided for @aiNoConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get aiNoConversationsYet;

  /// No description provided for @aiStartChattingAndYourThreads.
  ///
  /// In en, this message translates to:
  /// **'Start chatting and your threads show up here.'**
  String get aiStartChattingAndYourThreads;

  /// No description provided for @aiScanAReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan a receipt'**
  String get aiScanAReceipt;

  /// No description provided for @aiReadingYourReceipt.
  ///
  /// In en, this message translates to:
  /// **'Reading your receipt…'**
  String get aiReadingYourReceipt;

  /// No description provided for @aiReviewSave.
  ///
  /// In en, this message translates to:
  /// **'Review & save'**
  String get aiReviewSave;

  /// No description provided for @aiWeReadThisFromYour.
  ///
  /// In en, this message translates to:
  /// **'We read this from your receipt — check it and edit anything before saving.'**
  String get aiWeReadThisFromYour;

  /// No description provided for @dashErrorLoadingFinancialData.
  ///
  /// In en, this message translates to:
  /// **'Error loading financial data'**
  String get dashErrorLoadingFinancialData;

  /// No description provided for @dashNoSpendingDataYet.
  ///
  /// In en, this message translates to:
  /// **'No spending data yet'**
  String get dashNoSpendingDataYet;

  /// No description provided for @dashManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get dashManage;

  /// No description provided for @dashAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available: ****'**
  String get dashAvailable;

  /// No description provided for @onboardWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get onboardWelcome;

  /// No description provided for @onboardSelectYourDefaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select your default currency'**
  String get onboardSelectYourDefaultCurrency;

  /// No description provided for @onboardLoadingCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Loading currencies...'**
  String get onboardLoadingCurrencies;

  /// No description provided for @onboardSetUpYourPrimaryWallet.
  ///
  /// In en, this message translates to:
  /// **'Set up your primary wallet'**
  String get onboardSetUpYourPrimaryWallet;

  /// No description provided for @onboardInitialBalanceOptional.
  ///
  /// In en, this message translates to:
  /// **'Initial Balance (optional)'**
  String get onboardInitialBalanceOptional;

  /// No description provided for @onboardYourAccountIsReadyTo.
  ///
  /// In en, this message translates to:
  /// **'Your account is ready to use'**
  String get onboardYourAccountIsReadyTo;

  /// No description provided for @onboardTipYouCanAddMore.
  ///
  /// In en, this message translates to:
  /// **'Tip: You can add more accounts with different currencies anytime from the Wallets section.'**
  String get onboardTipYouCanAddMore;

  /// No description provided for @creditSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get creditSettled;

  /// No description provided for @creditOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get creditOverdue;

  /// No description provided for @creditTabCredit.
  ///
  /// In en, this message translates to:
  /// **'Lent ({count})'**
  String creditTabCredit(int count);

  /// No description provided for @creditTabDebt.
  ///
  /// In en, this message translates to:
  /// **'Borrowed ({count})'**
  String creditTabDebt(int count);

  /// No description provided for @creditNetOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Net outstanding'**
  String get creditNetOutstanding;

  /// No description provided for @creditAllSettled.
  ///
  /// In en, this message translates to:
  /// **'All settled'**
  String get creditAllSettled;

  /// No description provided for @creditOthersOweYou.
  ///
  /// In en, this message translates to:
  /// **'Others owe you'**
  String get creditOthersOweYou;

  /// No description provided for @creditYouOweOthers.
  ///
  /// In en, this message translates to:
  /// **'You owe others'**
  String get creditYouOweOthers;

  /// No description provided for @creditOverdueCount.
  ///
  /// In en, this message translates to:
  /// **'{count} overdue'**
  String creditOverdueCount(int count);

  /// No description provided for @creditEmptyAll.
  ///
  /// In en, this message translates to:
  /// **'No money lent or borrowed'**
  String get creditEmptyAll;

  /// No description provided for @creditEmptyLent.
  ///
  /// In en, this message translates to:
  /// **'No money lent'**
  String get creditEmptyLent;

  /// No description provided for @creditEmptyBorrowed.
  ///
  /// In en, this message translates to:
  /// **'No money borrowed'**
  String get creditEmptyBorrowed;

  /// No description provided for @creditEmptyAllSettled.
  ///
  /// In en, this message translates to:
  /// **'Everything is settled.'**
  String get creditEmptyAllSettled;

  /// No description provided for @creditEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add money you lent or borrowed to keep track of who owes whom.'**
  String get creditEmptyHint;

  /// No description provided for @creditShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get creditShowAll;

  /// No description provided for @creditShowUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Show unpaid only'**
  String get creditShowUnpaid;

  /// No description provided for @creditMoneyLent.
  ///
  /// In en, this message translates to:
  /// **'Money lent'**
  String get creditMoneyLent;

  /// No description provided for @creditMoneyBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Money borrowed'**
  String get creditMoneyBorrowed;

  /// No description provided for @creditTheyOweYou.
  ///
  /// In en, this message translates to:
  /// **'They owe you'**
  String get creditTheyOweYou;

  /// No description provided for @creditYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get creditYouOwe;

  /// No description provided for @creditCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get creditCollected;

  /// No description provided for @creditPaidOf.
  ///
  /// In en, this message translates to:
  /// **'Paid {paid} of {total}'**
  String creditPaidOf(String paid, String total);

  /// No description provided for @creditRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get creditRecord;

  /// No description provided for @subRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get subRecurring;

  /// No description provided for @subPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get subPaused;

  /// No description provided for @subAsksFirst.
  ///
  /// In en, this message translates to:
  /// **'Asks first'**
  String get subAsksFirst;

  /// No description provided for @subFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get subFrequency;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAllRead;

  /// No description provided for @notifTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get notifTryAgain;

  /// No description provided for @notifStayOnTopOfYour.
  ///
  /// In en, this message translates to:
  /// **'Stay on top of your money'**
  String get notifStayOnTopOfYour;

  /// No description provided for @notifNoNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notifNoNotificationsYet;

  /// No description provided for @notifWhenYouReceiveNotificationsThey.
  ///
  /// In en, this message translates to:
  /// **'When you receive notifications, they will appear here.'**
  String get notifWhenYouReceiveNotificationsThey;

  /// No description provided for @startupNothingHasBeenChangedOr.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been changed or deleted.'**
  String get startupNothingHasBeenChangedOr;

  /// No description provided for @sharedIncludeCryptoCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Include crypto currencies'**
  String get sharedIncludeCryptoCurrencies;

  /// No description provided for @sharedTotalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get sharedTotalBalance;

  /// No description provided for @heatmapTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily rhythm'**
  String get heatmapTitle;

  /// No description provided for @heatmapSpentMore.
  ///
  /// In en, this message translates to:
  /// **'Spent more'**
  String get heatmapSpentMore;

  /// No description provided for @heatmapEarnedMore.
  ///
  /// In en, this message translates to:
  /// **'Earned more'**
  String get heatmapEarnedMore;

  /// No description provided for @amountsLeftOutNoRate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One transaction is not shown: no rate is known between its account\'s currency and {currency}} other{{count} transactions are not shown: no rate is known between their accounts\' currencies and {currency}}}.'**
  String amountsLeftOutNoRate(int count, String currency);

  /// No description provided for @heatmapNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded in this period yet.'**
  String get heatmapNothingYet;

  /// No description provided for @heatmapNetForRange.
  ///
  /// In en, this message translates to:
  /// **'Net over this range'**
  String get heatmapNetForRange;

  /// No description provided for @layoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Home layout'**
  String get layoutTitle;

  /// No description provided for @layoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reorder the home screen, or hide what you do not use'**
  String get layoutSubtitle;

  /// No description provided for @layoutExplain.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder. Anything switched off keeps its place, so turning it back on puts it where you left it.'**
  String get layoutExplain;

  /// No description provided for @layoutReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get layoutReset;

  /// No description provided for @layoutAllHidden.
  ///
  /// In en, this message translates to:
  /// **'Every section is hidden. The home screen will be empty.'**
  String get layoutAllHidden;

  /// No description provided for @layoutSectionGreeting.
  ///
  /// In en, this message translates to:
  /// **'Greeting'**
  String get layoutSectionGreeting;

  /// No description provided for @layoutSectionAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get layoutSectionAccounts;

  /// No description provided for @layoutSectionQuickStats.
  ///
  /// In en, this message translates to:
  /// **'Income and expenses'**
  String get layoutSectionQuickStats;

  /// No description provided for @layoutSectionQuickLinks.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get layoutSectionQuickLinks;

  /// No description provided for @layoutSectionSpendingChart.
  ///
  /// In en, this message translates to:
  /// **'Spending overview'**
  String get layoutSectionSpendingChart;

  /// No description provided for @layoutSectionRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent transactions'**
  String get layoutSectionRecent;

  /// No description provided for @layoutSectionBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budget progress'**
  String get layoutSectionBudgets;

  /// No description provided for @layoutSectionGoals.
  ///
  /// In en, this message translates to:
  /// **'Pinned goals'**
  String get layoutSectionGoals;

  /// No description provided for @shortcutAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get shortcutAddExpense;

  /// No description provided for @shortcutAddIncome.
  ///
  /// In en, this message translates to:
  /// **'Add income'**
  String get shortcutAddIncome;

  /// No description provided for @shortcutScanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt'**
  String get shortcutScanReceipt;

  /// No description provided for @shortcutTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get shortcutTransactions;

  /// No description provided for @backupBusySyncing.
  ///
  /// In en, this message translates to:
  /// **'A sync is running. Wait for it to finish before restoring.'**
  String get backupBusySyncing;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @themeSunriseLight.
  ///
  /// In en, this message translates to:
  /// **'Sunrise Light'**
  String get themeSunriseLight;

  /// No description provided for @themeSunriseDark.
  ///
  /// In en, this message translates to:
  /// **'Sunrise Dark'**
  String get themeSunriseDark;

  /// No description provided for @themeUnlockAll.
  ///
  /// In en, this message translates to:
  /// **'Unlock all themes'**
  String get themeUnlockAll;

  /// No description provided for @themeAccentSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get themeAccentSunrise;

  /// No description provided for @themeAccentSapphire.
  ///
  /// In en, this message translates to:
  /// **'Sapphire'**
  String get themeAccentSapphire;

  /// No description provided for @themeAccentEmerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get themeAccentEmerald;

  /// No description provided for @themeAccentRuby.
  ///
  /// In en, this message translates to:
  /// **'Ruby'**
  String get themeAccentRuby;

  /// No description provided for @themeAccentAmethyst.
  ///
  /// In en, this message translates to:
  /// **'Amethyst'**
  String get themeAccentAmethyst;

  /// No description provided for @themeAccentGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get themeAccentGraphite;

  /// No description provided for @themeAppearanceValue.
  ///
  /// In en, this message translates to:
  /// **'{accent} {mode}'**
  String themeAppearanceValue(String accent, String mode);

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get navAdd;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @walkthroughTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Your day at a glance'**
  String get walkthroughTodayTitle;

  /// No description provided for @walkthroughTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Net worth, what you earned and spent, and today’s activity.'**
  String get walkthroughTodayBody;

  /// No description provided for @walkthroughAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add in seconds'**
  String get walkthroughAddTitle;

  /// No description provided for @walkthroughAddBody.
  ///
  /// In en, this message translates to:
  /// **'Tap Add to record an expense, income or transfer.'**
  String get walkthroughAddBody;

  /// No description provided for @walkthroughStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'See where it goes'**
  String get walkthroughStatsTitle;

  /// No description provided for @walkthroughStatsBody.
  ///
  /// In en, this message translates to:
  /// **'Charts by week, month and year, by category.'**
  String get walkthroughStatsBody;

  /// No description provided for @walkthroughBellTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay informed'**
  String get walkthroughBellTitle;

  /// No description provided for @walkthroughBellBody.
  ///
  /// In en, this message translates to:
  /// **'Budget alerts and reminders appear here. You’re all set!'**
  String get walkthroughBellBody;

  /// No description provided for @walkthroughBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Your net worth'**
  String get walkthroughBalanceTitle;

  /// No description provided for @walkthroughBalanceBody.
  ///
  /// In en, this message translates to:
  /// **'Every wallet adds up here, with a bar showing how it splits.'**
  String get walkthroughBalanceBody;

  /// No description provided for @txTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get txTransfer;

  /// No description provided for @txUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get txUncategorized;

  /// No description provided for @todayGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String todayGoodMorning(String name);

  /// No description provided for @todayGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String todayGoodAfternoon(String name);

  /// No description provided for @todayGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String todayGoodEvening(String name);

  /// No description provided for @todayGoodMorningPlain.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get todayGoodMorningPlain;

  /// No description provided for @todayGoodAfternoonPlain.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get todayGoodAfternoonPlain;

  /// No description provided for @todayGoodEveningPlain.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get todayGoodEveningPlain;

  /// No description provided for @todayNetWorth.
  ///
  /// In en, this message translates to:
  /// **'Net worth'**
  String get todayNetWorth;

  /// No description provided for @todayThisMonthDelta.
  ///
  /// In en, this message translates to:
  /// **'{amount} this month'**
  String todayThisMonthDelta(String amount);

  /// No description provided for @todayEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get todayEarned;

  /// No description provided for @todaySpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get todaySpent;

  /// No description provided for @todayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayTitle;

  /// No description provided for @todayRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get todayRecent;

  /// No description provided for @todayAllActivity.
  ///
  /// In en, this message translates to:
  /// **'All activity'**
  String get todayAllActivity;

  /// No description provided for @todayNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet today'**
  String get todayNothingYet;

  /// No description provided for @todayNothingYetBody.
  ///
  /// In en, this message translates to:
  /// **'Tap Add to record your first one.'**
  String get todayNothingYetBody;

  /// No description provided for @todayCoachTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask your money coach'**
  String get todayCoachTitle;

  /// No description provided for @todayCoachBody.
  ///
  /// In en, this message translates to:
  /// **'Answers and nudges from your own spending'**
  String get todayCoachBody;

  /// No description provided for @todayNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get todayNotifications;

  /// No description provided for @todayWithinBudget.
  ///
  /// In en, this message translates to:
  /// **'Within budget'**
  String get todayWithinBudget;

  /// No description provided for @todayOverBudget.
  ///
  /// In en, this message translates to:
  /// **'Over budget'**
  String get todayOverBudget;

  /// No description provided for @todayNetCredit.
  ///
  /// In en, this message translates to:
  /// **'Net credit'**
  String get todayNetCredit;

  /// No description provided for @todayNetDebt.
  ///
  /// In en, this message translates to:
  /// **'Net debt'**
  String get todayNetDebt;

  /// No description provided for @todayMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get todayMonthly;

  /// No description provided for @walletsTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallets'**
  String get walletsTitle;

  /// No description provided for @walletsAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add bank, cash, savings…'**
  String get walletsAddHint;

  /// No description provided for @walletsPlanning.
  ///
  /// In en, this message translates to:
  /// **'Planning'**
  String get walletsPlanning;

  /// No description provided for @walletsUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get walletsUpcoming;

  /// No description provided for @walletsUpcomingSub.
  ///
  /// In en, this message translates to:
  /// **'{count} due · {amount}'**
  String walletsUpcomingSub(int count, String amount);

  /// No description provided for @walletsUpcomingNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing due soon'**
  String get walletsUpcomingNone;

  /// No description provided for @walletsLendBorrow.
  ///
  /// In en, this message translates to:
  /// **'Lend & borrow'**
  String get walletsLendBorrow;

  /// No description provided for @splitTitle.
  ///
  /// In en, this message translates to:
  /// **'Split a bill'**
  String get splitTitle;

  /// No description provided for @splitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share a bill with friends; what they owe goes to Lend & borrow'**
  String get splitSubtitle;

  /// No description provided for @splitWhatFor.
  ///
  /// In en, this message translates to:
  /// **'What was it for'**
  String get splitWhatFor;

  /// No description provided for @splitTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get splitTotal;

  /// No description provided for @splitPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get splitPeople;

  /// No description provided for @splitYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get splitYou;

  /// No description provided for @splitIncludeMe.
  ///
  /// In en, this message translates to:
  /// **'I had a share'**
  String get splitIncludeMe;

  /// No description provided for @splitIncludeMeSub.
  ///
  /// In en, this message translates to:
  /// **'Turn off when you paid for the others only'**
  String get splitIncludeMeSub;

  /// No description provided for @splitAddPerson.
  ///
  /// In en, this message translates to:
  /// **'Add a person'**
  String get splitAddPerson;

  /// No description provided for @splitPersonName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get splitPersonName;

  /// No description provided for @splitKnownPeople.
  ///
  /// In en, this message translates to:
  /// **'From Lend & borrow'**
  String get splitKnownPeople;

  /// No description provided for @splitRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get splitRemove;

  /// No description provided for @splitPaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get splitPaidBy;

  /// No description provided for @splitHow.
  ///
  /// In en, this message translates to:
  /// **'How to split'**
  String get splitHow;

  /// No description provided for @splitEqual.
  ///
  /// In en, this message translates to:
  /// **'Equally'**
  String get splitEqual;

  /// No description provided for @splitExact.
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get splitExact;

  /// No description provided for @splitPercent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get splitPercent;

  /// No description provided for @splitShares.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get splitShares;

  /// No description provided for @splitYourShare.
  ///
  /// In en, this message translates to:
  /// **'Your share'**
  String get splitYourShare;

  /// No description provided for @splitOwesYou.
  ///
  /// In en, this message translates to:
  /// **'Owes you'**
  String get splitOwesYou;

  /// No description provided for @splitYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {name}'**
  String splitYouOwe(String name);

  /// No description provided for @splitPaidTheBill.
  ///
  /// In en, this message translates to:
  /// **'Paid the bill'**
  String get splitPaidTheBill;

  /// No description provided for @splitSettlesWith.
  ///
  /// In en, this message translates to:
  /// **'Settles up with {name}'**
  String splitSettlesWith(String name);

  /// No description provided for @splitSummaryIPaid.
  ///
  /// In en, this message translates to:
  /// **'{total} from your account; {owed} owed back to you'**
  String splitSummaryIPaid(String total, String owed);

  /// No description provided for @splitSummaryTheyPaid.
  ///
  /// In en, this message translates to:
  /// **'Nothing leaves your account now; you owe {name} {amount}'**
  String splitSummaryTheyPaid(String name, String amount);

  /// No description provided for @splitPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'Percent of the bill'**
  String get splitPercentLabel;

  /// No description provided for @splitSave.
  ///
  /// In en, this message translates to:
  /// **'Split it'**
  String get splitSave;

  /// No description provided for @splitSaved.
  ///
  /// In en, this message translates to:
  /// **'Split recorded'**
  String get splitSaved;

  /// No description provided for @splitNeedCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category first.'**
  String get splitNeedCategory;

  /// No description provided for @splitThisBill.
  ///
  /// In en, this message translates to:
  /// **'Split this bill'**
  String get splitThisBill;

  /// No description provided for @splitThisBillSub.
  ///
  /// In en, this message translates to:
  /// **'With friends; what they owe goes to Lend & borrow'**
  String get splitThisBillSub;

  /// No description provided for @splitPartOf.
  ///
  /// In en, this message translates to:
  /// **'Split bill'**
  String get splitPartOf;

  /// No description provided for @walletsOwedToYou.
  ///
  /// In en, this message translates to:
  /// **'You’re owed {amount}'**
  String walletsOwedToYou(String amount);

  /// No description provided for @walletsYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {amount}'**
  String walletsYouOwe(String amount);

  /// No description provided for @walletsAllSettled.
  ///
  /// In en, this message translates to:
  /// **'All settled'**
  String get walletsAllSettled;

  /// No description provided for @walletsGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get walletsGoals;

  /// No description provided for @walletsGoalsSub.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String walletsGoalsSub(int count);

  /// No description provided for @walletsBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get walletsBudgets;

  /// No description provided for @walletsSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get walletsSubscriptions;

  /// No description provided for @walletsTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer between wallets'**
  String get walletsTransfer;

  /// No description provided for @walletsArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get walletsArchived;

  /// No description provided for @walletsDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”? Every transaction in this account is deleted with it.'**
  String walletsDeleteMessage(String name);

  /// No description provided for @walletsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String walletsDeleted(String name);

  /// No description provided for @walletsSetDefaultDone.
  ///
  /// In en, this message translates to:
  /// **'{name} is now your default'**
  String walletsSetDefaultDone(String name);

  /// No description provided for @walletsCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t create the account. Please try again.'**
  String get walletsCreateFailed;

  /// No description provided for @walletsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Create your first account to start tracking.'**
  String get walletsEmptyBody;

  /// No description provided for @walletsTypeBank.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get walletsTypeBank;

  /// No description provided for @walletsTypeCard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get walletsTypeCard;

  /// No description provided for @walletsTypeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get walletsTypeCash;

  /// No description provided for @walletsTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get walletsTypeOther;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No description provided for @moreGoPremium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get moreGoPremium;

  /// No description provided for @moreGoPremiumBody.
  ///
  /// In en, this message translates to:
  /// **'AI assistant, cloud sync, themes'**
  String get moreGoPremiumBody;

  /// No description provided for @moreUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get moreUnlock;

  /// No description provided for @morePremiumActive.
  ///
  /// In en, this message translates to:
  /// **'Premium is active'**
  String get morePremiumActive;

  /// No description provided for @morePremiumThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for supporting The Accountant'**
  String get morePremiumThanks;

  /// No description provided for @sectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get sectionPreferences;

  /// No description provided for @sectionTools.
  ///
  /// In en, this message translates to:
  /// **'MONEY TOOLS'**
  String get sectionTools;

  /// No description provided for @moreAiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get moreAiAssistant;

  /// No description provided for @moreAiAssistantSub.
  ///
  /// In en, this message translates to:
  /// **'Ask questions about your money'**
  String get moreAiAssistantSub;

  /// No description provided for @moreSignOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out of your account on this device?'**
  String get moreSignOutConfirm;

  /// No description provided for @moreSignOutFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t sign out. Please try again.'**
  String get moreSignOutFailed;

  /// No description provided for @moreDeviceOnlyBody.
  ///
  /// In en, this message translates to:
  /// **'Free accounts aren’t backed up to the cloud, so reinstalling or switching phones can lose your data. Upgrade for cloud sync, or export a backup regularly.'**
  String get moreDeviceOnlyBody;

  /// No description provided for @moreUpgradeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get moreUpgradeToPremium;

  /// No description provided for @moreUser.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get moreUser;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get statsTitle;

  /// No description provided for @statsWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get statsWeek;

  /// No description provided for @statsMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get statsMonth;

  /// No description provided for @statsYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get statsYear;

  /// No description provided for @statsSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get statsSpending;

  /// No description provided for @statsIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get statsIncome;

  /// No description provided for @statsCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get statsCategories;

  /// No description provided for @statsSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get statsSpent;

  /// No description provided for @statsEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get statsEarned;

  /// No description provided for @statsNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get statsNet;

  /// No description provided for @statsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get statsThisMonth;

  /// No description provided for @statsVsLastMonth.
  ///
  /// In en, this message translates to:
  /// **'{change} vs last month'**
  String statsVsLastMonth(String change);

  /// No description provided for @statsInsightsSub.
  ///
  /// In en, this message translates to:
  /// **'This month’s summary, trends & tips'**
  String get statsInsightsSub;

  /// No description provided for @statsAskCoach.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI coach about this'**
  String get statsAskCoach;

  /// No description provided for @statsOverBy.
  ///
  /// In en, this message translates to:
  /// **'Over by {amount}'**
  String statsOverBy(String amount);

  /// No description provided for @statsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{percent}% remaining'**
  String statsRemaining(String percent);

  /// No description provided for @activityAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get activityAll;

  /// No description provided for @activitySpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get activitySpent;

  /// No description provided for @activityEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get activityEarned;

  /// No description provided for @activityTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get activityTransfers;

  /// No description provided for @activitySoFar.
  ///
  /// In en, this message translates to:
  /// **'{month} so far'**
  String activitySoFar(String month);

  /// No description provided for @activityNet.
  ///
  /// In en, this message translates to:
  /// **'{amount} net'**
  String activityNet(String amount);

  /// No description provided for @activitySearchFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match across all months} other{{count} matches across all months}}'**
  String activitySearchFound(int count);

  /// No description provided for @statsPeriodLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get statsPeriodLast7Days;

  /// No description provided for @statsPeriodThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get statsPeriodThisMonth;

  /// No description provided for @statsPeriodThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get statsPeriodThisYear;

  /// No description provided for @statsCategoryCount.
  ///
  /// In en, this message translates to:
  /// **'{period} · {count, plural, =1{1 transaction} other{{count} transactions}}'**
  String statsCategoryCount(String period, int count);

  /// No description provided for @activitySearchNothingTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”'**
  String activitySearchNothingTitle(String query);

  /// No description provided for @activitySearchNothingBody.
  ///
  /// In en, this message translates to:
  /// **'Every month was searched. Try fewer words, another spelling, or clear a filter.'**
  String get activitySearchNothingBody;

  /// No description provided for @activityIn.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get activityIn;

  /// No description provided for @activityOut.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get activityOut;

  /// No description provided for @activityToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get activityToday;

  /// No description provided for @activityYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get activityYesterday;

  /// No description provided for @activityTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get activityTomorrow;

  /// No description provided for @activityEmptyFutureTitle.
  ///
  /// In en, this message translates to:
  /// **'No planned transactions'**
  String get activityEmptyFutureTitle;

  /// No description provided for @activityEmptyFutureBody.
  ///
  /// In en, this message translates to:
  /// **'Add future payments for {month}'**
  String activityEmptyFutureBody(String month);

  /// No description provided for @activityEmptyNowTitle.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get activityEmptyNowTitle;

  /// No description provided for @activityEmptyNowBody.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your expenses this month'**
  String get activityEmptyNowBody;

  /// No description provided for @activityEmptyPastTitle.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get activityEmptyPastTitle;

  /// No description provided for @activityEmptyPastBody.
  ///
  /// In en, this message translates to:
  /// **'No records for {month}'**
  String activityEmptyPastBody(String month);

  /// No description provided for @activityDeletedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction deleted} other{{count} transactions deleted}}'**
  String activityDeletedCount(int count);

  /// No description provided for @activityMovedToCategory.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} to {name}'**
  String activityMovedToCategory(int count, String name);

  /// No description provided for @activityMixedCurrencies.
  ///
  /// In en, this message translates to:
  /// **'These are held in different currencies, so there is no one account they can all move to. Select rows from one currency.'**
  String get activityMixedCurrencies;

  /// No description provided for @activityMovedPartial.
  ///
  /// In en, this message translates to:
  /// **'Moved {count}; transfers were left where they are'**
  String activityMovedPartial(int count);

  /// No description provided for @activityMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} to another account'**
  String activityMoved(int count);

  /// No description provided for @activityRedated.
  ///
  /// In en, this message translates to:
  /// **'Re-dated {count}'**
  String activityRedated(int count);

  /// No description provided for @activityNothingToPay.
  ///
  /// In en, this message translates to:
  /// **'Nothing was waiting to be paid'**
  String get activityNothingToPay;

  /// No description provided for @activityMarkedPaid.
  ///
  /// In en, this message translates to:
  /// **'Marked {count} as paid'**
  String activityMarkedPaid(int count);

  /// No description provided for @activityCopiedPartial.
  ///
  /// In en, this message translates to:
  /// **'Copied {count}; transfers cannot be copied on their own'**
  String activityCopiedPartial(int count);

  /// No description provided for @activityCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied {count}'**
  String activityCopied(int count);

  /// No description provided for @activityDeleteOneBody.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from your records and your balance will be recalculated.'**
  String get activityDeleteOneBody;

  /// No description provided for @activitySearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get activitySearch;

  /// No description provided for @addNewExpense.
  ///
  /// In en, this message translates to:
  /// **'New expense'**
  String get addNewExpense;

  /// No description provided for @addNewIncome.
  ///
  /// In en, this message translates to:
  /// **'New income'**
  String get addNewIncome;

  /// No description provided for @addNewTransfer.
  ///
  /// In en, this message translates to:
  /// **'New transfer'**
  String get addNewTransfer;

  /// No description provided for @addEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit transaction'**
  String get addEditTitle;

  /// No description provided for @addAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get addAmount;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get addCategory;

  /// No description provided for @addMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get addMore;

  /// No description provided for @addWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get addWallet;

  /// No description provided for @addChangeDate.
  ///
  /// In en, this message translates to:
  /// **'Change date, {date}'**
  String addChangeDate(String date);

  /// No description provided for @addChangeTime.
  ///
  /// In en, this message translates to:
  /// **'Change time, {time}'**
  String addChangeTime(String time);

  /// No description provided for @addSwapAccounts.
  ///
  /// In en, this message translates to:
  /// **'Swap the two accounts'**
  String get addSwapAccounts;

  /// No description provided for @notifCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check notifications'**
  String get notifCheckTitle;

  /// No description provided for @notifAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications are allowed'**
  String get notifAllowed;

  /// No description provided for @notifAllowedHint.
  ///
  /// In en, this message translates to:
  /// **'Reminders can reach this phone'**
  String get notifAllowedHint;

  /// No description provided for @notifBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notifBlocked;

  /// No description provided for @notifBlockedHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow them, or nothing can reach you'**
  String get notifBlockedHint;

  /// No description provided for @notifSendTest.
  ///
  /// In en, this message translates to:
  /// **'Send a test notification'**
  String get notifSendTest;

  /// No description provided for @notifSendTestHint.
  ///
  /// In en, this message translates to:
  /// **'Sent from our server, the way reminders come'**
  String get notifSendTestHint;

  /// No description provided for @notifSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get notifSending;

  /// No description provided for @notifTestSent.
  ///
  /// In en, this message translates to:
  /// **'Sent. It should appear in a few seconds, and in your inbox.'**
  String get notifTestSent;

  /// No description provided for @notifTestFailed.
  ///
  /// In en, this message translates to:
  /// **'It could not be sent: {reason}'**
  String notifTestFailed(String reason);

  /// No description provided for @notifTestOffline.
  ///
  /// In en, this message translates to:
  /// **'no connection to the server'**
  String get notifTestOffline;

  /// No description provided for @notifDailyPrimerBody.
  ///
  /// In en, this message translates to:
  /// **'The Accountant will send a gentle daily nudge to log your spending, at the time you choose. It needs permission to show notifications.'**
  String get notifDailyPrimerBody;

  /// No description provided for @notifPrimerShow.
  ///
  /// In en, this message translates to:
  /// **'Show reminder notifications'**
  String get notifPrimerShow;

  /// No description provided for @notifPrimerTime.
  ///
  /// In en, this message translates to:
  /// **'Arrive at your chosen time'**
  String get notifPrimerTime;

  /// No description provided for @notifPrimerOff.
  ///
  /// In en, this message translates to:
  /// **'You can turn this off anytime'**
  String get notifPrimerOff;

  /// No description provided for @notifPrimerAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get notifPrimerAllow;

  /// No description provided for @cardBillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Card bills'**
  String get cardBillsTitle;

  /// No description provided for @cardBillsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Credit card statements, due dates and reminders'**
  String get cardBillsSubtitle;

  /// No description provided for @cardBillsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No credit cards yet'**
  String get cardBillsEmptyTitle;

  /// No description provided for @cardBillsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add an account of the Credit card type, set its statement day and due day, and its bills show up here.'**
  String get cardBillsEmptyBody;

  /// No description provided for @cardBillsAddCard.
  ///
  /// In en, this message translates to:
  /// **'Add a card'**
  String get cardBillsAddCard;

  /// No description provided for @cardStatementDay.
  ///
  /// In en, this message translates to:
  /// **'Statement day'**
  String get cardStatementDay;

  /// No description provided for @cardStatementDayHint.
  ///
  /// In en, this message translates to:
  /// **'The day each month the bill is made. Everything up to the end of that day is on it.'**
  String get cardStatementDayHint;

  /// No description provided for @cardDueDay.
  ///
  /// In en, this message translates to:
  /// **'Payment due day'**
  String get cardDueDay;

  /// No description provided for @cardDueDayHint.
  ///
  /// In en, this message translates to:
  /// **'The last day to pay the bill, the first time that day comes round after the statement.'**
  String get cardDueDayHint;

  /// No description provided for @cardRemindTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get cardRemindTitle;

  /// No description provided for @cardRemindHint.
  ///
  /// In en, this message translates to:
  /// **'Before the due date, if any of the bill is still unpaid. Sent around 9 AM.'**
  String get cardRemindHint;

  /// No description provided for @cardRemindOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get cardRemindOff;

  /// No description provided for @cardRemindDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{The day before} other{{days} days before}}'**
  String cardRemindDaysBefore(int days);

  /// No description provided for @cardNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get cardNotSet;

  /// No description provided for @cardDayOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String cardDayOfMonth(int day);

  /// No description provided for @cardSetUpBody.
  ///
  /// In en, this message translates to:
  /// **'Set the statement day and the due day to see this card\'s bills and get reminded before they are due.'**
  String get cardSetUpBody;

  /// No description provided for @cardSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set the dates'**
  String get cardSetUp;

  /// No description provided for @cardDueBy.
  ///
  /// In en, this message translates to:
  /// **'Left to pay by {date}'**
  String cardDueBy(String date);

  /// No description provided for @cardLeftToPay.
  ///
  /// In en, this message translates to:
  /// **'Left to pay'**
  String get cardLeftToPay;

  /// No description provided for @cardStatementClosed.
  ///
  /// In en, this message translates to:
  /// **'Statement of {date}'**
  String cardStatementClosed(String date);

  /// No description provided for @cardPaidSince.
  ///
  /// In en, this message translates to:
  /// **'Paid since'**
  String get cardPaidSince;

  /// No description provided for @cardThisCycle.
  ///
  /// In en, this message translates to:
  /// **'Spent since, next statement {date}'**
  String cardThisCycle(String date);

  /// No description provided for @cardPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'{card} bill payment'**
  String cardPaymentTitle(String card);

  /// No description provided for @cardEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit card'**
  String get cardEdit;

  /// No description provided for @cardEarlierStatements.
  ///
  /// In en, this message translates to:
  /// **'EARLIER STATEMENTS'**
  String get cardEarlierStatements;

  /// No description provided for @cardPaidShort.
  ///
  /// In en, this message translates to:
  /// **'paid'**
  String get cardPaidShort;

  /// No description provided for @cardUnpaidShort.
  ///
  /// In en, this message translates to:
  /// **'{amount} unpaid'**
  String cardUnpaidShort(String amount);

  /// No description provided for @cardStatusNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Dates not set'**
  String get cardStatusNotSetUp;

  /// No description provided for @cardStatusNothingDue.
  ///
  /// In en, this message translates to:
  /// **'Nothing due'**
  String get cardStatusNothingDue;

  /// No description provided for @cardStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get cardStatusPaid;

  /// No description provided for @cardStatusDueIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Due tomorrow} other{Due in {days} days}}'**
  String cardStatusDueIn(int days);

  /// No description provided for @cardStatusDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get cardStatusDueToday;

  /// No description provided for @cardStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get cardStatusOverdue;

  /// No description provided for @cardPaidOf.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {owed} paid'**
  String cardPaidOf(String paid, String owed);

  /// No description provided for @cardPayBill.
  ///
  /// In en, this message translates to:
  /// **'Pay bill'**
  String get cardPayBill;

  /// No description provided for @cardPayTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay {card}'**
  String cardPayTitle(String card);

  /// No description provided for @cardPayHint.
  ///
  /// In en, this message translates to:
  /// **'Pay all of it or part of it. Anything you pay counts toward this bill, and the rest stays due.'**
  String get cardPayHint;

  /// No description provided for @cardPayFull.
  ///
  /// In en, this message translates to:
  /// **'Pay in full, {amount}'**
  String cardPayFull(String amount);

  /// No description provided for @cardPayFullHint.
  ///
  /// In en, this message translates to:
  /// **'Everything left on this bill'**
  String get cardPayFullHint;

  /// No description provided for @cardPayOther.
  ///
  /// In en, this message translates to:
  /// **'Pay another amount'**
  String get cardPayOther;

  /// No description provided for @cardPayOtherHint.
  ///
  /// In en, this message translates to:
  /// **'A part payment, or more than the bill'**
  String get cardPayOtherHint;

  /// No description provided for @addNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get addNoteHint;

  /// No description provided for @addRepeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Repeat monthly'**
  String get addRepeatMonthly;

  /// No description provided for @addMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get addMoreOptions;

  /// No description provided for @addMoreOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat, loan, split, payment method, budget, goal'**
  String get addMoreOptionsHint;

  /// No description provided for @addForeign.
  ///
  /// In en, this message translates to:
  /// **'Another currency'**
  String get addForeign;

  /// No description provided for @addForeignHint.
  ///
  /// In en, this message translates to:
  /// **'Money received or paid in dollars or another currency'**
  String get addForeignHint;

  /// No description provided for @addForeignIntro.
  ///
  /// In en, this message translates to:
  /// **'The amount above is what reached this account. Enter what it was in the other currency.'**
  String get addForeignIntro;

  /// No description provided for @addForeignCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get addForeignCurrency;

  /// Label for the amount in the foreign currency; {currency} is an ISO code like USD.
  ///
  /// In en, this message translates to:
  /// **'Amount in {currency}'**
  String addForeignAmount(String currency);

  /// No description provided for @addForeignFee.
  ///
  /// In en, this message translates to:
  /// **'Fee charged separately'**
  String get addForeignFee;

  /// No description provided for @addForeignFeeHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty if there was none, or if it was taken before the money arrived.'**
  String get addForeignFeeHelp;

  /// No description provided for @addForeignFeeAccount.
  ///
  /// In en, this message translates to:
  /// **'Fee charged to'**
  String get addForeignFeeAccount;

  /// No description provided for @addForeignRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get addForeignRemove;

  /// No description provided for @txnConversion.
  ///
  /// In en, this message translates to:
  /// **'Conversion'**
  String get txnConversion;

  /// Exchange rate line, e.g. 1 USD = 121.00 BDT.
  ///
  /// In en, this message translates to:
  /// **'1 {from} = {rate} {to}'**
  String txnRateLine(String from, String rate, String to);

  /// Fee shown after the rate; {amount} is formatted money.
  ///
  /// In en, this message translates to:
  /// **'fee {amount}'**
  String txnFeeLine(String amount);

  /// No description provided for @addScanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt'**
  String get addScanReceipt;

  /// No description provided for @addDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction'**
  String get addDelete;

  /// No description provided for @addTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get addTypeExpense;

  /// No description provided for @addTypeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get addTypeIncome;

  /// No description provided for @addTypeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get addTypeTransfer;

  /// No description provided for @gatePremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get gatePremium;

  /// No description provided for @gateUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Premium'**
  String get gateUnlock;

  /// No description provided for @gateFootnote.
  ///
  /// In en, this message translates to:
  /// **'Lifetime or subscription · Restore anytime'**
  String get gateFootnote;

  /// No description provided for @aiCoachTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet your money coach'**
  String get aiCoachTitle;

  /// No description provided for @aiCoachBody.
  ///
  /// In en, this message translates to:
  /// **'Ask in plain words. Get answers, nudges and plans built from your own spending.'**
  String get aiCoachBody;

  /// No description provided for @aiAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get aiAssistantTitle;

  /// No description provided for @aiAskAnything.
  ///
  /// In en, this message translates to:
  /// **'Ask about your money…'**
  String get aiAskAnything;

  /// No description provided for @aiSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get aiSend;

  /// No description provided for @aiCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get aiCopy;

  /// No description provided for @aiCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get aiCopied;

  /// No description provided for @aiRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get aiRetry;

  /// No description provided for @aiDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get aiDismiss;

  /// No description provided for @aiTyping.
  ///
  /// In en, this message translates to:
  /// **'Coach is typing'**
  String get aiTyping;

  /// No description provided for @aiStarterCategory.
  ///
  /// In en, this message translates to:
  /// **'Where did my {category} money go?'**
  String aiStarterCategory(String category);

  /// No description provided for @aiStarterBudgets.
  ///
  /// In en, this message translates to:
  /// **'Am I on track with my budgets?'**
  String get aiStarterBudgets;

  /// No description provided for @aiStarterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'What bills are coming up?'**
  String get aiStarterUpcoming;

  /// No description provided for @aiStarterAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Analyze my recent spending patterns'**
  String get aiStarterAnalyze;

  /// No description provided for @aiStarterBudgetTips.
  ///
  /// In en, this message translates to:
  /// **'Give me tips for better budgeting'**
  String get aiStarterBudgetTips;

  /// No description provided for @aiStarterSave.
  ///
  /// In en, this message translates to:
  /// **'How can I save more money?'**
  String get aiStarterSave;

  /// No description provided for @aiDeleteChatBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be permanently deleted.'**
  String aiDeleteChatBody(String title);

  /// No description provided for @aiJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get aiJustNow;

  /// No description provided for @aiErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The coach couldn’t answer'**
  String get aiErrorTitle;

  /// No description provided for @paywallActiveTagline.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support!'**
  String get paywallActiveTagline;

  /// No description provided for @paywallProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get paywallProcessing;

  /// No description provided for @paywallTriggered.
  ///
  /// In en, this message translates to:
  /// **'{feature} is a Premium feature'**
  String paywallTriggered(String feature);

  /// No description provided for @paywallDaysRemaining.
  ///
  /// In en, this message translates to:
  /// **'{days} days remaining'**
  String paywallDaysRemaining(int days);

  /// No description provided for @paywallFeatSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync'**
  String get paywallFeatSync;

  /// No description provided for @paywallFeatSyncSub.
  ///
  /// In en, this message translates to:
  /// **'All devices'**
  String get paywallFeatSyncSub;

  /// No description provided for @paywallFeatAi.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get paywallFeatAi;

  /// No description provided for @paywallFeatAiSub.
  ///
  /// In en, this message translates to:
  /// **'Unlimited, no ads'**
  String get paywallFeatAiSub;

  /// No description provided for @paywallFeatOcr.
  ///
  /// In en, this message translates to:
  /// **'Receipt scan'**
  String get paywallFeatOcr;

  /// No description provided for @paywallFeatOcrSub.
  ///
  /// In en, this message translates to:
  /// **'OCR with AI'**
  String get paywallFeatOcrSub;

  /// No description provided for @paywallFeatInsights.
  ///
  /// In en, this message translates to:
  /// **'Spending insights'**
  String get paywallFeatInsights;

  /// No description provided for @paywallFeatInsightsSub.
  ///
  /// In en, this message translates to:
  /// **'Monthly trends'**
  String get paywallFeatInsightsSub;

  /// No description provided for @paywallFeatThemes.
  ///
  /// In en, this message translates to:
  /// **'5 themes'**
  String get paywallFeatThemes;

  /// No description provided for @paywallFeatThemesSub.
  ///
  /// In en, this message translates to:
  /// **'Exclusive'**
  String get paywallFeatThemesSub;

  /// No description provided for @paywallFeatPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF reports'**
  String get paywallFeatPdf;

  /// No description provided for @paywallFeatPdfSub.
  ///
  /// In en, this message translates to:
  /// **'CSV stays free'**
  String get paywallFeatPdfSub;

  /// No description provided for @paywallFeatUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get paywallFeatUnlimited;

  /// No description provided for @paywallFeatUnlimitedSub.
  ///
  /// In en, this message translates to:
  /// **'Wallets, budgets'**
  String get paywallFeatUnlimitedSub;

  /// No description provided for @paywallFeatSupport.
  ///
  /// In en, this message translates to:
  /// **'Priority help'**
  String get paywallFeatSupport;

  /// No description provided for @paywallFeatSupportSub.
  ///
  /// In en, this message translates to:
  /// **'Faster replies'**
  String get paywallFeatSupportSub;

  /// No description provided for @paywallPerMonth.
  ///
  /// In en, this message translates to:
  /// **'/month'**
  String get paywallPerMonth;

  /// No description provided for @paywallPerYear.
  ///
  /// In en, this message translates to:
  /// **'/year'**
  String get paywallPerYear;

  /// No description provided for @paywallOnce.
  ///
  /// In en, this message translates to:
  /// **'once'**
  String get paywallOnce;

  /// No description provided for @paywallMonthlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Billed monthly'**
  String get paywallMonthlyDesc;

  /// No description provided for @paywallYearlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Billed yearly'**
  String get paywallYearlyDesc;

  /// No description provided for @paywallTrial.
  ///
  /// In en, this message translates to:
  /// **'{trial} free, then {rest}'**
  String paywallTrial(String trial, String rest);

  /// No description provided for @paywallCtaLifetime.
  ///
  /// In en, this message translates to:
  /// **'Get lifetime access'**
  String get paywallCtaLifetime;

  /// No description provided for @paywallCtaYearly.
  ///
  /// In en, this message translates to:
  /// **'Start yearly plan'**
  String get paywallCtaYearly;

  /// No description provided for @paywallCtaMonthly.
  ///
  /// In en, this message translates to:
  /// **'Start monthly plan'**
  String get paywallCtaMonthly;

  /// No description provided for @paywallFootLifetime.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase · No subscription'**
  String get paywallFootLifetime;

  /// No description provided for @paywallFootSubscription.
  ///
  /// In en, this message translates to:
  /// **'Renews automatically · Cancel anytime in the store'**
  String get paywallFootSubscription;

  /// No description provided for @paywallTerms.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions are charged to your App Store or Google Play account and renew automatically unless canceled at least 24 hours before the end of the current period.'**
  String get paywallTerms;

  /// No description provided for @paywallIapUnavailable.
  ///
  /// In en, this message translates to:
  /// **'In-app purchases are unavailable on this device. Make sure Google Play Services is installed and the app came from the Play Store.'**
  String get paywallIapUnavailable;

  /// No description provided for @paywallLoadingPlans.
  ///
  /// In en, this message translates to:
  /// **'Loading plans…'**
  String get paywallLoadingPlans;

  /// No description provided for @paywallPlansFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load plans. Check your connection and try again.'**
  String get paywallPlansFailed;

  /// No description provided for @paywallTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get paywallTryAgain;

  /// No description provided for @paywallRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored'**
  String get paywallRestored;

  /// No description provided for @paywallPurchased.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Premium!'**
  String get paywallPurchased;

  /// No description provided for @paywallLifetimeNever.
  ///
  /// In en, this message translates to:
  /// **'Lifetime access never expires'**
  String get paywallLifetimeNever;

  /// No description provided for @helpSearchQuestions.
  ///
  /// In en, this message translates to:
  /// **'Search questions'**
  String get helpSearchQuestions;

  /// No description provided for @helpStepWallets.
  ///
  /// In en, this message translates to:
  /// **'Add wallets'**
  String get helpStepWallets;

  /// No description provided for @helpStepCategories.
  ///
  /// In en, this message translates to:
  /// **'Pick categories'**
  String get helpStepCategories;

  /// No description provided for @helpStepTrack.
  ///
  /// In en, this message translates to:
  /// **'Track daily'**
  String get helpStepTrack;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Money, brighter.'**
  String get splashTagline;

  /// No description provided for @introStep1.
  ///
  /// In en, this message translates to:
  /// **'Counting your coins…'**
  String get introStep1;

  /// No description provided for @introStep2.
  ///
  /// In en, this message translates to:
  /// **'Waking up your wallets…'**
  String get introStep2;

  /// No description provided for @introStep3.
  ///
  /// In en, this message translates to:
  /// **'Polishing the charts…'**
  String get introStep3;

  /// No description provided for @introStep4.
  ///
  /// In en, this message translates to:
  /// **'Almost there…'**
  String get introStep4;

  /// No description provided for @introTipLabel.
  ///
  /// In en, this message translates to:
  /// **'Money tip'**
  String get introTipLabel;

  /// No description provided for @introTip1.
  ///
  /// In en, this message translates to:
  /// **'Pay yourself first: move savings out the day your salary lands.'**
  String get introTip1;

  /// No description provided for @introTip2.
  ///
  /// In en, this message translates to:
  /// **'Small daily spends add up. Logging them is half the battle.'**
  String get introTip2;

  /// No description provided for @introTip3.
  ///
  /// In en, this message translates to:
  /// **'A 3-month emergency fund turns surprises into inconveniences.'**
  String get introTip3;

  /// No description provided for @introTip4.
  ///
  /// In en, this message translates to:
  /// **'Review subscriptions monthly: cancel what you didn’t use.'**
  String get introTip4;

  /// No description provided for @introTip5.
  ///
  /// In en, this message translates to:
  /// **'Give every taka a job before the month starts.'**
  String get introTip5;

  /// No description provided for @introTip6.
  ///
  /// In en, this message translates to:
  /// **'Wait 24 hours before any unplanned purchase.'**
  String get introTip6;

  /// No description provided for @introTip7.
  ///
  /// In en, this message translates to:
  /// **'Budgets aren’t limits, they’re permission to spend on what matters.'**
  String get introTip7;

  /// No description provided for @introTip8.
  ///
  /// In en, this message translates to:
  /// **'Celebrate small wins: every goal starts with the first deposit.'**
  String get introTip8;

  /// No description provided for @adConfirmTitleAiCall.
  ///
  /// In en, this message translates to:
  /// **'Get one more AI request'**
  String get adConfirmTitleAiCall;

  /// No description provided for @adConfirmTitleTheme.
  ///
  /// In en, this message translates to:
  /// **'Try premium themes for 24 hours'**
  String get adConfirmTitleTheme;

  /// No description provided for @adConfirmTitlePdf.
  ///
  /// In en, this message translates to:
  /// **'Export one PDF report'**
  String get adConfirmTitlePdf;

  /// No description provided for @adConfirmBodyAiCall.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used this month\'s free AI requests. Watch a short ad and you get one more.'**
  String get adConfirmBodyAiCall;

  /// No description provided for @adConfirmBodyTheme.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad and every premium theme is yours for the next 24 hours.'**
  String get adConfirmBodyTheme;

  /// No description provided for @adConfirmBodyPdf.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to export one PDF report.'**
  String get adConfirmBodyPdf;

  /// No description provided for @adConfirmWarning.
  ///
  /// In en, this message translates to:
  /// **'You\'re about to watch an ad. Continue?'**
  String get adConfirmWarning;

  /// No description provided for @adConfirmLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more ad available this month} other{{count} more ads available this month}}'**
  String adConfirmLeft(int count);

  /// No description provided for @adPremiumPitch.
  ///
  /// In en, this message translates to:
  /// **'Premium members get unlimited AI, every theme and PDF reports, with no ads at all.'**
  String get adPremiumPitch;

  /// No description provided for @adWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get adWatch;

  /// No description provided for @adGetPremium.
  ///
  /// In en, this message translates to:
  /// **'Get Premium'**
  String get adGetPremium;

  /// No description provided for @adNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get adNotNow;

  /// No description provided for @adLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the ad…'**
  String get adLoading;

  /// No description provided for @adVerifying.
  ///
  /// In en, this message translates to:
  /// **'Confirming your reward…'**
  String get adVerifying;

  /// No description provided for @adUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No ad is available right now. Please try again in a little while.'**
  String get adUnavailable;

  /// No description provided for @adSkipped.
  ///
  /// In en, this message translates to:
  /// **'The ad was closed before the end, so nothing was unlocked.'**
  String get adSkipped;

  /// No description provided for @adRewardAiCall.
  ///
  /// In en, this message translates to:
  /// **'Done! You have one more AI request.'**
  String get adRewardAiCall;

  /// No description provided for @adRewardTheme.
  ///
  /// In en, this message translates to:
  /// **'Premium themes unlocked for 24 hours.'**
  String get adRewardTheme;

  /// No description provided for @adRewardPdf.
  ///
  /// In en, this message translates to:
  /// **'One PDF export unlocked.'**
  String get adRewardPdf;

  /// No description provided for @adMonthlyCapReached.
  ///
  /// In en, this message translates to:
  /// **'That\'s all the ads for this month. Your free requests come back on the 1st, or go Premium for unlimited.'**
  String get adMonthlyCapReached;

  /// No description provided for @adRewardPending.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your reward will appear in a moment.'**
  String get adRewardPending;

  /// No description provided for @aiQuotaLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No free AI requests left this month} =1{1 free AI request left this month} other{{count} free AI requests left this month}}'**
  String aiQuotaLeft(int count);

  /// No description provided for @aiQuotaPremiumUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Premium: unlimited'**
  String get aiQuotaPremiumUnlimited;

  /// No description provided for @aiToolSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching your transactions…'**
  String get aiToolSearching;

  /// No description provided for @aiToolSummarizing.
  ///
  /// In en, this message translates to:
  /// **'Adding up the numbers…'**
  String get aiToolSummarizing;

  /// No description provided for @aiToolAccounts.
  ///
  /// In en, this message translates to:
  /// **'Checking your accounts…'**
  String get aiToolAccounts;

  /// No description provided for @aiToolCategories.
  ///
  /// In en, this message translates to:
  /// **'Looking at your categories…'**
  String get aiToolCategories;

  /// No description provided for @aiToolCards.
  ///
  /// In en, this message translates to:
  /// **'Checking card bills…'**
  String get aiToolCards;

  /// No description provided for @aiToolPlans.
  ///
  /// In en, this message translates to:
  /// **'Checking EMIs and savings…'**
  String get aiToolPlans;

  /// No description provided for @aiToolSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get aiToolSaving;

  /// No description provided for @aiActionAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add this transaction?'**
  String get aiActionAddTitle;

  /// No description provided for @aiActionUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Change this transaction?'**
  String get aiActionUpdateTitle;

  /// No description provided for @aiActionDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction?'**
  String get aiActionDeleteTitle;

  /// No description provided for @aiActionPayCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay a card bill'**
  String get aiActionPayCardTitle;

  /// No description provided for @aiActionCardSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Change card dates'**
  String get aiActionCardSettingsTitle;

  /// No description provided for @aiActionCreatePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a plan'**
  String get aiActionCreatePlanTitle;

  /// No description provided for @aiActionPayPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Record a plan payment'**
  String get aiActionPayPlanTitle;

  /// No description provided for @aiActionClosePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'End a plan early'**
  String get aiActionClosePlanTitle;

  /// No description provided for @aiActionUpdatePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Change a plan'**
  String get aiActionUpdatePlanTitle;

  /// No description provided for @aiActionCreateInvestmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an investment'**
  String get aiActionCreateInvestmentTitle;

  /// No description provided for @aiActionTradeInvestmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Record a trade'**
  String get aiActionTradeInvestmentTitle;

  /// No description provided for @aiActionUpdateInvestmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Update a price'**
  String get aiActionUpdateInvestmentTitle;

  /// No description provided for @aiActionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get aiActionConfirm;

  /// No description provided for @aiActionClosePlan.
  ///
  /// In en, this message translates to:
  /// **'End it'**
  String get aiActionClosePlan;

  /// No description provided for @aiActionFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get aiActionFrom;

  /// No description provided for @aiActionTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get aiActionTo;

  /// No description provided for @aiActionBill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get aiActionBill;

  /// No description provided for @aiActionLeftAfter.
  ///
  /// In en, this message translates to:
  /// **'Left after'**
  String get aiActionLeftAfter;

  /// No description provided for @aiActionRemindDays.
  ///
  /// In en, this message translates to:
  /// **'Remind, days before'**
  String get aiActionRemindDays;

  /// No description provided for @aiActionPay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get aiActionPay;

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'EMI, loans & savings'**
  String get plansTitle;

  /// No description provided for @investmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get investmentsTitle;

  /// No description provided for @investmentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mutual funds, shares and SIPs, valued at their latest price'**
  String get investmentsSubtitle;

  /// No description provided for @forecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash flow forecast'**
  String get forecastTitle;

  /// No description provided for @forecastSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where your cash and bank money is headed, and any day it runs short'**
  String get forecastSubtitle;

  /// No description provided for @forecastRangeDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String forecastRangeDays(int days);

  /// No description provided for @forecastNow.
  ///
  /// In en, this message translates to:
  /// **'Cash and bank now'**
  String get forecastNow;

  /// No description provided for @forecastMoneyIn.
  ///
  /// In en, this message translates to:
  /// **'Coming in'**
  String get forecastMoneyIn;

  /// No description provided for @forecastMoneyOut.
  ///
  /// In en, this message translates to:
  /// **'Going out'**
  String get forecastMoneyOut;

  /// No description provided for @forecastLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get forecastLowest;

  /// No description provided for @forecastLowestOn.
  ///
  /// In en, this message translates to:
  /// **'on {date}'**
  String forecastLowestOn(String date);

  /// No description provided for @forecastChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Projected balance'**
  String get forecastChartTitle;

  /// No description provided for @forecastShortfallTitle.
  ///
  /// In en, this message translates to:
  /// **'On {date} you would be {amount} short'**
  String forecastShortfallTitle(String date, String amount);

  /// No description provided for @forecastShortfallCause.
  ///
  /// In en, this message translates to:
  /// **'Going out that day:'**
  String get forecastShortfallCause;

  /// No description provided for @forecastAlreadyShort.
  ///
  /// In en, this message translates to:
  /// **'Your cash and bank accounts are already below zero.'**
  String get forecastAlreadyShort;

  /// No description provided for @forecastAllCoveredTitle.
  ///
  /// In en, this message translates to:
  /// **'No shortfall in the next {days} days'**
  String forecastAllCoveredTitle(int days);

  /// No description provided for @forecastAllCoveredBody.
  ///
  /// In en, this message translates to:
  /// **'What is scheduled is covered by your cash and bank money.'**
  String get forecastAllCoveredBody;

  /// No description provided for @forecastScheduledOnly.
  ///
  /// In en, this message translates to:
  /// **'Counts only what is scheduled: plans, card bills, subscriptions, repeating and upcoming payments, and loans with a due date. Everyday spending is not included.'**
  String get forecastScheduledOnly;

  /// No description provided for @forecastEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get forecastEventsTitle;

  /// No description provided for @forecastDayBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance {amount}'**
  String forecastDayBalance(String amount);

  /// No description provided for @forecastEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled'**
  String get forecastEmptyTitle;

  /// No description provided for @forecastEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Plans, card bills, subscriptions and upcoming payments in this period show here.'**
  String get forecastEmptyBody;

  /// No description provided for @forecastOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get forecastOverdue;

  /// No description provided for @forecastExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get forecastExpected;

  /// No description provided for @forecastEventWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get forecastEventWhen;

  /// No description provided for @forecastEventKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get forecastEventKind;

  /// No description provided for @forecastEventAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get forecastEventAccount;

  /// No description provided for @forecastEventOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get forecastEventOpen;

  /// No description provided for @forecastEventOverdueNote.
  ///
  /// In en, this message translates to:
  /// **'Its date has passed and it is still open, so it is counted as due today.'**
  String get forecastEventOverdueNote;

  /// No description provided for @forecastKindInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get forecastKindInstallment;

  /// No description provided for @forecastKindPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get forecastKindPremium;

  /// No description provided for @forecastKindDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get forecastKindDeposit;

  /// No description provided for @forecastKindSipBuy.
  ///
  /// In en, this message translates to:
  /// **'SIP purchase'**
  String get forecastKindSipBuy;

  /// No description provided for @forecastKindProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get forecastKindProfit;

  /// No description provided for @forecastKindMaturity.
  ///
  /// In en, this message translates to:
  /// **'Maturity'**
  String get forecastKindMaturity;

  /// No description provided for @forecastKindCardBill.
  ///
  /// In en, this message translates to:
  /// **'Card bill'**
  String get forecastKindCardBill;

  /// No description provided for @forecastKindCardBillNext.
  ///
  /// In en, this message translates to:
  /// **'Next card bill, so far'**
  String get forecastKindCardBillNext;

  /// No description provided for @forecastKindSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get forecastKindSubscription;

  /// No description provided for @forecastKindRecurringBill.
  ///
  /// In en, this message translates to:
  /// **'Repeating payment'**
  String get forecastKindRecurringBill;

  /// No description provided for @forecastKindRecurringIncome.
  ///
  /// In en, this message translates to:
  /// **'Repeating income'**
  String get forecastKindRecurringIncome;

  /// No description provided for @forecastKindUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get forecastKindUpcoming;

  /// No description provided for @forecastKindBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Loan to repay'**
  String get forecastKindBorrowed;

  /// No description provided for @forecastKindLent.
  ///
  /// In en, this message translates to:
  /// **'Lent, due back'**
  String get forecastKindLent;

  /// No description provided for @forecastHomeWarning.
  ///
  /// In en, this message translates to:
  /// **'You may be {amount} short on {date}'**
  String forecastHomeWarning(String date, String amount);

  /// No description provided for @forecastHomeWarningBody.
  ///
  /// In en, this message translates to:
  /// **'See what is coming up'**
  String get forecastHomeWarningBody;

  /// No description provided for @forecastDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get forecastDismiss;

  /// No description provided for @forecastNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'You may run short on {day}'**
  String forecastNotifTitle(String day);

  /// No description provided for @settingsBillReminders.
  ///
  /// In en, this message translates to:
  /// **'Bill and installment reminders'**
  String get settingsBillReminders;

  /// No description provided for @settingsBillRemindersSub.
  ///
  /// In en, this message translates to:
  /// **'Card bills due, and EMI or savings installments coming up'**
  String get settingsBillRemindersSub;

  /// No description provided for @settingsBillRemindersNote.
  ///
  /// In en, this message translates to:
  /// **'Card bills and plan installments are worked out by the app on your phone, so your amounts stay private. If you don\'t open the app for a few days, a reminder can arrive late or be missed.'**
  String get settingsBillRemindersNote;

  /// No description provided for @forecastNotifNowTitle.
  ///
  /// In en, this message translates to:
  /// **'You are short on money today'**
  String get forecastNotifNowTitle;

  /// No description provided for @forecastNotifNowBody.
  ///
  /// In en, this message translates to:
  /// **'What is due now is {amount} more than your accounts hold. Tap to see what is coming up.'**
  String forecastNotifNowBody(String amount);

  /// No description provided for @forecastNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Scheduled payments would leave you {amount} short. Tap to see what is coming up.'**
  String forecastNotifBody(String amount);

  /// No description provided for @investmentsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No investments yet'**
  String get investmentsEmptyTitle;

  /// No description provided for @investmentsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Track a mutual fund, shares or gold: what you paid, what it is worth now, and the gain.'**
  String get investmentsEmptyBody;

  /// No description provided for @investmentsSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get investmentsSold;

  /// No description provided for @investmentsWorth.
  ///
  /// In en, this message translates to:
  /// **'Worth now'**
  String get investmentsWorth;

  /// No description provided for @investmentNew.
  ///
  /// In en, this message translates to:
  /// **'New investment'**
  String get investmentNew;

  /// No description provided for @investmentNewHint.
  ///
  /// In en, this message translates to:
  /// **'Units of a fund, a company\'s shares, or anything else bought by the unit, like gold by the gram.'**
  String get investmentNewHint;

  /// No description provided for @investmentKindFund.
  ///
  /// In en, this message translates to:
  /// **'Fund'**
  String get investmentKindFund;

  /// No description provided for @investmentKindStock.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get investmentKindStock;

  /// No description provided for @investmentKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get investmentKindOther;

  /// No description provided for @investmentNameHintFund.
  ///
  /// In en, this message translates to:
  /// **'e.g. UCB Income Plus Fund'**
  String get investmentNameHintFund;

  /// No description provided for @investmentNameHintStock.
  ///
  /// In en, this message translates to:
  /// **'e.g. Grameenphone'**
  String get investmentNameHintStock;

  /// No description provided for @investmentNameHintOther.
  ///
  /// In en, this message translates to:
  /// **'e.g. Gold, 22 carat'**
  String get investmentNameHintOther;

  /// No description provided for @investmentSymbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol or code (optional)'**
  String get investmentSymbol;

  /// No description provided for @investmentFirstBuy.
  ///
  /// In en, this message translates to:
  /// **'What you bought'**
  String get investmentFirstBuy;

  /// No description provided for @investmentFirstBuyHint.
  ///
  /// In en, this message translates to:
  /// **'Leave the amount empty to add it without buying anything yet.'**
  String get investmentFirstBuyHint;

  /// No description provided for @investmentPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get investmentPaid;

  /// No description provided for @investmentReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get investmentReceived;

  /// No description provided for @investmentPaidInto.
  ///
  /// In en, this message translates to:
  /// **'Paid into'**
  String get investmentPaidInto;

  /// No description provided for @investmentFee.
  ///
  /// In en, this message translates to:
  /// **'Fee or commission'**
  String get investmentFee;

  /// No description provided for @investmentUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get investmentUnits;

  /// No description provided for @investmentUnitsSold.
  ///
  /// In en, this message translates to:
  /// **'Units sold'**
  String get investmentUnitsSold;

  /// No description provided for @investmentUnitsShort.
  ///
  /// In en, this message translates to:
  /// **'{units} units'**
  String investmentUnitsShort(String units);

  /// No description provided for @investmentPerUnit.
  ///
  /// In en, this message translates to:
  /// **'{price} a unit'**
  String investmentPerUnit(String price);

  /// No description provided for @investmentNeedUnits.
  ///
  /// In en, this message translates to:
  /// **'Enter how many units were bought.'**
  String get investmentNeedUnits;

  /// No description provided for @investmentSave.
  ///
  /// In en, this message translates to:
  /// **'Add investment'**
  String get investmentSave;

  /// No description provided for @investmentAdded.
  ///
  /// In en, this message translates to:
  /// **'Investment added'**
  String get investmentAdded;

  /// No description provided for @investmentGone.
  ///
  /// In en, this message translates to:
  /// **'This investment was deleted.'**
  String get investmentGone;

  /// No description provided for @netWorthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything you own, less what you owe, and how it has moved'**
  String get netWorthSubtitle;

  /// No description provided for @netWorthToday.
  ///
  /// In en, this message translates to:
  /// **'You are worth'**
  String get netWorthToday;

  /// No description provided for @netWorthSinceLastMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} since last month'**
  String netWorthSinceLastMonth(String amount);

  /// No description provided for @netWorthBreakdown.
  ///
  /// In en, this message translates to:
  /// **'What it is made of'**
  String get netWorthBreakdown;

  /// No description provided for @netWorthCash.
  ///
  /// In en, this message translates to:
  /// **'Cash & bank'**
  String get netWorthCash;

  /// No description provided for @netWorthCards.
  ///
  /// In en, this message translates to:
  /// **'Credit cards'**
  String get netWorthCards;

  /// No description provided for @netWorthDeposits.
  ///
  /// In en, this message translates to:
  /// **'Savings deposits'**
  String get netWorthDeposits;

  /// No description provided for @netWorthAssets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get netWorthAssets;

  /// No description provided for @netWorthLent.
  ///
  /// In en, this message translates to:
  /// **'Lent to others'**
  String get netWorthLent;

  /// No description provided for @netWorthBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get netWorthBorrowed;

  /// No description provided for @netWorthLoansNote.
  ///
  /// In en, this message translates to:
  /// **'Money you lent counts as yours until it is paid back, and money you borrowed counts against you until you repay it.'**
  String get netWorthLoansNote;

  /// No description provided for @netWorthCardsLeftOut.
  ///
  /// In en, this message translates to:
  /// **'Credit cards are not counted; you can change that in Settings.'**
  String get netWorthCardsLeftOut;

  /// No description provided for @netWorthHistory.
  ///
  /// In en, this message translates to:
  /// **'At each month end'**
  String get netWorthHistory;

  /// No description provided for @netWorthSixMonths.
  ///
  /// In en, this message translates to:
  /// **'6 months'**
  String get netWorthSixMonths;

  /// No description provided for @netWorthOneYear.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get netWorthOneYear;

  /// No description provided for @netWorthAllTime.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get netWorthAllTime;

  /// No description provided for @netWorthHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'The line starts once a month has ended with your records in it.'**
  String get netWorthHistoryEmpty;

  /// No description provided for @assetNew.
  ///
  /// In en, this message translates to:
  /// **'Add asset'**
  String get assetNew;

  /// No description provided for @assetNewHint.
  ///
  /// In en, this message translates to:
  /// **'Land, a flat or house, a car, gold or anything else you own. Its value counts toward your net worth.'**
  String get assetNewHint;

  /// No description provided for @assetKind.
  ///
  /// In en, this message translates to:
  /// **'What it is'**
  String get assetKind;

  /// No description provided for @assetKindLand.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get assetKindLand;

  /// No description provided for @assetKindHome.
  ///
  /// In en, this message translates to:
  /// **'Flat or house'**
  String get assetKindHome;

  /// No description provided for @assetKindCar.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get assetKindCar;

  /// No description provided for @assetKindGold.
  ///
  /// In en, this message translates to:
  /// **'Gold & jewellery'**
  String get assetKindGold;

  /// No description provided for @assetKindOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get assetKindOther;

  /// No description provided for @assetNameHintLand.
  ///
  /// In en, this message translates to:
  /// **'e.g. Plot in Savar'**
  String get assetNameHintLand;

  /// No description provided for @assetNameHintHome.
  ///
  /// In en, this message translates to:
  /// **'e.g. Flat in Mirpur'**
  String get assetNameHintHome;

  /// No description provided for @assetNameHintCar.
  ///
  /// In en, this message translates to:
  /// **'e.g. Toyota Axio'**
  String get assetNameHintCar;

  /// No description provided for @assetNameHintGold.
  ///
  /// In en, this message translates to:
  /// **'e.g. Wedding jewellery'**
  String get assetNameHintGold;

  /// No description provided for @assetNameHintOther.
  ///
  /// In en, this message translates to:
  /// **'e.g. Camera'**
  String get assetNameHintOther;

  /// No description provided for @assetWorthNow.
  ///
  /// In en, this message translates to:
  /// **'Worth now'**
  String get assetWorthNow;

  /// No description provided for @assetBoughtNow.
  ///
  /// In en, this message translates to:
  /// **'Paid for it from an account'**
  String get assetBoughtNow;

  /// No description provided for @assetBoughtNowHint.
  ///
  /// In en, this message translates to:
  /// **'Off: you already own it, and no money moves.'**
  String get assetBoughtNowHint;

  /// No description provided for @assetSave.
  ///
  /// In en, this message translates to:
  /// **'Add asset'**
  String get assetSave;

  /// No description provided for @assetAdded.
  ///
  /// In en, this message translates to:
  /// **'Asset added'**
  String get assetAdded;

  /// No description provided for @assetsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No assets yet'**
  String get assetsEmptyTitle;

  /// No description provided for @assetsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add land, a home, a car or gold to see everything you are worth.'**
  String get assetsEmptyBody;

  /// No description provided for @assetsSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get assetsSold;

  /// No description provided for @assetCostLine.
  ///
  /// In en, this message translates to:
  /// **'Cost {amount}'**
  String assetCostLine(String amount);

  /// No description provided for @assetUpdateValue.
  ///
  /// In en, this message translates to:
  /// **'Update value'**
  String get assetUpdateValue;

  /// No description provided for @assetSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get assetSell;

  /// No description provided for @assetDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get assetDelete;

  /// No description provided for @assetValueUpdated.
  ///
  /// In en, this message translates to:
  /// **'Value updated'**
  String get assetValueUpdated;

  /// No description provided for @assetSold.
  ///
  /// In en, this message translates to:
  /// **'Sold, and the money recorded'**
  String get assetSold;

  /// No description provided for @assetDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String assetDeleteTitle(String name);

  /// No description provided for @assetDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It is no longer counted. Its history stays with your records.'**
  String get assetDeleteBody;

  /// No description provided for @assetDeleted.
  ///
  /// In en, this message translates to:
  /// **'Asset removed'**
  String get assetDeleted;

  /// No description provided for @aiActionCreateAssetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an asset'**
  String get aiActionCreateAssetTitle;

  /// No description provided for @aiActionUpdateAssetTitle.
  ///
  /// In en, this message translates to:
  /// **'Update an asset\'s value'**
  String get aiActionUpdateAssetTitle;

  /// No description provided for @aiActionSellAssetTitle.
  ///
  /// In en, this message translates to:
  /// **'Sell an asset'**
  String get aiActionSellAssetTitle;

  /// No description provided for @investmentWorthNow.
  ///
  /// In en, this message translates to:
  /// **'Worth now'**
  String get investmentWorthNow;

  /// No description provided for @investmentGainLine.
  ///
  /// In en, this message translates to:
  /// **'{gain} overall'**
  String investmentGainLine(String gain);

  /// No description provided for @investmentPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get investmentPrice;

  /// No description provided for @investmentPutIn.
  ///
  /// In en, this message translates to:
  /// **'Put in'**
  String get investmentPutIn;

  /// No description provided for @investmentTakenOut.
  ///
  /// In en, this message translates to:
  /// **'Taken out'**
  String get investmentTakenOut;

  /// No description provided for @investmentBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get investmentBuy;

  /// No description provided for @investmentSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get investmentSell;

  /// No description provided for @investmentBuyTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy {name}'**
  String investmentBuyTitle(String name);

  /// No description provided for @investmentSellTitle.
  ///
  /// In en, this message translates to:
  /// **'Sell {name}'**
  String investmentSellTitle(String name);

  /// No description provided for @investmentDividendTitle.
  ///
  /// In en, this message translates to:
  /// **'Dividend from {name}'**
  String investmentDividendTitle(String name);

  /// No description provided for @investmentDividend.
  ///
  /// In en, this message translates to:
  /// **'Dividend'**
  String get investmentDividend;

  /// No description provided for @investmentRecordDividend.
  ///
  /// In en, this message translates to:
  /// **'Record a dividend'**
  String get investmentRecordDividend;

  /// No description provided for @investmentHeldNow.
  ///
  /// In en, this message translates to:
  /// **'{units} units held now.'**
  String investmentHeldNow(String units);

  /// No description provided for @investmentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get investmentRecorded;

  /// No description provided for @investmentUpdatePrice.
  ///
  /// In en, this message translates to:
  /// **'Update the price'**
  String get investmentUpdatePrice;

  /// No description provided for @investmentUpdatePriceHint.
  ///
  /// In en, this message translates to:
  /// **'Today\'s NAV or share price, for one unit'**
  String get investmentUpdatePriceHint;

  /// No description provided for @investmentPriceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Price updated'**
  String get investmentPriceUpdated;

  /// No description provided for @investmentStartSip.
  ///
  /// In en, this message translates to:
  /// **'Start a SIP'**
  String get investmentStartSip;

  /// No description provided for @investmentStartSipHint.
  ///
  /// In en, this message translates to:
  /// **'Buy a fixed amount every month, by itself'**
  String get investmentStartSipHint;

  /// No description provided for @investmentHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get investmentHistory;

  /// No description provided for @investmentBought.
  ///
  /// In en, this message translates to:
  /// **'Bought {units} units'**
  String investmentBought(String units);

  /// No description provided for @investmentSold.
  ///
  /// In en, this message translates to:
  /// **'Sold {units} units'**
  String investmentSold(String units);

  /// No description provided for @investmentPriceRose.
  ///
  /// In en, this message translates to:
  /// **'Price went up'**
  String get investmentPriceRose;

  /// No description provided for @investmentPriceFell.
  ///
  /// In en, this message translates to:
  /// **'Price went down'**
  String get investmentPriceFell;

  /// No description provided for @investmentUnitsUnknown.
  ///
  /// In en, this message translates to:
  /// **'units not known yet, tap to add'**
  String get investmentUnitsUnknown;

  /// No description provided for @investmentCorrectUnits.
  ///
  /// In en, this message translates to:
  /// **'Units on this trade'**
  String get investmentCorrectUnits;

  /// No description provided for @investmentCorrectUnitsHint.
  ///
  /// In en, this message translates to:
  /// **'As your fund or broker statement shows them.'**
  String get investmentCorrectUnitsHint;

  /// No description provided for @investmentUnitsCorrected.
  ///
  /// In en, this message translates to:
  /// **'Units corrected'**
  String get investmentUnitsCorrected;

  /// No description provided for @investmentDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this investment'**
  String get investmentDelete;

  /// No description provided for @investmentDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String investmentDeleteTitle(String name);

  /// No description provided for @investmentDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its trades stay in your history. Only possible once everything is sold.'**
  String get investmentDeleteBody;

  /// No description provided for @investmentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Investment deleted'**
  String get investmentDeleted;

  /// No description provided for @plansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'EMIs, loans, DPS, FDR, insurance, bonds and SIPs, paid and collected on time'**
  String get plansSubtitle;

  /// No description provided for @planNew.
  ///
  /// In en, this message translates to:
  /// **'Start a plan'**
  String get planNew;

  /// No description provided for @planNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you starting?'**
  String get planNewTitle;

  /// No description provided for @plansEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No EMIs, loans or savings yet'**
  String get plansEmptyTitle;

  /// No description provided for @plansEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Track something bought in installments, a loan, a DPS or an FDR. Installments are recorded on their day and you are reminded before each.'**
  String get plansEmptyBody;

  /// No description provided for @plansEnded.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get plansEnded;

  /// No description provided for @planKindEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI'**
  String get planKindEmi;

  /// No description provided for @planKindLoan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get planKindLoan;

  /// No description provided for @planKindDps.
  ///
  /// In en, this message translates to:
  /// **'DPS'**
  String get planKindDps;

  /// No description provided for @planKindFdr.
  ///
  /// In en, this message translates to:
  /// **'FDR'**
  String get planKindFdr;

  /// No description provided for @planKindInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get planKindInsurance;

  /// No description provided for @planKindBond.
  ///
  /// In en, this message translates to:
  /// **'Bond or certificate'**
  String get planKindBond;

  /// No description provided for @planKindSip.
  ///
  /// In en, this message translates to:
  /// **'SIP'**
  String get planKindSip;

  /// No description provided for @planKindEmiHint.
  ///
  /// In en, this message translates to:
  /// **'Something bought in installments, paid from cash, a bank account or a card'**
  String get planKindEmiHint;

  /// No description provided for @planKindLoanHint.
  ///
  /// In en, this message translates to:
  /// **'Money borrowed and paid back in installments, with interest'**
  String get planKindLoanHint;

  /// No description provided for @planKindDpsHint.
  ///
  /// In en, this message translates to:
  /// **'Save a fixed amount every month for a fixed time, and get it back with profit'**
  String get planKindDpsHint;

  /// No description provided for @planKindFdrHint.
  ///
  /// In en, this message translates to:
  /// **'Put a sum away at a bank for a fixed time, with profit monthly, every three months or at the end'**
  String get planKindFdrHint;

  /// No description provided for @planKindInsuranceHint.
  ///
  /// In en, this message translates to:
  /// **'A policy with a premium every month, quarter or year, and a payout at the end if it has one'**
  String get planKindInsuranceHint;

  /// No description provided for @planKindBondHint.
  ///
  /// In en, this message translates to:
  /// **'A bond or savings certificate: one sum held for years, with profit monthly, every three months or at the end, after tax'**
  String get planKindBondHint;

  /// No description provided for @planKindSipHint.
  ///
  /// In en, this message translates to:
  /// **'A fixed sum into a fund or shares every month, bought at the latest price'**
  String get planKindSipHint;

  /// No description provided for @planWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get planWeekly;

  /// No description provided for @planMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get planMonthly;

  /// No description provided for @planQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get planQuarterly;

  /// No description provided for @planHalfYearly.
  ///
  /// In en, this message translates to:
  /// **'Half-yearly'**
  String get planHalfYearly;

  /// No description provided for @planYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get planYearly;

  /// No description provided for @planMonths.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get planMonths;

  /// No description provided for @planYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get planYears;

  /// No description provided for @planFdrLine.
  ///
  /// In en, this message translates to:
  /// **'{amount} until {date}'**
  String planFdrLine(String amount, String date);

  /// No description provided for @planSavedLine.
  ///
  /// In en, this message translates to:
  /// **'{saved} of {total} saved'**
  String planSavedLine(String saved, String total);

  /// No description provided for @planPaidLine.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {total} paid'**
  String planPaidLine(String paid, String total);

  /// No description provided for @planNextLine.
  ///
  /// In en, this message translates to:
  /// **'Next: {amount} on {date}'**
  String planNextLine(String amount, String date);

  /// No description provided for @planStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get planStatusCompleted;

  /// No description provided for @planStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get planStatusClosed;

  /// No description provided for @planStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get planStatusOverdue;

  /// No description provided for @planStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get planStatusRunning;

  /// No description provided for @planInstallmentsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String planInstallmentsDone(int done, int total);

  /// No description provided for @planGone.
  ///
  /// In en, this message translates to:
  /// **'This plan has been deleted.'**
  String get planGone;

  /// No description provided for @planAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get planAccount;

  /// No description provided for @planAccountEmi.
  ///
  /// In en, this message translates to:
  /// **'Paid from'**
  String get planAccountEmi;

  /// No description provided for @planAccountLoan.
  ///
  /// In en, this message translates to:
  /// **'Received into and paid from'**
  String get planAccountLoan;

  /// No description provided for @planAccountSaving.
  ///
  /// In en, this message translates to:
  /// **'From account'**
  String get planAccountSaving;

  /// No description provided for @planPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get planPrice;

  /// No description provided for @planBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Amount borrowed'**
  String get planBorrowed;

  /// No description provided for @planDeposited.
  ///
  /// In en, this message translates to:
  /// **'Amount deposited'**
  String get planDeposited;

  /// No description provided for @planDeposit.
  ///
  /// In en, this message translates to:
  /// **'Each deposit'**
  String get planDeposit;

  /// No description provided for @planInstallment.
  ///
  /// In en, this message translates to:
  /// **'Each installment'**
  String get planInstallment;

  /// No description provided for @planWorkedOut.
  ///
  /// In en, this message translates to:
  /// **'Worked out from the price, rate and term'**
  String get planWorkedOut;

  /// No description provided for @planProgress.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get planProgress;

  /// No description provided for @planSavedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Saved so far'**
  String get planSavedSoFar;

  /// No description provided for @planPaidSoFar.
  ///
  /// In en, this message translates to:
  /// **'Paid so far'**
  String get planPaidSoFar;

  /// No description provided for @planLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get planLeft;

  /// No description provided for @planTotal.
  ///
  /// In en, this message translates to:
  /// **'In all'**
  String get planTotal;

  /// No description provided for @planInterestCharges.
  ///
  /// In en, this message translates to:
  /// **'Interest and charges'**
  String get planInterestCharges;

  /// No description provided for @planRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get planRate;

  /// No description provided for @planRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Rate % a year'**
  String get planRateLabel;

  /// No description provided for @planRateOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get planRateOptional;

  /// No description provided for @planPayout.
  ///
  /// In en, this message translates to:
  /// **'Profit paid'**
  String get planPayout;

  /// No description provided for @planPayoutMonthly.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get planPayoutMonthly;

  /// No description provided for @planPayoutQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Every 3 months'**
  String get planPayoutQuarterly;

  /// No description provided for @planPayoutAtMaturity.
  ///
  /// In en, this message translates to:
  /// **'At the end'**
  String get planPayoutAtMaturity;

  /// No description provided for @planMaturesOn.
  ///
  /// In en, this message translates to:
  /// **'Matures on'**
  String get planMaturesOn;

  /// No description provided for @planMaturity.
  ///
  /// In en, this message translates to:
  /// **'Paid back at the end'**
  String get planMaturity;

  /// No description provided for @planEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated from the rate; tap to enter the bank\'s figure'**
  String get planEstimated;

  /// No description provided for @planHolding.
  ///
  /// In en, this message translates to:
  /// **'In the deposit now'**
  String get planHolding;

  /// No description provided for @planEnds.
  ///
  /// In en, this message translates to:
  /// **'Last installment'**
  String get planEnds;

  /// No description provided for @planTakeMaturity.
  ///
  /// In en, this message translates to:
  /// **'Take the maturity, {amount}'**
  String planTakeMaturity(String amount);

  /// No description provided for @planRecordProfit.
  ///
  /// In en, this message translates to:
  /// **'Record the profit, {amount}'**
  String planRecordProfit(String amount);

  /// No description provided for @planPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay installment {number} now, {amount}'**
  String planPayNow(int number, String amount);

  /// No description provided for @planPayPremiumNow.
  ///
  /// In en, this message translates to:
  /// **'Pay premium {number} now, {amount}'**
  String planPayPremiumNow(int number, String amount);

  /// No description provided for @planDepositNow.
  ///
  /// In en, this message translates to:
  /// **'Make deposit {number} now, {amount}'**
  String planDepositNow(int number, String amount);

  /// No description provided for @planRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded.'**
  String get planRecorded;

  /// No description provided for @planSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get planSaved;

  /// No description provided for @planPayOff.
  ///
  /// In en, this message translates to:
  /// **'Pay off early'**
  String get planPayOff;

  /// No description provided for @planEncash.
  ///
  /// In en, this message translates to:
  /// **'Encash early'**
  String get planEncash;

  /// No description provided for @planSurrender.
  ///
  /// In en, this message translates to:
  /// **'Surrender the policy'**
  String get planSurrender;

  /// No description provided for @planSurrenderTitle.
  ///
  /// In en, this message translates to:
  /// **'Surrender {name}?'**
  String planSurrenderTitle(String name);

  /// No description provided for @planSurrenderBody.
  ///
  /// In en, this message translates to:
  /// **'Premiums stop. Whatever the insurer pays back is recorded as income.'**
  String get planSurrenderBody;

  /// No description provided for @planSurrenderNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing paid back'**
  String get planSurrenderNothing;

  /// No description provided for @planSurrenderValue.
  ///
  /// In en, this message translates to:
  /// **'Enter the surrender value'**
  String get planSurrenderValue;

  /// No description provided for @planSurrenderValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Surrender value'**
  String get planSurrenderValueLabel;

  /// No description provided for @planStopSip.
  ///
  /// In en, this message translates to:
  /// **'Stop the SIP'**
  String get planStopSip;

  /// No description provided for @planStopSipTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop {name}?'**
  String planStopSipTitle(String name);

  /// No description provided for @planStopSipBody.
  ///
  /// In en, this message translates to:
  /// **'No more buys. What it bought stays in the investment.'**
  String get planStopSipBody;

  /// No description provided for @planSipStopped.
  ///
  /// In en, this message translates to:
  /// **'SIP stopped'**
  String get planSipStopped;

  /// No description provided for @planSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get planSave;

  /// No description provided for @planSurrendered.
  ///
  /// In en, this message translates to:
  /// **'Policy surrendered'**
  String get planSurrendered;

  /// No description provided for @planPayOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay off {name}?'**
  String planPayOffTitle(String name);

  /// No description provided for @planPayOffHint.
  ///
  /// In en, this message translates to:
  /// **'One payment for what is left, and the plan ends.'**
  String get planPayOffHint;

  /// No description provided for @planPayOffLeft.
  ///
  /// In en, this message translates to:
  /// **'Pay what is left, {amount}'**
  String planPayOffLeft(String amount);

  /// No description provided for @planPayOffOther.
  ///
  /// In en, this message translates to:
  /// **'The lender quoted a different amount'**
  String get planPayOffOther;

  /// No description provided for @planEncashTitle.
  ///
  /// In en, this message translates to:
  /// **'Encash {name}?'**
  String planEncashTitle(String name);

  /// No description provided for @planEncashBody.
  ///
  /// In en, this message translates to:
  /// **'What is in the deposit goes back to its account, and the plan ends.'**
  String get planEncashBody;

  /// No description provided for @planEncashNoProfit.
  ///
  /// In en, this message translates to:
  /// **'Encash, without profit'**
  String get planEncashNoProfit;

  /// No description provided for @planEncashWithProfit.
  ///
  /// In en, this message translates to:
  /// **'Encash, with the profit the bank paid'**
  String get planEncashWithProfit;

  /// No description provided for @planEncashed.
  ///
  /// In en, this message translates to:
  /// **'Encashed. The money is back in its account.'**
  String get planEncashed;

  /// No description provided for @planPaidOff.
  ///
  /// In en, this message translates to:
  /// **'Paid off.'**
  String get planPaidOff;

  /// No description provided for @planAutoCollect.
  ///
  /// In en, this message translates to:
  /// **'Record by itself'**
  String get planAutoCollect;

  /// No description provided for @planAutoCollectHint.
  ///
  /// In en, this message translates to:
  /// **'Each installment, profit and maturity is recorded on its day'**
  String get planAutoCollectHint;

  /// No description provided for @planSchedule.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE'**
  String get planSchedule;

  /// No description provided for @planDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this plan'**
  String get planDelete;

  /// No description provided for @planDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String planDeleteTitle(String name);

  /// No description provided for @planDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'What it recorded stays in your transactions. Nothing more is recorded or reminded.'**
  String get planDeleteBody;

  /// No description provided for @planDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get planDeleted;

  /// No description provided for @planEventInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment {number} of {total}'**
  String planEventInstallment(int number, int total);

  /// No description provided for @planEventPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium {number} of {total}'**
  String planEventPremium(int number, int total);

  /// No description provided for @planEventPayout.
  ///
  /// In en, this message translates to:
  /// **'Policy pays out'**
  String get planEventPayout;

  /// No description provided for @planEventProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit, month {number}'**
  String planEventProfit(int number);

  /// No description provided for @planEventMaturity.
  ///
  /// In en, this message translates to:
  /// **'Maturity'**
  String get planEventMaturity;

  /// No description provided for @planEventDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get planEventDone;

  /// No description provided for @planEventLate.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get planEventLate;

  /// No description provided for @planEventUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get planEventUpcoming;

  /// No description provided for @planNeedAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose an account first.'**
  String get planNeedAccount;

  /// No description provided for @planCreated.
  ///
  /// In en, this message translates to:
  /// **'Started. Anything already due has been recorded.'**
  String get planCreated;

  /// No description provided for @planSummaryInstallments.
  ///
  /// In en, this message translates to:
  /// **'{count} × {installment} = {total}, of which {interest} is interest and charges.'**
  String planSummaryInstallments(
    int count,
    String installment,
    String total,
    String interest,
  );

  /// No description provided for @planSummaryNoInterest.
  ///
  /// In en, this message translates to:
  /// **'{count} × {installment} = {total}, with no interest.'**
  String planSummaryNoInterest(int count, String installment, String total);

  /// No description provided for @planSummaryDps.
  ///
  /// In en, this message translates to:
  /// **'You put in {deposited} and get back about {maturity} on {date}.'**
  String planSummaryDps(String deposited, String maturity, String date);

  /// No description provided for @planSummaryFdr.
  ///
  /// In en, this message translates to:
  /// **'{principal} grows to about {maturity} by {date}.'**
  String planSummaryFdr(String principal, String maturity, String date);

  /// No description provided for @planSummaryFdrMonthly.
  ///
  /// In en, this message translates to:
  /// **'{profit} profit every month, and {principal} back on {date}.'**
  String planSummaryFdrMonthly(String profit, String principal, String date);

  /// No description provided for @planSummaryInsurance.
  ///
  /// In en, this message translates to:
  /// **'{count} premiums of {premium}, {total} in all.'**
  String planSummaryInsurance(int count, String premium, String total);

  /// No description provided for @planSummaryInsurancePayout.
  ///
  /// In en, this message translates to:
  /// **'{count} premiums of {premium}, {total} in all, and {payout} back on {date}.'**
  String planSummaryInsurancePayout(
    int count,
    String premium,
    String total,
    String payout,
    String date,
  );

  /// No description provided for @planSummaryQuarterly.
  ///
  /// In en, this message translates to:
  /// **'{profit} profit every three months, and {principal} back on {date}.'**
  String planSummaryQuarterly(String profit, String principal, String date);

  /// No description provided for @planSummarySip.
  ///
  /// In en, this message translates to:
  /// **'{count} × {amount} into {fund}, {total} in all.'**
  String planSummarySip(int count, String amount, String total, String fund);

  /// No description provided for @planNewKind.
  ///
  /// In en, this message translates to:
  /// **'New {kind}'**
  String planNewKind(String kind);

  /// No description provided for @planName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get planName;

  /// No description provided for @planNameHintEmi.
  ///
  /// In en, this message translates to:
  /// **'e.g. Phone from Daraz'**
  String get planNameHintEmi;

  /// No description provided for @planNameHintLoan.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bike loan'**
  String get planNameHintLoan;

  /// No description provided for @planNameHintDps.
  ///
  /// In en, this message translates to:
  /// **'e.g. Brac DPS'**
  String get planNameHintDps;

  /// No description provided for @planNameHintFdr.
  ///
  /// In en, this message translates to:
  /// **'e.g. City Bank FDR'**
  String get planNameHintFdr;

  /// No description provided for @planNameHintInsurance.
  ///
  /// In en, this message translates to:
  /// **'e.g. Life policy'**
  String get planNameHintInsurance;

  /// No description provided for @planNameHintBond.
  ///
  /// In en, this message translates to:
  /// **'e.g. 5-year Sanchayapatra'**
  String get planNameHintBond;

  /// No description provided for @planNameHintSip.
  ///
  /// In en, this message translates to:
  /// **'e.g. Monthly fund SIP'**
  String get planNameHintSip;

  /// No description provided for @planSipFund.
  ///
  /// In en, this message translates to:
  /// **'Buys'**
  String get planSipFund;

  /// No description provided for @planSipAmount.
  ///
  /// In en, this message translates to:
  /// **'Each SIP'**
  String get planSipAmount;

  /// No description provided for @planSipNoFund.
  ///
  /// In en, this message translates to:
  /// **'Add the fund or shares in Investments first.'**
  String get planSipNoFund;

  /// No description provided for @planProvider.
  ///
  /// In en, this message translates to:
  /// **'Bank or company'**
  String get planProvider;

  /// No description provided for @planReference.
  ///
  /// In en, this message translates to:
  /// **'Policy or account no.'**
  String get planReference;

  /// No description provided for @planSumAssured.
  ///
  /// In en, this message translates to:
  /// **'Sum assured'**
  String get planSumAssured;

  /// No description provided for @planPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get planPremium;

  /// No description provided for @planPremiums.
  ///
  /// In en, this message translates to:
  /// **'Premiums'**
  String get planPremiums;

  /// No description provided for @planTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax at source %'**
  String get planTaxLabel;

  /// No description provided for @planTax.
  ///
  /// In en, this message translates to:
  /// **'Tax at source'**
  String get planTax;

  /// No description provided for @planFirstPremium.
  ///
  /// In en, this message translates to:
  /// **'First premium'**
  String get planFirstPremium;

  /// No description provided for @planLastPremium.
  ///
  /// In en, this message translates to:
  /// **'Last premium'**
  String get planLastPremium;

  /// No description provided for @planInsurancePayout.
  ///
  /// In en, this message translates to:
  /// **'Paid back at the end'**
  String get planInsurancePayout;

  /// No description provided for @planNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get planNone;

  /// No description provided for @planHowMany.
  ///
  /// In en, this message translates to:
  /// **'How many'**
  String get planHowMany;

  /// No description provided for @planTerm.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get planTerm;

  /// No description provided for @planOpenedOn.
  ///
  /// In en, this message translates to:
  /// **'Opened on'**
  String get planOpenedOn;

  /// No description provided for @planFirstDue.
  ///
  /// In en, this message translates to:
  /// **'First installment'**
  String get planFirstDue;

  /// No description provided for @planCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get planCategory;

  /// No description provided for @planCategoryDefault.
  ///
  /// In en, this message translates to:
  /// **'Loan Payment'**
  String get planCategoryDefault;

  /// No description provided for @planCategoryInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get planCategoryInsurance;

  /// No description provided for @planLoanReceived.
  ///
  /// In en, this message translates to:
  /// **'Money received into this account'**
  String get planLoanReceived;

  /// No description provided for @planLoanReceivedHint.
  ///
  /// In en, this message translates to:
  /// **'Off if it went straight to a seller'**
  String get planLoanReceivedHint;

  /// No description provided for @planStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get planStart;

  /// No description provided for @aiActionDeleteNote.
  ///
  /// In en, this message translates to:
  /// **'It goes to Recently deleted, where you can restore it for 30 days.'**
  String get aiActionDeleteNote;

  /// No description provided for @aiActionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add it'**
  String get aiActionAdd;

  /// No description provided for @aiActionSave.
  ///
  /// In en, this message translates to:
  /// **'Save change'**
  String get aiActionSave;

  /// No description provided for @aiActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete it'**
  String get aiActionDelete;

  /// No description provided for @aiActionCancel.
  ///
  /// In en, this message translates to:
  /// **'No, leave it'**
  String get aiActionCancel;

  /// No description provided for @aiActionAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get aiActionAmount;

  /// No description provided for @aiActionKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get aiActionKind;

  /// No description provided for @aiActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get aiActionTitle;

  /// No description provided for @aiActionCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get aiActionCategory;

  /// No description provided for @aiActionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get aiActionAccount;

  /// No description provided for @aiActionDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get aiActionDate;

  /// No description provided for @aiActionNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get aiActionNotes;

  /// No description provided for @aiReport.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get aiReport;

  /// No description provided for @aiReportWrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'The coach got something wrong'**
  String get aiReportWrongAnswer;

  /// No description provided for @aiReportWrongAnswerHint.
  ///
  /// In en, this message translates to:
  /// **'A wrong number, a made-up fact, or a change you did not ask for'**
  String get aiReportWrongAnswerHint;

  /// No description provided for @aiReportWrongAnswerSubject.
  ///
  /// In en, this message translates to:
  /// **'Money coach: wrong answer'**
  String get aiReportWrongAnswerSubject;

  /// No description provided for @aiReportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get aiReportBug;

  /// No description provided for @aiReportBugHint.
  ///
  /// In en, this message translates to:
  /// **'Something broke, froze or did not load'**
  String get aiReportBugHint;

  /// No description provided for @aiReportBugSubject.
  ///
  /// In en, this message translates to:
  /// **'Money coach: bug report'**
  String get aiReportBugSubject;

  /// No description provided for @aiAboutCoach.
  ///
  /// In en, this message translates to:
  /// **'How the coach works'**
  String get aiAboutCoach;

  /// No description provided for @aiDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you ask the coach'**
  String get aiDisclaimerTitle;

  /// No description provided for @aiDisclaimerMistakes.
  ///
  /// In en, this message translates to:
  /// **'The coach is an AI. It can get a number wrong, misread a question or state something that is not true, so check anything important against your own transactions.'**
  String get aiDisclaimerMistakes;

  /// No description provided for @aiDisclaimerData.
  ///
  /// In en, this message translates to:
  /// **'Your figures are read on your phone. To answer, the app sends your question and the figures it needs to our server and its AI model.'**
  String get aiDisclaimerData;

  /// No description provided for @aiDisclaimerChanges.
  ///
  /// In en, this message translates to:
  /// **'It never changes your money on its own. Every add, edit or delete is shown to you first and only happens if you confirm it.'**
  String get aiDisclaimerChanges;

  /// No description provided for @aiDisclaimerReport.
  ///
  /// In en, this message translates to:
  /// **'If an answer looks wrong, tap the flag at the top to tell us.'**
  String get aiDisclaimerReport;

  /// No description provided for @aiDisclaimerAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get aiDisclaimerAccept;

  /// No description provided for @aiOutOfRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used this month\'s free requests'**
  String get aiOutOfRequestsTitle;

  /// No description provided for @aiOutOfRequestsBody.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to ask this one, or go Premium for unlimited answers with no ads. Free requests come back on the 1st.'**
  String get aiOutOfRequestsBody;

  /// No description provided for @ocrNoCamera.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the camera.'**
  String get ocrNoCamera;

  /// No description provided for @ocrNoGallery.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the gallery.'**
  String get ocrNoGallery;

  /// No description provided for @ocrScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a receipt'**
  String get ocrScanTitle;

  /// No description provided for @ocrScanAnother.
  ///
  /// In en, this message translates to:
  /// **'Scan another'**
  String get ocrScanAnother;

  /// No description provided for @ocrScanBody.
  ///
  /// In en, this message translates to:
  /// **'Snap a photo or pick one. The app reads it and the AI fills in the details.'**
  String get ocrScanBody;

  /// No description provided for @ocrReadingWithAi.
  ///
  /// In en, this message translates to:
  /// **'The AI is reading your receipt…'**
  String get ocrReadingWithAi;

  /// No description provided for @ocrNothingRead.
  ///
  /// In en, this message translates to:
  /// **'No text could be read from that photo. Try again in better light, with the whole receipt in view.'**
  String get ocrNothingRead;

  /// No description provided for @ocrAiOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Let the AI read it properly'**
  String get ocrAiOfferTitle;

  /// No description provided for @ocrAiOfferBody.
  ///
  /// In en, this message translates to:
  /// **'It finds the real total, the date, each item and the right category, even on a messy receipt.'**
  String get ocrAiOfferBody;

  /// No description provided for @ocrReadWithAi.
  ///
  /// In en, this message translates to:
  /// **'Read with AI'**
  String get ocrReadWithAi;

  /// No description provided for @ocrReadByAi.
  ///
  /// In en, this message translates to:
  /// **'Read by AI. Check it before saving.'**
  String get ocrReadByAi;

  /// No description provided for @ocrItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get ocrItems;

  /// No description provided for @quickAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Describe it'**
  String get quickAddTitle;

  /// No description provided for @quickAddSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Type it the way you\'d say it. The AI fills in the form for you to check.'**
  String get quickAddSubtitle;

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. lunch 250 yesterday from bKash'**
  String get quickAddHint;

  /// No description provided for @quickAddFill.
  ///
  /// In en, this message translates to:
  /// **'Fill it in'**
  String get quickAddFill;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly summary'**
  String get summaryTitle;

  /// No description provided for @summarySpent.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get summarySpent;

  /// No description provided for @summaryEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned {amount}'**
  String summaryEarned(String amount);

  /// No description provided for @summaryLessThanLast.
  ///
  /// In en, this message translates to:
  /// **'{percent}% less than last month'**
  String summaryLessThanLast(int percent);

  /// No description provided for @summaryMoreThanLast.
  ///
  /// In en, this message translates to:
  /// **'{percent}% more than last month'**
  String summaryMoreThanLast(int percent);

  /// No description provided for @summaryAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Your month, in a nutshell'**
  String get summaryAiTitle;

  /// No description provided for @summaryAiBody.
  ///
  /// In en, this message translates to:
  /// **'The AI reads your month against last month and picks out what stood out, with one thing to try.'**
  String get summaryAiBody;

  /// No description provided for @summaryWrite.
  ///
  /// In en, this message translates to:
  /// **'Write my summary'**
  String get summaryWrite;

  /// No description provided for @summaryOutdated.
  ///
  /// In en, this message translates to:
  /// **'Your transactions have changed since this summary was written.'**
  String get summaryOutdated;

  /// No description provided for @summaryUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update my summary'**
  String get summaryUpdate;

  /// No description provided for @summaryWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing your summary…'**
  String get summaryWriting;

  /// No description provided for @summaryByCategory.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get summaryByCategory;

  /// No description provided for @summaryNoSpending.
  ///
  /// In en, this message translates to:
  /// **'No spending recorded this month yet.'**
  String get summaryNoSpending;

  /// No description provided for @themeTrialUntil.
  ///
  /// In en, this message translates to:
  /// **'Premium themes unlocked until {time}'**
  String themeTrialUntil(String time);

  /// No description provided for @zakatTitle.
  ///
  /// In en, this message translates to:
  /// **'Zakat'**
  String get zakatTitle;

  /// No description provided for @zakatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Work out what is due on your wealth, and record what you pay'**
  String get zakatSubtitle;

  /// No description provided for @zakatSubtitleOff.
  ///
  /// In en, this message translates to:
  /// **'You don\'t pay zakat. Tap to check it anyway'**
  String get zakatSubtitleOff;

  /// No description provided for @zakatAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you pay zakat?'**
  String get zakatAskTitle;

  /// No description provided for @zakatAskBody.
  ///
  /// In en, this message translates to:
  /// **'Not everyone does. If you don\'t, the app keeps zakat out of your way: nothing due and no reminders.'**
  String get zakatAskBody;

  /// No description provided for @zakatIPay.
  ///
  /// In en, this message translates to:
  /// **'I pay zakat'**
  String get zakatIPay;

  /// No description provided for @zakatIDontPay.
  ///
  /// In en, this message translates to:
  /// **'I don\'t pay zakat'**
  String get zakatIDontPay;

  /// No description provided for @zakatOffTitle.
  ///
  /// In en, this message translates to:
  /// **'You don\'t pay zakat'**
  String get zakatOffTitle;

  /// No description provided for @zakatOffBody.
  ///
  /// In en, this message translates to:
  /// **'So nothing about zakat shows as due, and there are no zakat reminders. You can still see what it would come to, any time; looking doesn\'t change your answer.'**
  String get zakatOffBody;

  /// No description provided for @zakatOffPeek.
  ///
  /// In en, this message translates to:
  /// **'See what it would come to'**
  String get zakatOffPeek;

  /// No description provided for @zakatPeekBanner.
  ///
  /// In en, this message translates to:
  /// **'Just a look. You\'ve said you don\'t pay zakat.'**
  String get zakatPeekBanner;

  /// No description provided for @zakatOptOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop tracking zakat?'**
  String get zakatOptOutTitle;

  /// No description provided for @zakatOptOutBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing will show as due and there will be no zakat reminders. Your figures are kept, and you can check them here any time.'**
  String get zakatOptOutBody;

  /// No description provided for @zakatDue.
  ///
  /// In en, this message translates to:
  /// **'Zakat due'**
  String get zakatDue;

  /// No description provided for @zakatAboveNisab.
  ///
  /// In en, this message translates to:
  /// **'Above the nisab: 2.5% of {amount} net wealth'**
  String zakatAboveNisab(String amount);

  /// No description provided for @zakatBelowNisab.
  ///
  /// In en, this message translates to:
  /// **'Below the nisab by {amount}, so no zakat is due'**
  String zakatBelowNisab(String amount);

  /// No description provided for @zakatNeedPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter the price per gram to check the nisab'**
  String get zakatNeedPrice;

  /// No description provided for @zakatPaidSoFar.
  ///
  /// In en, this message translates to:
  /// **'Paid this year'**
  String get zakatPaidSoFar;

  /// No description provided for @zakatLeftToPay.
  ///
  /// In en, this message translates to:
  /// **'Left to pay'**
  String get zakatLeftToPay;

  /// No description provided for @zakatNextDate.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Your zakat date is today} =1{Zakat date tomorrow, {date}} other{Zakat date {date}, in {days} days}}'**
  String zakatNextDate(int days, String date);

  /// No description provided for @zakatNoDate.
  ///
  /// In en, this message translates to:
  /// **'Set your zakat date to track the year and get a reminder'**
  String get zakatNoDate;

  /// No description provided for @zakatPay.
  ///
  /// In en, this message translates to:
  /// **'Pay zakat'**
  String get zakatPay;

  /// No description provided for @zakatNisab.
  ///
  /// In en, this message translates to:
  /// **'Nisab'**
  String get zakatNisab;

  /// No description provided for @zakatBasisGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get zakatBasisGold;

  /// No description provided for @zakatBasisSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get zakatBasisSilver;

  /// No description provided for @zakatBasisHint.
  ///
  /// In en, this message translates to:
  /// **'Silver gives the lower nisab and is the more cautious choice when your wealth is mostly cash. Enter today\'s local price for one gram.'**
  String get zakatBasisHint;

  /// No description provided for @zakatPricePerGram.
  ///
  /// In en, this message translates to:
  /// **'Price per gram ({metal})'**
  String zakatPricePerGram(String metal);

  /// No description provided for @zakatNisabWeight.
  ///
  /// In en, this message translates to:
  /// **'{grams} g at that price'**
  String zakatNisabWeight(String grams);

  /// No description provided for @zakatGroupCash.
  ///
  /// In en, this message translates to:
  /// **'Cash and bank'**
  String get zakatGroupCash;

  /// No description provided for @zakatGroupDeposits.
  ///
  /// In en, this message translates to:
  /// **'Savings deposits'**
  String get zakatGroupDeposits;

  /// No description provided for @zakatGroupInvestments.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get zakatGroupInvestments;

  /// No description provided for @zakatGroupMetals.
  ///
  /// In en, this message translates to:
  /// **'Gold and silver'**
  String get zakatGroupMetals;

  /// No description provided for @zakatGroupLent.
  ///
  /// In en, this message translates to:
  /// **'Money lent to others'**
  String get zakatGroupLent;

  /// No description provided for @zakatGroupOtherAssets.
  ///
  /// In en, this message translates to:
  /// **'Other assets'**
  String get zakatGroupOtherAssets;

  /// No description provided for @zakatGroupPaid.
  ///
  /// In en, this message translates to:
  /// **'Zakat paid this year'**
  String get zakatGroupPaid;

  /// No description provided for @zakatGroupManual.
  ///
  /// In en, this message translates to:
  /// **'Added by you'**
  String get zakatGroupManual;

  /// No description provided for @zakatGroupBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Less: money you owe'**
  String get zakatGroupBorrowed;

  /// No description provided for @zakatGroupCards.
  ///
  /// In en, this message translates to:
  /// **'Less: credit card dues'**
  String get zakatGroupCards;

  /// No description provided for @zakatOtherAssetsNote.
  ///
  /// In en, this message translates to:
  /// **'Land, a home or a car you use is not zakatable. Switch one on only if you hold it for trade.'**
  String get zakatOtherAssetsNote;

  /// No description provided for @zakatPaidNote.
  ///
  /// In en, this message translates to:
  /// **'Added back, because it left your accounts after the year\'s wealth was counted.'**
  String get zakatPaidNote;

  /// No description provided for @zakatNoMetals.
  ///
  /// In en, this message translates to:
  /// **'No gold or silver is recorded. Add it as an asset, or add its value below.'**
  String get zakatNoMetals;

  /// No description provided for @zakatAddAmount.
  ///
  /// In en, this message translates to:
  /// **'Add an amount'**
  String get zakatAddAmount;

  /// No description provided for @zakatAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get zakatAmountLabel;

  /// No description provided for @zakatAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Business stock, cash at home…'**
  String get zakatAmountHint;

  /// No description provided for @zakatAmountDeduct.
  ///
  /// In en, this message translates to:
  /// **'It is a debt due now'**
  String get zakatAmountDeduct;

  /// No description provided for @zakatWealth.
  ///
  /// In en, this message translates to:
  /// **'Zakatable wealth'**
  String get zakatWealth;

  /// No description provided for @zakatDeductions.
  ///
  /// In en, this message translates to:
  /// **'Debts due now'**
  String get zakatDeductions;

  /// No description provided for @zakatNet.
  ///
  /// In en, this message translates to:
  /// **'Net wealth'**
  String get zakatNet;

  /// No description provided for @zakatRate.
  ///
  /// In en, this message translates to:
  /// **'2.5% of net wealth'**
  String get zakatRate;

  /// No description provided for @zakatYear.
  ///
  /// In en, this message translates to:
  /// **'Zakat year'**
  String get zakatYear;

  /// No description provided for @zakatDate.
  ///
  /// In en, this message translates to:
  /// **'Zakat date'**
  String get zakatDate;

  /// No description provided for @zakatDateHint.
  ///
  /// In en, this message translates to:
  /// **'The day your zakat year completes. It comes round every lunar year, 354 days.'**
  String get zakatDateHint;

  /// No description provided for @zakatRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get zakatRemind;

  /// No description provided for @zakatRemindHint.
  ///
  /// In en, this message translates to:
  /// **'3 days before, and on the day'**
  String get zakatRemindHint;

  /// No description provided for @zakatDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is a guide to help you work zakat out, not a religious ruling. Scholars differ on some details; when unsure, ask a local scholar.'**
  String get zakatDisclaimer;

  /// No description provided for @zakatPayNote.
  ///
  /// In en, this message translates to:
  /// **'Recorded as an expense under Zakat, and counted toward this year.'**
  String get zakatPayNote;

  /// No description provided for @zakatPayRecord.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get zakatPayRecord;

  /// No description provided for @zakatPaidSnack.
  ///
  /// In en, this message translates to:
  /// **'Zakat recorded'**
  String get zakatPaidSnack;

  /// No description provided for @aiToolZakat.
  ///
  /// In en, this message translates to:
  /// **'Working out zakat…'**
  String get aiToolZakat;

  /// No description provided for @voiceButton.
  ///
  /// In en, this message translates to:
  /// **'Say a transaction'**
  String get voiceButton;

  /// No description provided for @voiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Say it'**
  String get voiceTitle;

  /// No description provided for @voiceUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get voiceUnlimited;

  /// No description provided for @voiceTapToTalk.
  ///
  /// In en, this message translates to:
  /// **'Tap the orb and say what you spent'**
  String get voiceTapToTalk;

  /// No description provided for @voiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get voiceListening;

  /// No description provided for @voiceStop.
  ///
  /// In en, this message translates to:
  /// **'Stop listening'**
  String get voiceStop;

  /// No description provided for @voiceTypeInstead.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get voiceTypeInstead;

  /// No description provided for @voiceSpeakInstead.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get voiceSpeakInstead;

  /// No description provided for @voiceSend.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get voiceSend;

  /// No description provided for @voiceTrySaying.
  ///
  /// In en, this message translates to:
  /// **'Try saying'**
  String get voiceTrySaying;

  /// No description provided for @voiceExample1.
  ///
  /// In en, this message translates to:
  /// **'Lunch 250, rickshaw 60'**
  String get voiceExample1;

  /// No description provided for @voiceExample2.
  ///
  /// In en, this message translates to:
  /// **'Got my salary, 45,000'**
  String get voiceExample2;

  /// No description provided for @voiceExample3.
  ///
  /// In en, this message translates to:
  /// **'Yesterday\'s tea was 30, not 20'**
  String get voiceExample3;

  /// No description provided for @voiceExample4.
  ///
  /// In en, this message translates to:
  /// **'Delete today\'s lunch'**
  String get voiceExample4;

  /// No description provided for @voiceTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Lunch 250 and rickshaw 60 from bKash'**
  String get voiceTypeHint;

  /// No description provided for @voiceThinking.
  ///
  /// In en, this message translates to:
  /// **'Working it out…'**
  String get voiceThinking;

  /// No description provided for @voiceTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get voiceTryAgain;

  /// No description provided for @voiceSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get voiceSaving;

  /// No description provided for @voiceEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get voiceEdit;

  /// No description provided for @voiceNeedsYou.
  ///
  /// In en, this message translates to:
  /// **'Needs you'**
  String get voiceNeedsYou;

  /// No description provided for @voiceNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get voiceNew;

  /// No description provided for @voiceChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get voiceChange;

  /// No description provided for @voiceRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get voiceRemove;

  /// No description provided for @voiceNeedsAmount.
  ///
  /// In en, this message translates to:
  /// **'No amount was said. Fill it in to add this one.'**
  String get voiceNeedsAmount;

  /// No description provided for @voiceAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get voiceAdjust;

  /// No description provided for @voiceFillIn.
  ///
  /// In en, this message translates to:
  /// **'Fill in'**
  String get voiceFillIn;

  /// No description provided for @voiceTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get voiceTime;

  /// No description provided for @voiceUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get voiceUndo;

  /// No description provided for @voiceUndone.
  ///
  /// In en, this message translates to:
  /// **'Put back as it was'**
  String get voiceUndone;

  /// No description provided for @voiceNoSpeech.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t catch that. Try again, or type it.'**
  String get voiceNoSpeech;

  /// Speech recognition failed because the phone has no connection (on-device recognition is not available).
  ///
  /// In en, this message translates to:
  /// **'Voice needs a connection. You can type instead.'**
  String get voiceNeedsConnection;

  /// No description provided for @voiceMicOff.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is off. Allow it in Settings, or type instead.'**
  String get voiceMicOff;

  /// No description provided for @voiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice isn\'t available on this phone. You can type instead.'**
  String get voiceUnavailable;

  /// No description provided for @voiceSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get voiceSomethingWrong;

  /// No description provided for @voiceFabSetting.
  ///
  /// In en, this message translates to:
  /// **'Floating mic on Today'**
  String get voiceFabSetting;

  /// No description provided for @amountHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden amount'**
  String get amountHidden;

  /// No description provided for @privacyShowAmounts.
  ///
  /// In en, this message translates to:
  /// **'Show amounts'**
  String get privacyShowAmounts;

  /// No description provided for @privacyHideAmounts.
  ///
  /// In en, this message translates to:
  /// **'Hide amounts'**
  String get privacyHideAmounts;

  /// No description provided for @privacyAmounts.
  ///
  /// In en, this message translates to:
  /// **'Amounts on screen'**
  String get privacyAmounts;

  /// No description provided for @privacyAmountsFooter.
  ///
  /// In en, this message translates to:
  /// **'Balances and totals are blurred so people nearby can\'t read them. Single transactions stay visible. The eye on Today shows or hides them too.'**
  String get privacyAmountsFooter;

  /// No description provided for @privacyHideTitle.
  ///
  /// In en, this message translates to:
  /// **'Hide balances and totals'**
  String get privacyHideTitle;

  /// No description provided for @privacyHideSub.
  ///
  /// In en, this message translates to:
  /// **'Blur them until you choose to show them'**
  String get privacyHideSub;

  /// No description provided for @privacyTapTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a hidden amount to show it'**
  String get privacyTapTitle;

  /// No description provided for @privacyTapSub.
  ///
  /// In en, this message translates to:
  /// **'Otherwise only the eye on Today shows them'**
  String get privacyTapSub;

  /// No description provided for @privacyStartTitle.
  ///
  /// In en, this message translates to:
  /// **'When the app opens'**
  String get privacyStartTitle;

  /// No description provided for @privacyStartHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get privacyStartHidden;

  /// No description provided for @privacyStartHiddenSub.
  ///
  /// In en, this message translates to:
  /// **'Always open with balances and totals hidden'**
  String get privacyStartHiddenSub;

  /// No description provided for @privacyStartShown.
  ///
  /// In en, this message translates to:
  /// **'Shown'**
  String get privacyStartShown;

  /// No description provided for @privacyStartShownSub.
  ///
  /// In en, this message translates to:
  /// **'Always open with balances and totals showing'**
  String get privacyStartShownSub;

  /// No description provided for @privacyStartRemember.
  ///
  /// In en, this message translates to:
  /// **'As I left it'**
  String get privacyStartRemember;

  /// No description provided for @privacyStartRememberSub.
  ///
  /// In en, this message translates to:
  /// **'Open the way the eye was last left'**
  String get privacyStartRememberSub;

  /// No description provided for @privacyIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'New: hide your balances'**
  String get privacyIntroTitle;

  /// No description provided for @privacyIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Balances and totals are now hidden, so people nearby can\'t read them. Tap the eye on Today to show or hide them; the app remembers how you leave it. You can choose how the app opens in Settings.'**
  String get privacyIntroBody;

  /// No description provided for @privacyIntroOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get privacyIntroOk;

  /// No description provided for @privacyIntroSettings.
  ///
  /// In en, this message translates to:
  /// **'Choose in Settings'**
  String get privacyIntroSettings;

  /// No description provided for @ppTitle.
  ///
  /// In en, this message translates to:
  /// **'Passphrase protection'**
  String get ppTitle;

  /// No description provided for @ppRowOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get ppRowOn;

  /// No description provided for @ppRowOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get ppRowOff;

  /// No description provided for @ppRowLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked on this phone'**
  String get ppRowLocked;

  /// No description provided for @ppIntro.
  ///
  /// In en, this message translates to:
  /// **'Your data is already encrypted on this phone and in your backups. A passphrase adds one more lock, so only you can open your synced data and backups — not even we can.'**
  String get ppIntro;

  /// No description provided for @ppWithoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Without a passphrase (how it is now)'**
  String get ppWithoutTitle;

  /// No description provided for @ppWithout1.
  ///
  /// In en, this message translates to:
  /// **'Everything on this phone is encrypted.'**
  String get ppWithout1;

  /// No description provided for @ppWithout2.
  ///
  /// In en, this message translates to:
  /// **'Backups and synced data are encrypted with a key tied to your account.'**
  String get ppWithout2;

  /// No description provided for @ppWithout3.
  ///
  /// In en, this message translates to:
  /// **'Sign in on a new phone and everything comes back, with nothing to remember.'**
  String get ppWithout3;

  /// No description provided for @ppWithout4.
  ///
  /// In en, this message translates to:
  /// **'Our server holds that key, so in principle we could open your synced data.'**
  String get ppWithout4;

  /// No description provided for @ppWithTitle.
  ///
  /// In en, this message translates to:
  /// **'With a passphrase'**
  String get ppWithTitle;

  /// No description provided for @ppWith1.
  ///
  /// In en, this message translates to:
  /// **'Only your passphrase or your recovery code can open your synced data and backups.'**
  String get ppWith1;

  /// No description provided for @ppWith2.
  ///
  /// In en, this message translates to:
  /// **'Our server keeps only locked copies of your key. We can\'t read your data, and neither can anyone who breaks into our servers.'**
  String get ppWith2;

  /// No description provided for @ppWith3.
  ///
  /// In en, this message translates to:
  /// **'On a new phone, or after reinstalling, you type your passphrase once.'**
  String get ppWith3;

  /// No description provided for @ppWith4.
  ///
  /// In en, this message translates to:
  /// **'This phone keeps working exactly as it does now, even offline.'**
  String get ppWith4;

  /// No description provided for @ppCatchTitle.
  ///
  /// In en, this message translates to:
  /// **'The catch'**
  String get ppCatchTitle;

  /// No description provided for @ppCatchBody.
  ///
  /// In en, this message translates to:
  /// **'If you forget your passphrase and also lose your recovery code, nobody can recover your synced data or backups — not us, not anyone. What is already on this phone stays readable here.'**
  String get ppCatchBody;

  /// No description provided for @ppAiNote.
  ///
  /// In en, this message translates to:
  /// **'AI features still send a summary of your finances so they can answer you. A passphrase does not change that.'**
  String get ppAiNote;

  /// No description provided for @ppSetButton.
  ///
  /// In en, this message translates to:
  /// **'Set a passphrase'**
  String get ppSetButton;

  /// No description provided for @ppSetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a passphrase'**
  String get ppSetTitle;

  /// No description provided for @ppSetHint.
  ///
  /// In en, this message translates to:
  /// **'Use at least 10 characters. A few unrelated words are easy to remember and hard to guess.'**
  String get ppSetHint;

  /// No description provided for @ppPassphraseLabel.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get ppPassphraseLabel;

  /// No description provided for @ppConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type it again'**
  String get ppConfirmLabel;

  /// No description provided for @ppTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 10 characters.'**
  String get ppTooShort;

  /// No description provided for @ppMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passphrases don\'t match.'**
  String get ppMismatch;

  /// No description provided for @ppUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I understand that if I lose both my passphrase and my recovery code, my synced data and backups can\'t be recovered.'**
  String get ppUnderstand;

  /// No description provided for @ppTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on protection'**
  String get ppTurnOn;

  /// No description provided for @ppWorking.
  ///
  /// In en, this message translates to:
  /// **'Locking your key. This takes a few seconds…'**
  String get ppWorking;

  /// After a network error while turning on the passphrase or making a new recovery code: the server may have applied it; repeat until a code is shown.
  ///
  /// In en, this message translates to:
  /// **'The connection dropped, so the server may already have saved this. Do it again until you see a recovery code, and keep that one.'**
  String get ppMaybeSaved;

  /// No description provided for @ppRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your recovery code'**
  String get ppRecoveryTitle;

  /// No description provided for @ppRecoveryBody.
  ///
  /// In en, this message translates to:
  /// **'This is the only other way into your data if you forget your passphrase. Write it down or keep it in a password manager — somewhere other than this phone.'**
  String get ppRecoveryBody;

  /// No description provided for @ppCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get ppCopy;

  /// No description provided for @ppCopied.
  ///
  /// In en, this message translates to:
  /// **'Recovery code copied'**
  String get ppCopied;

  /// No description provided for @ppSavedIt.
  ///
  /// In en, this message translates to:
  /// **'I\'ve saved my recovery code somewhere safe'**
  String get ppSavedIt;

  /// No description provided for @ppDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ppDone;

  /// No description provided for @ppOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Protection is on'**
  String get ppOnTitle;

  /// No description provided for @ppOnBody.
  ///
  /// In en, this message translates to:
  /// **'Only your passphrase or your recovery code can open your synced data and backups.'**
  String get ppOnBody;

  /// No description provided for @ppChange.
  ///
  /// In en, this message translates to:
  /// **'Change passphrase'**
  String get ppChange;

  /// No description provided for @ppNewCode.
  ///
  /// In en, this message translates to:
  /// **'Get a new recovery code'**
  String get ppNewCode;

  /// No description provided for @ppNewCodeWarn.
  ///
  /// In en, this message translates to:
  /// **'Your current recovery code will stop working. Make sure you save the new one.'**
  String get ppNewCodeWarn;

  /// No description provided for @ppTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off protection'**
  String get ppTurnOff;

  /// No description provided for @ppTurnOffBody.
  ///
  /// In en, this message translates to:
  /// **'Our server will hold your key again, as before. Your data stays encrypted, but in principle we could open your synced data.'**
  String get ppTurnOffBody;

  /// No description provided for @ppLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock your data'**
  String get ppLockedTitle;

  /// No description provided for @ppLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Your data is protected with a passphrase. Enter it once on this phone to open your synced data and backups.'**
  String get ppLockedBody;

  /// No description provided for @ppUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get ppUnlock;

  /// No description provided for @ppUseRecovery.
  ///
  /// In en, this message translates to:
  /// **'Use my recovery code instead'**
  String get ppUseRecovery;

  /// No description provided for @ppUsePassphrase.
  ///
  /// In en, this message translates to:
  /// **'Use my passphrase instead'**
  String get ppUsePassphrase;

  /// No description provided for @ppRecoveryLabel.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get ppRecoveryLabel;

  /// No description provided for @ppWrongPassphrase.
  ///
  /// In en, this message translates to:
  /// **'That passphrase isn\'t right.'**
  String get ppWrongPassphrase;

  /// No description provided for @ppWrongRecovery.
  ///
  /// In en, this message translates to:
  /// **'That recovery code isn\'t right.'**
  String get ppWrongRecovery;

  /// No description provided for @ppUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked on this phone'**
  String get ppUnlocked;

  /// No description provided for @ppChanged.
  ///
  /// In en, this message translates to:
  /// **'Passphrase changed'**
  String get ppChanged;

  /// No description provided for @ppTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'Protection is on'**
  String get ppTurnedOn;

  /// No description provided for @ppTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Protection turned off'**
  String get ppTurnedOff;

  /// No description provided for @encIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data is now encrypted'**
  String get encIntroTitle;

  /// No description provided for @encIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Everything on this phone is stored encrypted, and your backups and synced data are encrypted before they leave it. You don\'t need to do anything.'**
  String get encIntroBody;

  /// No description provided for @encIntroPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Want an extra lock? Set a passphrase and only you can open your synced data and backups — not even we can. It\'s optional, and if you lose both the passphrase and its recovery code, that data can\'t be recovered.'**
  String get encIntroPassphrase;

  /// No description provided for @encIntroSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set a passphrase'**
  String get encIntroSetUp;

  /// No description provided for @encIntroNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get encIntroNotNow;

  /// No description provided for @voiceFabSettingSub.
  ///
  /// In en, this message translates to:
  /// **'A mic that floats over Today, for saying a transaction'**
  String get voiceFabSettingSub;

  /// No description provided for @voiceFabAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a mic to your Today screen?'**
  String get voiceFabAskTitle;

  /// No description provided for @voiceFabAskBody.
  ///
  /// In en, this message translates to:
  /// **'Tap it and say what you spent, like \"lunch 250 and a rickshaw 60\". You check everything before it\'s saved. Drag it anywhere you like.'**
  String get voiceFabAskBody;

  /// No description provided for @voiceFabAskYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, add the mic'**
  String get voiceFabAskYes;

  /// No description provided for @voiceFabAskNo.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get voiceFabAskNo;

  /// No description provided for @voiceFabAskLater.
  ///
  /// In en, this message translates to:
  /// **'You can turn it on or off any time in More.'**
  String get voiceFabAskLater;

  /// No description provided for @voiceFabHideTitle.
  ///
  /// In en, this message translates to:
  /// **'Hide the floating mic?'**
  String get voiceFabHideTitle;

  /// No description provided for @voiceFabHideBody.
  ///
  /// In en, this message translates to:
  /// **'The mic at the top of Today stays. You can bring this one back in More.'**
  String get voiceFabHideBody;

  /// No description provided for @voiceFabHide.
  ///
  /// In en, this message translates to:
  /// **'Hide it'**
  String get voiceFabHide;

  /// No description provided for @voiceReady.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{NOTHING READY} =1{1 READY TO SAVE} other{{count} READY TO SAVE}}'**
  String voiceReady(int count);

  /// No description provided for @voiceSaveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing selected} =1{Save 1} other{Save {count}}}'**
  String voiceSaveCount(int count);

  /// No description provided for @voiceSaved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Saved 1 transaction} other{Saved {count} transactions}}'**
  String voiceSaved(int count);

  /// Passphrase settings opened with no connection to the server.
  ///
  /// In en, this message translates to:
  /// **'Passphrase settings need an internet connection. Connect to a network and open this again.'**
  String get ppNeedsConnection;

  /// Shown once when the phone goes offline: the app keeps working and syncs later.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Everything you add is saved on this phone and syncs when you\'re back online.'**
  String get offlineToast;

  /// Title of the sheet asking for the passphrase to open a protected backup.
  ///
  /// In en, this message translates to:
  /// **'Unlock this backup'**
  String get backupLockedTitle;

  /// Explains that a protected backup opens with its passphrase or recovery code, without needing the server.
  ///
  /// In en, this message translates to:
  /// **'This backup is protected with a passphrase. Enter it, or your recovery code, to open it. This works without an internet connection.'**
  String get backupLockedBody;

  /// Contact support: snackbar when the message is empty.
  ///
  /// In en, this message translates to:
  /// **'Please describe your issue first'**
  String get settingsSupportDescribeFirst;

  /// Contact support: snackbar after the message was sent.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your message has been sent.'**
  String get settingsSupportSent;

  /// Contact support: snackbar when sending failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send right now. Please try again or email us directly.'**
  String get settingsSupportSendFailed;

  /// Contact support: hint in the subject field.
  ///
  /// In en, this message translates to:
  /// **'What\'s this about?'**
  String get settingsSupportSubjectHint;

  /// Contact support: hint in the message field.
  ///
  /// In en, this message translates to:
  /// **'Describe your question, issue, or feedback…'**
  String get settingsSupportMessageHint;

  /// Contact support: text under the "Get in touch" heading.
  ///
  /// In en, this message translates to:
  /// **'Questions, bugs, or feedback — send it over and we\'ll get back to you.'**
  String get settingsSupportHeroBody;

  /// Contact support: tip bullet under "What to include".
  ///
  /// In en, this message translates to:
  /// **'A clear description of your issue'**
  String get settingsSupportTipDescription;

  /// Contact support: tip bullet under "What to include".
  ///
  /// In en, this message translates to:
  /// **'Steps to reproduce (if it\'s a bug)'**
  String get settingsSupportTipSteps;

  /// Contact support: tip bullet under "What to include".
  ///
  /// In en, this message translates to:
  /// **'Your device model and Android version'**
  String get settingsSupportTipDevice;

  /// Contact support: button to email support instead; {email} is the address.
  ///
  /// In en, this message translates to:
  /// **'Prefer email? {email}'**
  String settingsSupportPreferEmail(String email);

  /// Contact support: snackbar when the support email was copied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get settingsSupportEmailCopied;

  /// About screen: tagline under the app name.
  ///
  /// In en, this message translates to:
  /// **'Your Personal Finance Companion'**
  String get settingsAboutTagline;

  /// About/licenses page: app version line.
  ///
  /// In en, this message translates to:
  /// **'Version: {version}'**
  String settingsAboutVersion(String version);

  /// About/licenses page: short app description (two lines).
  ///
  /// In en, this message translates to:
  /// **'A personal finance app with a focus\non privacy and beautiful UI/UX.'**
  String get settingsAboutDescription;

  /// Exchange rates: base currency header; {currency} is a code like USD.
  ///
  /// In en, this message translates to:
  /// **'Base Currency: {currency}'**
  String settingsBaseCurrencyLabel(String currency);

  /// Exchange rates: when rates were fetched; {when} is e.g. "5 minutes ago".
  ///
  /// In en, this message translates to:
  /// **'Last updated: {when}'**
  String settingsRatesLastUpdated(String when);

  /// Exchange rates: edit dialog title, e.g. "Edit Rate: USD → EUR".
  ///
  /// In en, this message translates to:
  /// **'Edit Rate: {base} → {target}'**
  String settingsEditRateTitle(String base, String target);

  /// Exchange rates: the fetched rate shown in the edit dialog.
  ///
  /// In en, this message translates to:
  /// **'Current API rate: {rate}'**
  String settingsCurrentApiRate(String rate);

  /// Relative time, minutes.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes ago'**
  String settingsMinutesAgo(int count);

  /// Relative time, hours.
  ///
  /// In en, this message translates to:
  /// **'{count} hours ago'**
  String settingsHoursAgo(int count);

  /// Relative time, days.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String settingsDaysAgo(int count);

  /// Export screen: section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'DATE RANGE'**
  String get settingsExportSectionDateRange;

  /// Export screen: section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'FORMAT'**
  String get settingsExportSectionFormat;

  /// Export screen: section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'INCLUDE'**
  String get settingsExportSectionInclude;

  /// Export screen: date range covering all data.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get settingsExportAllTime;

  /// Export screen: quick date range chip.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get settingsExportThisMonth;

  /// Export screen: quick date range chip.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get settingsExportLastMonth;

  /// Export screen: quick date range chip.
  ///
  /// In en, this message translates to:
  /// **'Last 3 Months'**
  String get settingsExportLast3Months;

  /// Export screen: quick date range chip.
  ///
  /// In en, this message translates to:
  /// **'This Year'**
  String get settingsExportThisYear;

  /// Export screen: dialog explaining the PDF report is Premium.
  ///
  /// In en, this message translates to:
  /// **'CSV export is free — your data is always yours. The formatted PDF report, with summaries and category & wallet breakdowns, is a Premium feature.'**
  String get settingsExportPdfPremiumBody;

  /// Export screen: main button; {format} is CSV or PDF.
  ///
  /// In en, this message translates to:
  /// **'Export {format}'**
  String settingsExportButton(String format);

  /// Export screen: snackbar when export failed; {error} is the technical error.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String settingsExportFailed(String error);

  /// Share sheet subject for a CSV export.
  ///
  /// In en, this message translates to:
  /// **'The Accountant - Export'**
  String get settingsExportShareSubject;

  /// Export screen: snackbar after a CSV export.
  ///
  /// In en, this message translates to:
  /// **'Exported {count} transactions'**
  String settingsExportedCount(int count);

  /// Share sheet subject for a PDF report.
  ///
  /// In en, this message translates to:
  /// **'The Accountant - Financial Report'**
  String get settingsExportPdfShareSubject;

  /// Export screen: snackbar after a PDF export.
  ///
  /// In en, this message translates to:
  /// **'PDF report generated with {count} transactions'**
  String settingsExportPdfGenerated(int count);

  /// Regional settings: number format option, shown in brackets after 1,234.56.
  ///
  /// In en, this message translates to:
  /// **'Comma for thousands'**
  String get settingsNumberFormatCommaThousands;

  /// Regional settings: number format option, shown in brackets after 1.234,56.
  ///
  /// In en, this message translates to:
  /// **'Dot for thousands'**
  String get settingsNumberFormatDotThousands;

  /// Regional settings: number format option, shown in brackets after 1 234,56.
  ///
  /// In en, this message translates to:
  /// **'Space for thousands'**
  String get settingsNumberFormatSpaceThousands;

  /// Regional settings: number format option, shown in brackets after 1234.56.
  ///
  /// In en, this message translates to:
  /// **'No separator'**
  String get settingsNumberFormatNoSeparator;

  /// Auto-lock timeout option.
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get settingsAutoLockImmediately;

  /// Auto-lock timeout option, a number of minutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String settingsAutoLockMinutes(int count);

  /// Auto-lock timeout option.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get settingsAutoLockNever;

  /// Privacy & security: snackbar when the phone has no biometrics.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication not available on this device'**
  String get settingsBiometricUnavailable;

  /// Privacy & security / password dialog: set a password (account has none).
  ///
  /// In en, this message translates to:
  /// **'Set Password'**
  String get settingsSetPassword;

  /// Privacy & security / password dialog: change the password.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get settingsChangePassword;

  /// Privacy & security: subtitle under "Set Password".
  ///
  /// In en, this message translates to:
  /// **'Add password to your account'**
  String get settingsAddPasswordSubtitle;

  /// Snackbar after changing the password.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get settingsPasswordChanged;

  /// Snackbar after setting a password.
  ///
  /// In en, this message translates to:
  /// **'Password set successfully'**
  String get settingsPasswordSet;

  /// Clear cache confirmation text.
  ///
  /// In en, this message translates to:
  /// **'This will clear cached data and force a re-sync on next app launch. Your data will not be deleted.'**
  String get settingsClearCacheBody;

  /// Loading dialog while clearing the cache.
  ///
  /// In en, this message translates to:
  /// **'Clearing cache...'**
  String get settingsClearingCache;

  /// Snackbar after clearing the cache.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared and sync triggered'**
  String get settingsCacheCleared;

  /// Snackbar when clearing the cache failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear cache'**
  String get settingsClearCacheFailed;

  /// Clear all data: first confirmation text.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete ALL your transactions, budgets, wallets, categories, and settings. This action cannot be undone!'**
  String get settingsClearAllDataBody;

  /// Clear all data: second confirmation (type DELETE) text.
  ///
  /// In en, this message translates to:
  /// **'All your financial data will be permanently erased.'**
  String get settingsClearAllDataConfirmBody;

  /// Loading dialog while clearing all data.
  ///
  /// In en, this message translates to:
  /// **'Clearing all data...'**
  String get settingsClearingAllData;

  /// Snackbar after clearing all data.
  ///
  /// In en, this message translates to:
  /// **'All data cleared successfully'**
  String get settingsAllDataCleared;

  /// Snackbar when clearing all data failed; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear data: {error}'**
  String settingsClearDataFailed(String error);

  /// Delete account confirmation text.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be taken to a form to request account deletion. The process takes a few days to complete. Once processed, all data on the server will be permanently deleted.'**
  String get settingsDeleteAccountBody;

  /// Lock screen: biometric check failed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Please try again.'**
  String get settingsLockAuthFailed;

  /// Lock screen: unexpected error during unlock.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get settingsLockError;

  /// Lock screen: button while checking biometrics.
  ///
  /// In en, this message translates to:
  /// **'Authenticating...'**
  String get settingsLockAuthenticating;

  /// Edit profile: snackbar when the name is empty.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get settingsProfileNameEmpty;

  /// Edit profile: snackbar after saving.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get settingsProfileUpdated;

  /// Edit profile: snackbar when saving failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile'**
  String get settingsProfileUpdateFailed;

  /// Edit profile: save button when there are changes.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get settingsProfileSaveChanges;

  /// Edit profile: save button when nothing changed.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get settingsProfileSaved;

  /// Edit profile: snackbar for the photo button.
  ///
  /// In en, this message translates to:
  /// **'Photo upload coming soon'**
  String get settingsProfilePhotoSoon;

  /// Edit profile: section header.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get settingsProfileAccountInformation;

  /// Edit profile: label for the sign-up date.
  ///
  /// In en, this message translates to:
  /// **'Member Since'**
  String get settingsProfileMemberSince;

  /// Edit profile: value when a field is unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get settingsProfileUnknown;

  /// Edit profile: subscription value for free users.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get settingsProfileFree;

  /// Edit profile: label for the account ID.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get settingsProfileUserId;

  /// Edit profile: snackbar after copying the user ID.
  ///
  /// In en, this message translates to:
  /// **'User ID copied'**
  String get settingsProfileUserIdCopied;

  /// Subscription plan name.
  ///
  /// In en, this message translates to:
  /// **'Premium Monthly'**
  String get settingsPremiumMonthly;

  /// Subscription plan name.
  ///
  /// In en, this message translates to:
  /// **'Premium Yearly'**
  String get settingsPremiumYearly;

  /// Subscription plan name.
  ///
  /// In en, this message translates to:
  /// **'Premium Lifetime'**
  String get settingsPremiumLifetime;

  /// Unsaved changes dialog text.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Are you sure you want to leave?'**
  String get settingsUnsavedChangesBody;

  /// Text shared when the user recommends the app; {url} is the Play Store link.
  ///
  /// In en, this message translates to:
  /// **'Check out The Accountant - a beautiful personal finance app!\n\n{url}'**
  String settingsShareAppText(String url);

  /// Share sheet subject when recommending the app.
  ///
  /// In en, this message translates to:
  /// **'The Accountant - Personal Finance App'**
  String get settingsShareAppSubject;

  /// Cloud Sync premium gate description.
  ///
  /// In en, this message translates to:
  /// **'Keep your financial data synchronized across all your devices. Never lose your data again.'**
  String get settingsCloudSyncGateBody;

  /// Sync settings: chip with how many changes were sent.
  ///
  /// In en, this message translates to:
  /// **'Pushed {count}'**
  String settingsSyncPushed(int count);

  /// Sync settings: chip with how many changes were received.
  ///
  /// In en, this message translates to:
  /// **'Pulled {count}'**
  String settingsSyncPulled(int count);

  /// Sync settings: chip with the number of conflicts.
  ///
  /// In en, this message translates to:
  /// **'{count} conflicts'**
  String settingsSyncConflicts(int count);

  /// Sync settings: subtitle under "Sync Now".
  ///
  /// In en, this message translates to:
  /// **'Push and pull all changes'**
  String get settingsSyncNowSubtitle;

  /// Snackbar after a manual sync.
  ///
  /// In en, this message translates to:
  /// **'Sync complete — pushed {pushed}, pulled {pulled}'**
  String settingsSyncComplete(int pushed, int pulled);

  /// Snackbar when some records failed to sync; {details} is an extra explanation sentence.
  ///
  /// In en, this message translates to:
  /// **'Sync incomplete — {count} record(s) could not be saved and will be retried. {details}'**
  String settingsSyncIncomplete(int count, String details);

  /// Snackbar when sync failed; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String settingsSyncFailed(String error);

  /// Sync settings: subtitle under "Restore from cloud".
  ///
  /// In en, this message translates to:
  /// **'Replace this device\'s data with your cloud data'**
  String get settingsRestoreFromCloudSubtitle;

  /// Restore from cloud confirmation text.
  ///
  /// In en, this message translates to:
  /// **'This erases ALL data on this device and replaces it with your cloud data. Any changes on this device that have not synced yet will be lost. This cannot be undone.'**
  String get settingsRestoreFromCloudBody;

  /// Snackbar after restoring from the cloud.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} items from the cloud'**
  String settingsRestoredFromCloud(int count);

  /// Snackbar when a cloud restore was rolled back; {details} is an extra explanation sentence.
  ///
  /// In en, this message translates to:
  /// **'Restore cancelled — your local data was left unchanged. {details}'**
  String settingsRestoreCancelled(String details);

  /// Snackbar when a cloud restore failed; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String settingsRestoreFailed(String error);

  /// Sync settings: info card.
  ///
  /// In en, this message translates to:
  /// **'Your data syncs automatically every 15 minutes and when you open the app. Amounts, names and notes are encrypted on this phone before they sync, so our server cannot read them.'**
  String get settingsSyncInfoBody;

  /// Sync settings: how long the last sync took, in seconds ("s" = seconds).
  ///
  /// In en, this message translates to:
  /// **'Completed in {seconds}s'**
  String settingsSyncCompletedSeconds(int seconds);

  /// Sync settings: how long the last sync took ("m" = minutes, "s" = seconds).
  ///
  /// In en, this message translates to:
  /// **'Completed in {minutes}m {seconds}s'**
  String settingsSyncCompletedMinutes(int minutes, int seconds);

  /// Category matching card title; {name} is a built-in category name.
  ///
  /// In en, this message translates to:
  /// **'Is this your \"{name}\" category?'**
  String settingsReconcileQuestion(String name);

  /// Category matching card: decision saved, waiting for sync.
  ///
  /// In en, this message translates to:
  /// **'Saved. This will be applied the next time you sync.'**
  String get settingsReconcileSavedPending;

  /// Category matching card text; {count} is how many of the user's categories share the name {name}.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your account already has a category called \"{name}\". Tell us whether to use it as the built-in category, or keep it separate. Nothing changes until you choose.} other{Your account already has {count} categories called \"{name}\". Tell us whether to use one of them as the built-in category, or keep it separate. Nothing changes until you choose.}}'**
  String settingsReconcileBody(int count, String name);

  /// Category matching: button when there is one match.
  ///
  /// In en, this message translates to:
  /// **'No — keep mine and add a separate one'**
  String get settingsReconcileKeepMine;

  /// Category matching: button when there are several matches.
  ///
  /// In en, this message translates to:
  /// **'None of these — add a separate one'**
  String get settingsReconcileNoneOfThese;

  /// Category matching: keep-separate confirmation; {count} existing categories named {name}.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your existing \"{name}\" category stays exactly as it is, with all its transactions. A new built-in \"{name}\" will be added alongside.} other{Your existing \"{name}\" categories stay exactly as they are, with all its transactions. A new built-in \"{name}\" will be added alongside.}}'**
  String settingsReconcileKeepSeparateBody(int count, String name);

  /// Category matching: confirm button.
  ///
  /// In en, this message translates to:
  /// **'Keep separate'**
  String get settingsReconcileKeepSeparate;

  /// Category matching: how many transactions a category has.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No transactions} =1{1 transaction} other{{count} transactions}}'**
  String settingsReconcileTransactionCount(int count);

  /// Category matching: confirm title; {name} is the user's category.
  ///
  /// In en, this message translates to:
  /// **'Use \"{name}\"?'**
  String settingsReconcileUseTitle(String name);

  /// Category matching: confirm text; {count} transactions, {name} is the built-in category.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{It becomes the built-in \"{name}\" category and keeps everything filed under it, along with its subcategories. Nothing is deleted.} other{It becomes the built-in \"{name}\" category and keeps all {count} of its transactions, along with its subcategories. Nothing is deleted.}}'**
  String settingsReconcileUseBody(int count, String name);

  /// Category matching: confirm button.
  ///
  /// In en, this message translates to:
  /// **'Use this one'**
  String get settingsReconcileUseThisOne;

  /// Category matching: pending decision to use a category.
  ///
  /// In en, this message translates to:
  /// **'Will use \"{name}\".'**
  String settingsReconcileWillUse(String name);

  /// Category matching: pending decision to add a separate category.
  ///
  /// In en, this message translates to:
  /// **'Will add a separate \"{name}\".'**
  String settingsReconcileWillAdd(String name);

  /// Change password dialog: subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password and choose a new one'**
  String get settingsChangePasswordSubtitle;

  /// Set password dialog: subtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a password to your account for additional security'**
  String get settingsSetPasswordSubtitle;

  /// Password dialog: validation error.
  ///
  /// In en, this message translates to:
  /// **'Please enter your current password'**
  String get settingsEnterCurrentPassword;

  /// Password dialog: validation error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a new password'**
  String get settingsEnterNewPassword;

  /// Password validation error.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get settingsPasswordMinLength;

  /// Password dialog: validation error.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get settingsConfirmYourPassword;

  /// Password validation error.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get settingsPasswordsDoNotMatch;

  /// Loading dialog default text.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get settingsPleaseWait;

  /// Destructive confirm dialog: field label; {word} is the word to type (e.g. DELETE), keep the quotes.
  ///
  /// In en, this message translates to:
  /// **'Type \"{word}\" to confirm'**
  String settingsTypeToConfirm(String word);

  /// Notifications: budget warning threshold value, e.g. "80% of budget".
  ///
  /// In en, this message translates to:
  /// **'{percent}% of budget'**
  String settingsPercentOfBudget(int percent);

  /// Sign-in error when rate limited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a minute and try again.'**
  String get authTooManyAttempts;

  /// Sign-in error when the server fails.
  ///
  /// In en, this message translates to:
  /// **'We could not reach our servers. This is on our side — please try again in a few minutes.'**
  String get authServerDown;

  /// Auth error at startup.
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize authentication'**
  String get authInitFailed;

  /// Generic sign-in error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during sign in'**
  String get authSignInError;

  /// Generic sign-up error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during sign up'**
  String get authSignUpError;

  /// Google sign-in did not complete.
  ///
  /// In en, this message translates to:
  /// **'Google Sign-In was cancelled or failed'**
  String get authGoogleCancelled;

  /// Sign-in error: could not get a sign-in token.
  ///
  /// In en, this message translates to:
  /// **'Failed to get Firebase ID token'**
  String get authFirebaseTokenFailed;

  /// Generic Google sign-in error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during Google sign in'**
  String get authGoogleSignInError;

  /// Sign-in error: email already used with another sign-in method.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with the same email address but different sign-in credentials.'**
  String get authAccountExistsDifferentCredential;

  /// Sign-in error: bad or expired credential.
  ///
  /// In en, this message translates to:
  /// **'The supplied auth credential is malformed or has expired.'**
  String get authInvalidCredential;

  /// Sign-in error.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in is disabled.'**
  String get authGoogleDisabled;

  /// Sign-in error: account disabled.
  ///
  /// In en, this message translates to:
  /// **'The user account has been disabled.'**
  String get authUserDisabled;

  /// Generic Apple sign-in error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during Apple sign in'**
  String get authAppleSignInError;

  /// Sign-in error.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in is disabled.'**
  String get authAppleDisabled;

  /// Account linking error: nothing to link.
  ///
  /// In en, this message translates to:
  /// **'No pending account to link'**
  String get authNoPendingLink;

  /// Account linking error.
  ///
  /// In en, this message translates to:
  /// **'Failed to link account'**
  String get authLinkFailed;

  /// Account linking error: wrong password.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please try again.'**
  String get authIncorrectPassword;

  /// Sign-out error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during sign out'**
  String get authSignOutError;

  /// Account linking screen: subtitle.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Enter your password to link your Google account.'**
  String get authLinkSubtitle;

  /// Password field hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authEnterYourPasswordHint;

  /// Validation error: password empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get authEnterYourPassword;

  /// Account linking screen: info box.
  ///
  /// In en, this message translates to:
  /// **'After linking, you can use either email/password or Google to sign in.'**
  String get authLinkInfo;

  /// Validation error: email empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get authEnterYourEmail;

  /// Validation error: bad email.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get authEnterValidEmail;

  /// Validation error: password too short.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get authPasswordMin6;

  /// Sign-in screen: text before the "Sign Up" link (keep the trailing space).
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get authNoAccountPrompt;

  /// Forgot password screen title.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get authForgotPasswordTitle;

  /// Forgot password screen title after the code was sent.
  ///
  /// In en, this message translates to:
  /// **'Check Your Email'**
  String get authCheckYourEmail;

  /// Forgot password screen subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a code to reset your password.'**
  String get authForgotPasswordSubtitle;

  /// Forgot password: subtitle after sending the code; {email} is the address.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email}. Enter it below with your new password.'**
  String authCodeSentSubtitle(String email);

  /// Email field hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get authEnterYourEmailHint;

  /// Reset code field hint.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get authSixDigitCodeHint;

  /// Validation error: reset code empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter the code'**
  String get authEnterTheCode;

  /// Validation error: reset code wrong length.
  ///
  /// In en, this message translates to:
  /// **'The code is 6 digits'**
  String get authCodeIsSixDigits;

  /// New password field hint.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get authCreateNewPasswordHint;

  /// Confirm new password field hint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your new password'**
  String get authReenterNewPasswordHint;

  /// Name field hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get authEnterYourNameHint;

  /// Validation error: name empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get authEnterFullName;

  /// Validation error: name too short.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get authNameMin2;

  /// Password field hint on sign-up.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get authCreatePasswordHint;

  /// Validation error: weak password.
  ///
  /// In en, this message translates to:
  /// **'Must contain uppercase, lowercase, and number'**
  String get authPasswordComplexity;

  /// Confirm password field hint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get authReenterPasswordHint;

  /// Password strength label.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get authStrengthWeak;

  /// Password strength label.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get authStrengthFair;

  /// Password strength label.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get authStrengthGood;

  /// Password strength label.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get authStrengthStrong;

  /// Sign-up terms checkbox; {terms} becomes "Terms of Service" and {privacy} "Privacy Policy" (highlighted). Put them where your language needs them.
  ///
  /// In en, this message translates to:
  /// **'I agree to the {terms} and {privacy}'**
  String authAgreeToTerms(String terms, String privacy);

  /// Profile: name shown when the user has none.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get authDefaultUserName;

  /// Profile: sign-up month; {date} is e.g. "March 2025".
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String authMemberSince(String date);

  /// Validation error: required field empty.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get authFieldRequired;

  /// Snackbar when sign-out failed; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Failed to sign out: {error}'**
  String authSignOutFailed(String error);

  /// Snackbar when picking a photo failed; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image: {error}'**
  String authPickImageFailed(String error);

  /// Snackbar when saving the profile failed; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile: {error}'**
  String authUpdateProfileFailed(String error);

  /// Paywall badge on the yearly plan.
  ///
  /// In en, this message translates to:
  /// **'Save ~44%'**
  String get premiumSaveAbout44;

  /// Paywall badge on the lifetime plan.
  ///
  /// In en, this message translates to:
  /// **'Best Value'**
  String get premiumBestValue;

  /// Purchase error: the store is not available.
  ///
  /// In en, this message translates to:
  /// **'IAP not available'**
  String get premiumIapUnavailable;

  /// Purchase error: plan not found in the store.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get premiumProductNotFound;

  /// Purchase error.
  ///
  /// In en, this message translates to:
  /// **'This plan is not available on your account right now'**
  String get premiumPlanUnavailable;

  /// Restore purchases error.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore purchases'**
  String get premiumRestoreFailed;

  /// Purchase error.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed'**
  String get premiumPurchaseFailed;

  /// Purchase error: our server could not verify it.
  ///
  /// In en, this message translates to:
  /// **'Verification failed'**
  String get premiumVerificationFailed;

  /// Free trial length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String premiumPeriodDays(int count);

  /// Free trial length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String premiumPeriodWeeks(int count);

  /// Free trial length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String premiumPeriodMonths(int count);

  /// Free trial length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String premiumPeriodYears(int count);

  /// Upgrade dialog; {items} is a plural noun like "wallets".
  ///
  /// In en, this message translates to:
  /// **'You\'ve used {count} of {limit} free {items}.'**
  String premiumLimitUsed(int count, int limit, String items);

  /// Upgrade dialog; {items} is a plural noun like "wallets".
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium for unlimited {items} and more!'**
  String premiumLimitUpgrade(String items);

  /// Free tier limit message; {items} is a plural noun like "wallets".
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the free tier limit of {limit} {items}. Upgrade to Premium for unlimited {items}.'**
  String premiumFreeLimitMessage(int limit, String items);

  /// Free-limit item name (plural, lower case).
  ///
  /// In en, this message translates to:
  /// **'wallets'**
  String get premiumLimitWallets;

  /// Free-limit item name (plural, lower case).
  ///
  /// In en, this message translates to:
  /// **'custom categories'**
  String get premiumLimitCategories;

  /// Free-limit item name (plural, lower case).
  ///
  /// In en, this message translates to:
  /// **'active budgets'**
  String get premiumLimitBudgets;

  /// Free-limit item name (plural, lower case).
  ///
  /// In en, this message translates to:
  /// **'active objectives'**
  String get premiumLimitObjectives;

  /// Free-limit item name (plural, lower case).
  ///
  /// In en, this message translates to:
  /// **'payment methods'**
  String get premiumLimitPaymentMethods;

  /// Restore error: the chosen file is not JSON.
  ///
  /// In en, this message translates to:
  /// **'This file is not a backup — it could not be read as JSON.'**
  String get backupErrNotJson;

  /// Restore error: the file is not an app backup.
  ///
  /// In en, this message translates to:
  /// **'This file is not a backup from The Accountant.'**
  String get backupErrNotOurs;

  /// Restore error: backup from a newer app version.
  ///
  /// In en, this message translates to:
  /// **'This backup was written by a newer version of the app. Update The Accountant and try again.'**
  String get backupErrNewerVersion;

  /// Restore error: backup too old; {version} and {oldest} are database version numbers.
  ///
  /// In en, this message translates to:
  /// **'This backup is from an older version of the app than this one can read (database {version}, oldest supported {oldest}).'**
  String backupErrTooOld(int version, int oldest);

  /// Restore error.
  ///
  /// In en, this message translates to:
  /// **'This backup has no data in it.'**
  String get backupErrNoData;

  /// Restore error; {section} is an internal table name.
  ///
  /// In en, this message translates to:
  /// **'The \"{section}\" section of this backup is damaged.'**
  String backupErrSectionDamaged(String section);

  /// Restore error.
  ///
  /// In en, this message translates to:
  /// **'This backup is missing the header that says what it is.'**
  String get backupErrNoHeader;

  /// Restore error.
  ///
  /// In en, this message translates to:
  /// **'This backup does not say which database version it was taken from, so it cannot be restored safely.'**
  String get backupErrNoSchemaVersion;

  /// Restore error.
  ///
  /// In en, this message translates to:
  /// **'This backup does not say when it was taken.'**
  String get backupErrNoDate;

  /// Restore error.
  ///
  /// In en, this message translates to:
  /// **'This backup file is damaged.'**
  String get backupErrDamaged;

  /// Restore error: encrypted for another account.
  ///
  /// In en, this message translates to:
  /// **'This backup belongs to a different account, or the file has been changed. Sign in with the account that made it to restore it.'**
  String get backupErrWrongKey;

  /// Restore error.
  ///
  /// In en, this message translates to:
  /// **'This backup cannot be opened with a passphrase.'**
  String get backupErrNoPassphraseLock;

  /// Restore: the backup needs the passphrase or recovery code.
  ///
  /// In en, this message translates to:
  /// **'This backup is protected with a passphrase. Enter it, or the recovery code, to restore it.'**
  String get backupErrNeedsSecret;

  /// Restore error: wrong passphrase or recovery code.
  ///
  /// In en, this message translates to:
  /// **'That passphrase or recovery code does not open this backup.'**
  String get backupErrWrongSecret;

  /// Restore error; {version} and {supported} are database version numbers.
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of the app (database {version}, this build reads up to {supported}). Update The Accountant and try again.'**
  String backupErrNewerSchema(int version, int supported);

  /// Google Drive error; {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'Google Drive could not be reached: {error}'**
  String backupDriveUnreachable(String error);

  /// Google Drive error: access not granted.
  ///
  /// In en, this message translates to:
  /// **'The Accountant is not allowed to use Google Drive yet.'**
  String get backupDriveNotAllowed;

  /// Google Drive error.
  ///
  /// In en, this message translates to:
  /// **'Google Drive would not make a folder to keep backups in.'**
  String get backupDriveNoFolder;

  /// Google Drive error.
  ///
  /// In en, this message translates to:
  /// **'Google Drive accepted the backup but did not say where it put it.'**
  String get backupDriveNoFileId;

  /// Google Drive error.
  ///
  /// In en, this message translates to:
  /// **'Google Drive is taking too long to answer. Try again later.'**
  String get backupDriveTimeout;

  /// Google Drive error.
  ///
  /// In en, this message translates to:
  /// **'No connection to Google Drive. Try again once you are online.'**
  String get backupDriveOffline;

  /// Google Drive error: access refused.
  ///
  /// In en, this message translates to:
  /// **'Google Drive turned the request down. Grant access again and retry.'**
  String get backupDriveDenied;

  /// Google Drive error.
  ///
  /// In en, this message translates to:
  /// **'That backup is no longer in Google Drive.'**
  String get backupDriveFileGone;

  /// Google Drive error; {status} is an HTTP code, {reason} an explanation sentence.
  ///
  /// In en, this message translates to:
  /// **'Google Drive answered {status}. {reason}'**
  String backupDriveHttpError(int status, String reason);

  /// Fallback reason after a Google Drive error.
  ///
  /// In en, this message translates to:
  /// **'Try again in a moment.'**
  String get backupDriveTryAgainSoon;

  /// Backup error; {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be taken: {error}'**
  String backupTakeFailed(String error);

  /// Drive backup list: why a file cannot be restored.
  ///
  /// In en, this message translates to:
  /// **'Written by a newer version of the app.'**
  String get backupUnrestorableNewer;

  /// Drive backup list: why a file cannot be restored.
  ///
  /// In en, this message translates to:
  /// **'Older than this version of the app can read.'**
  String get backupUnrestorableOlder;

  /// Encryption key error.
  ///
  /// In en, this message translates to:
  /// **'The server sent an unusable encryption key. Try again later.'**
  String get backupKeyUnusable;

  /// Backup error when signed out.
  ///
  /// In en, this message translates to:
  /// **'Sign in to make or restore a backup — backups are encrypted with your account.'**
  String get backupKeyNeedsSignIn;

  /// Backup error: the key has never been fetched.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet once so your data can be encrypted, then try again.'**
  String get backupKeyNeedsInternet;

  /// Error: data is passphrase-locked on this device.
  ///
  /// In en, this message translates to:
  /// **'Your data is protected with a passphrase. Unlock it on this device first.'**
  String get backupKeyLocked;

  /// Automatic backup frequency option.
  ///
  /// In en, this message translates to:
  /// **'Only when I ask'**
  String get backupFrequencyManual;

  /// Automatic backup frequency option.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get backupFrequencyDaily;

  /// Automatic backup frequency option.
  ///
  /// In en, this message translates to:
  /// **'Every week'**
  String get backupFrequencyWeekly;

  /// Automatic backup frequency option.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get backupFrequencyMonthly;

  /// Backup screen intro card.
  ///
  /// In en, this message translates to:
  /// **'A backup is a single file holding everything on this device — every transaction, account, budget and goal. Keep one somewhere safe and nothing here is ever lost for good.'**
  String get backupIntro;

  /// Backup screen section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'ON THIS DEVICE'**
  String get backupSectionOnDevice;

  /// Backup screen section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'GOOGLE DRIVE'**
  String get backupSectionGoogleDrive;

  /// Backup screen section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'BACKUPS IN DRIVE'**
  String get backupSectionInDrive;

  /// Snackbar after saving a backup file.
  ///
  /// In en, this message translates to:
  /// **'Backed up {count} records.'**
  String backupBackedUpCount(int count);

  /// System save dialog title.
  ///
  /// In en, this message translates to:
  /// **'Save backup'**
  String get backupSaveDialogTitle;

  /// System file picker title.
  ///
  /// In en, this message translates to:
  /// **'Choose a backup file'**
  String get backupChooseFileTitle;

  /// Restore error; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'That file could not be read: {error}'**
  String backupFileUnreadable(String error);

  /// Restore confirmation: when the backup was taken.
  ///
  /// In en, this message translates to:
  /// **'Taken {date}.'**
  String backupTakenOn(String date);

  /// Restore confirmation: when and on which phone the backup was taken.
  ///
  /// In en, this message translates to:
  /// **'Taken {date} on {device}.'**
  String backupTakenOnDevice(String date, String device);

  /// Restore confirmation: whose account the backup is from.
  ///
  /// In en, this message translates to:
  /// **'It belonged to {email}.'**
  String backupBelongedTo(String email);

  /// Restore confirmation warning.
  ///
  /// In en, this message translates to:
  /// **'That is not the account signed in here. Restoring will put someone else\'s records on this device.'**
  String get backupDifferentAccountWarning;

  /// Restore confirmation warning.
  ///
  /// In en, this message translates to:
  /// **'Everything currently on this device is erased and replaced. Anything that has not synced yet is lost. This cannot be undone.'**
  String get backupRestoreEraseWarning;

  /// Snackbar after a restore.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} records.'**
  String backupRestoredCount(int count);

  /// Snackbar after a partial restore.
  ///
  /// In en, this message translates to:
  /// **'Restored {count} records. Some of the file did not fit this version and was left out.'**
  String backupRestoredPartial(int count);

  /// Restore error; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Nothing was changed — the restore failed: {error}'**
  String backupRestoreFailed(String error);

  /// Subtitle under "Connect Google Drive".
  ///
  /// In en, this message translates to:
  /// **'Backups go in a private folder only this app can open. Your other files are never read.'**
  String get backupConnectDriveSubtitle;

  /// Backup screen: Drive is connected (title).
  ///
  /// In en, this message translates to:
  /// **'Google Drive connected'**
  String get backupDriveConnectedTitle;

  /// Backup screen: where backups will go; {folder} is a folder name.
  ///
  /// In en, this message translates to:
  /// **'Backups from this device will go to a folder called \"{folder}\" in your Drive.'**
  String backupDriveFolderFirst(String folder);

  /// Backup screen: where backups go; {folder} is a folder name.
  ///
  /// In en, this message translates to:
  /// **'Backups go to \"{folder}\" in your Drive.'**
  String backupDriveFolder(String folder);

  /// Subtitle under "Back up now".
  ///
  /// In en, this message translates to:
  /// **'No backup has gone up from this device yet'**
  String get backupNoneYet;

  /// Subtitle under "Back up now"; {date} is a date.
  ///
  /// In en, this message translates to:
  /// **'Last backed up {date}'**
  String backupLastBackedUp(String date);

  /// How many Drive backups are kept.
  ///
  /// In en, this message translates to:
  /// **'{count} backups — older ones are removed after a new one lands'**
  String backupKeepSubtitle(int count);

  /// Subtitle under "Disconnect Google Drive".
  ///
  /// In en, this message translates to:
  /// **'Stops automatic backups. Nothing already saved is deleted.'**
  String get backupDisconnectSubtitle;

  /// Error listing Drive backups; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Could not list your backups: {error}'**
  String backupListFailed(String error);

  /// Snackbar.
  ///
  /// In en, this message translates to:
  /// **'Google Drive access was not granted.'**
  String get backupDriveNotGranted;

  /// Snackbar.
  ///
  /// In en, this message translates to:
  /// **'Google Drive connected.'**
  String get backupDriveConnected;

  /// Snackbar; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Google Drive could not be connected: {error}'**
  String backupDriveConnectFailed(String error);

  /// Disconnect Drive confirmation.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups stop. The backups already in Drive stay where they are, and you can reconnect at any time.'**
  String get backupDisconnectBody;

  /// Snackbar; {name} is the file name.
  ///
  /// In en, this message translates to:
  /// **'Saved {name} to Google Drive.'**
  String backupSavedToDrive(String name);

  /// Snackbar; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'That backup could not be saved: {error}'**
  String backupCopyFailed(String error);

  /// Delete Drive backup confirmation.
  ///
  /// In en, this message translates to:
  /// **'It is removed from Google Drive for good.'**
  String get backupDeleteBody;

  /// Tooltip on the refresh button.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get backupRefresh;

  /// Error when the stored passphrase settings are unsafe or damaged (technical).
  ///
  /// In en, this message translates to:
  /// **'Unacceptable key-derivation parameters.'**
  String get ppErrKdfParams;

  /// Error when the stored passphrase settings are unknown (technical).
  ///
  /// In en, this message translates to:
  /// **'Unknown key-derivation algorithm.'**
  String get ppErrKdfAlgorithm;

  /// Intro slide 1 title.
  ///
  /// In en, this message translates to:
  /// **'Every account, one balance'**
  String get onboardingIntroAccountsTitle;

  /// Intro slide 1 text.
  ///
  /// In en, this message translates to:
  /// **'Keep cash, cards and savings side by side, and see what you actually have left.'**
  String get onboardingIntroAccountsBody;

  /// Intro slide 2 title.
  ///
  /// In en, this message translates to:
  /// **'Budgets that tell you early'**
  String get onboardingIntroBudgetsTitle;

  /// Intro slide 2 text.
  ///
  /// In en, this message translates to:
  /// **'Set a limit per category. The app watches the total and warns you before you pass it, not after.'**
  String get onboardingIntroBudgetsBody;

  /// Intro slide 3 title.
  ///
  /// In en, this message translates to:
  /// **'Ask about your own spending'**
  String get onboardingIntroAskTitle;

  /// Intro slide 3 text.
  ///
  /// In en, this message translates to:
  /// **'Scan a receipt, or ask where the money went last month, and get an answer drawn from your records.'**
  String get onboardingIntroAskBody;

  /// Intro slide 4 title.
  ///
  /// In en, this message translates to:
  /// **'Make it look like yours'**
  String get onboardingIntroThemeTitle;

  /// Intro slide 4 text.
  ///
  /// In en, this message translates to:
  /// **'Pick a theme now, or change it whenever you like from settings.'**
  String get onboardingIntroThemeBody;

  /// Intro: button on the last slide.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get onboardingCreateYourAccount;

  /// Intro / walkthrough: next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// Onboarding: note under the currency picker.
  ///
  /// In en, this message translates to:
  /// **'This will be used as your primary currency. You can add accounts with different currencies later.'**
  String get onboardingCurrencyInfo;

  /// Onboarding: account type chip.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get onboardingTypeCash;

  /// Onboarding: account type chip.
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get onboardingTypeBank;

  /// Onboarding: account type chip.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get onboardingTypeCard;

  /// Onboarding: account type chip.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get onboardingTypeDeposit;

  /// Onboarding: account type chip.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get onboardingTypeInvestment;

  /// Onboarding: account type chip.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get onboardingTypeAsset;

  /// Onboarding: credit card billing day option.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String onboardingDayN(int day);

  /// Onboarding: final step title.
  ///
  /// In en, this message translates to:
  /// **'You\'re All Set!'**
  String get onboardingAllSet;

  /// Onboarding error; {error} is technical.
  ///
  /// In en, this message translates to:
  /// **'Failed to complete onboarding: {error}'**
  String onboardingCompleteFailed(String error);

  /// Onboarding error.
  ///
  /// In en, this message translates to:
  /// **'Failed to skip onboarding'**
  String get onboardingSkipFailed;

  /// Startup recovery: confirm continuing offline.
  ///
  /// In en, this message translates to:
  /// **'Your data stays exactly where it is — nothing on this device or in the cloud will be deleted.\n\nBut if the account does have data saved, anything you add now will sit alongside it once you restore — you may end up with duplicates to tidy up.'**
  String get startupOfflineConfirmBody;

  /// Startup recovery title when the cloud data needs a subscription.
  ///
  /// In en, this message translates to:
  /// **'Your data is waiting in the cloud'**
  String get startupDataInCloudTitle;

  /// Startup recovery title when loading failed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t finish loading your account'**
  String get startupLoadFailedTitle;

  /// Startup recovery: fallback reason.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while checking this account.'**
  String get startupGenericReason;

  /// Startup recovery button.
  ///
  /// In en, this message translates to:
  /// **'Use the app without restoring'**
  String get startupUseWithoutRestoring;

  /// Legal acceptance screen: tab for the terms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get legalTermsTab;

  /// Legal acceptance screen: consent checkbox.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Privacy Policy and Terms & Conditions'**
  String get legalConsent;

  /// Walkthrough: button on the last step.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get walkthroughGotIt;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Getting Started'**
  String get settingsFaqSectionGettingStarted;

  /// Help screen FAQ question (Getting Started).
  ///
  /// In en, this message translates to:
  /// **'How do I add a transaction?'**
  String get settingsFaq01Question;

  /// Help screen FAQ answer to: How do I add a transaction?
  ///
  /// In en, this message translates to:
  /// **'Tap the + button at the bottom of the home screen. Fill in the amount, select a category, choose a wallet, and optionally add notes. Tap Save to record your transaction.'**
  String get settingsFaq01Answer;

  /// Help screen FAQ question (Getting Started).
  ///
  /// In en, this message translates to:
  /// **'What is the difference between wallets and categories?'**
  String get settingsFaq02Question;

  /// Help screen FAQ answer to: What is the difference between wallets and categories?
  ///
  /// In en, this message translates to:
  /// **'Wallets represent where your money is stored (e.g., Cash, Bank Account, Credit Card). Categories describe what the money was spent on or where it came from (e.g., Food, Salary, Entertainment).'**
  String get settingsFaq02Answer;

  /// Help screen FAQ question (Getting Started).
  ///
  /// In en, this message translates to:
  /// **'How do I customize my date and number format?'**
  String get settingsFaq03Question;

  /// Help screen FAQ answer to: How do I customize my date and number format?
  ///
  /// In en, this message translates to:
  /// **'Go to Settings > Regional Settings. You can change your default currency, date format (e.g., DD/MM/YYYY or MM/DD/YYYY), and number format (e.g., 1,234.56 or 1.234,56). A live preview shows how your settings will look.'**
  String get settingsFaq03Answer;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get settingsFaqSectionTransactions;

  /// Help screen FAQ question (Transactions).
  ///
  /// In en, this message translates to:
  /// **'Can I track recurring transactions?'**
  String get settingsFaq04Question;

  /// Help screen FAQ answer to: Can I track recurring transactions?
  ///
  /// In en, this message translates to:
  /// **'Yes! When adding a transaction, enable the \"Recurring\" option. You can set it to repeat daily, weekly, monthly, or yearly. The app will automatically create these transactions for you.'**
  String get settingsFaq04Answer;

  /// Help screen FAQ question (Transactions).
  ///
  /// In en, this message translates to:
  /// **'How do I transfer money between wallets?'**
  String get settingsFaq05Question;

  /// Help screen FAQ answer to: How do I transfer money between wallets?
  ///
  /// In en, this message translates to:
  /// **'When adding a transaction, select \"Transfer\" as the type. Choose the source wallet, destination wallet, and enter the amount. The app will automatically deduct from one and add to the other.'**
  String get settingsFaq05Answer;

  /// Help screen FAQ question (Transactions).
  ///
  /// In en, this message translates to:
  /// **'What are upcoming transactions?'**
  String get settingsFaq06Question;

  /// Help screen FAQ answer to: What are upcoming transactions?
  ///
  /// In en, this message translates to:
  /// **'Upcoming transactions are future expenses or income you expect but haven\'t paid yet. They won\'t affect your wallet balance until you mark them as paid. You can find overdue and upcoming items in the transactions section.'**
  String get settingsFaq06Answer;

  /// Help screen FAQ question (Transactions).
  ///
  /// In en, this message translates to:
  /// **'How do I track subscriptions?'**
  String get settingsFaq07Question;

  /// Help screen FAQ answer to: How do I track subscriptions?
  ///
  /// In en, this message translates to:
  /// **'When adding a transaction, set the special type to Subscription. This marks it as a recurring service payment. You can view all your subscriptions in one place and track your monthly subscription spending.'**
  String get settingsFaq07Answer;

  /// Help screen FAQ question (Transactions).
  ///
  /// In en, this message translates to:
  /// **'How does credit and debt tracking work?'**
  String get settingsFaq08Question;

  /// Help screen FAQ answer to: How does credit and debt tracking work?
  ///
  /// In en, this message translates to:
  /// **'Use Credit to track money you\'ve lent to someone, and Debt to track money you\'ve borrowed. Each entry tracks the amount, who owes whom, and payment progress. You can record partial payments and mark debts as settled when fully repaid.'**
  String get settingsFaq08Answer;

  /// Help screen FAQ question (Transactions).
  ///
  /// In en, this message translates to:
  /// **'Can I add notes or receipts to transactions?'**
  String get settingsFaq09Question;

  /// Help screen FAQ answer to: Can I add notes or receipts to transactions?
  ///
  /// In en, this message translates to:
  /// **'Yes! When adding or editing a transaction, you can type notes in the notes field. Premium users can also scan receipts using the AI-powered receipt scanner, which automatically extracts the amount and merchant details.'**
  String get settingsFaq09Answer;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Wallets & Currencies'**
  String get settingsFaqSectionWalletsCurrencies;

  /// Help screen FAQ question (Wallets & Currencies).
  ///
  /// In en, this message translates to:
  /// **'How do I manage multiple wallet accounts?'**
  String get settingsFaq10Question;

  /// Help screen FAQ answer to: How do I manage multiple wallet accounts?
  ///
  /// In en, this message translates to:
  /// **'The app supports four account types: Cash, Bank Account, Credit Card, and Subscription. To add a new account, go to \'Your Accounts\' on the dashboard and tap \'Add Account\'. Each account can have its own name, icon, color, and currency. Your first account is automatically set as the default. Credit card accounts also let you set a credit limit and billing cycle day so you can track available credit.'**
  String get settingsFaq10Answer;

  /// Help screen FAQ question (Wallets & Currencies).
  ///
  /// In en, this message translates to:
  /// **'Can I use multiple currencies?'**
  String get settingsFaq11Question;

  /// Help screen FAQ answer to: Can I use multiple currencies?
  ///
  /// In en, this message translates to:
  /// **'Yes! Each wallet can have its own currency. The app supports automatic currency conversion using live exchange rates. You can also set custom exchange rates in Settings > Regional Settings.'**
  String get settingsFaq11Answer;

  /// Help screen FAQ question (Wallets & Currencies).
  ///
  /// In en, this message translates to:
  /// **'How does currency conversion work?'**
  String get settingsFaq12Question;

  /// Help screen FAQ answer to: How does currency conversion work?
  ///
  /// In en, this message translates to:
  /// **'Each wallet can have a different currency, and the app automatically converts amounts using live exchange rates updated every few hours. You can also set custom exchange rates for any currency pair in Settings > Regional Settings. The app supports over 150 currencies with automatic rate fetching.'**
  String get settingsFaq12Answer;

  /// Help screen FAQ question (Wallets & Currencies).
  ///
  /// In en, this message translates to:
  /// **'What happens if I delete a category with transactions?'**
  String get settingsFaq13Question;

  /// Help screen FAQ answer to: What happens if I delete a category with transactions?
  ///
  /// In en, this message translates to:
  /// **'Those transactions will be moved to \"Uncategorized\". You can then reassign them to a different category or leave them uncategorized.'**
  String get settingsFaq13Answer;

  /// Help screen FAQ question (Wallets & Currencies).
  ///
  /// In en, this message translates to:
  /// **'What are subcategories and how do I use them?'**
  String get settingsFaq14Question;

  /// Help screen FAQ answer to: What are subcategories and how do I use them?
  ///
  /// In en, this message translates to:
  /// **'You can create subcategories under any main category for more detailed tracking. For example, under \'Food\', you could have \'Groceries\', \'Restaurants\', and \'Coffee\'. Subcategories help you see exactly where your money goes.'**
  String get settingsFaq14Answer;

  /// Help screen FAQ question (Wallets & Currencies).
  ///
  /// In en, this message translates to:
  /// **'What is a balance correction?'**
  String get settingsFaq15Question;

  /// Help screen FAQ answer to: What is a balance correction?
  ///
  /// In en, this message translates to:
  /// **'A balance correction lets you adjust a wallet\'s balance when it doesn\'t match the actual amount. This creates a special transaction that brings your tracked balance in line with reality, without manually adding income or expense entries.'**
  String get settingsFaq15Answer;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Budgets & Goals'**
  String get settingsFaqSectionBudgetsGoals;

  /// Help screen FAQ question (Budgets & Goals).
  ///
  /// In en, this message translates to:
  /// **'How do I set up a budget?'**
  String get settingsFaq16Question;

  /// Help screen FAQ answer to: How do I set up a budget?
  ///
  /// In en, this message translates to:
  /// **'Go to the Budgets tab and tap \"Create Budget\". Choose a name, set your spending limit, select the time period (weekly/monthly), and pick which categories to track. The app will alert you when you approach your limit.'**
  String get settingsFaq16Answer;

  /// Help screen FAQ question (Budgets & Goals).
  ///
  /// In en, this message translates to:
  /// **'What are savings goals?'**
  String get settingsFaq17Question;

  /// Help screen FAQ answer to: What are savings goals?
  ///
  /// In en, this message translates to:
  /// **'Savings goals let you set a target amount you want to save. Create a goal in the Objectives section, set your target, and link transactions to track your progress. The app shows a progress bar and percentage toward your target.'**
  String get settingsFaq17Answer;

  /// Help screen FAQ question (Budgets & Goals).
  ///
  /// In en, this message translates to:
  /// **'How do I track a loan?'**
  String get settingsFaq18Question;

  /// Help screen FAQ answer to: How do I track a loan?
  ///
  /// In en, this message translates to:
  /// **'Create a Loan objective in the Objectives section with the total amount owed. As you make payments, link those transactions to the loan to track your repayment progress. The app shows how much you\'ve paid and what remains.'**
  String get settingsFaq18Answer;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Data & Sync'**
  String get settingsFaqSectionDataSync;

  /// Help screen FAQ question (Data & Sync).
  ///
  /// In en, this message translates to:
  /// **'How does Cloud Sync work?'**
  String get settingsFaq19Question;

  /// Help screen FAQ answer to: How does Cloud Sync work?
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync keeps your data synchronized across devices. Go to Settings > Data Management > Cloud Sync to enable it. Sync runs automatically every 15 minutes and when you open the app. You can also tap \'Sync Now\' for an immediate sync. This is a Premium feature.'**
  String get settingsFaq19Answer;

  /// Help screen FAQ question (Data & Sync).
  ///
  /// In en, this message translates to:
  /// **'How do I export my data?'**
  String get settingsFaq20Question;

  /// Help screen FAQ answer to: How do I export my data?
  ///
  /// In en, this message translates to:
  /// **'Go to Settings > Data Management > Export Data. Choose a date range, select CSV (for spreadsheets) or PDF (for a formatted report), and tap Export. You can include or exclude category and wallet breakdowns. This is a Premium feature.'**
  String get settingsFaq20Answer;

  /// Help screen FAQ question (Data & Sync).
  ///
  /// In en, this message translates to:
  /// **'What happens if I clear my data?'**
  String get settingsFaq21Question;

  /// Help screen FAQ answer to: What happens if I clear my data?
  ///
  /// In en, this message translates to:
  /// **'Go to Settings > Privacy & Security. \'Clear Cache\' removes temporary data and forces a re-sync without deleting your transactions. \'Clear All Data\' permanently deletes everything — you\'ll need to type DELETE to confirm. This action cannot be undone.'**
  String get settingsFaq21Answer;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Premium & AI Features'**
  String get settingsFaqSectionPremiumAiFeatures;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'What features are included in Premium?'**
  String get settingsFaq22Question;

  /// Help screen FAQ answer to: What features are included in Premium?
  ///
  /// In en, this message translates to:
  /// **'Premium unlocks: unlimited AI (the coach, monthly summaries, receipt reading and Describe it) with no ads, Cloud Sync, PDF reports, Premium Themes, and removes limits on wallets, categories, budgets, goals, and payment methods. You also get priority support.'**
  String get settingsFaq22Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'What are the free tier limits?'**
  String get settingsFaq23Question;

  /// Help screen FAQ answer to: What are the free tier limits?
  ///
  /// In en, this message translates to:
  /// **'Free users can create up to 3 wallets, 10 custom categories, 3 active budgets, 2 active goals/loans, and 5 payment methods. Upgrading to Premium removes all these limits.'**
  String get settingsFaq23Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'What can the AI Assistant do?'**
  String get settingsFaq24Question;

  /// Help screen FAQ answer to: What can the AI Assistant do?
  ///
  /// In en, this message translates to:
  /// **'The money coach answers questions about your own money: where it went, whether you are on track with your budgets and goals, which bills are coming, and how to spend less or save more. It sees a summary of your figures (totals, categories, budgets, goals, bills and recent transactions) so its answers use your real numbers, and it suggests follow-up questions after each reply. It gives general guidance, not professional financial advice. Your conversations are saved so you can pick up where you left off, and you can delete them at any time.'**
  String get settingsFaq24Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'How do AI Insights work?'**
  String get settingsFaq25Question;

  /// Help screen FAQ answer to: How do AI Insights work?
  ///
  /// In en, this message translates to:
  /// **'The monthly summary (Stats > Spending Insights) shows this month against last month: what you earned and spent, and how each category moved. Tap Write my summary and the AI picks out what stood out and suggests one thing to try. The numbers are free for everyone; the AI write-up uses one AI request.'**
  String get settingsFaq25Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'What is Smart Categorization?'**
  String get settingsFaq26Question;

  /// Help screen FAQ answer to: What is Smart Categorization?
  ///
  /// In en, this message translates to:
  /// **'When you file a transaction by hand, the app remembers which category that title belongs to and picks it for you next time (you can see and edit these under Naming rules). For something new, tap the sparkle button on the add screen and Describe it: type something like \'lunch 250 yesterday from bKash\' and the AI fills in the amount, date, category and account for you to check.'**
  String get settingsFaq26Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'How does the AI receipt scanner work?'**
  String get settingsFaq27Question;

  /// Help screen FAQ answer to: How does the AI receipt scanner work?
  ///
  /// In en, this message translates to:
  /// **'Take or pick a photo of a receipt. Your phone reads the text on the device and suggests the merchant and total. Tap Read with AI and the AI works out the real total, the date, each item and the right category, even on a messy receipt; only the text is sent, never the photo. You can review and edit before saving. Reading with AI uses one AI request.'**
  String get settingsFaq27Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'How many AI requests do I get, and what are the ads for?'**
  String get settingsFaq28Question;

  /// Help screen FAQ answer to: How many AI requests do I get, and what are the ads for?
  ///
  /// In en, this message translates to:
  /// **'Everyone gets 10 free AI requests a month, and they come back on the 1st. If you want more, you can choose to watch a short ad for one extra request, up to 10 more a month. Ads can also unlock a 24-hour premium theme trial or a PDF export. An ad only ever plays after you tap a button and confirm; there are no banner ads and nothing appears on its own. Premium members get unlimited AI and everything else with no ads at all.'**
  String get settingsFaq28Answer;

  /// Help screen FAQ question (Premium & AI Features).
  ///
  /// In en, this message translates to:
  /// **'How do I manage my Premium purchase?'**
  String get settingsFaq29Question;

  /// Help screen FAQ answer to: How do I manage my Premium purchase?
  ///
  /// In en, this message translates to:
  /// **'Premium purchases are managed through Google Play. Go to your Google Play subscription settings to view or manage your plan. Premium is available as a monthly, yearly, or one-time lifetime purchase.'**
  String get settingsFaq29Answer;

  /// Help screen FAQ section heading.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get settingsFaqSectionPrivacySecurity;

  /// Help screen FAQ question (Privacy & Security).
  ///
  /// In en, this message translates to:
  /// **'How do I set up biometric lock?'**
  String get settingsFaq30Question;

  /// Help screen FAQ answer to: How do I set up biometric lock?
  ///
  /// In en, this message translates to:
  /// **'Go to Settings > Privacy & Security and enable Biometric Lock. Once enabled, you\'ll need your fingerprint or face to open the app. You can also configure an auto-lock timer so the app locks after a period of inactivity.'**
  String get settingsFaq30Answer;

  /// Help screen FAQ question (Privacy & Security).
  ///
  /// In en, this message translates to:
  /// **'Is my financial data secure?'**
  String get settingsFaq31Question;

  /// Help screen FAQ answer to: Is my financial data secure?
  ///
  /// In en, this message translates to:
  /// **'Yes. All your data is stored locally on your device. If you enable Cloud Sync, your data is encrypted during transfer. We never share your financial data with third parties. You can review our Privacy Policy in Settings > About.'**
  String get settingsFaq31Answer;

  /// Error when payment methods cannot be loaded.
  ///
  /// In en, this message translates to:
  /// **'Failed to load payment methods'**
  String get txnLoadPaymentMethodsFailed;

  /// Error when a payment method cannot be added.
  ///
  /// In en, this message translates to:
  /// **'Failed to add payment method'**
  String get txnAddPaymentMethodFailed;

  /// Error when the payment method being edited no longer exists.
  ///
  /// In en, this message translates to:
  /// **'Payment method not found'**
  String get txnPaymentMethodNotFound;

  /// Error when a payment method cannot be updated.
  ///
  /// In en, this message translates to:
  /// **'Failed to update payment method'**
  String get txnUpdatePaymentMethodFailed;

  /// Error when a payment method cannot be deleted.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete payment method'**
  String get txnDeletePaymentMethodFailed;

  /// Error when transactions cannot be loaded; {error} is the technical reason.
  ///
  /// In en, this message translates to:
  /// **'Failed to load transactions: {error}'**
  String txnLoadFailed(String error);

  /// Error when a transaction cannot be saved.
  ///
  /// In en, this message translates to:
  /// **'Failed to add transaction'**
  String get txnAddFailed;

  /// Error when a transaction cannot be saved; {error} is the technical reason.
  ///
  /// In en, this message translates to:
  /// **'Failed to add transaction: {error}'**
  String txnAddFailedWithError(String error);

  /// Error when the transaction no longer exists.
  ///
  /// In en, this message translates to:
  /// **'Transaction not found'**
  String get txnNotFound;

  /// Error when a transaction cannot be updated.
  ///
  /// In en, this message translates to:
  /// **'Failed to update transaction'**
  String get txnUpdateFailed;

  /// Error when a transaction expected to be a transfer is not; {id} is its internal id.
  ///
  /// In en, this message translates to:
  /// **'Transaction {id} is not a transfer'**
  String txnNotATransfer(String id);

  /// Error when a transfer cannot be updated; {error} is the technical reason.
  ///
  /// In en, this message translates to:
  /// **'Failed to update transfer: {error}'**
  String txnUpdateTransferFailed(String error);

  /// Error when a transaction cannot be deleted.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete transaction'**
  String get txnDeleteFailed;

  /// Error when transfers cannot be loaded.
  ///
  /// In en, this message translates to:
  /// **'Failed to load transfers: {error}'**
  String txnLoadTransfersFailed(String error);

  /// Error when a transfer cannot be created.
  ///
  /// In en, this message translates to:
  /// **'Failed to create transfer: {error}'**
  String txnCreateTransferFailed(String error);

  /// Error when a transfer cannot be deleted.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete transfer: {error}'**
  String txnDeleteTransferFailed(String error);

  /// Error when a screen's data cannot be loaded.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data: {error}'**
  String txnLoadDataFailed(String error);

  /// Error when an upcoming payment cannot be marked as paid.
  ///
  /// In en, this message translates to:
  /// **'Failed to mark as paid: {error}'**
  String txnMarkPaidFailed(String error);

  /// Error when a payment cannot be marked as unpaid.
  ///
  /// In en, this message translates to:
  /// **'Failed to mark as unpaid: {error}'**
  String txnMarkUnpaidFailed(String error);

  /// Error when an upcoming transaction cannot be skipped.
  ///
  /// In en, this message translates to:
  /// **'Failed to skip transaction: {error}'**
  String txnSkipFailed(String error);

  /// Title of the repayment row when money lent comes back; {title} is the loan's title.
  ///
  /// In en, this message translates to:
  /// **'Received: {title}'**
  String creditReceivedTitle(String title);

  /// Title of the repayment row when you pay back money you borrowed; {title} is the loan's title.
  ///
  /// In en, this message translates to:
  /// **'Paid: {title}'**
  String creditPaidTitle(String title);

  /// Title of the row that undoes repayments of a loan; {title} is the loan's title.
  ///
  /// In en, this message translates to:
  /// **'Reversed: {title}'**
  String creditReversedTitle(String title);

  /// Error when a loan cannot be marked as settled.
  ///
  /// In en, this message translates to:
  /// **'Failed to mark as settled: {error}'**
  String creditMarkSettledFailed(String error);

  /// Error when a loan repayment amount is zero or less.
  ///
  /// In en, this message translates to:
  /// **'Payment amount must be positive'**
  String get creditPaymentMustBePositive;

  /// Error when a loan repayment cannot be recorded.
  ///
  /// In en, this message translates to:
  /// **'Failed to record payment: {error}'**
  String creditRecordPaymentFailed(String error);

  /// Error when a settled loan cannot be reopened.
  ///
  /// In en, this message translates to:
  /// **'Failed to mark as pending: {error}'**
  String creditMarkPendingFailed(String error);

  /// Amount still owed on a loan, in the payment dialog; {amount} is formatted.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {amount}'**
  String creditRemaining(String amount);

  /// Snackbar after a loan payment; {amount} is formatted.
  ///
  /// In en, this message translates to:
  /// **'Payment of {amount} recorded'**
  String creditPaymentRecorded(String amount);

  /// Snackbar after marking money lent as collected; {title} is the loan.
  ///
  /// In en, this message translates to:
  /// **'Marked as collected from \"{title}\"'**
  String creditMarkedCollected(String title);

  /// Import field: the column holding the description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get importFieldDescription;

  /// Import field: a column saying whether money came in or went out.
  ///
  /// In en, this message translates to:
  /// **'Type (credit/debit)'**
  String get importFieldDirection;

  /// Part of "Still needs …": a missing date column.
  ///
  /// In en, this message translates to:
  /// **'a date column'**
  String get importMissingDate;

  /// Part of "Still needs …": a missing amount column.
  ///
  /// In en, this message translates to:
  /// **'an amount column'**
  String get importMissingAmount;

  /// Name given to a column when the file has no titles.
  ///
  /// In en, this message translates to:
  /// **'Column {index}'**
  String importColumnN(int index);

  /// Problem with an imported line: no date.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get importNoDate;

  /// Problem with an imported line; {date} is the raw text, {format} a date pattern.
  ///
  /// In en, this message translates to:
  /// **'The date \"{date}\" does not match {format}'**
  String importDateMismatch(String date, String format);

  /// Used in place of a date pattern when none is chosen.
  ///
  /// In en, this message translates to:
  /// **'any known format'**
  String get importAnyKnownFormat;

  /// Problem with an imported line: no amount.
  ///
  /// In en, this message translates to:
  /// **'No amount'**
  String get importNoAmount;

  /// Intro on the import screen.
  ///
  /// In en, this message translates to:
  /// **'Export a CSV from your bank and open it here. The columns are worked out for you, and nothing is added until you have seen exactly what it will be.'**
  String get importIntro;

  /// Section header (all caps) for saved bank mappings.
  ///
  /// In en, this message translates to:
  /// **'SAVED BANKS'**
  String get importSavedBanks;

  /// Title of the file picker.
  ///
  /// In en, this message translates to:
  /// **'Choose a statement'**
  String get importChooseStatement;

  /// Snackbar when the chosen file is empty.
  ///
  /// In en, this message translates to:
  /// **'There are no rows in that file.'**
  String get importNoRows;

  /// Snackbar when a saved bank mapping is applied; {name} is the bank.
  ///
  /// In en, this message translates to:
  /// **'Using your saved mapping for {name}.'**
  String importUsingSavedMapping(String name);

  /// Snackbar when the file cannot be read; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'That file could not be read: {error}'**
  String importCouldNotRead(String error);

  /// Title of the dialog that forgets a saved bank; {name} is the bank.
  ///
  /// In en, this message translates to:
  /// **'Forget {name}?'**
  String importForgetTitle(String name);

  /// Body of the dialog that forgets a saved bank.
  ///
  /// In en, this message translates to:
  /// **'You will be asked to map the columns again next time.'**
  String get importForgetBody;

  /// Section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'COLUMNS'**
  String get importColumnsHeader;

  /// Section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'HOW TO READ THE VALUES'**
  String get importHowToRead;

  /// Section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'WHERE IT GOES'**
  String get importWhereItGoes;

  /// Section header (all caps).
  ///
  /// In en, this message translates to:
  /// **'WHAT WILL BE ADDED'**
  String get importWhatWillBeAdded;

  /// Number of rows in the chosen file.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row} other{{count} rows}}'**
  String importRowsCount(int count);

  /// Number of columns in the chosen file.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 column} other{{count} columns}}'**
  String importColumnsCount(int count);

  /// How the file separates values; {separator} is e.g. "commas".
  ///
  /// In en, this message translates to:
  /// **'separated by {separator}'**
  String importSeparatedBy(String separator);

  /// Which saved bank mapping is applied; {name} is the bank.
  ///
  /// In en, this message translates to:
  /// **'mapped as {name}'**
  String importMappedAs(String name);

  /// Value separator name.
  ///
  /// In en, this message translates to:
  /// **'commas'**
  String get importDelimCommas;

  /// Value separator name.
  ///
  /// In en, this message translates to:
  /// **'semicolons'**
  String get importDelimSemicolons;

  /// Value separator name.
  ///
  /// In en, this message translates to:
  /// **'tabs'**
  String get importDelimTabs;

  /// Value separator name (the | character).
  ///
  /// In en, this message translates to:
  /// **'pipes'**
  String get importDelimPipes;

  /// Under an import field that must be mapped.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get importRequired;

  /// Under an import field left unmapped.
  ///
  /// In en, this message translates to:
  /// **'Not imported'**
  String get importNotImported;

  /// Shown when a column has no values.
  ///
  /// In en, this message translates to:
  /// **'empty'**
  String get importEmptySample;

  /// Under the date format, before a date column is chosen.
  ///
  /// In en, this message translates to:
  /// **'Pick a date column first.'**
  String get importPickDateColumnFirst;

  /// Under the date format when the sample does not parse; {sample} is the raw value.
  ///
  /// In en, this message translates to:
  /// **'\"{sample}\" does not fit this format.'**
  String importDateDoesNotFit(String sample);

  /// Under the date format: how the sample is read; {sample} is raw, {date} formatted.
  ///
  /// In en, this message translates to:
  /// **'\"{sample}\" reads as {date}'**
  String importDateReadsAs(String sample, String date);

  /// Decimal point option: detected automatically.
  ///
  /// In en, this message translates to:
  /// **'Worked out from the file'**
  String get importDecimalAuto;

  /// Decimal point option: a full stop.
  ///
  /// In en, this message translates to:
  /// **'A full stop, as in 1,234.56'**
  String get importDecimalFullStop;

  /// Decimal point option: a comma.
  ///
  /// In en, this message translates to:
  /// **'A comma, as in 1.234,56'**
  String get importDecimalComma;

  /// Subtitle of the skip-duplicates switch.
  ///
  /// In en, this message translates to:
  /// **'Matches on the day, the amount and the description, so re-importing an overlapping statement does not double anything'**
  String get importDuplicatesHint;

  /// Warning when the mapping is incomplete; {item} is e.g. "a date column".
  ///
  /// In en, this message translates to:
  /// **'Still needs {item}.'**
  String importStillNeeds(String item);

  /// Warning when two things are missing; {first} and {second} are e.g. "a date column".
  ///
  /// In en, this message translates to:
  /// **'Still needs {first} and {second}.'**
  String importStillNeedsBoth(String first, String second);

  /// Warning when no row can be read.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this file can be read with these settings. Check the date format and which column holds the amount.'**
  String get importNothingReadable;

  /// Number of transactions that will be imported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}}'**
  String importTransactionsCount(int count);

  /// Total coming in, in the import preview; {amount} is formatted.
  ///
  /// In en, this message translates to:
  /// **'{amount} in'**
  String importAmountIn(String amount);

  /// Total going out, in the import preview; {amount} is formatted.
  ///
  /// In en, this message translates to:
  /// **'{amount} out'**
  String importAmountOut(String amount);

  /// After a shortened list.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String importAndMore(int count);

  /// Heading of the list of lines that cannot be imported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line will be skipped} other{{count} lines will be skipped}}'**
  String importLinesSkipped(int count);

  /// Line in the import confirmation.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line will be skipped.} other{{count} lines will be skipped.}}'**
  String importLinesSkippedSentence(int count);

  /// One unreadable line; {line} is its number, {problem} the reason.
  ///
  /// In en, this message translates to:
  /// **'Line {line}: {problem}'**
  String importLineProblem(int line, String problem);

  /// Import button when there is no account.
  ///
  /// In en, this message translates to:
  /// **'Add an account first'**
  String get importAddAccountFirst;

  /// Import button.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 transaction} other{Import {count} transactions}}'**
  String importImportCount(int count);

  /// Title of the import confirmation.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 transaction?} other{Import {count} transactions?}}'**
  String importConfirmTitle(int count);

  /// First line of the import confirmation.
  ///
  /// In en, this message translates to:
  /// **'They are added to your records and uploaded on the next sync.'**
  String get importConfirmBody;

  /// Line in the import confirmation when duplicates are skipped.
  ///
  /// In en, this message translates to:
  /// **'Anything already here on the same day, for the same amount and description, is left alone.'**
  String get importConfirmDuplicates;

  /// Snackbar when the import fails; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'The import failed: {error}'**
  String importFailed(String error);

  /// Title of the import result dialog; {count} is how many were added.
  ///
  /// In en, this message translates to:
  /// **'Imported {count}'**
  String importImportedTitle(int count);

  /// Import result line.
  ///
  /// In en, this message translates to:
  /// **'{count} were already here and were left alone.'**
  String importSkippedDuplicates(int count);

  /// Import result line.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line could not be read.} other{{count} lines could not be read.}}'**
  String importUnreadableLines(int count);

  /// Import result line; {names} is a comma-separated list.
  ///
  /// In en, this message translates to:
  /// **'New categories: {names}.'**
  String importNewCategories(String names);

  /// Import result line; {names} is a comma-separated list of account names.
  ///
  /// In en, this message translates to:
  /// **'These account names had nothing here to match, so their rows went to the account you chose: {names}.'**
  String importUnmatchedAccounts(String names);

  /// Body of the remember-this-bank dialog.
  ///
  /// In en, this message translates to:
  /// **'The next file with these same columns will be mapped this way without asking.'**
  String get importRememberBody;

  /// Snackbar when a file without column titles is saved as a bank.
  ///
  /// In en, this message translates to:
  /// **'A file with no column titles cannot be recognised again, so there is nothing to match on.'**
  String get importNoHeaderCannotSave;

  /// Snackbar after saving a bank mapping.
  ///
  /// In en, this message translates to:
  /// **'Saved. Files with these columns will use it from now on.'**
  String get importTemplateSaved;

  /// Error when a transfer is from and to the same account.
  ///
  /// In en, this message translates to:
  /// **'Source and destination wallets must be different'**
  String get txnTransferSameWallet;

  /// Error when a transfer amount is zero or less.
  ///
  /// In en, this message translates to:
  /// **'Transfer amount must be positive'**
  String get txnTransferAmountPositive;

  /// Error when a transfer fee is below zero.
  ///
  /// In en, this message translates to:
  /// **'Transfer fee cannot be negative'**
  String get txnTransferFeeNegative;

  /// Error when the account a transfer leaves from is missing; {id} is its internal id.
  ///
  /// In en, this message translates to:
  /// **'Source wallet not found: {id}'**
  String txnSourceWalletNotFound(String id);

  /// Error when the account a transfer goes to is missing; {id} is its internal id.
  ///
  /// In en, this message translates to:
  /// **'Destination wallet not found: {id}'**
  String txnDestinationWalletNotFound(String id);

  /// Default title given to a new transfer; {from} and {to} are account names.
  ///
  /// In en, this message translates to:
  /// **'Transfer: {from} → {to}'**
  String txnTransferTitle(String from, String to);

  /// Error when one of the two accounts of a transfer is missing.
  ///
  /// In en, this message translates to:
  /// **'Both wallets must exist to transfer between them (source: {source}, destination: {destination}).'**
  String txnTransferWalletsMissing(String source, String destination);

  /// Error when a different received amount is given for a same-currency transfer.
  ///
  /// In en, this message translates to:
  /// **'A transfer within one currency moves one figure: {source} and {destination} are both in {currency}, so the amount received cannot differ.'**
  String txnTransferSameCurrencyReceived(
    String source,
    String destination,
    String currency,
  );

  /// Error when no exchange rate is known for a cross-currency transfer.
  ///
  /// In en, this message translates to:
  /// **'No rate is known between {from} and {to}, so enter what actually landed in {destination}.'**
  String txnTransferNoRate(String from, String to, String destination);

  /// Error when the amount received in a cross-currency transfer is zero or less.
  ///
  /// In en, this message translates to:
  /// **'The amount received has to be more than zero. Enter what actually landed in {destination}.'**
  String txnTransferReceivedPositive(String destination);

  /// Title of the expense recorded for a transfer fee; {title} is the transfer title.
  ///
  /// In en, this message translates to:
  /// **'Fee: {title}'**
  String txnFeeTitle(String title);

  /// Error when a transaction is missing; {id} is its internal id.
  ///
  /// In en, this message translates to:
  /// **'Transaction not found: {id}'**
  String txnNotFoundWithId(String id);

  /// Error when editing a transfer that has no other half.
  ///
  /// In en, this message translates to:
  /// **'Transaction is not a transfer (no paired transaction)'**
  String get txnNotATransferNoPair;

  /// Error when the other half of a transfer is missing; {id} is its internal id.
  ///
  /// In en, this message translates to:
  /// **'Paired transaction {id} not found; refusing to edit half a transfer.'**
  String txnPairedNotFound(String id);

  /// Error when an account is missing; {id} is its internal id.
  ///
  /// In en, this message translates to:
  /// **'No such account: {id}'**
  String walletNoSuchAccount(String id);

  /// Title of the transaction that records a balance correction.
  ///
  /// In en, this message translates to:
  /// **'Balance correction'**
  String get walletCorrectionTitle;

  /// Note on a balance correction; {name} is the account name.
  ///
  /// In en, this message translates to:
  /// **'Adjusted {name} to match its real balance.'**
  String walletCorrectionNote(String name);

  /// Error when trying to merge an account into itself.
  ///
  /// In en, this message translates to:
  /// **'An account cannot be merged into itself.'**
  String get walletMergeIntoItself;

  /// Error when one of the two accounts of a merge is missing.
  ///
  /// In en, this message translates to:
  /// **'Both accounts must exist to merge them.'**
  String get walletMergeBothMustExist;

  /// Error when two accounts in different currencies cannot be merged for lack of a rate.
  ///
  /// In en, this message translates to:
  /// **'No rate is known between {from} and {to}, so these accounts cannot be merged yet.'**
  String walletMergeNoRate(String from, String to);

  /// Title of the correction recorded when a merge leaves a rate difference.
  ///
  /// In en, this message translates to:
  /// **'Merge adjustment'**
  String get walletMergeAdjustmentTitle;

  /// Note on a merge adjustment; {name} is the merged account.
  ///
  /// In en, this message translates to:
  /// **'The rate a transfer between these accounts was made at differs from the rate {name} was merged at. This records the difference so the total is unchanged.'**
  String walletMergeAdjustmentNote(String name);

  /// Split bill error: no total entered.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount of the bill.'**
  String get splitErrNoTotal;

  /// Split bill error: nobody to split with.
  ///
  /// In en, this message translates to:
  /// **'Add someone to split it with.'**
  String get splitErrNoPeople;

  /// Split bill error: the payer is not one of the people; {name} is the payer.
  ///
  /// In en, this message translates to:
  /// **'{name} is not in on the bill.'**
  String splitErrPayerNotOnBill(String name);

  /// Split bill error: someone else paid and the user had no share.
  ///
  /// In en, this message translates to:
  /// **'Someone else paid and you had none of it, so there is nothing to record.'**
  String get splitErrNothingToRecord;

  /// Split bill error: the user's own amount is missing.
  ///
  /// In en, this message translates to:
  /// **'Give your own share.'**
  String get splitErrGiveOwnShare;

  /// Split bill error: a person's amount is missing; {name} is the person.
  ///
  /// In en, this message translates to:
  /// **'Give {name}\'s share.'**
  String splitErrGiveShare(String name);

  /// Split bill error: a share below zero.
  ///
  /// In en, this message translates to:
  /// **'A share cannot be negative.'**
  String get splitErrNegativeShare;

  /// Split bill error: amounts do not add up to the bill; {sum} and {total} are amounts.
  ///
  /// In en, this message translates to:
  /// **'The shares add up to {sum}, not {total}.'**
  String splitErrSharesSum(String sum, String total);

  /// Split bill error: percentages do not add up to 100; {sum} is a number.
  ///
  /// In en, this message translates to:
  /// **'The percentages add up to {sum}%, not 100%.'**
  String splitErrPercentSum(String sum);

  /// Split bill error: a name is too long.
  ///
  /// In en, this message translates to:
  /// **'Keep names under 100 characters.'**
  String get splitErrNameTooLong;

  /// Split bill error: the same person twice; {name} is the person.
  ///
  /// In en, this message translates to:
  /// **'{name} is on the bill twice.'**
  String splitErrDuplicateName(String name);

  /// Split bill error: the title is too long.
  ///
  /// In en, this message translates to:
  /// **'Keep the title under 200 characters.'**
  String get splitErrTitleTooLong;

  /// Split bill error: no valid account chosen.
  ///
  /// In en, this message translates to:
  /// **'Choose the account it was paid from.'**
  String get splitErrChooseAccount;

  /// Split bill error: the account chosen is a managed kind (e.g. a goal).
  ///
  /// In en, this message translates to:
  /// **'Choose an ordinary account.'**
  String get splitErrOrdinaryAccount;

  /// Split bill error: the user's share is zero when someone else paid.
  ///
  /// In en, this message translates to:
  /// **'Your share is nothing, so there is nothing owed.'**
  String get splitErrYourShareNothing;

  /// Split bill error: every share is zero.
  ///
  /// In en, this message translates to:
  /// **'Every share is nothing.'**
  String get splitErrEveryShareNothing;

  /// Frequency of a repeating transaction.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get recurringDaily;

  /// Frequency: every N days (N is 2 or more).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every day} other{Every {count} days}}'**
  String recurringEveryDays(int count);

  /// Frequency: every N weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every week} other{Every {count} weeks}}'**
  String recurringEveryWeeks(int count);

  /// Frequency: every N months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every month} other{Every {count} months}}'**
  String recurringEveryMonths(int count);

  /// Frequency: every N years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every year} other{Every {count} years}}'**
  String recurringEveryYears(int count);

  /// Frequency with an unknown unit; {unit} is the raw unit name.
  ///
  /// In en, this message translates to:
  /// **'Every {count} {unit}'**
  String recurringEveryOther(int count, String unit);

  /// Name shown for a repeating transaction that has no title.
  ///
  /// In en, this message translates to:
  /// **'Recurring Transaction'**
  String get recurringUntitled;

  /// When the next repeat is due, in days (2 to 6).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{In 1 day} other{In {count} days}}'**
  String recurringInDays(int count);

  /// When the next repeat is due: 7 to 13 days away.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get recurringNextWeek;

  /// When the next repeat is due, in weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{In 1 week} other{In {count} weeks}}'**
  String recurringInWeeks(int count);

  /// Kind of payment method: a bank card.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get txnPmKindCard;

  /// Kind of payment method: a phone wallet app (e.g. bKash, PayPal).
  ///
  /// In en, this message translates to:
  /// **'Digital wallet'**
  String get txnPmKindDigitalWallet;

  /// Empty state on the payment methods screen.
  ///
  /// In en, this message translates to:
  /// **'Add the cards and accounts you pay with, and you can pick one on a transaction.'**
  String get txnPmEmptyHint;

  /// Body of the dialog that deletes a payment method.
  ///
  /// In en, this message translates to:
  /// **'Transactions already filed against it keep their record. They simply stop naming a payment method.'**
  String get txnPmDeleteBody;

  /// Title of the dialog that adds a payment method.
  ///
  /// In en, this message translates to:
  /// **'New payment method'**
  String get txnPmNew;

  /// Title of the dialog that edits a payment method.
  ///
  /// In en, this message translates to:
  /// **'Edit payment method'**
  String get txnPmEdit;

  /// Footer under the recently deleted list.
  ///
  /// In en, this message translates to:
  /// **'Deleted transactions are kept for thirty days, then removed for good.'**
  String get txnRecentlyDeletedFooter;

  /// Shown when a category cannot be found.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get txnUnknownCategory;

  /// Subtitle of a title rule: how it matches, then the category it files into.
  ///
  /// In en, this message translates to:
  /// **'{match} → {category}'**
  String txnRuleSubtitle(String match, String category);

  /// A title rule that matches the exact title.
  ///
  /// In en, this message translates to:
  /// **'Exactly this'**
  String get txnRuleExactly;

  /// A title rule that matches any title containing the text.
  ///
  /// In en, this message translates to:
  /// **'Anything containing this'**
  String get txnRuleContaining;

  /// Footer under the title rules list.
  ///
  /// In en, this message translates to:
  /// **'A rule matches anywhere in the title unless you make it exact. The app adds one for you each time you file something by hand.'**
  String get txnRulesFooter;

  /// Empty state on the title rules screen.
  ///
  /// In en, this message translates to:
  /// **'Teach the app where something belongs once, and it files it that way from then on.'**
  String get txnRulesEmptyHint;

  /// Title of the dialog that adds a title rule.
  ///
  /// In en, this message translates to:
  /// **'New rule'**
  String get txnRuleNew;

  /// Title of the dialog that edits a title rule.
  ///
  /// In en, this message translates to:
  /// **'Edit rule'**
  String get txnRuleEdit;

  /// Helper under the exact-match switch, when on.
  ///
  /// In en, this message translates to:
  /// **'Only titles that are exactly this'**
  String get txnRuleExactHint;

  /// Helper under the exact-match switch, when off.
  ///
  /// In en, this message translates to:
  /// **'Any title containing it'**
  String get txnRuleContainingHint;

  /// Kind of a transaction on its detail screen.
  ///
  /// In en, this message translates to:
  /// **'Transfer between accounts'**
  String get txnKindTransfer;

  /// Kind of a transaction made by a repeating schedule.
  ///
  /// In en, this message translates to:
  /// **'From a repeating entry'**
  String get txnKindRecurring;

  /// Kind of transaction: income.
  ///
  /// In en, this message translates to:
  /// **'Money in'**
  String get txnMoneyIn;

  /// Kind of transaction: expense.
  ///
  /// In en, this message translates to:
  /// **'Money out'**
  String get txnMoneyOut;

  /// State of a transaction that has not been paid.
  ///
  /// In en, this message translates to:
  /// **'Not yet paid'**
  String get txnNotYetPaid;

  /// Heading of the loan progress card for money lent.
  ///
  /// In en, this message translates to:
  /// **'Lent out'**
  String get txnLentOut;

  /// Loan progress when fully repaid.
  ///
  /// In en, this message translates to:
  /// **'Settled in full.'**
  String get txnSettledInFull;

  /// Loan progress; {paid} is repaid so far, {owed} is still owed. Both are formatted amounts.
  ///
  /// In en, this message translates to:
  /// **'{paid} back, {owed} still owed.'**
  String txnLoanProgress(String paid, String owed);

  /// Category shown for a transaction with none.
  ///
  /// In en, this message translates to:
  /// **'Uncategorised'**
  String get txnUncategorised;

  /// Account shown when it cannot be found.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get txnUnknownAccount;

  /// Snackbar when trying to duplicate one leg of a transfer.
  ///
  /// In en, this message translates to:
  /// **'A transfer cannot be copied on its own.'**
  String get txnTransferCannotCopy;

  /// Snackbar after a transaction is duplicated.
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get txnCopied;

  /// Body of the dialog that deletes one transaction.
  ///
  /// In en, this message translates to:
  /// **'The account balance is recalculated. If this is one leg of a transfer, the other half goes with it.'**
  String get txnDeleteOneBody;

  /// Tab on the upcoming screen with the number of upcoming payments.
  ///
  /// In en, this message translates to:
  /// **'Upcoming ({count})'**
  String txnUpcomingTab(int count);

  /// Tab on the upcoming screen with the number of overdue payments.
  ///
  /// In en, this message translates to:
  /// **'Overdue ({count})'**
  String txnOverdueTab(int count);

  /// Empty state title: no overdue payments.
  ///
  /// In en, this message translates to:
  /// **'No overdue transactions'**
  String get txnNoOverdue;

  /// Empty state title: no upcoming payments.
  ///
  /// In en, this message translates to:
  /// **'No upcoming transactions'**
  String get txnNoUpcoming;

  /// Empty state message: no overdue payments.
  ///
  /// In en, this message translates to:
  /// **'All your payments are up to date!'**
  String get txnNoOverdueBody;

  /// Empty state message: no upcoming payments.
  ///
  /// In en, this message translates to:
  /// **'You have no pending payments scheduled'**
  String get txnNoUpcomingBody;

  /// Label over the total of overdue payments.
  ///
  /// In en, this message translates to:
  /// **'Total Overdue'**
  String get txnTotalOverdue;

  /// Label over the total of upcoming payments.
  ///
  /// In en, this message translates to:
  /// **'Total Upcoming'**
  String get txnTotalUpcoming;

  /// Number of items in a list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String txnItemsCount(int count);

  /// How many days a payment is overdue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day overdue} other{{count} days overdue}}'**
  String txnDaysOverdue(int count);

  /// Snackbar after marking a payment as paid; {title} is its title.
  ///
  /// In en, this message translates to:
  /// **'Marked \"{title}\" as paid'**
  String txnMarkedPaid(String title);

  /// Snackbar after skipping a payment; {title} is its title.
  ///
  /// In en, this message translates to:
  /// **'Skipped \"{title}\"'**
  String txnSkippedTitle(String title);

  /// Day header in a list; {date} is a short date.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String txnDateHeaderToday(String date);

  /// Day header in a list; {date} is a short date.
  ///
  /// In en, this message translates to:
  /// **'Yesterday, {date}'**
  String txnDateHeaderYesterday(String date);

  /// Day header in a list; {date} is a short date.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow, {date}'**
  String txnDateHeaderTomorrow(String date);

  /// Snackbar when a transaction cannot be deleted; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'Error deleting transaction: {error}'**
  String txnDeleteError(String error);

  /// Title of the filter sheet; {title} is Income or Expenses.
  ///
  /// In en, this message translates to:
  /// **'Filter {title}'**
  String txnFilterTitle(String title);

  /// Heading of the monthly total card on the income screen.
  ///
  /// In en, this message translates to:
  /// **'Monthly Income'**
  String get txnMonthlyIncome;

  /// Heading of the monthly total card on the expenses screen.
  ///
  /// In en, this message translates to:
  /// **'Monthly Expenses'**
  String get txnMonthlyExpenses;

  /// Word under a transaction count (the number is shown separately above).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{transaction} other{transactions}}'**
  String txnStatTransactions(int count);

  /// Label under the average amount per transaction.
  ///
  /// In en, this message translates to:
  /// **'avg per transaction'**
  String get txnAvgPerTransaction;

  /// Empty state for a future month on the income screen.
  ///
  /// In en, this message translates to:
  /// **'No planned income'**
  String get txnNoPlannedIncome;

  /// Empty state for a future month on the expenses screen.
  ///
  /// In en, this message translates to:
  /// **'No planned expenses'**
  String get txnNoPlannedExpenses;

  /// Empty state hint; {month} is a month and year.
  ///
  /// In en, this message translates to:
  /// **'Add future income for {month}'**
  String txnAddFutureIncome(String month);

  /// Empty state hint; {month} is a month and year.
  ///
  /// In en, this message translates to:
  /// **'Add future expenses for {month}'**
  String txnAddFutureExpenses(String month);

  /// Empty state for the current month on the income screen.
  ///
  /// In en, this message translates to:
  /// **'No income yet this month'**
  String get txnNoIncomeYet;

  /// Empty state for the current month on the expenses screen.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet this month'**
  String get txnNoExpensesYet;

  /// Empty state hint on the income screen.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your income this month'**
  String get txnStartTrackingIncome;

  /// Empty state hint on the expenses screen.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your expenses this month'**
  String get txnStartTrackingExpenses;

  /// Empty state for a past month; {month} is a month name.
  ///
  /// In en, this message translates to:
  /// **'No income in {month}'**
  String txnNoIncomeIn(String month);

  /// Empty state for a past month; {month} is a month name.
  ///
  /// In en, this message translates to:
  /// **'No expenses in {month}'**
  String txnNoExpensesIn(String month);

  /// Empty state hint for a past month; {month} is a month and year.
  ///
  /// In en, this message translates to:
  /// **'No records for {month}'**
  String txnNoRecordsFor(String month);

  /// Fallback category name when none can be found.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get txnOtherCategory;

  /// Search field hint on the income screen.
  ///
  /// In en, this message translates to:
  /// **'Search income'**
  String get txnSearchIncome;

  /// Search field hint on the expenses screen.
  ///
  /// In en, this message translates to:
  /// **'Search expenses'**
  String get txnSearchExpenses;

  /// Generic error snackbar; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String txnErrorWith(String error);

  /// Hint under the amount on the transaction form, when an amount is set.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit amount'**
  String get txnTapToEditAmount;

  /// Hint under the amount on the transaction form, when empty.
  ///
  /// In en, this message translates to:
  /// **'Tap to enter amount'**
  String get txnTapToEnterAmount;

  /// Chip for an ordinary (not special) transaction.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get txnSpecialDefault;

  /// Chip for a transaction that repeats on a schedule.
  ///
  /// In en, this message translates to:
  /// **'Repetitive'**
  String get txnSpecialRepetitive;

  /// Heading of the repeat options section.
  ///
  /// In en, this message translates to:
  /// **'Repeat Settings'**
  String get txnRepeatSettings;

  /// Heading of the subscription options section.
  ///
  /// In en, this message translates to:
  /// **'Subscription Settings'**
  String get txnSubscriptionSettings;

  /// When a subscription ends; {date} is a date.
  ///
  /// In en, this message translates to:
  /// **'Ends: {date}'**
  String txnEndsOn(String date);

  /// Shown when a subscription has no end date.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get txnNoEndDate;

  /// Title of the transaction form when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get txnEditTransaction;

  /// Title of the transaction form when adding.
  ///
  /// In en, this message translates to:
  /// **'New Transaction'**
  String get txnNewTransaction;

  /// Label of the source account on a transfer.
  ///
  /// In en, this message translates to:
  /// **'From account'**
  String get txnFromAccount;

  /// Label of the destination account on a transfer.
  ///
  /// In en, this message translates to:
  /// **'To account'**
  String get txnToAccount;

  /// Heading of the received-amount box on a cross-currency transfer.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get txnAmountReceived;

  /// Hint on a cross-currency transfer; {account} is the destination account.
  ///
  /// In en, this message translates to:
  /// **'These accounts count in different currencies. Enter what actually landed in {account}, or leave it blank to use the app\'s rate.'**
  String txnAmountReceivedHint(String account);

  /// Label of the received amount; {currency} is a currency code.
  ///
  /// In en, this message translates to:
  /// **'In {currency}'**
  String txnInCurrency(String currency);

  /// Hint of the title field on a transfer.
  ///
  /// In en, this message translates to:
  /// **'e.g. Move to savings (optional)'**
  String get txnTransferTitleHint;

  /// Hint of the title field on a transaction.
  ///
  /// In en, this message translates to:
  /// **'What was it for?'**
  String get txnTitleHint;

  /// Save button when editing a transaction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get txnUpdate;

  /// Title of the category picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get txnSelectCategory;

  /// Hint of the transaction search field.
  ///
  /// In en, this message translates to:
  /// **'Search transactions'**
  String get txnSearchTransactions;

  /// Special type: an ordinary transaction.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get txnSpecialRegular;

  /// Special type: money lent to someone.
  ///
  /// In en, this message translates to:
  /// **'Lend'**
  String get txnSpecialLend;

  /// Special type: money borrowed from someone.
  ///
  /// In en, this message translates to:
  /// **'Borrow'**
  String get txnSpecialBorrow;

  /// Description of an ordinary transaction.
  ///
  /// In en, this message translates to:
  /// **'Normal transaction'**
  String get txnSpecialRegularDesc;

  /// Description of an upcoming transaction.
  ///
  /// In en, this message translates to:
  /// **'Future payment to track'**
  String get txnSpecialUpcomingDesc;

  /// Description of a subscription.
  ///
  /// In en, this message translates to:
  /// **'Recurring service payment'**
  String get txnSpecialSubscriptionDesc;

  /// Description of a repeating transaction.
  ///
  /// In en, this message translates to:
  /// **'Repeating transaction'**
  String get txnSpecialRepetitiveDesc;

  /// Description of money lent.
  ///
  /// In en, this message translates to:
  /// **'Money you lent (they owe you)'**
  String get txnSpecialLendDesc;

  /// Description of money borrowed.
  ///
  /// In en, this message translates to:
  /// **'Money you borrowed (you owe them)'**
  String get txnSpecialBorrowDesc;

  /// Warning in the filter sheet when the minimum amount is above the maximum; {min} and {max} are amounts.
  ///
  /// In en, this message translates to:
  /// **'The lower bound is above the upper one, so nothing can match. {min} to {max}.'**
  String txnFilterBoundsInverted(String min, String max);

  /// Default name suggested for the first account.
  ///
  /// In en, this message translates to:
  /// **'My Wallet'**
  String get walletMyWallet;

  /// Snackbar when an account cannot be created; {error} is the reason.
  ///
  /// In en, this message translates to:
  /// **'Failed to create wallet: {error}'**
  String walletCreateFailed(String error);

  /// Account type.
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get walletTypeBankAccount;

  /// Account type.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get walletTypeCreditCard;

  /// Account type.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get walletTypeSubscription;

  /// Account type: a fixed deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get walletTypeDeposit;

  /// Account type.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get walletTypeInvestment;

  /// Account type: something owned, like a car or house.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get walletTypeAsset;

  /// Validation error on the account name field.
  ///
  /// In en, this message translates to:
  /// **'Please enter an account name'**
  String get walletEnterAccountName;

  /// Validation error on the credit limit field.
  ///
  /// In en, this message translates to:
  /// **'Credit limit is required'**
  String get walletCreditLimitRequired;

  /// Validation error on the credit limit field.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid credit limit'**
  String get walletEnterValidCreditLimit;

  /// Validation error on the credit limit field.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid credit limit greater than 0'**
  String get walletEnterValidCreditLimitAboveZero;

  /// Title of the account form when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit Wallet'**
  String get walletEditWallet;

  /// Title of the account form when adding.
  ///
  /// In en, this message translates to:
  /// **'Add New Wallet'**
  String get walletAddNewWallet;

  /// Validation error on the wallet name field.
  ///
  /// In en, this message translates to:
  /// **'Please enter a wallet name'**
  String get walletEnterWalletNameError;

  /// Validation error on a number field.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get walletEnterValidNumber;

  /// Subtitle of the decimals switch, when on.
  ///
  /// In en, this message translates to:
  /// **'Show cents (e.g., \$1,234.56)'**
  String get walletShowCents;

  /// Subtitle of the decimals switch, when off.
  ///
  /// In en, this message translates to:
  /// **'Whole numbers only (e.g., \$1,235)'**
  String get walletWholeNumbersOnly;

  /// Button that creates an account.
  ///
  /// In en, this message translates to:
  /// **'Create Wallet'**
  String get walletCreateWallet;

  /// Pill on a closed account.
  ///
  /// In en, this message translates to:
  /// **'Closed. Its history is kept, but it is not offered or counted.'**
  String get walletClosedPill;

  /// Pill on an account left out of the total.
  ///
  /// In en, this message translates to:
  /// **'Left out of the total across accounts.'**
  String get walletExcludedPill;

  /// Action that reopens a closed account.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get walletReopen;

  /// Action that closes an account.
  ///
  /// In en, this message translates to:
  /// **'Close account'**
  String get walletCloseAccount;

  /// Subtitle of the reopen action.
  ///
  /// In en, this message translates to:
  /// **'Offer it again and count it'**
  String get walletReopenSubtitle;

  /// Subtitle of the close action.
  ///
  /// In en, this message translates to:
  /// **'Keep its history, stop counting it'**
  String get walletCloseAccountSubtitle;

  /// Action that counts an account in the total again.
  ///
  /// In en, this message translates to:
  /// **'Include in the total'**
  String get walletIncludeInTotal;

  /// Action that leaves an account out of the total.
  ///
  /// In en, this message translates to:
  /// **'Leave out of the total'**
  String get walletLeaveOutOfTotal;

  /// Snackbar when the entered balance equals the current one.
  ///
  /// In en, this message translates to:
  /// **'That is already the balance.'**
  String get walletAlreadyTheBalance;

  /// Snackbar after a balance correction.
  ///
  /// In en, this message translates to:
  /// **'Recorded the difference as a correction.'**
  String get walletCorrectionRecorded;

  /// Body of the merge confirmation, same currency; {name} is the account being merged away.
  ///
  /// In en, this message translates to:
  /// **'Everything filed against {name} moves across, and {name} is closed. Nothing is deleted.'**
  String walletMergeConfirmBody(String name);

  /// Body of the merge confirmation across currencies; {name} is the account being merged away, {from} and {to} are currency codes.
  ///
  /// In en, this message translates to:
  /// **'Amounts are converted from {from} to {to} as they move. Nothing is deleted, and {name} is closed rather than removed.'**
  String walletMergeConfirmBodyConverted(String name, String from, String to);

  /// Credit card summary when the card is in credit; {amount} and {available} are amounts.
  ///
  /// In en, this message translates to:
  /// **'{amount} in credit · {available} available'**
  String walletCardInCredit(String amount, String available);

  /// Credit card summary when money is owed; {amount} and {available} are amounts.
  ///
  /// In en, this message translates to:
  /// **'{amount} owed · {available} still available'**
  String walletCardOwed(String amount, String available);

  /// Body of the correct-balance dialog; {name} is the account.
  ///
  /// In en, this message translates to:
  /// **'Enter what {name} really holds. The difference is recorded as a transaction, so the account still adds up to its own history.'**
  String walletCorrectBalanceBody(String name);

  /// Shown when the server refuses this old app version (HTTP 426).
  ///
  /// In en, this message translates to:
  /// **'Update The Accountant to keep syncing. Everything stays on this phone until you do.'**
  String get apiUpdateRequired;

  /// Sign-in error: an account with this email already exists and must be linked.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Please link your accounts.'**
  String get apiAccountExistsLink;

  /// Error when the server fails (HTTP 5xx).
  ///
  /// In en, this message translates to:
  /// **'Our server is having trouble right now. Everything is safe on this phone; try again in a few minutes.'**
  String get apiServerTrouble;

  /// Generic error with the HTTP status code.
  ///
  /// In en, this message translates to:
  /// **'Request failed (HTTP {status}).'**
  String apiRequestFailedHttp(String status);

  /// Error when the server takes too long.
  ///
  /// In en, this message translates to:
  /// **'Our server took too long to answer. Check your connection, or try again in a few minutes.'**
  String get apiServerTimeout;

  /// Error when the server cannot be reached.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach our server. Check your connection; if you are online, try again in a few minutes.'**
  String get apiCannotReachServer;

  /// Generic error talking to the server.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong talking to our server. Please try again.'**
  String get apiSomethingWentWrong;

  /// A sync was requested while one is already running.
  ///
  /// In en, this message translates to:
  /// **'Sync already in progress'**
  String get syncAlreadyInProgress;

  /// Sync error for free users.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync requires Premium subscription'**
  String get syncRequiresPremium;

  /// Sync error when offline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get syncNoInternet;

  /// Sync error when not signed in.
  ///
  /// In en, this message translates to:
  /// **'Not authenticated'**
  String get syncNotAuthenticated;

  /// Restore error when the cloud data could not be downloaded.
  ///
  /// In en, this message translates to:
  /// **'Could not fetch your cloud data. Local data is unchanged.'**
  String get syncCouldNotFetchCloud;

  /// Sync error when the signed-in account cannot be determined.
  ///
  /// In en, this message translates to:
  /// **'Could not determine the signed-in account; sync cancelled.'**
  String get syncAccountUnknown;

  /// Sync refused because the local data belongs to another account.
  ///
  /// In en, this message translates to:
  /// **'This device\'s data belongs to a different account. Sign in as that account, or clear the local data, before syncing.'**
  String get syncStoreOtherAccount;

  /// Partial sync: one cloud record could not be applied. {record} is technical detail (table, id, reason).
  ///
  /// In en, this message translates to:
  /// **'Some cloud records could not be saved on this device: {record}. They will be retried on the next sync.'**
  String syncRecordsNotSaved(String record);

  /// Partial sync: several cloud records could not be applied. {record} is the first one (technical detail), {count} how many more.
  ///
  /// In en, this message translates to:
  /// **'Some cloud records could not be saved on this device: {record} (and {count} more). They will be retried on the next sync.'**
  String syncRecordsNotSavedMore(String record, int count);

  /// Notification title: a credit card's statement was generated.
  ///
  /// In en, this message translates to:
  /// **'{name} statement is ready'**
  String notifCardStatementReady(String name);

  /// Notification body: the statement total, already paid.
  ///
  /// In en, this message translates to:
  /// **'It came to {amount}, already paid. Nothing more is due.'**
  String notifCardStatementPaid(String amount);

  /// Notification body: amount due by a date.
  ///
  /// In en, this message translates to:
  /// **'{amount} is due by {date}.'**
  String notifCardDueBy(String amount, String date);

  /// Appended to a card bill reminder: how much is already paid.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {owed} is already paid.'**
  String notifCardPaidSoFar(String paid, String owed);

  /// Notification title: a card bill is due tomorrow.
  ///
  /// In en, this message translates to:
  /// **'{name} bill is due tomorrow'**
  String notifCardDueTomorrow(String name);

  /// Notification title: a card bill is due in some days (always 2 or more).
  ///
  /// In en, this message translates to:
  /// **'{name} bill is due in {days} days'**
  String notifCardDueInDays(String name, int days);

  /// Reminder body: pay an amount by a date.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} by {date}.'**
  String notifPayBy(String amount, String date);

  /// Notification title: a card bill is due today.
  ///
  /// In en, this message translates to:
  /// **'{name} bill is due today'**
  String notifCardDueToday(String name);

  /// Notification body on a card bill's due day. {paidSoFar} is either empty or a leading space plus a sentence saying how much is already paid.
  ///
  /// In en, this message translates to:
  /// **'{amount} is still unpaid.{paidSoFar} Paying today avoids a late fee.'**
  String notifCardStillUnpaid(String amount, String paidSoFar);

  /// Inserted into plan reminder titles ('X matures today').
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get notifWhenToday;

  /// Inserted into plan reminder titles ('X matures tomorrow').
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get notifWhenTomorrow;

  /// Inserted into plan reminder titles ('X matures in 3 days').
  ///
  /// In en, this message translates to:
  /// **'in {days} days'**
  String notifWhenInDays(int days);

  /// Notification title: an insurance plan pays out. {when} is today / tomorrow / in N days.
  ///
  /// In en, this message translates to:
  /// **'{name} pays out {when}'**
  String notifPlanPaysOut(String name, String when);

  /// Notification body: insurance payout to an account on a date.
  ///
  /// In en, this message translates to:
  /// **'{amount} is due to {account} on {date}.'**
  String notifPlanPayoutBody(String amount, String account, String date);

  /// Notification title: a deposit plan matures. {when} is today / tomorrow / in N days.
  ///
  /// In en, this message translates to:
  /// **'{name} matures {when}'**
  String notifPlanMatures(String name, String when);

  /// Notification body: maturity amount returns to an account on a date.
  ///
  /// In en, this message translates to:
  /// **'{amount} comes back to {account} on {date}.'**
  String notifPlanMaturityBody(String amount, String account, String date);

  /// Notification title for a plan installment. kind: dps = deposit, insurance = premium, sip = SIP, other = installment. {when} is today / tomorrow / in N days.
  ///
  /// In en, this message translates to:
  /// **'{name}: {kind, select, dps{deposit} insurance{premium} sip{SIP} other{installment}} {number} of {total} due {when}'**
  String notifPlanInstallmentDue(
    String name,
    String kind,
    int number,
    int total,
    String when,
  );

  /// Reminder body: invest an amount by a date (SIP paid by hand).
  ///
  /// In en, this message translates to:
  /// **'Invest {amount} by {date}.'**
  String notifInvestBy(String amount, String date);

  /// Reminder body: an automatic SIP will invest from an account on a date.
  ///
  /// In en, this message translates to:
  /// **'{amount} will be invested from {account} on {date}.'**
  String notifWillBeInvested(String amount, String account, String date);

  /// Reminder body: an automatic installment will be recorded from an account on a date.
  ///
  /// In en, this message translates to:
  /// **'{amount} will be recorded from {account} on {date}.'**
  String notifWillBeRecorded(String amount, String account, String date);

  /// Fallback account name in a plan reminder when the account is unknown.
  ///
  /// In en, this message translates to:
  /// **'your account'**
  String get notifYourAccount;

  /// Inbox entry title after plan installments were recorded automatically.
  ///
  /// In en, this message translates to:
  /// **'EMI and savings updated'**
  String get notifPlansUpdatedTitle;

  /// Inbox entry body: how many plan entries were recorded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 plan entry recorded on its day.} other{{count} plan entries recorded on their day.}}'**
  String notifPlansUpdatedBody(int count);

  /// Inbox entry title after recurring transactions were recorded automatically.
  ///
  /// In en, this message translates to:
  /// **'Recurring transactions recorded'**
  String get notifRecurringRecordedTitle;

  /// Inbox entry body: how many recurring transactions were recorded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recurring transaction recorded.} other{{count} recurring transactions recorded.}}'**
  String notifRecurringRecordedBody(int count);

  /// Notification title: scheduled payments waiting for the user to confirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment to confirm} other{{count} payments to confirm}}'**
  String notifPaymentsToConfirmTitle(int count);

  /// Notification body for payments waiting for confirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirm what was charged, or skip it, in Upcoming.'**
  String get notifPaymentsToConfirmBody;

  /// Notification body for payments waiting for confirmation, starting with their names.
  ///
  /// In en, this message translates to:
  /// **'{names} — confirm what was charged, or skip it, in Upcoming.'**
  String notifPaymentsToConfirmBodyNames(String names);

  /// Name used for an upcoming transaction without a title.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Transaction'**
  String get notifUpcomingFallbackTitle;

  /// Notification title for an upcoming transaction.
  ///
  /// In en, this message translates to:
  /// **'Upcoming: {title}'**
  String notifUpcomingTitle(String title);

  /// Notification body: an upcoming income is due soon.
  ///
  /// In en, this message translates to:
  /// **'Income of {amount} is due soon.'**
  String notifUpcomingIncomeBody(String amount);

  /// Notification body: an upcoming expense is due soon.
  ///
  /// In en, this message translates to:
  /// **'Expense of {amount} is due soon.'**
  String notifUpcomingExpenseBody(String amount);

  /// Name used for a credit (money lent) without a title.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get notifCreditFallback;

  /// Name used for a debt (money borrowed) without a title.
  ///
  /// In en, this message translates to:
  /// **'Debt'**
  String get notifDebtFallback;

  /// Notification title: a credit (money lent) is overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue Credit: {title}'**
  String notifOverdueCreditTitle(String title);

  /// Notification title: a debt (money borrowed) is overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue Debt: {title}'**
  String notifOverdueDebtTitle(String title);

  /// Notification body for an overdue loan.
  ///
  /// In en, this message translates to:
  /// **'{amount} is still outstanding. Tap to review.'**
  String notifOutstandingBody(String amount);

  /// Name used for a recurring transaction without a title.
  ///
  /// In en, this message translates to:
  /// **'Recurring Transaction'**
  String get notifRecurringFallbackTitle;

  /// Notification title for an upcoming recurring transaction.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Recurring: {title}'**
  String notifUpcomingRecurringTitle(String title);

  /// Notification body: an amount due on a date.
  ///
  /// In en, this message translates to:
  /// **'{amount} due on {date}.'**
  String notifDueOnBody(String amount, String date);

  /// Notification title: a credit (money lent) is due.
  ///
  /// In en, this message translates to:
  /// **'Credit Due: {title}'**
  String notifCreditDueTitle(String title);

  /// Notification title: a debt (money borrowed) is due.
  ///
  /// In en, this message translates to:
  /// **'Debt Due: {title}'**
  String notifDebtDueTitle(String title);

  /// Notification title: a subscription payment is due.
  ///
  /// In en, this message translates to:
  /// **'Subscription Due: {title}'**
  String notifSubscriptionDueTitle(String title);

  /// Notification title: a repeating bill is due.
  ///
  /// In en, this message translates to:
  /// **'Bill Due: {title}'**
  String notifBillDueTitle(String title);

  /// Notification title: a transaction is due soon.
  ///
  /// In en, this message translates to:
  /// **'Due Soon: {title}'**
  String notifDueSoonTitle(String title);

  /// Name used for a repeating bill without a title.
  ///
  /// In en, this message translates to:
  /// **'Repetitive Bill'**
  String get notifRepetitiveBillFallback;

  /// Notification body: an amount is due soon.
  ///
  /// In en, this message translates to:
  /// **'{amount} is due soon. Tap to review.'**
  String notifDueSoonBody(String amount);

  /// Android notification channel name (shown in system settings).
  ///
  /// In en, this message translates to:
  /// **'Recurring Transactions'**
  String get notifChannelRecurring;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'Notifications for auto-created recurring transactions'**
  String get notifChannelRecurringDesc;

  /// Android notification channel name.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Reminders'**
  String get notifChannelUpcoming;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'Reminders for upcoming transactions'**
  String get notifChannelUpcomingDesc;

  /// Android notification channel name.
  ///
  /// In en, this message translates to:
  /// **'Loan Reminders'**
  String get notifChannelLoan;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'Reminders for overdue credits and debts'**
  String get notifChannelLoanDesc;

  /// Android notification channel name.
  ///
  /// In en, this message translates to:
  /// **'Due Date Reminders'**
  String get notifChannelDueDate;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'One-off reminders for specific transaction due dates'**
  String get notifChannelDueDateDesc;

  /// Android notification channel description for card bills and plan installments.
  ///
  /// In en, this message translates to:
  /// **'Credit card bills and plan installments coming due'**
  String get notifChannelBillsDesc;

  /// Reminder timing option.
  ///
  /// In en, this message translates to:
  /// **'1 hour before'**
  String get notifOffset1Hour;

  /// Reminder timing option.
  ///
  /// In en, this message translates to:
  /// **'1 day before'**
  String get notifOffset1Day;

  /// Reminder timing option.
  ///
  /// In en, this message translates to:
  /// **'3 days before'**
  String get notifOffset3Days;

  /// Reminder timing option.
  ///
  /// In en, this message translates to:
  /// **'1 week before'**
  String get notifOffset1Week;

  /// Reminder timing option in minutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes before'**
  String notifOffsetMinutes(int minutes);

  /// Android notification channel name.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get notifChannelGeneral;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'Account and app notifications'**
  String get notifChannelGeneralDesc;

  /// Android notification channel name.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders'**
  String get notifChannelReminders;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'A nudge to log the day\'s spending'**
  String get notifChannelRemindersDesc;

  /// Android notification channel description for card bills.
  ///
  /// In en, this message translates to:
  /// **'Credit card statements and due dates'**
  String get notifChannelBillsStatementsDesc;

  /// Android notification channel name, also a heading in the notification permission sheet.
  ///
  /// In en, this message translates to:
  /// **'Budget alerts'**
  String get notifChannelBudgets;

  /// Android notification channel description.
  ///
  /// In en, this message translates to:
  /// **'When a budget is nearly or fully spent'**
  String get notifChannelBudgetsDesc;

  /// Notification title: a budget is exceeded.
  ///
  /// In en, this message translates to:
  /// **'Over budget: {name}'**
  String notifOverBudgetTitle(String name);

  /// Notification title: a budget is nearly spent.
  ///
  /// In en, this message translates to:
  /// **'Budget alert: {name}'**
  String notifBudgetAlertTitle(String name);

  /// Notification body: percentage spent of an exceeded budget.
  ///
  /// In en, this message translates to:
  /// **'You have spent {percent}% of your {name} budget for this period.'**
  String notifOverBudgetBody(String percent, String name);

  /// Notification body: percentage used of a budget.
  ///
  /// In en, this message translates to:
  /// **'You have used {percent}% of your {name} budget.'**
  String notifBudgetAlertBody(String percent, String name);

  /// Notification title: Premium is about to expire.
  ///
  /// In en, this message translates to:
  /// **'Premium is ending soon'**
  String get notifPremiumEndingTitle;

  /// Notification body: Premium ends tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Your Premium ends tomorrow. Renew to keep your Premium features.'**
  String get notifPremiumEndsTomorrow;

  /// Notification body: Premium ends in some days (2 or more).
  ///
  /// In en, this message translates to:
  /// **'Your Premium ends in {days} days. Renew to keep your Premium features.'**
  String notifPremiumEndsInDays(int days);

  /// Notification title for a large income.
  ///
  /// In en, this message translates to:
  /// **'Large Income Alert'**
  String get notifLargeIncomeTitle;

  /// Notification title for a large expense.
  ///
  /// In en, this message translates to:
  /// **'Large Expense Alert'**
  String get notifLargeExpenseTitle;

  /// Notification body for a large income with its title.
  ///
  /// In en, this message translates to:
  /// **'Income of {amount} recorded: {title}'**
  String notifLargeIncomeBodyTitled(String amount, String title);

  /// Notification body for a large income without a title.
  ///
  /// In en, this message translates to:
  /// **'Income of {amount} recorded'**
  String notifLargeIncomeBody(String amount);

  /// Notification body for a large expense with its title.
  ///
  /// In en, this message translates to:
  /// **'Expense of {amount} recorded: {title}'**
  String notifLargeExpenseBodyTitled(String amount, String title);

  /// Notification body for a large expense without a title.
  ///
  /// In en, this message translates to:
  /// **'Expense of {amount} recorded'**
  String notifLargeExpenseBody(String amount);

  /// Android notification channel description for the daily reminder.
  ///
  /// In en, this message translates to:
  /// **'Daily expense reminder notifications'**
  String get notifChannelDailyRemindersDesc;

  /// Daily reminder notification title.
  ///
  /// In en, this message translates to:
  /// **'Daily Expense Reminder'**
  String get notifDailyReminderTitle;

  /// Daily reminder notification body.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to log your expenses today! Keep track of your spending.'**
  String get notifDailyReminderBody;

  /// Title of the test notification.
  ///
  /// In en, this message translates to:
  /// **'Test Notification'**
  String get notifTestTitle;

  /// Body of the test notification.
  ///
  /// In en, this message translates to:
  /// **'If you see this, notifications are working!'**
  String get notifTestBody;

  /// Notification action button: snooze for one day. Keep very short.
  ///
  /// In en, this message translates to:
  /// **'Snooze 1d'**
  String get notifActionSnooze1Day;

  /// Notification action button: snooze for one week. Keep very short.
  ///
  /// In en, this message translates to:
  /// **'Snooze 1w'**
  String get notifActionSnooze1Week;

  /// Notification inbox group header.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get notifGroupThisWeek;

  /// Notification inbox group header.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get notifGroupThisMonth;

  /// Notification detail: a date (Today / Yesterday / d/m/y) at a time.
  ///
  /// In en, this message translates to:
  /// **'{date} at {time}'**
  String notifDateAtTime(String date, String time);

  /// Short relative time on a notification.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String notifMinutesAgo(int count);

  /// Short relative time on a notification.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String notifHoursAgo(int count);

  /// Short relative time on a notification.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String notifDaysAgo(int count);

  /// Body of the notification permission sheet.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications and we\'ll give you a heads-up on the things that matter.'**
  String get notifPrimerSheetBody;

  /// Notification permission sheet: budget alerts benefit.
  ///
  /// In en, this message translates to:
  /// **'Know before you overspend a budget.'**
  String get notifPrimerBudgetsBody;

  /// Notification permission sheet: benefit heading.
  ///
  /// In en, this message translates to:
  /// **'Bill & subscription reminders'**
  String get notifPrimerBillsTitle;

  /// Notification permission sheet: benefit text.
  ///
  /// In en, this message translates to:
  /// **'Never miss a recurring payment.'**
  String get notifPrimerBillsBody;

  /// Notification permission sheet: benefit heading.
  ///
  /// In en, this message translates to:
  /// **'Large transactions'**
  String get notifPrimerLargeTitle;

  /// Notification permission sheet: benefit text.
  ///
  /// In en, this message translates to:
  /// **'Get notified about unusual activity.'**
  String get notifPrimerLargeBody;

  /// Error on the notification inbox.
  ///
  /// In en, this message translates to:
  /// **'Failed to load notifications'**
  String get notifLoadFailed;

  /// Recovery screen reason: startup failed unexpectedly.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while starting up. Your data is safe on this device.'**
  String get startupReasonSomethingWrong;

  /// Recovery screen reason: the account's local data could not be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not open the local data for this account.'**
  String get startupReasonCouldNotOpenLocal;

  /// Recovery screen reason: preparing the local data failed.
  ///
  /// In en, this message translates to:
  /// **'We could not finish setting up this account on this device. Nothing has been deleted.'**
  String get startupReasonSetupFailed;

  /// Recovery screen reason: offline and no local data yet.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach your account, and this device doesn\'t have its data yet. If you\'ve used The Accountant before, connect to the internet and we\'ll bring your data back. New here? You can start on this device now.'**
  String get startupReasonOffline;

  /// Recovery screen reason: cloud data needs an active subscription to restore.
  ///
  /// In en, this message translates to:
  /// **'This account has data saved in the cloud. Restoring it needs an active subscription. Nothing has been deleted.'**
  String get startupReasonNeedsSubscription;

  /// Recovery screen reason: still checking the subscription before restoring.
  ///
  /// In en, this message translates to:
  /// **'This account has data in the cloud. We are still confirming your subscription so it can be restored.'**
  String get startupReasonConfirmingSubscription;

  /// Recovery screen reason: the restore threw an error.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String startupReasonRestoreFailed(String error);

  /// Recovery screen reason: cloud data exists but nothing came down.
  ///
  /// In en, this message translates to:
  /// **'This account has data in the cloud but it could not be restored yet.'**
  String get startupReasonNotRestoredYet;

  /// Shown in the system fingerprint/face prompt when unlocking the app.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to unlock The Accountant'**
  String get commonBiometricReason;

  /// Error loading the currency list.
  ///
  /// In en, this message translates to:
  /// **'Failed to load currencies'**
  String get commonLoadCurrenciesFailed;

  /// Error loading exchange rates.
  ///
  /// In en, this message translates to:
  /// **'Failed to load exchange rates'**
  String get commonLoadRatesFailed;

  /// Error refreshing exchange rates.
  ///
  /// In en, this message translates to:
  /// **'Failed to refresh exchange rates'**
  String get commonRefreshRatesFailed;

  /// Budget scope label when a budget covers every category.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get commonAllCategories;

  /// Budget scope label: number of categories (2 or more).
  ///
  /// In en, this message translates to:
  /// **'{count} categories'**
  String commonCategoryCount(int count);

  /// Subscription tier name.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get commonTierFree;

  /// Subscription tier name.
  ///
  /// In en, this message translates to:
  /// **'Premium Monthly'**
  String get commonTierMonthly;

  /// Subscription tier name.
  ///
  /// In en, this message translates to:
  /// **'Premium Yearly'**
  String get commonTierYearly;

  /// Subscription tier name.
  ///
  /// In en, this message translates to:
  /// **'Premium Lifetime'**
  String get commonTierLifetime;

  /// Error when merging a category into itself.
  ///
  /// In en, this message translates to:
  /// **'A category cannot be merged into itself.'**
  String get commonCategoryMergeSelf;

  /// Error when one of the categories to merge is gone.
  ///
  /// In en, this message translates to:
  /// **'Both categories must exist to merge them.'**
  String get commonCategoryMergeMissing;

  /// Error: the app's built-in categories cannot be merged.
  ///
  /// In en, this message translates to:
  /// **'The app\'s own categories cannot be merged.'**
  String get commonCategoryMergeSystem;

  /// Error: an income and a spending category cannot be merged.
  ///
  /// In en, this message translates to:
  /// **'Income and spending categories cannot be merged.'**
  String get commonCategoryMergeKinds;

  /// Error: categories can only be one level deep.
  ///
  /// In en, this message translates to:
  /// **'That category is inside another one, and categories are one level deep.'**
  String get commonCategoryOneLevel;

  /// Error when moving transactions into the same category.
  ///
  /// In en, this message translates to:
  /// **'Pick a different category to move them to.'**
  String get commonCategoryMoveSame;

  /// Error when one of the categories is gone.
  ///
  /// In en, this message translates to:
  /// **'Both categories must exist to move between them.'**
  String get commonCategoryMoveMissing;

  /// Error: transactions cannot be moved into or out of built-in categories.
  ///
  /// In en, this message translates to:
  /// **'The app\'s own categories cannot be moved between.'**
  String get commonCategoryMoveSystem;

  /// Error: income and spending transactions cannot swap categories.
  ///
  /// In en, this message translates to:
  /// **'Income and spending transactions cannot swap categories.'**
  String get commonCategoryMoveKinds;

  /// Error: the category was deleted.
  ///
  /// In en, this message translates to:
  /// **'That category no longer exists.'**
  String get commonCategoryGone;

  /// Error: built-in categories cannot be moved under another.
  ///
  /// In en, this message translates to:
  /// **'The app\'s own categories cannot be moved.'**
  String get commonCategoryParentSystem;

  /// Error: a category cannot be its own parent.
  ///
  /// In en, this message translates to:
  /// **'A category cannot sit inside itself.'**
  String get commonCategoryParentSelf;

  /// Error: nothing can be placed inside built-in categories.
  ///
  /// In en, this message translates to:
  /// **'Nothing can be filed inside the app\'s own categories.'**
  String get commonCategoryParentIntoSystem;

  /// Error: an income category and a spending one cannot be nested.
  ///
  /// In en, this message translates to:
  /// **'An income category and a spending one cannot be nested.'**
  String get commonCategoryParentKinds;

  /// Error: a category with subcategories must stay at the top level.
  ///
  /// In en, this message translates to:
  /// **'This category has subcategories of its own, so it stays at the top level.'**
  String get commonCategoryHasChildren;

  /// Color picker hint when a color is selected.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get commonTapToChange;

  /// Color picker hint when no color is selected.
  ///
  /// In en, this message translates to:
  /// **'Select color'**
  String get commonSelectColor;

  /// Color picker tooltip.
  ///
  /// In en, this message translates to:
  /// **'Show palette'**
  String get commonShowPalette;

  /// Color picker tooltip.
  ///
  /// In en, this message translates to:
  /// **'Custom color'**
  String get commonCustomColor;

  /// Currency picker placeholder.
  ///
  /// In en, this message translates to:
  /// **'Select currency'**
  String get commonSelectCurrency;

  /// Currency search empty state hint. Quotes the toggle label.
  ///
  /// In en, this message translates to:
  /// **'Enable \'Include crypto currencies\' to search crypto tokens.'**
  String get commonEnableCryptoHint;

  /// Default placeholder of a search field.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get commonSearchHint;

  /// Error loading the AI coach chat list.
  ///
  /// In en, this message translates to:
  /// **'Failed to load conversations.'**
  String get aiLoadConversationsFailed;

  /// Error loading one chat's messages.
  ///
  /// In en, this message translates to:
  /// **'Failed to load chat history.'**
  String get aiLoadHistoryFailed;

  /// Error when the AI assistant needs Premium.
  ///
  /// In en, this message translates to:
  /// **'Premium subscription required for AI Assistant'**
  String get aiPremiumRequired;

  /// Generic AI chat error.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get aiUnexpectedError;

  /// Error when the AI did not answer.
  ///
  /// In en, this message translates to:
  /// **'Failed to get AI response. Please try again.'**
  String get aiResponseFailed;

  /// Coach error when the AI service does not answer.
  ///
  /// In en, this message translates to:
  /// **'The AI service is not answering.'**
  String get aiServiceNotAnswering;

  /// Coach error when the streamed reply ended early.
  ///
  /// In en, this message translates to:
  /// **'The reply was cut off. Please try again.'**
  String get aiReplyCutOff;

  /// Coach error when offline.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Check your connection and try again.'**
  String get aiCouldNotReachServer;

  /// Generic coach error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get aiSomethingWentWrong;

  /// Error opening a saved chat.
  ///
  /// In en, this message translates to:
  /// **'Failed to open conversation.'**
  String get aiOpenConversationFailed;

  /// Coach notice: the confirmed change(s) were saved but the coach's reply after it failed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your change was saved, but the coach could not finish its reply. Check it in your records before asking again.} other{Your {count} changes were saved, but the coach could not finish its reply. Check them in your records before asking again.}}'**
  String aiChangesSavedReplyLost(int count);

  /// Coach notice when the reply failed for an unknown reason.
  ///
  /// In en, this message translates to:
  /// **'The AI service is not answering right now. Please try again.'**
  String get aiServiceNotAnsweringNow;

  /// Very short age of a chat in the chat list (minutes).
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String aiMinutesShort(int count);

  /// Very short age of a chat in the chat list (hours).
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String aiHoursShort(int count);

  /// Very short age of a chat in the chat list (days).
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String aiDaysShort(int count);

  /// Receipt scanner error.
  ///
  /// In en, this message translates to:
  /// **'Failed to extract text from image'**
  String get aiOcrTextFailed;

  /// Receipt scanner error.
  ///
  /// In en, this message translates to:
  /// **'Failed to extract receipt data from image'**
  String get aiOcrReceiptFailed;

  /// Value in the coach's confirmation card (e.g. auto-collect: yes).
  ///
  /// In en, this message translates to:
  /// **'yes'**
  String get coachYes;

  /// Value in the coach's confirmation card (e.g. auto-collect: no).
  ///
  /// In en, this message translates to:
  /// **'no'**
  String get coachNo;

  /// Investment trade type in the coach's confirmation card title ('Fund name: buy').
  ///
  /// In en, this message translates to:
  /// **'buy'**
  String get coachTradeBuy;

  /// Investment trade type in the coach's confirmation card title ('Fund name: sell').
  ///
  /// In en, this message translates to:
  /// **'sell'**
  String get coachTradeSell;

  /// Investment trade type in the coach's confirmation card title ('Fund name: dividend').
  ///
  /// In en, this message translates to:
  /// **'dividend'**
  String get coachTradeDividend;

  /// Error when the paying account of a plan was deleted.
  ///
  /// In en, this message translates to:
  /// **'That account no longer exists.'**
  String get planAccountGone;

  /// Error: a plan cannot be paid from a deposit/managed account.
  ///
  /// In en, this message translates to:
  /// **'A plan is paid from an ordinary account, not from a deposit.'**
  String get planPaidFromOrdinary;

  /// Error: a SIP plan needs an investment to buy.
  ///
  /// In en, this message translates to:
  /// **'Choose the fund or share the SIP buys.'**
  String get planSipChooseHolding;

  /// Error: a SIP cannot be paid from the investment's own account.
  ///
  /// In en, this message translates to:
  /// **'Pay for the SIP from another account.'**
  String get planSipPayFromOther;

  /// Error: the plan has no name.
  ///
  /// In en, this message translates to:
  /// **'Give the plan a name.'**
  String get planNeedNameError;

  /// Error: number of installments out of range.
  ///
  /// In en, this message translates to:
  /// **'The number of installments must be 1 to 1200.'**
  String get planInstallmentCountRange;

  /// Error: interval below 1.
  ///
  /// In en, this message translates to:
  /// **'The interval must be at least 1.'**
  String get planIntervalMin;

  /// Error: interest rate out of range.
  ///
  /// In en, this message translates to:
  /// **'The rate must be between 0 and 100 percent.'**
  String get planRateRange;

  /// Error: tax rate out of range.
  ///
  /// In en, this message translates to:
  /// **'The tax must be between 0 and 100 percent.'**
  String get planTaxRange;

  /// Error: provider name or reference number too long.
  ///
  /// In en, this message translates to:
  /// **'Keep the company and number under 100 characters.'**
  String get planProviderTooLong;

  /// Error: insurance plan has no premium amount.
  ///
  /// In en, this message translates to:
  /// **'Enter the premium.'**
  String get planNeedPremium;

  /// Error: plan has no installment amount.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount of each installment.'**
  String get planNeedInstallmentAmount;

  /// Error: fixed deposit or bond has no amount deposited.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount deposited.'**
  String get planNeedDeposited;

  /// Error: a fixed deposit's term must be in months or years, not weeks.
  ///
  /// In en, this message translates to:
  /// **'It runs for months or years.'**
  String get planTermMonthsOrYears;

  /// Error: loan amount is negative.
  ///
  /// In en, this message translates to:
  /// **'The amount cannot be negative.'**
  String get planAmountNotNegative;

  /// Error when taking a maturity before its date. {date} is a date.
  ///
  /// In en, this message translates to:
  /// **'{name} matures on {date}. To take the money out before then, close it early.'**
  String planMaturesOnCloseEarly(String name, String date);

  /// Error: the plan was deleted.
  ///
  /// In en, this message translates to:
  /// **'That plan no longer exists.'**
  String get planNoLongerExists;

  /// Error: reminder days before out of range.
  ///
  /// In en, this message translates to:
  /// **'Reminders can be 0 (off) to 30 days before.'**
  String get planReminderDaysRange;

  /// Error when deleting a deposit plan that still has money. {account} is an account name.
  ///
  /// In en, this message translates to:
  /// **'{name} still holds money. Close it first, which moves the money back to {account}.'**
  String planStillHoldsMoney(String name, String account);

  /// Fallback for an account name when the account is gone, used inside planStillHoldsMoney.
  ///
  /// In en, this message translates to:
  /// **'its account'**
  String get planItsAccount;

  /// Error: the plan has already ended.
  ///
  /// In en, this message translates to:
  /// **'{name} has already ended.'**
  String planAlreadyEnded(String name);

  /// Error: investment has no name.
  ///
  /// In en, this message translates to:
  /// **'Give the investment a name.'**
  String get investNeedName;

  /// Error: name over 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Keep the name under 100 characters.'**
  String get investNameTooLong;

  /// Error: ticker symbol over 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Keep the symbol under 20 characters.'**
  String get investSymbolTooLong;

  /// Error: negative price.
  ///
  /// In en, this message translates to:
  /// **'A price cannot be negative.'**
  String get investPriceNotNegative;

  /// Error: an investment or asset with this name is already tracked.
  ///
  /// In en, this message translates to:
  /// **'{name} is already tracked.'**
  String investAlreadyTracked(String name);

  /// Error: buy amount missing.
  ///
  /// In en, this message translates to:
  /// **'Enter what was paid.'**
  String get investNeedPaid;

  /// Error: units bought must be positive.
  ///
  /// In en, this message translates to:
  /// **'Units bought must be more than zero.'**
  String get investUnitsBoughtPositive;

  /// Error: cannot pay for an investment from its own account.
  ///
  /// In en, this message translates to:
  /// **'Pay for it from another account.'**
  String get investPayFromOther;

  /// Error: sale amount missing.
  ///
  /// In en, this message translates to:
  /// **'Enter what the sale brought in.'**
  String get investNeedSaleAmount;

  /// Error: units sold must be positive.
  ///
  /// In en, this message translates to:
  /// **'Units sold must be more than zero.'**
  String get investUnitsSoldPositive;

  /// Error: sale proceeds must go to another account.
  ///
  /// In en, this message translates to:
  /// **'Sell into another account.'**
  String get investSellIntoOther;

  /// Error: trying to sell more units than held. {units} is a number.
  ///
  /// In en, this message translates to:
  /// **'Only {units} units of {name} are held.'**
  String investOnlyUnitsHeld(String units, String name);

  /// Error: dividend amount missing.
  ///
  /// In en, this message translates to:
  /// **'Enter the dividend received.'**
  String get investNeedDividend;

  /// Error: dividend must go into an ordinary account.
  ///
  /// In en, this message translates to:
  /// **'Receive it into an ordinary account.'**
  String get investReceiveIntoOrdinary;

  /// Error: price must be positive.
  ///
  /// In en, this message translates to:
  /// **'A price must be more than zero.'**
  String get investPricePositive;

  /// Error: units must be positive.
  ///
  /// In en, this message translates to:
  /// **'Units must be more than zero.'**
  String get investUnitsPositive;

  /// Error: the transaction is not a buy or sell of an investment.
  ///
  /// In en, this message translates to:
  /// **'That is not a trade of an investment.'**
  String get investNotATrade;

  /// Error when deleting an investment that still has units.
  ///
  /// In en, this message translates to:
  /// **'{name} still holds units. Sell them first.'**
  String investStillHoldsUnits(String name);

  /// Error: the investment was deleted.
  ///
  /// In en, this message translates to:
  /// **'That investment no longer exists.'**
  String get investNoLongerExists;

  /// Error: asset has no name.
  ///
  /// In en, this message translates to:
  /// **'Give the asset a name.'**
  String get networthNeedAssetName;

  /// Error: negative asset value.
  ///
  /// In en, this message translates to:
  /// **'A value cannot be negative.'**
  String get networthValueNotNegative;

  /// Error: purchase price of an asset missing.
  ///
  /// In en, this message translates to:
  /// **'Enter what was paid for it.'**
  String get networthNeedPaidFor;

  /// Error: an asset must be paid from an ordinary account.
  ///
  /// In en, this message translates to:
  /// **'Pay for it from an ordinary account.'**
  String get networthPayFromOrdinary;

  /// Error: asset value missing.
  ///
  /// In en, this message translates to:
  /// **'Enter what it is worth.'**
  String get networthNeedWorth;

  /// Error: sale price of an asset missing.
  ///
  /// In en, this message translates to:
  /// **'Enter what it was sold for.'**
  String get networthNeedSoldFor;

  /// Error: sale proceeds must go into an ordinary account.
  ///
  /// In en, this message translates to:
  /// **'Receive the money into an ordinary account.'**
  String get networthReceiveIntoOrdinary;

  /// Error when deleting an asset that still has value.
  ///
  /// In en, this message translates to:
  /// **'{name} is still worth something. Sell it, or set its value to zero, first.'**
  String networthStillWorth(String name);

  /// Error: the asset is closed or deleted.
  ///
  /// In en, this message translates to:
  /// **'That asset is no longer tracked.'**
  String get networthAssetGone;

  /// Error: zakat payment amount missing.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount paid.'**
  String get zakatNeedAmountPaid;

  /// Error: zakat must be paid from an ordinary account.
  ///
  /// In en, this message translates to:
  /// **'Pay it from an ordinary account.'**
  String get zakatPayFromOrdinary;

  /// Notification title on the zakat date.
  ///
  /// In en, this message translates to:
  /// **'Your zakat is due today'**
  String get zakatReminderTitleToday;

  /// Notification title a few days before the zakat date.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Zakat due in 1 day} other{Zakat due in {count} days}}'**
  String zakatReminderTitleIn(int count);

  /// Notification body on the zakat date.
  ///
  /// In en, this message translates to:
  /// **'Your zakat year completes today. Tap to see what is due.'**
  String get zakatReminderBodyToday;

  /// Notification body a few days before the zakat date. {date} is like 'Friday, Mar 6'.
  ///
  /// In en, this message translates to:
  /// **'Your zakat year completes on {date}. Tap to see what is due.'**
  String zakatReminderBodyOn(String date);

  /// Error state when checking budgets for alerts failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to check budgets'**
  String get budgetCheckFailed;

  /// Error state when budgets fail to load.
  ///
  /// In en, this message translates to:
  /// **'Failed to load budgets'**
  String get budgetLoadFailed;

  /// Error when adding a budget failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add budget'**
  String get budgetAddFailed;

  /// Error: the budget being edited was not found.
  ///
  /// In en, this message translates to:
  /// **'Budget not found'**
  String get budgetNotFound;

  /// Error when updating a budget failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update budget'**
  String get budgetUpdateFailed;

  /// Error when deleting a budget failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete budget'**
  String get budgetDeleteFailed;

  /// Title of the budget form when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit budget'**
  String get budgetEdit;

  /// Validation: budget name empty.
  ///
  /// In en, this message translates to:
  /// **'Give the budget a name'**
  String get budgetNeedName;

  /// Validation: amount field empty or invalid (budget and goal forms).
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get budgetEnterAmount;

  /// Validation: budget amount must be positive.
  ///
  /// In en, this message translates to:
  /// **'The amount must be more than zero'**
  String get budgetAmountMoreThanZero;

  /// Section label: this budget tracks income.
  ///
  /// In en, this message translates to:
  /// **'Tracking earnings'**
  String get budgetTrackingEarnings;

  /// Section label: this budget tracks spending.
  ///
  /// In en, this message translates to:
  /// **'Tracking spending'**
  String get budgetTrackingSpending;

  /// Section label for how a budget repeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get budgetRepeats;

  /// Validation: repeat interval over 999.
  ///
  /// In en, this message translates to:
  /// **'Too big'**
  String get budgetTooBig;

  /// Section label for budget start date.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get budgetStarts;

  /// Section label for a one-off budget's end date.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get budgetEnds;

  /// Section label for when a repeating budget stops.
  ///
  /// In en, this message translates to:
  /// **'Stops repeating'**
  String get budgetStopsRepeating;

  /// Shown when a budget has no end date.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get budgetNever;

  /// Budget form: no categories selected means all.
  ///
  /// In en, this message translates to:
  /// **'Categories: all of them'**
  String get budgetCategoriesAll;

  /// Budget form: number of categories selected.
  ///
  /// In en, this message translates to:
  /// **'Categories: {count} selected'**
  String budgetCategoriesSelected(int count);

  /// Budget form: there are no income categories.
  ///
  /// In en, this message translates to:
  /// **'No income categories yet.'**
  String get budgetNoIncomeCategories;

  /// Budget form: there are no expense categories.
  ///
  /// In en, this message translates to:
  /// **'No expense categories yet.'**
  String get budgetNoExpenseCategories;

  /// Budget form hint under the category chips.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to watch every category. Anything filed inside a chosen category counts toward it too.'**
  String get budgetCategoriesHint;

  /// Budget form: no accounts selected means all.
  ///
  /// In en, this message translates to:
  /// **'Accounts: all of them'**
  String get budgetAccountsAll;

  /// Budget form: number of accounts selected.
  ///
  /// In en, this message translates to:
  /// **'Accounts: {count} selected'**
  String budgetAccountsSelected(int count);

  /// Subtitle of the carry-over switch on the budget form.
  ///
  /// In en, this message translates to:
  /// **'Anything unspent is added to the next period. Going over does not carry a debt forward.'**
  String get budgetRolloverHint;

  /// Repeat option: daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get budgetPeriodDaily;

  /// Repeat option: every two weeks.
  ///
  /// In en, this message translates to:
  /// **'Fortnightly'**
  String get budgetPeriodFortnightly;

  /// Repeat option: a single custom span.
  ///
  /// In en, this message translates to:
  /// **'One-off'**
  String get budgetPeriodOneOff;

  /// Unit after 'Every [n]' on the budget form.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get budgetUnitDays;

  /// Unit after 'Every [n]' on the budget form.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get budgetUnitWeeks;

  /// Unit after 'Every [n]' on the budget form.
  ///
  /// In en, this message translates to:
  /// **'fortnights'**
  String get budgetUnitFortnights;

  /// Unit after 'Every [n]' on the budget form.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get budgetUnitMonths;

  /// Unit after 'Every [n]' on the budget form.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get budgetUnitYears;

  /// Message: a one-off budget has no end date.
  ///
  /// In en, this message translates to:
  /// **'A one-off budget needs an end date.'**
  String get budgetOneOffNeedsEnd;

  /// Message: budget end date is not after its start date.
  ///
  /// In en, this message translates to:
  /// **'The end date has to come after the start date.'**
  String get budgetEndAfterStart;

  /// Message when saving a budget fails.
  ///
  /// In en, this message translates to:
  /// **'Could not save the budget.'**
  String get budgetSaveFailed;

  /// Budget detail: the current period.
  ///
  /// In en, this message translates to:
  /// **'This period'**
  String get budgetThisPeriod;

  /// Budget detail: how many periods back is shown.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 period ago} other{{count} periods ago}}'**
  String budgetPeriodsAgo(int count);

  /// A date range, start and end are formatted dates.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String budgetDateRange(String start, String end);

  /// Under the spent amount: 'of' the budget limit.
  ///
  /// In en, this message translates to:
  /// **'of {limit}'**
  String budgetOfLimit(String limit);

  /// Under the spent amount: the limit including money carried over from the last period.
  ///
  /// In en, this message translates to:
  /// **'of {limit} including {carried} carried over'**
  String budgetOfLimitCarried(String limit, String carried);

  /// Budget detail: spending without a category.
  ///
  /// In en, this message translates to:
  /// **'Uncategorised'**
  String get budgetUncategorised;

  /// Budget detail: amount over the limit.
  ///
  /// In en, this message translates to:
  /// **'{amount} over the limit.'**
  String budgetOverTheLimit(String amount);

  /// Budget detail: amount left and a daily allowance.
  ///
  /// In en, this message translates to:
  /// **'{left} left, about {daily} a day.'**
  String budgetLeftPerDay(String left, String daily);

  /// Budget detail: amount left.
  ///
  /// In en, this message translates to:
  /// **'{left} left.'**
  String budgetLeftPlain(String left);

  /// Budget detail: average spending per period.
  ///
  /// In en, this message translates to:
  /// **'Averaging {amount} a period.'**
  String budgetAveraging(String amount);

  /// Budget forecast warning title.
  ///
  /// In en, this message translates to:
  /// **'Heading for {amount} over'**
  String budgetHeadingOver(String amount);

  /// Budget forecast explanation, counting payments already scheduled.
  ///
  /// In en, this message translates to:
  /// **'At this rate, and counting {scheduled} already scheduled before the period ends.'**
  String budgetForecastScheduled(String scheduled);

  /// Budget forecast explanation.
  ///
  /// In en, this message translates to:
  /// **'At this rate, by the end of the period.'**
  String get budgetForecastPlain;

  /// Explains category caps when a budget has none.
  ///
  /// In en, this message translates to:
  /// **'A budget says whether the period is overspent. A cap says where: a food budget on track overall can still be mostly takeaway.'**
  String get budgetCapsExplain;

  /// Cap form field label: a percentage of the budget.
  ///
  /// In en, this message translates to:
  /// **'Percent of budget'**
  String get budgetPercentOfBudget;

  /// Budget list title when showing archived budgets.
  ///
  /// In en, this message translates to:
  /// **'Archived budgets'**
  String get budgetArchivedTitle;

  /// Tooltip: switch the list back to active items.
  ///
  /// In en, this message translates to:
  /// **'Show active'**
  String get budgetShowActive;

  /// Tooltip: switch the list to archived items.
  ///
  /// In en, this message translates to:
  /// **'Show archived'**
  String get budgetShowArchived;

  /// Budget menu: unpin from the top.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get budgetUnpin;

  /// Budget menu: pin to the top of the list.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get budgetPinToTop;

  /// Budget menu subtitle for Restore.
  ///
  /// In en, this message translates to:
  /// **'Start counting it again'**
  String get budgetStartCounting;

  /// Budget menu subtitle for Archive.
  ///
  /// In en, this message translates to:
  /// **'Keep its history, stop counting it'**
  String get budgetStopCounting;

  /// Confirmation body when deleting a budget.
  ///
  /// In en, this message translates to:
  /// **'The budget goes, your transactions stay. Nothing you have recorded is removed.'**
  String get budgetDeleteBody;

  /// Empty state title when nothing is archived (budgets or goals).
  ///
  /// In en, this message translates to:
  /// **'Nothing archived'**
  String get budgetNothingArchived;

  /// Empty state title on the budget list.
  ///
  /// In en, this message translates to:
  /// **'No budgets yet'**
  String get budgetNoneYet;

  /// Empty state message for archived budgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets you archive are kept here.'**
  String get budgetArchivedEmptyHint;

  /// Empty state message on the budget list.
  ///
  /// In en, this message translates to:
  /// **'Set a limit for a category and see how the month is going.'**
  String get budgetEmptyHint;

  /// Home error when financial data fails to load. {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'Failed to load financial data: {error}'**
  String dashLoadFailed(String error);

  /// Name shown for a category that cannot be found.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get categoryUnknown;

  /// Credit card tile on home: credit available.
  ///
  /// In en, this message translates to:
  /// **'Available: {amount}'**
  String dashCardAvailable(String amount);

  /// Credit card tile on home: the card is in credit, and credit available.
  ///
  /// In en, this message translates to:
  /// **'In credit · Available: {amount}'**
  String dashCardInCreditAvailable(String amount);

  /// Short account type badge on home cards.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get dashTypeBank;

  /// Short account type badge on home cards: credit card.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get dashTypeCredit;

  /// Short account type badge on home cards: subscriptions account.
  ///
  /// In en, this message translates to:
  /// **'Subs'**
  String get dashTypeSubs;

  /// Short account type badge on home cards: deposit (DPS/FDR) account.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get dashTypeDeposit;

  /// Short account type badge on home cards: investment account.
  ///
  /// In en, this message translates to:
  /// **'Invest'**
  String get dashTypeInvest;

  /// Short account type badge on home cards: asset.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get dashTypeAsset;

  /// Tile at the end of the home account cards. Keep the line break.
  ///
  /// In en, this message translates to:
  /// **'Add\nAccount'**
  String get dashAddAccountTile;

  /// Error state when categories fail to load.
  ///
  /// In en, this message translates to:
  /// **'Failed to load categories'**
  String get categoryLoadFailed;

  /// Error when adding a category failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add category'**
  String get categoryAddFailed;

  /// Error: the category being edited was not found.
  ///
  /// In en, this message translates to:
  /// **'Category not found'**
  String get categoryNotFound;

  /// Error when updating a category failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update category'**
  String get categoryUpdateFailed;

  /// Error: built-in categories cannot be deleted.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete the app\'s own categories'**
  String get categoryCannotDeleteSystem;

  /// Error: a category that still has transactions cannot be deleted.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete a category with transactions; move or delete them first'**
  String get categoryCannotDeleteWithTransactions;

  /// Error when deleting a category failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete category'**
  String get categoryDeleteFailed;

  /// Snackbar when saving a category fails. {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'Failed to save category: {error}'**
  String categorySaveFailed(String error);

  /// Category form title when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get categoryEditTitle;

  /// Category form title when creating.
  ///
  /// In en, this message translates to:
  /// **'New Category'**
  String get categoryNewTitle;

  /// Category form section: which parent category it sits in.
  ///
  /// In en, this message translates to:
  /// **'Part of'**
  String get categoryPartOf;

  /// Preview text before a category name is typed.
  ///
  /// In en, this message translates to:
  /// **'Category Name'**
  String get categoryNamePlaceholder;

  /// Save button when editing a category.
  ///
  /// In en, this message translates to:
  /// **'Update Category'**
  String get categoryUpdate;

  /// Save button when creating a category.
  ///
  /// In en, this message translates to:
  /// **'Create Category'**
  String get categoryCreate;

  /// Error when reports fail to load. {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'Failed to load reports: {error}'**
  String reportLoadFailed(String error);

  /// Goal form title when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get goalEdit;

  /// Validation: goal name empty.
  ///
  /// In en, this message translates to:
  /// **'Give the goal a name'**
  String get goalNeedName;

  /// Validation: goal target must be positive.
  ///
  /// In en, this message translates to:
  /// **'The target must be more than zero'**
  String get goalTargetMoreThanZero;

  /// Shown when a goal has no target date.
  ///
  /// In en, this message translates to:
  /// **'No deadline'**
  String get goalNoDeadline;

  /// Message: goal target date is not after its start date.
  ///
  /// In en, this message translates to:
  /// **'The target date has to come after the start date.'**
  String get goalTargetDateAfterStart;

  /// Message when saving a goal fails.
  ///
  /// In en, this message translates to:
  /// **'Could not save the goal.'**
  String get goalSaveFailed;

  /// Goal list title when showing archived goals.
  ///
  /// In en, this message translates to:
  /// **'Archived goals'**
  String get goalArchivedTitle;

  /// Goal menu: stop showing it on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Hide from home'**
  String get goalHideFromHome;

  /// Goal menu: show it on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Show on home'**
  String get goalShowOnHome;

  /// Goal list: the goal is reached.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get goalReached;

  /// Goal list: amount still to save.
  ///
  /// In en, this message translates to:
  /// **'{amount} to go'**
  String goalToGo(String amount);

  /// Empty state title on the goal list.
  ///
  /// In en, this message translates to:
  /// **'No goals yet'**
  String get goalNoneYet;

  /// Empty state message for archived goals.
  ///
  /// In en, this message translates to:
  /// **'Goals you archive are kept here.'**
  String get goalArchivedEmptyHint;

  /// Empty state message on the goal list.
  ///
  /// In en, this message translates to:
  /// **'Name something you are saving for, then link the transactions that go toward it.'**
  String get goalEmptyHint;

  /// Goal list: saved so far out of the target.
  ///
  /// In en, this message translates to:
  /// **'{saved} of {target}'**
  String goalSavedOfTarget(String saved, String target);

  /// Goal detail: under the saved amount, 'of' the target.
  ///
  /// In en, this message translates to:
  /// **'of {target}'**
  String goalOfTarget(String target);

  /// Goal detail when the goal is reached.
  ///
  /// In en, this message translates to:
  /// **'Reached. Nicely done.'**
  String get goalReachedNicelyDone;

  /// Goal detail: amount still to save.
  ///
  /// In en, this message translates to:
  /// **'{amount} still to go.'**
  String goalStillToGo(String amount);

  /// Goal detail: how much to save each day to reach the goal on time.
  ///
  /// In en, this message translates to:
  /// **'{amount} a day to arrive on time.'**
  String goalDailyToArrive(String amount);

  /// Goal detail when no transactions are linked yet.
  ///
  /// In en, this message translates to:
  /// **'Nothing linked yet. Pick this goal on a transaction and it will show up here.'**
  String get goalNothingLinked;

  /// Confirmation body when deleting a goal.
  ///
  /// In en, this message translates to:
  /// **'The goal goes, your transactions stay. They are simply no longer counted toward it.'**
  String get goalDeleteBody;

  /// Goal plan: number of payments and the size of each.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 payment of {amount}} other{{count} payments of {amount}}}'**
  String goalPaymentsOf(int count, String amount);

  /// Goal plan: when the goal will be reached. {date} is a formatted date.
  ///
  /// In en, this message translates to:
  /// **'Finishing around {date}.'**
  String goalFinishingAround(String date);

  /// Error: a goal could not be found. {id} is an internal id.
  ///
  /// In en, this message translates to:
  /// **'Objective not found: {id}'**
  String goalNotFound(String id);

  /// A loan objective is fully paid.
  ///
  /// In en, this message translates to:
  /// **'Paid off!'**
  String get goalPaidOff;

  /// A goal is complete.
  ///
  /// In en, this message translates to:
  /// **'Completed!'**
  String get goalCompleted;

  /// Progress of a goal. {percent} is a whole number.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String goalPercentComplete(String percent);

  /// Time left on a goal, in weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week left} other{{count} weeks left}}'**
  String goalWeeksLeft(int count);

  /// Time left on a goal, in months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month left} other{{count} months left}}'**
  String goalMonthsLeft(int count);

  /// Time left on a goal, in years. {years} is a decimal like 1.5.
  ///
  /// In en, this message translates to:
  /// **'{years} years left'**
  String goalYearsLeft(String years);

  /// Name for a recurring bill without a title.
  ///
  /// In en, this message translates to:
  /// **'Recurring Bill'**
  String get subRecurringBill;

  /// Subscription frequency: every n days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every 1 day} other{Every {count} days}}'**
  String subEveryDays(int count);

  /// Subscription frequency: every n weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every 1 week} other{Every {count} weeks}}'**
  String subEveryWeeks(int count);

  /// Subscription frequency: every n months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every 1 month} other{Every {count} months}}'**
  String subEveryMonths(int count);

  /// Subscription frequency: every n years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every 1 year} other{Every {count} years}}'**
  String subEveryYears(int count);

  /// Subscription frequency with an unknown unit. {unit} is a raw stored value.
  ///
  /// In en, this message translates to:
  /// **'Every {count} {unit}'**
  String subEveryOther(int count, String unit);

  /// Error when subscriptions fail to load. {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'Failed to load subscriptions: {error}'**
  String subLoadFailed(String error);

  /// Error when pausing a subscription fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to pause subscription: {error}'**
  String subPauseFailed(String error);

  /// Error when resuming a subscription fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to resume subscription: {error}'**
  String subResumeFailed(String error);

  /// Error when updating a subscription fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to update subscription: {error}'**
  String subUpdateFailed(String error);

  /// Error when cancelling a subscription fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel subscription: {error}'**
  String subCancelFailed(String error);

  /// Section header with the number of active subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Active ({count})'**
  String subActiveCount(int count);

  /// Section header with the number of paused subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Paused ({count})'**
  String subPausedCount(int count);

  /// Empty state title on the subscriptions screen.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions or bills'**
  String get subEmptyTitle;

  /// Empty state message on the subscriptions screen.
  ///
  /// In en, this message translates to:
  /// **'Add subscription or recurring bill transactions to track them here'**
  String get subEmptyBody;

  /// Summary card title: monthly recurring cost.
  ///
  /// In en, this message translates to:
  /// **'Recurring Cost'**
  String get subRecurringCost;

  /// Summary card: yearly cost.
  ///
  /// In en, this message translates to:
  /// **'{amount} / year'**
  String subPerYear(String amount);

  /// Summary stat label: active subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get subActive;

  /// Subscription card: date of the next payment.
  ///
  /// In en, this message translates to:
  /// **'Next {date}'**
  String subNext(String date);

  /// Subscription menu: resume a paused subscription.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get subResume;

  /// Subscription menu: pause a subscription.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get subPause;

  /// Dialog title and button: cancel a recurring bill.
  ///
  /// In en, this message translates to:
  /// **'Cancel Recurring Bill'**
  String get subCancelBillTitle;

  /// Dialog title and button: cancel a subscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get subCancelSubTitle;

  /// Confirmation body when cancelling a subscription.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel \"{name}\"? This will stop all future recurring payments.'**
  String subCancelConfirm(String name);

  /// Snackbar after cancelling a subscription.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" cancelled'**
  String subCancelled(String name);

  /// Snackbar when saving subscription changes fails. {error} is technical detail.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String subSaveError(String error);

  /// Edit sheet title for a recurring bill.
  ///
  /// In en, this message translates to:
  /// **'Edit Recurring Bill'**
  String get subEditBill;

  /// Edit sheet title for a subscription.
  ///
  /// In en, this message translates to:
  /// **'Edit Subscription'**
  String get subEditSub;

  /// Unit after the interval stepper (count is the interval).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String subUnitDay(int count);

  /// Unit after the interval stepper (count is the interval).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{week} other{weeks}}'**
  String subUnitWeek(int count);

  /// Unit after the interval stepper (count is the interval).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{month} other{months}}'**
  String subUnitMonth(int count);

  /// Unit after the interval stepper (count is the interval).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{year} other{years}}'**
  String subUnitYear(int count);

  /// Subscription end date. {date} is a formatted date.
  ///
  /// In en, this message translates to:
  /// **'Ends: {date}'**
  String subEndsOn(String date);

  /// Subscription has no end date.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get subNoEndDate;

  /// No description provided for @themeAccentAlpine.
  ///
  /// In en, this message translates to:
  /// **'Alpine'**
  String get themeAccentAlpine;

  /// No description provided for @themeDisplayMode.
  ///
  /// In en, this message translates to:
  /// **'Display mode'**
  String get themeDisplayMode;

  /// No description provided for @themeColorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color theme'**
  String get themeColorTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get themeDefaultLabel;

  /// No description provided for @themeReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get themeReset;

  /// No description provided for @themeAllIncluded.
  ///
  /// In en, this message translates to:
  /// **'All themes included with Premium'**
  String get themeAllIncluded;

  /// No description provided for @themeNetWorthPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview of the theme on Today'**
  String get themeNetWorthPreview;

  /// No description provided for @walkthroughWalletsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your wallets'**
  String get walkthroughWalletsTitle;

  /// No description provided for @walkthroughWalletsBody.
  ///
  /// In en, this message translates to:
  /// **'Every account and its balance, plus upcoming payments, goals and budgets.'**
  String get walkthroughWalletsBody;

  /// No description provided for @paywallHeadline.
  ///
  /// In en, this message translates to:
  /// **'See where your money goes each month.'**
  String get paywallHeadline;

  /// No description provided for @paywallHeadlineMember.
  ///
  /// In en, this message translates to:
  /// **'Premium is yours.'**
  String get paywallHeadlineMember;

  /// No description provided for @paywallRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get paywallRestorePurchases;

  /// No description provided for @paywallChoosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose a plan'**
  String get paywallChoosePlan;

  /// No description provided for @paywallMonthlyEquivalent.
  ///
  /// In en, this message translates to:
  /// **'{price}/mo billed yearly'**
  String paywallMonthlyEquivalent(Object price);

  /// No description provided for @paywallSavePercent.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String paywallSavePercent(Object percent);

  /// No description provided for @paywallWhatElse.
  ///
  /// In en, this message translates to:
  /// **'What else is included?'**
  String get paywallWhatElse;

  /// No description provided for @paywallYourBenefits.
  ///
  /// In en, this message translates to:
  /// **'Your benefits'**
  String get paywallYourBenefits;

  /// No description provided for @paywallFaqSaveQ.
  ///
  /// In en, this message translates to:
  /// **'How much does yearly save?'**
  String get paywallFaqSaveQ;

  /// No description provided for @paywallFaqSaveA.
  ///
  /// In en, this message translates to:
  /// **'Twelve monthly payments come to {monthlyTotal}. The yearly plan is {yearly}, so you keep {saved} over a year.'**
  String paywallFaqSaveA(Object monthlyTotal, Object saved, Object yearly);

  /// No description provided for @paywallFaqCancelQ.
  ///
  /// In en, this message translates to:
  /// **'Can I cancel anytime?'**
  String get paywallFaqCancelQ;

  /// No description provided for @paywallFaqCancelA.
  ///
  /// In en, this message translates to:
  /// **'Yes. Turn off renewal in your app store’s subscription settings, and you keep access until the period you paid for ends. Lifetime access never renews.'**
  String get paywallFaqCancelA;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'am',
    'bn',
    'de',
    'en',
    'fa',
    'fr',
    'hi',
    'ms',
    'pt',
    'sw',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return L10nAm();
    case 'bn':
      return L10nBn();
    case 'de':
      return L10nDe();
    case 'en':
      return L10nEn();
    case 'fa':
      return L10nFa();
    case 'fr':
      return L10nFr();
    case 'hi':
      return L10nHi();
    case 'ms':
      return L10nMs();
    case 'pt':
      return L10nPt();
    case 'sw':
      return L10nSw();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
