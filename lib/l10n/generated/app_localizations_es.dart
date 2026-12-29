// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class L10nEs extends L10n {
  L10nEs([String locale = 'es']) : super(locale);

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionConfirm => 'Confirmar';

  @override
  String get dateToday => 'Hoy';

  @override
  String get dateYesterday => 'Ayer';

  @override
  String get dateTomorrow => 'Mañana';

  @override
  String get navTransactions => 'Movimientos';

  @override
  String get settingsRegionalTitle => 'Ajustes regionales';

  @override
  String get settingsSectionCurrency => 'MONEDA';

  @override
  String get settingsSectionDisplayFormat => 'FORMATO';

  @override
  String get settingsSectionLanguage => 'IDIOMA';

  @override
  String get settingsDefaultCurrency => 'Moneda predeterminada';

  @override
  String get settingsExchangeRates => 'Tipos de cambio';

  @override
  String get settingsExchangeRatesSubtitle =>
      'Gestiona las tasas de conversión';

  @override
  String get settingsDateFormat => 'Formato de fecha';

  @override
  String get settingsNumberFormat => 'Formato de números';

  @override
  String get settingsCurrencySymbol => 'Símbolo de moneda';

  @override
  String get settingsTimeFormat => 'Formato de hora';

  @override
  String get settingsFirstDayOfWeek => 'Primer día de la semana';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsPreview => 'Vista previa';

  @override
  String get previewDate => 'Fecha';

  @override
  String get previewTime => 'Hora';

  @override
  String get previewAmount => 'Importe';

  @override
  String get previewWeekStarts => 'Esta semana empieza';

  @override
  String get choiceMatchMyPhone => 'Igual que mi teléfono';

  @override
  String get symbolBeforeAmount => 'Antes del importe';

  @override
  String get symbolAfterAmount => 'Después del importe';

  @override
  String get time12Hour => '12 horas (1:30 PM)';

  @override
  String get time24Hour => '24 horas (13:30)';

  @override
  String get weekdayMonday => 'Lunes';

  @override
  String get weekdaySaturday => 'Sábado';

  @override
  String get weekdaySunday => 'Domingo';

  @override
  String get selectDateFormat => 'Elige el formato de fecha';

  @override
  String get selectNumberFormat => 'Elige el formato de números';

  @override
  String get selectCurrency => 'Elige la moneda';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageSystem => 'Igual que mi teléfono';

  @override
  String get sectionAccount => 'CUENTA';

  @override
  String get sectionDataManagement => 'GESTIÓN DE DATOS';

  @override
  String get sectionHelpSupport => 'AYUDA Y SOPORTE';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsBackupRestore => 'Copia y restauración';

  @override
  String get settingsBackupRestoreSubtitle =>
      'Un archivo que guardas tú o copias automáticas en Google Drive';

  @override
  String get settingsImportStatement => 'Importar un extracto';

  @override
  String get settingsImportStatementSubtitle =>
      'Trae un CSV de tu banco: lo configuras una vez y se recuerda';

  @override
  String get settingsExportData => 'Exportar datos';

  @override
  String get settingsRecentlyDeleted => 'Eliminados recientemente';

  @override
  String get settingsRecentlyDeletedSubtitle =>
      'Recupera algo eliminado en los últimos treinta días';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get dashCreditDebt => 'Deudas y préstamos';

  @override
  String get dashSubscriptions => 'Suscripciones';

  @override
  String get moneyIncome => 'Ingresos';

  @override
  String get dashExpenses => 'Gastos';

  @override
  String get dashSpendingOverview => 'Resumen de gastos';

  @override
  String get dashBudgetProgress => 'Avance del presupuesto';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String txDeleteManyTitle(int count) {
    return '¿Eliminar $count movimientos?';
  }

  @override
  String get txDeleteManyBody =>
      'Los saldos se recalculan. Si hay alguna transferencia, su otra mitad también se elimina.';

  @override
  String get txMoveToAccount => 'Pasar a otra cuenta';

  @override
  String get txDeleted => 'Movimiento eliminado';

  @override
  String txDeleteFailed(String error) {
    return 'No se pudo eliminar el movimiento: $error';
  }

  @override
  String txSelectedCount(int count) {
    return 'Seleccionados: $count';
  }

  @override
  String get txActions => 'Acciones';

  @override
  String get txChangeCategory => 'Cambiar categoría';

  @override
  String get txChangeDate => 'Cambiar fecha';

  @override
  String get txMarkAsPaid => 'Marcar como pagado';

  @override
  String get txMarkAsCorrection => 'Marcar como ajuste de saldo';

  @override
  String get txMarkAsCorrectionTitle => '¿No es ingreso ni gasto?';

  @override
  String get txMarkAsCorrectionBody =>
      'Úsalo para dinero que no ganaste ni gastaste, como cuando sube el límite de una tarjeta. El saldo no cambia; solo deja de contar como ingreso o gasto.';

  @override
  String get txMarkedAsCorrection => 'Ahora es un ajuste de saldo.';

  @override
  String get txMarkAsCorrectionFailed => 'Este no puede ser un ajuste.';

  @override
  String get txDuplicate => 'Duplicar';

  @override
  String get filterTitle => 'Filtrar';

  @override
  String get filterDirection => 'Dirección';

  @override
  String get filterState => 'Estado';

  @override
  String get filterKind => 'Tipo';

  @override
  String get filterTransfers => 'Transferencias';

  @override
  String get filterAccounts => 'Cuentas';

  @override
  String get filterCategories => 'Categorías';

  @override
  String get filterDates => 'Fechas';

  @override
  String get filterBudget => 'Presupuesto';

  @override
  String get filterGoal => 'Meta';

  @override
  String get filterNone => 'Ninguno';

  @override
  String get filterThisMonth => 'Este mes';

  @override
  String get filterLastMonth => 'Mes pasado';

  @override
  String get filterLast3Months => 'Últimos 3 meses';

  @override
  String get filterThisYear => 'Este año';

  @override
  String filterShowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count movimientos',
      one: 'Ver 1 movimiento',
      zero: 'Ningún movimiento coincide',
    );
    return '$_temp0';
  }

  @override
  String get filterClear => 'Limpiar';

  @override
  String get filterNoMatches => 'Sin resultados';

  @override
  String get filterAny => 'Cualquiera';

  @override
  String get filterSpent => 'Gastos';

  @override
  String get filterEarned => 'Ingresos';

  @override
  String get filterHidden => 'Ocultas';

  @override
  String get filterIncluded => 'Incluidas';

  @override
  String get filterOnly => 'Solo estas';

  @override
  String get filterFrom => 'Desde';

  @override
  String get filterTo => 'Hasta';

  @override
  String get actionApply => 'Aplicar';

  @override
  String get filterPaid => 'Pagado';

  @override
  String get filterNotYet => 'Pendiente';

  @override
  String get filterSkipped => 'Omitido';

  @override
  String get filterAmount => 'Importe';

  @override
  String get actionEdit => 'Editar';

  @override
  String get entityBudget => 'Presupuesto';

  @override
  String get budgetGone => 'Este presupuesto ya no existe.';

  @override
  String get budgetEarlier => 'Anterior';

  @override
  String get budgetLater => 'Siguiente';

  @override
  String get budgetWhereItWent => 'En qué se fue';

  @override
  String get budgetRecentPeriods => 'Períodos recientes';

  @override
  String get budgetCaps => 'Topes';

  @override
  String get actionAdd => 'Añadir';

  @override
  String get budgetNoCategoriesToCap =>
      'Este presupuesto aún no tiene categorías a las que poner tope.';

  @override
  String get budgetCapACategory => 'Poner tope a una categoría';

  @override
  String get entityCategory => 'Categoría';

  @override
  String get budgetAsShare => 'Como parte del presupuesto';

  @override
  String get budgetAsShareHint => 'Cambia junto con el presupuesto';

  @override
  String get actionSet => 'Fijar';

  @override
  String get budgetAcrossPeriod => 'A lo largo del período';

  @override
  String get budgetPreviousPeriod => 'Período anterior';

  @override
  String get budgetEvenPace => 'Ritmo constante';

  @override
  String get budgetNew => 'Nuevo presupuesto';

  @override
  String get budgetCreate => 'Crear un presupuesto';

  @override
  String budgetDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get entityAccount => 'Cuenta';

  @override
  String get entityTransaction => 'Movimiento';

  @override
  String get walletGone => 'Esta cuenta ya no existe.';

  @override
  String get walletCorrectBalance => 'Ajustar el saldo';

  @override
  String get walletCorrectBalanceSubtitle =>
      'Registra la diferencia con el saldo real';

  @override
  String get walletMergeInto => 'Unir con otra cuenta';

  @override
  String get walletInThisMonth => 'Entró este mes';

  @override
  String get walletOutThisMonth => 'Salió este mes';

  @override
  String get walletRecentActivity => 'Actividad reciente';

  @override
  String get walletNoOtherAccount => 'No hay otra cuenta con la que unirla.';

  @override
  String get walletMergeIntoTitle => 'Unir con';

  @override
  String get walletMergeAction => 'Unir';

  @override
  String walletMerged(int count, String target) {
    return 'Movimientos pasados a $target: $count.';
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
      other: 'Se eliminaron $removed transferencias entre las dos cuentas',
      one: 'Se eliminó una transferencia entre las dos cuentas',
    );
    return 'Movimientos pasados a $target: $count. $_temp0, al quedar sin dos extremos.';
  }

  @override
  String get walletRealBalance => 'Saldo real';

  @override
  String get walletCorrectAction => 'Ajustar';

  @override
  String get txGone => 'Este movimiento ya no existe.';

  @override
  String get txKind => 'Tipo';

  @override
  String get txState => 'Estado';

  @override
  String get txWasDue => 'Vencía';

  @override
  String get txNotes => 'Notas';

  @override
  String get txDeleteOneTitle => '¿Eliminar este movimiento?';

  @override
  String get rulesTitle => 'Reglas por concepto';

  @override
  String get rulesAdd => 'Añadir regla';

  @override
  String rulesRemoved(String title) {
    return 'Se quitó la regla de $title';
  }

  @override
  String get rulesWhenTitleSays => 'Cuando el concepto dice';

  @override
  String get rulesMatchExactly => 'Coincidencia exacta';

  @override
  String get rulesChooseCategory => 'Elegir categoría';

  @override
  String get actionSave => 'Guardar';

  @override
  String get goalNew => 'Nueva meta';

  @override
  String get goalLoadFailed => 'No se pudieron cargar tus metas.';

  @override
  String get goalCreate => 'Crear una meta';

  @override
  String get trashTitle => 'Eliminados recientemente';

  @override
  String get trashRestore => 'Restaurar';

  @override
  String get trashRestored => 'Restaurado.';

  @override
  String get payTitle => 'Métodos de pago';

  @override
  String get payDefault => 'Predeterminado';

  @override
  String get payAddOne => 'Añadir uno';

  @override
  String payDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get payName => 'Nombre';

  @override
  String get payNameHint => 'Débito de diario';

  @override
  String get payKind => 'Tipo';

  @override
  String get payBankOrIssuer => 'Banco o emisor';

  @override
  String get payLastFour => 'Últimos cuatro dígitos';

  @override
  String get payUseByDefault => 'Usar por defecto';

  @override
  String get backupChecking => 'Comprobando…';

  @override
  String get backupLoading => 'Cargando…';

  @override
  String get backupSaveACopy => 'Guardar una copia';

  @override
  String get backupAutomaticBackups => 'Copias automáticas';

  @override
  String get backupHowManyBackupsToKeep => 'Cuántas copias conservar';

  @override
  String get backupSaveABackupFile => 'Guardar un archivo de copia';

  @override
  String get backupShareItToFilesEmail =>
      'Compártelo en Archivos, por correo o donde quieras';

  @override
  String get backupRestoreFromAFile => 'Restaurar desde un archivo';

  @override
  String get backupReplacesEverythingCurrentlyOnThis =>
      'Reemplaza todo lo que hay en este dispositivo';

  @override
  String get backupRestoreThisBackup => '¿Restaurar esta copia?';

  @override
  String get backupEraseRestore => 'Borrar y restaurar';

  @override
  String get backupGoogleDriveIsUnavailable =>
      'Google Drive no está disponible';

  @override
  String get backupConnectGoogleDrive => 'Conectar Google Drive';

  @override
  String get backupBackUpNow => 'Hacer copia ahora';

  @override
  String get backupKeep => 'Conservar';

  @override
  String get backupTheLastAutomaticBackupDid =>
      'La última copia automática no se hizo';

  @override
  String get backupDisconnectGoogleDrive => 'Desconectar Google Drive';

  @override
  String get backupDisconnectGoogleDrive2 => '¿Desconectar Google Drive?';

  @override
  String get backupDisconnect => 'Desconectar';

  @override
  String get backupDeleteThisBackup => '¿Eliminar esta copia?';

  @override
  String get importChooseACsvFile => 'Elegir un archivo CSV';

  @override
  String get importRememberTheseSettingsForThis =>
      'Recordar estos ajustes para este banco';

  @override
  String get importChange => 'Cambiar';

  @override
  String get importAuto => 'Automático';

  @override
  String get importDone => 'Listo';

  @override
  String get importRememberThisBank => 'Recordar este banco';

  @override
  String get importForget => 'Olvidar';

  @override
  String get importImport => 'Importar';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsTermsOfService => 'Términos del servicio';

  @override
  String get settingsRefundPolicy => 'Política de reembolsos';

  @override
  String get settingsOpenSourceLicenses => 'Licencias de código abierto';

  @override
  String get settingsMeetTheDeveloper => 'Conoce al desarrollador';

  @override
  String get settingsContactSupport => 'Contactar con soporte';

  @override
  String get settingsSubject => 'Asunto';

  @override
  String get settingsMessage => 'Mensaje';

  @override
  String get settingsSendMessage => 'Enviar mensaje';

  @override
  String get settingsUseApiRate => 'Usar la tasa automática';

  @override
  String get settingsRefreshRates => 'Actualizar tasas';

  @override
  String get settingsSearchCurrencies => 'Buscar monedas...';

  @override
  String get settingsCustomRate => 'Tasa propia';

  @override
  String get settingsSetCustomRate => 'Fijar tasa propia';

  @override
  String get settingsNotNow => 'Ahora no';

  @override
  String get settingsGoPremium => 'Hazte Premium';

  @override
  String get settingsCsv => 'CSV';

  @override
  String get settingsSpreadsheetFormatForExcelGoogle =>
      'Hoja de cálculo para Excel o Google Sheets';

  @override
  String get settingsPdfReport => 'Informe PDF';

  @override
  String get settingsFormattedSummaryWithBreakdowns =>
      'Resumen con formato y desgloses';

  @override
  String get settingsAllIncomeAndExpenseRecords =>
      'Todos los registros de ingresos y gastos';

  @override
  String get settingsCategories => 'Categorías';

  @override
  String get settingsCategoryBreakdownAndTotals =>
      'Desglose y totales por categoría';

  @override
  String get settingsWallets => 'Cuentas';

  @override
  String get settingsWalletBalancesAndHistory =>
      'Saldos e historial de las cuentas';

  @override
  String get settingsHelpFaq => 'Ayuda y preguntas';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsLargeTransactionThreshold => 'Umbral de movimiento grande';

  @override
  String get settingsRemindMeBeforeDueDate => 'Avisarme antes del vencimiento';

  @override
  String get settingsDailyReminders => 'RECORDATORIOS DIARIOS';

  @override
  String get settingsDailyReminders2 => 'Recordatorios diarios';

  @override
  String get settingsGetRemindedToTrackYour =>
      'Recibe un aviso para anotar tus gastos';

  @override
  String get settingsBudgetAlerts => 'ALERTAS DE PRESUPUESTO';

  @override
  String get settingsBudgetAlerts2 => 'Alertas de presupuesto';

  @override
  String get settingsNotifyWhenApproachingBudgetLimit =>
      'Avisar al acercarte al límite del presupuesto';

  @override
  String get settingsWarningThreshold => 'Umbral de aviso';

  @override
  String get settingsTransactionAlerts => 'ALERTAS DE MOVIMIENTOS';

  @override
  String get settingsLargeTransactionAlerts => 'Alertas de movimientos grandes';

  @override
  String get settingsNotifyForTransactionsAboveThreshold =>
      'Avisar de movimientos por encima del umbral';

  @override
  String get settingsRecurringTransactionReminders =>
      'Recordatorios de movimientos recurrentes';

  @override
  String get settingsRemindAboutUpcomingRecurringPayments =>
      'Avisar de los próximos pagos recurrentes';

  @override
  String get settingsOtherNotifications => 'OTRAS NOTIFICACIONES';

  @override
  String get settingsSubscriptionExpiryAlerts => 'Avisos de fin de suscripción';

  @override
  String get settingsGetNotifiedBeforeYourPremium =>
      'Recibe un aviso antes de que venza tu Premium';

  @override
  String get settingsPromotionalNotifications => 'Notificaciones promocionales';

  @override
  String get settingsReceiveOffersAndFeatureUpdates =>
      'Recibe ofertas y novedades';

  @override
  String get settingsTurnOnDailyReminders =>
      '¿Activar los recordatorios diarios?';

  @override
  String get settingsEnterAmount => 'Escribe el importe';

  @override
  String get settingsReminderTime => 'Hora del recordatorio';

  @override
  String get settingsPrivacySecurity => 'Privacidad y seguridad';

  @override
  String get settingsSecurity => 'SEGURIDAD';

  @override
  String get settingsBiometricLock => 'Bloqueo biométrico';

  @override
  String get settingsUseFingerprintOrFaceTo =>
      'Desbloquea con tu huella o tu rostro';

  @override
  String get settingsAutoLock => 'Bloqueo automático';

  @override
  String get settingsDataPrivacy => 'PRIVACIDAD DE DATOS';

  @override
  String get settingsClearCache => 'Borrar caché';

  @override
  String get settingsClearCachedDataAndForce =>
      'Borra los datos en caché y vuelve a sincronizar';

  @override
  String get settingsClearAllData => 'Borrar todos los datos';

  @override
  String get settingsDeleteAllTransactionsBudgetsAnd =>
      'Elimina todos los movimientos, presupuestos y ajustes';

  @override
  String get settingsDangerZone => 'ZONA DE PELIGRO';

  @override
  String get settingsDeleteAccount => 'Eliminar cuenta';

  @override
  String get settingsPermanentlyDeleteYourAccountAnd =>
      'Elimina para siempre tu cuenta y todos los datos';

  @override
  String get settingsAutoLockTimeout => 'Tiempo de bloqueo automático';

  @override
  String get settingsDeleteEverything => 'Eliminar todo';

  @override
  String get settingsAreYouAbsolutelySure => '¿Seguro que quieres hacerlo?';

  @override
  String get settingsYesDeleteAll => 'Sí, eliminar todo';

  @override
  String get settingsContinue => 'Continuar';

  @override
  String get settingsEditProfile => 'Editar perfil';

  @override
  String get settingsDisplayName => 'Nombre visible';

  @override
  String get settingsEmailAddress => 'Correo electrónico';

  @override
  String get settingsUnsavedChanges => 'Cambios sin guardar';

  @override
  String get settingsStay => 'Quedarme';

  @override
  String get settingsLeave => 'Salir';

  @override
  String get settingsSearchByCodeOrName => 'Busca por código o nombre...';

  @override
  String get settingsSearchSettings => 'Buscar en ajustes...';

  @override
  String get settingsSubscription => 'Suscripción';

  @override
  String get settingsSignOut => 'Cerrar sesión';

  @override
  String get settingsGoals => 'Metas';

  @override
  String get settingsCardsInNetWorth =>
      'Incluir tarjetas de crédito en el patrimonio';

  @override
  String get settingsCardsInNetWorthSub =>
      'Desactivado: solo cuenta el dinero que tienes, no el saldo de las tarjetas.';

  @override
  String get settingsSaveTowardSomethingAndTrack =>
      'Ahorra para algo y mira cuánto llevas';

  @override
  String get settingsBudgets => 'Presupuestos';

  @override
  String get settingsSetLimitsAndSeeHow =>
      'Pon límites y mira cómo va el período';

  @override
  String get settingsUpcomingAndOverdue => 'Próximos y vencidos';

  @override
  String get settingsWhatIsDueAndWhat => 'Qué vence y qué se te pasó';

  @override
  String get settingsAddReorderAndEditYour =>
      'Añade, reordena y edita tus cuentas';

  @override
  String get settingsTheCardsAndAccountsYou =>
      'Las tarjetas y cuentas con las que pagas';

  @override
  String get settingsWhereSomethingGoesBasedOn =>
      'Dónde va cada cosa, según su nombre';

  @override
  String get settingsNotificationSettings => 'Ajustes de notificaciones';

  @override
  String get settingsCloudSync => 'Sincronización en la nube';

  @override
  String get settingsSyncYourDataAcrossDevices =>
      'Sincroniza tus datos entre dispositivos';

  @override
  String get settingsCsvIsFreePdfReport =>
      'CSV es gratis · El informe PDF es Premium';

  @override
  String get settingsQuestionsComplaintsOrFeedback =>
      'Preguntas, quejas o sugerencias';

  @override
  String get settingsRateTheApp => 'Valorar la app';

  @override
  String get settingsShareWithFriends => 'Compartir con amigos';

  @override
  String get settingsReplayAppTour => 'Repetir el recorrido';

  @override
  String get settingsSeeTheFeatureWalkthroughAgain =>
      'Vuelve a ver la guía de funciones';

  @override
  String get settingsAboutTheAccountant => 'Acerca de The Accountant';

  @override
  String get settingsVersionLicensesAndMore => 'Versión, licencias y más';

  @override
  String get settingsTestCrash => 'Probar fallo';

  @override
  String get settingsTriggerATestExceptionFor =>
      'Lanza una excepción de prueba para Crashlytics';

  @override
  String get settingsDeveloper => 'DESARROLLADOR';

  @override
  String get settingsRestoreFromCloud => '¿Restaurar desde la nube?';

  @override
  String get settingsSyncing => 'Sincronizando...';

  @override
  String get settingsSynced => 'Sincronizado';

  @override
  String get settingsSyncError => 'Error de sincronización';

  @override
  String get syncBackgroundFailed =>
      'No se pudo sincronizar. Tus cambios están a salvo en este dispositivo y se sincronizarán más tarde.';

  @override
  String get settingsOffline => 'Sin conexión';

  @override
  String get settingsReady => 'Listo';

  @override
  String get settingsYesUseThis => 'Sí, usar esta';

  @override
  String get settingsKeepThemSeparate => '¿Mantenerlas separadas?';

  @override
  String get settingsCurrentPassword => 'Contraseña actual';

  @override
  String get settingsNewPassword => 'Nueva contraseña';

  @override
  String get settingsConfirmPassword => 'Confirmar contraseña';

  @override
  String get walletEGPersonalSavingsBusiness =>
      'p. ej., Personal, Ahorros, Negocio';

  @override
  String get walletEnterCreditLimit => 'Escribe el límite de crédito';

  @override
  String get walletSelectBillingDay => 'Elige el día de cierre';

  @override
  String get walletCreateAccount => 'Crear cuenta';

  @override
  String get walletWalletCreatedSuccessfully => 'Cuenta creada';

  @override
  String get walletAccountUpdatedSuccessfully => 'Cuenta actualizada';

  @override
  String get walletEditAccount => 'Editar cuenta';

  @override
  String get walletSetAsDefault => 'Usar por defecto';

  @override
  String get walletUseDecimals => 'Usar decimales';

  @override
  String get walletEnterWalletName => 'Escribe el nombre de la cuenta';

  @override
  String get walletCurrency => 'Moneda';

  @override
  String get walletIcon => 'Icono';

  @override
  String get walletColor => 'Color';

  @override
  String get walletWalletName => 'Nombre de la cuenta';

  @override
  String get walletInitialBalance => 'Saldo inicial';

  @override
  String get txAddATransferFee => 'Añadir comisión de transferencia';

  @override
  String get txRemove => 'Quitar';

  @override
  String get txPaymentMethod => 'Método de pago';

  @override
  String get txObjective => 'Meta';

  @override
  String get txTitle => 'Concepto';

  @override
  String get txTesco => 'Supermercado';

  @override
  String get txAll => 'Todo';

  @override
  String get txSkip => 'Omitir';

  @override
  String get txMarkAsPaid2 => 'Marcar como pagado';

  @override
  String get txConfirmPayment => 'Confirmar pago';

  @override
  String get txAmountCharged => 'Importe cobrado';

  @override
  String get txUndo => 'Deshacer';

  @override
  String get txNoLoan => 'Sin préstamo';

  @override
  String get txLentMoney => 'Dinero que presté';

  @override
  String get txBorrowedMoney => 'Dinero que me prestaron';

  @override
  String get goalShowOnTheHomeScreen => 'Mostrar en la pantalla de inicio';

  @override
  String get goalWhatAreYouSavingFor => '¿Para qué estás ahorrando?';

  @override
  String get goalNewLaptop => 'Portátil nuevo';

  @override
  String get goalTarget => 'Objetivo';

  @override
  String get goalColour => 'Color';

  @override
  String get goalClear => 'Limpiar';

  @override
  String get goalGoal => 'Meta';

  @override
  String get goalThisGoalNoLongerExists => 'Esta meta ya no existe.';

  @override
  String get goalAddToGoal => 'Añadir a una meta';

  @override
  String get goalUnlink => 'Desvincular';

  @override
  String get reportUpgrade => 'Mejorar';

  @override
  String get budgetSpending => 'Gastos';

  @override
  String get budgetEarnings => 'Ingresos';

  @override
  String get budgetEvery => 'Cada';

  @override
  String get budgetCarryOverWhatIsLeft => 'Pasar lo que sobre al siguiente';

  @override
  String get budgetGroceries => 'Supermercado';

  @override
  String get authLinkYourAccount => 'Vincula tu cuenta';

  @override
  String get authPassword => 'Contraseña';

  @override
  String get authLinkAccount => 'Vincular cuenta';

  @override
  String get authEmailAddress => 'Correo electrónico';

  @override
  String get authSendResetCode => 'Enviar código';

  @override
  String get authResetCode => 'Código del correo';

  @override
  String get authResetPassword => 'Restablecer contraseña';

  @override
  String get authWelcomeBack => 'Hola de nuevo';

  @override
  String get authSignInToContinueYour =>
      'Inicia sesión para seguir cuidando tu dinero';

  @override
  String get authSignIn => 'Iniciar sesión';

  @override
  String get authJoinUsToStartYour => 'Únete y empieza a ordenar tu dinero';

  @override
  String get authFullName => 'Nombre completo';

  @override
  String get premiumPremium => 'Premium';

  @override
  String get premiumMonthly => 'Mensual';

  @override
  String get premiumYearly => 'Anual';

  @override
  String get premiumLifetime => 'De por vida';

  @override
  String get premiumNotNow => 'Ahora no';

  @override
  String get aiRename => 'Renombrar';

  @override
  String get aiRenameChat => 'Renombrar chat';

  @override
  String get aiDeleteChat => '¿Eliminar chat?';

  @override
  String get aiChatName => 'Nombre del chat';

  @override
  String get aiScanReceipt => 'Escanear recibo';

  @override
  String get aiCamera => 'Cámara';

  @override
  String get aiGallery => 'Galería';

  @override
  String get aiMerchantTitle => 'Comercio / concepto';

  @override
  String get aiSaveAsTransaction => 'Guardar como movimiento';

  @override
  String get onboardBrowseThemes => 'Ver temas';

  @override
  String get onboardBack => 'Atrás';

  @override
  String get onboardGetStarted => 'Empezar';

  @override
  String get onboardMainAccount => 'Cuenta principal';

  @override
  String get creditRecordPayment => 'Registrar pago';

  @override
  String get creditPleaseEnterAValidAmount => 'Escribe un importe válido';

  @override
  String get creditAmountExceedsRemainingBalance =>
      'El importe supera lo que queda pendiente';

  @override
  String get creditPaymentAmount => 'Importe del pago';

  @override
  String get creditPaidOn => 'Pagado el';

  @override
  String get creditFullAmount => 'Importe total';

  @override
  String get subSubscriptionName => 'Nombre de la suscripción';

  @override
  String get subAskBeforeEachPayment =>
      'Preguntar antes de registrar cada pago';

  @override
  String get subAskBeforeEachPaymentHint =>
      'Cada pago espera en Próximos hasta que confirmes lo que te cobraron o lo omitas. Ideal para cobros que varían, como una tarjeta pagada en otra moneda.';

  @override
  String get subChangesApplyFromNext =>
      'El nuevo importe o cuenta se aplica desde el próximo pago. Los pagos ya hechos quedan como estaban.';

  @override
  String get catPleaseEnterACategoryName =>
      'Escribe un nombre para la categoría';

  @override
  String get catEnterCategoryName => 'Nombre de la categoría';

  @override
  String get catSearch => 'Buscar categorías';

  @override
  String get catNoMatch => 'Ninguna categoría coincide.';

  @override
  String get catUseEmoji => 'Usar un emoji';

  @override
  String get catEmojiHint => 'Escribe o elige un emoji';

  @override
  String get catArchive => 'Archivar';

  @override
  String get catMergeInto => 'Unir con…';

  @override
  String catMergeIntoTitle(String name) {
    return 'Unir $name con';
  }

  @override
  String get catMergeBuiltIn => 'Integrada';

  @override
  String get catMergeNoTargets =>
      'No hay otra categoría del mismo tipo con la que unirla.';

  @override
  String catMergeConfirmTitle(String from, String to) {
    return '¿Unir $from con $to?';
  }

  @override
  String catMergeConfirmBody(String from, String to) {
    return 'Todos los movimientos, presupuestos y subcategorías de $from pasan a $to, y $from se elimina. Esto se sincroniza con tus otros dispositivos.';
  }

  @override
  String get catMergeAction => 'Unir';

  @override
  String catMerged(String from, String to) {
    return '$from se unió con $to.';
  }

  @override
  String get catExpenseSection => 'Categorías de gastos';

  @override
  String get catIncomeSection => 'Categorías de ingresos';

  @override
  String get catSectionEmpty => 'Aún no hay';

  @override
  String catSubcategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subcategorías',
      one: '1 subcategoría',
    );
    return '$_temp0';
  }

  @override
  String catTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
      zero: 'Sin movimientos',
    );
    return '$_temp0';
  }

  @override
  String catInParent(String name) {
    return 'En $name';
  }

  @override
  String get catAddSubcategory => 'Añadir subcategoría';

  @override
  String get catNoSubcategoriesYet => 'Aún no hay subcategorías. Añade una';

  @override
  String get catMoveTo => 'Mover a…';

  @override
  String catMoveToTitle(String name) {
    return 'Mover $name a';
  }

  @override
  String get catTopLevel => 'Nivel principal';

  @override
  String get catTopLevelHint => 'No está dentro de otra categoría';

  @override
  String catMovedInto(String name, String parent) {
    return '$name ahora está en $parent.';
  }

  @override
  String catMovedToTop(String name) {
    return '$name ahora es una categoría principal.';
  }

  @override
  String get catMoveNoParents => 'No hay ninguna categoría donde pueda ir.';

  @override
  String get catMoveTransactions => 'Pasar movimientos…';

  @override
  String catMoveTransactionsTitle(String name) {
    return 'Pasar los movimientos de $name a';
  }

  @override
  String catMoveTransactionsConfirmTitle(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Pasar $count movimientos a $to?',
      one: '¿Pasar 1 movimiento a $to?',
    );
    return '$_temp0';
  }

  @override
  String catMoveTransactionsConfirmBody(String from, String to) {
    return 'Solo se pasan los movimientos. $from se queda, con sus presupuestos y subcategorías. Esto se sincroniza con tus otros dispositivos.';
  }

  @override
  String get catMoveAction => 'Pasar';

  @override
  String catMovedTransactions(int count, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos pasados a $to.',
      one: '1 movimiento pasado a $to.',
    );
    return '$_temp0';
  }

  @override
  String catNoTransactionsToMove(String name) {
    return '$name no tiene movimientos que pasar.';
  }

  @override
  String get catNoMoveTargets =>
      'No hay otra categoría del mismo tipo a la que pasarlos.';

  @override
  String catDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get catDeleteEmptyBody =>
      'No tiene movimientos, así que nada más cambia.';

  @override
  String get catDeleteChildrenNote =>
      'Sus subcategorías pasan al nivel principal.';

  @override
  String catDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiene $count movimientos. ¿Qué hacemos con ellos?',
      one: 'Tiene 1 movimiento. ¿Qué hacemos con él?',
    );
    return '$_temp0';
  }

  @override
  String get catDeleteMoveThem => 'Pasarlos a otra categoría';

  @override
  String catDeleteMoveThemHint(String name) {
    return 'Después se elimina $name. Los presupuestos que la usaban también cambian.';
  }

  @override
  String get catDeleteThemToo => 'Eliminar también los movimientos';

  @override
  String get catDeleteThemTooHint =>
      'Van a Eliminados recientemente, donde puedes restaurarlos durante 30 días.';

  @override
  String catDeleted(String name) {
    return '$name se eliminó.';
  }

  @override
  String get catActionFailed => 'No se pudo hacer. Inténtalo de nuevo.';

  @override
  String get catStaysTopLevel =>
      'Esta categoría tiene sus propias subcategorías, así que se queda en el nivel principal.';

  @override
  String get catUnarchive => 'Desarchivar';

  @override
  String get catArchivedSection => 'Archivadas';

  @override
  String get catArchivedHint =>
      'Se guardan por su historial, pero no aparecen al añadir un movimiento.';

  @override
  String get catNothingItsOwnCategory => 'Ninguna: es una categoría propia';

  @override
  String get notifEnableNotifications => 'Activar notificaciones';

  @override
  String get startupContinueWithoutChecking => '¿Continuar sin comprobar?';

  @override
  String get startupContinueOffline => 'Continuar sin conexión';

  @override
  String get startupViewSubscriptionOptions => 'Ver opciones de suscripción';

  @override
  String get sharedWelcomeBack => 'Hola de nuevo';

  @override
  String get sharedRestoringYourDataFromThe =>
      'Restaurando tus datos desde la nube…';

  @override
  String walletMergeConfirmTitle(String source, String target) {
    return '¿Unir $source con $target?';
  }

  @override
  String get backupNothingHereYet => 'Aún no hay nada aquí.';

  @override
  String get importAppliedAutomaticallyWhenAFile =>
      'Se aplica solo cuando un archivo tiene estas columnas';

  @override
  String get importDateFormat => 'Formato de fecha';

  @override
  String get importChooseOne => 'Elige uno';

  @override
  String get importDecimalPoint => 'Separador decimal';

  @override
  String get importFlipTheSigns => 'Invertir los signos';

  @override
  String get importForExportsThatWriteA =>
      'Para archivos que escriben los gastos en positivo';

  @override
  String get importWhereRowsGoWhenThe =>
      'A dónde van las filas cuando el archivo no nombra una cuenta tuya';

  @override
  String get importSkipWhatIsAlreadyHere => 'Omitir lo que ya está aquí';

  @override
  String get importCreateCategoriesTheFileNames =>
      'Crear las categorías que nombra el archivo';

  @override
  String get importOtherwiseThoseRowsArriveUncategorised =>
      'Si no, esas filas llegan sin categoría';

  @override
  String get importCategoriesInThisFile => 'Categorías de este archivo';

  @override
  String get settingsMadeWithLoveForPersonal =>
      'Hecha con cariño para tus finanzas personales';

  @override
  String get settingsTheAccountant => 'The Accountant';

  @override
  String get settingsDevelopedMaintainedBy => 'Desarrollada y mantenida por:';

  @override
  String get settingsPrantaDutta => 'Pranta Dutta';

  @override
  String get settingsClose => 'Cerrar';

  @override
  String get settingsGetInTouch => 'Escríbenos';

  @override
  String get settingsAsAPremiumMemberYour =>
      'Como miembro Premium, tu solicitud tiene prioridad.';

  @override
  String get settingsWhatToInclude => 'Qué incluir';

  @override
  String get settingsNoCurrenciesFound => 'No se encontraron monedas';

  @override
  String get settingsExportYourFinancialDataTo =>
      'Exporta tus datos financieros para analizarlos en otras apps o guardarlos como copia.';

  @override
  String get settingsDateRange => 'Rango de fechas';

  @override
  String get settingsPremium => 'PREMIUM';

  @override
  String get settingsPdfReports => 'Informes PDF';

  @override
  String get settingsGettingStarted => 'Primeros pasos';

  @override
  String get settingsStillNeedHelp => '¿Todavía necesitas ayuda?';

  @override
  String get settingsOurSupportTeamIsHere =>
      'Nuestro equipo de soporte está para ayudarte';

  @override
  String get settingsAppLocked => 'App bloqueada';

  @override
  String get settingsUnlockToAccessTheAccountant =>
      'Desbloquea para entrar en The Accountant';

  @override
  String get settingsConfigureWhenAndHowThe =>
      'Elige cuándo y cómo debe recordarte The Accountant que anotes tus gastos.';

  @override
  String get settingsYourEmailIsUsedTo =>
      'Tu correo se usa para iniciar sesión y no se puede cambiar aquí.';

  @override
  String get settingsYourDataIsOnThis =>
      'Tus datos están solo en este dispositivo';

  @override
  String get settingsUpgradeForCloudSync =>
      'Mejora tu plan para sincronizar en la nube';

  @override
  String get settingsNoSettingsFound => 'No se encontraron ajustes';

  @override
  String get settingsTryADifferentSearchTerm => 'Prueba con otra búsqueda';

  @override
  String get settingsSyncStatus => 'ESTADO DE SINCRONIZACIÓN';

  @override
  String get settingsSyncNow => 'Sincronizar ahora';

  @override
  String get settingsRestoreFromCloud2 => 'Restaurar desde la nube';

  @override
  String get settingsPro => 'PRO';

  @override
  String get settingsNeedsYourConfirmation => 'NECESITA TU CONFIRMACIÓN';

  @override
  String get walletCreateYourFirstAccount => 'Crea tu primera cuenta';

  @override
  String get walletYouNeedAtLeastOne =>
      'Necesitas al menos una cuenta para empezar a controlar tu dinero';

  @override
  String get walletAccountType => 'Tipo de cuenta';

  @override
  String get walletAccountName => 'Nombre de la cuenta';

  @override
  String get walletCreditLimit => 'Límite de crédito';

  @override
  String get walletCreditLimitHelp =>
      '¿Subió el límite? Cámbialo aquí. Un límite nuevo no es un ingreso.';

  @override
  String get walletAmountOwed => 'Importe que debes';

  @override
  String get walletAmountOwedHelp =>
      'Lo que debes ahora en la tarjeta. Pon 0 si está pagada.';

  @override
  String get walletCurrentBalance => 'Saldo actual';

  @override
  String get walletCurrentBalanceHelp =>
      'El cambio se guarda como ajuste de saldo, para que tu historial siga cuadrando.';

  @override
  String walletCardBalanceQuestion(String amount) {
    return '¿Qué son los $amount de esta tarjeta?';
  }

  @override
  String get walletCardBalanceCreditLeft => 'Crédito que me queda';

  @override
  String get walletCardBalanceOwed => 'Lo que debo';

  @override
  String get walletCardBalanceChoose =>
      'Elige qué es este importe para calcular bien la deuda.';

  @override
  String get walletBillingCycleDayOptional => 'Día de cierre (opcional)';

  @override
  String get walletThisWillBeYourDefault =>
      'Esta será tu cuenta predeterminada';

  @override
  String get walletNothingRecordedAgainstThisAccount =>
      'Aún no hay nada registrado en esta cuenta.';

  @override
  String get walletAddAccount => 'Añadir cuenta';

  @override
  String get walletYourAccounts => 'Tus cuentas';

  @override
  String get walletNoAccountsYet => 'Aún no hay cuentas';

  @override
  String get walletOutstanding => 'Por pagar';

  @override
  String get walletAvailable => 'Disponible';

  @override
  String get walletLimit => 'Límite';

  @override
  String get walletBalance => 'Saldo';

  @override
  String get walletUseThisWalletForNew =>
      'Usar esta cuenta para los nuevos movimientos';

  @override
  String get walletSelectIcon => 'Elegir icono';

  @override
  String get walletSelectColor => 'Elegir color';

  @override
  String get txYouNeedAtLeast2 =>
      'Necesitas al menos 2 cuentas para hacer una transferencia';

  @override
  String get txNoAccountTitle => 'No hay ninguna cuenta donde registrarlo';

  @override
  String get txNoAccountBody =>
      'Añade una cuenta o reabre una cerrada y podrás usar este formulario.';

  @override
  String get txNoAccountAction => 'Gestionar cuentas';

  @override
  String get txDeleteTransaction => 'Eliminar movimiento';

  @override
  String get txAreYouSureYouWant =>
      '¿Seguro que quieres eliminar este movimiento?';

  @override
  String get txTransactionType => 'Tipo de movimiento';

  @override
  String get txTransferFee => 'Comisión de transferencia';

  @override
  String get txChargedSeparatelySoTheTransfer =>
      'Se cobra aparte, así la transferencia sigue cuadrando.';

  @override
  String get txDeductedFrom => 'Se descuenta de';

  @override
  String get txNoPaymentMethods => 'Sin métodos de pago';

  @override
  String get txNothingDeletedRecently => 'Nada eliminado recientemente';

  @override
  String get txAnythingYouDeleteShowsUp =>
      'Lo que elimines aparece aquí durante treinta días.';

  @override
  String get txNoRulesYet => 'Aún no hay reglas';

  @override
  String get txClearAll => 'Limpiar todo';

  @override
  String get txApplyFilters => 'Aplicar filtros';

  @override
  String get txUpcomingOverdue => 'Próximos y vencidos';

  @override
  String get txnScheduledSection => 'Programados';

  @override
  String get txnScheduledHint =>
      'De tus pagos recurrentes, registrados en su día';

  @override
  String get txNew => 'Nuevo';

  @override
  String get txLoan => 'Préstamo';

  @override
  String get goalStarted => 'Inicio';

  @override
  String get goalTargetDate => 'Fecha objetivo';

  @override
  String get goalWithADateTheGoal =>
      'Con una fecha, la meta calcula cuánto apartar cada día.';

  @override
  String get goalCountedTowardThisGoal => 'Cuenta para esta meta';

  @override
  String get goalGettingThere => 'Vas avanzando';

  @override
  String get goalSetATargetDateAnd =>
      'Pon una fecha objetivo y calculamos cuánto apartar.';

  @override
  String get reportSpendingInsights => 'Análisis de gastos';

  @override
  String get reportNoSpendingDataForThis => 'Sin gastos en este período';

  @override
  String get reportNoCategorySpendingData => 'Sin gastos por categoría';

  @override
  String get reportNoSpendingDataAvailable => 'Sin datos de gastos';

  @override
  String get reportBudgetVsActual => 'Presupuesto y gasto real';

  @override
  String get reportNoActiveBudgets => 'Sin presupuestos activos';

  @override
  String get reportCreateABudgetToTrack =>
      'Crea un presupuesto para controlar tus gastos';

  @override
  String get budgetSpendingFasterThanThePeriod =>
      'Gastas más rápido de lo que avanza el período.';

  @override
  String get budgetNothingRecordedInThisPeriod =>
      'Nada registrado en este período.';

  @override
  String budgetCardSemantics(String name, String spent, String limit) {
    return '$name, $spent de $limit usados';
  }

  @override
  String budgetAmountLeft(String amount) {
    return 'Quedan $amount';
  }

  @override
  String budgetAmountOver(String amount) {
    return '$amount de más';
  }

  @override
  String budgetDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String get authPasswordResetSuccessfullyPleaseSign =>
      'Contraseña restablecida. Inicia sesión.';

  @override
  String get authResendCode => 'Reenviar código';

  @override
  String get authForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get authOrContinueWith => 'O continúa con';

  @override
  String get authContinueWithGoogle => 'Continuar con Google';

  @override
  String get authContinueWithApple => 'Continuar con Apple';

  @override
  String get authSignUp => 'Crear cuenta';

  @override
  String get authPleaseAcceptTheTermsAnd => 'Acepta los términos y condiciones';

  @override
  String get authPasswordStrength => 'Seguridad de la contraseña';

  @override
  String get authAlreadyHaveAnAccount => '¿Ya tienes una cuenta? ';

  @override
  String get authPersonalInformation => 'Información personal';

  @override
  String get authUpgradeToPremium => 'Hazte Premium';

  @override
  String get authUnlockUnlimitedBudgetsAdvancedAnalytics =>
      '¡Desbloquea presupuestos ilimitados, análisis avanzados y más!';

  @override
  String get authUpgradeNow => 'Mejorar ahora';

  @override
  String get authPremiumMember => 'Miembro Premium';

  @override
  String get authEnjoyingAllPremiumFeatures =>
      'Disfrutas de todas las funciones Premium';

  @override
  String get authSaveChanges => 'Guardar cambios';

  @override
  String get authAreYouSureYouWant => '¿Seguro que quieres cerrar sesión?';

  @override
  String get authChangeProfilePhoto => 'Cambiar foto de perfil';

  @override
  String get authTakePhoto => 'Tomar foto';

  @override
  String get authUseYourCamera => 'Usa tu cámara';

  @override
  String get authChooseFromGallery => 'Elegir de la galería';

  @override
  String get authSelectAnExistingPhoto => 'Selecciona una foto existente';

  @override
  String get authPhotoSelectedUploadFeatureComing =>
      '¡Foto seleccionada! Pronto podrás subirla.';

  @override
  String get authNameCannotBeEmpty => 'El nombre no puede estar vacío';

  @override
  String get authProfileUpdatedSuccessfully => '¡Perfil actualizado!';

  @override
  String get authTheAccountant => 'The Accountant';

  @override
  String get legalPrivacyTerms => 'Privacidad y términos';

  @override
  String get legalReviewTheseBeforeYouContinue =>
      'Revísalos antes de continuar.';

  @override
  String get premiumLimitReached => 'Límite alcanzado';

  @override
  String get aiChats => 'Chats';

  @override
  String get aiNewChat => 'Nuevo chat';

  @override
  String get aiNoConversationsYet => 'Aún no hay conversaciones';

  @override
  String get aiStartChattingAndYourThreads =>
      'Empieza a chatear y tus conversaciones aparecerán aquí.';

  @override
  String get aiScanAReceipt => 'Escanear un recibo';

  @override
  String get aiReadingYourReceipt => 'Leyendo tu recibo…';

  @override
  String get aiReviewSave => 'Revisar y guardar';

  @override
  String get aiWeReadThisFromYour =>
      'Leímos esto en tu recibo. Compruébalo y corrige lo que haga falta antes de guardar.';

  @override
  String get dashErrorLoadingFinancialData =>
      'Error al cargar los datos financieros';

  @override
  String get dashNoSpendingDataYet => 'Aún no hay gastos';

  @override
  String get dashManage => 'Gestionar';

  @override
  String get dashAvailable => 'Disponible: ****';

  @override
  String get onboardWelcome => '¡Hola!';

  @override
  String get onboardSelectYourDefaultCurrency =>
      'Elige tu moneda predeterminada';

  @override
  String get onboardLoadingCurrencies => 'Cargando monedas...';

  @override
  String get onboardSetUpYourPrimaryWallet => 'Configura tu cuenta principal';

  @override
  String get onboardInitialBalanceOptional => 'Saldo inicial (opcional)';

  @override
  String get onboardYourAccountIsReadyTo => 'Tu cuenta está lista para usar';

  @override
  String get onboardTipYouCanAddMore =>
      'Consejo: puedes añadir más cuentas en otras monedas cuando quieras desde la sección Cuentas.';

  @override
  String get creditSettled => 'Saldado';

  @override
  String get creditOverdue => 'Vencido';

  @override
  String creditTabCredit(int count) {
    return 'Presté ($count)';
  }

  @override
  String creditTabDebt(int count) {
    return 'Me prestaron ($count)';
  }

  @override
  String get creditNetOutstanding => 'Neto pendiente';

  @override
  String get creditAllSettled => 'Todo saldado';

  @override
  String get creditOthersOweYou => 'Te deben';

  @override
  String get creditYouOweOthers => 'Debes';

  @override
  String creditOverdueCount(int count) {
    return 'Vencidos: $count';
  }

  @override
  String get creditEmptyAll => 'Nadie debe nada';

  @override
  String get creditEmptyLent => 'No has prestado dinero';

  @override
  String get creditEmptyBorrowed => 'No te han prestado dinero';

  @override
  String get creditEmptyAllSettled => 'Todo está saldado.';

  @override
  String get creditEmptyHint =>
      'Añade el dinero que prestaste o te prestaron para saber quién debe a quién.';

  @override
  String get creditShowAll => 'Ver todo';

  @override
  String get creditShowUnpaid => 'Ver solo lo pendiente';

  @override
  String get creditMoneyLent => 'Dinero que presté';

  @override
  String get creditMoneyBorrowed => 'Dinero que me prestaron';

  @override
  String get creditTheyOweYou => 'Te debe';

  @override
  String get creditYouOwe => 'Debes';

  @override
  String get creditMarkCollected => 'Marcar cobrado';

  @override
  String creditPaidOf(String paid, String total) {
    return 'Pagado $paid de $total';
  }

  @override
  String get creditRecord => 'Registrar';

  @override
  String get subRecurring => 'Recurrente';

  @override
  String get subPaused => 'En pausa';

  @override
  String get subAsksFirst => 'Pregunta antes';

  @override
  String get subFrequency => 'Frecuencia';

  @override
  String get notifMarkAllRead => 'Marcar todo leído';

  @override
  String get notifTryAgain => 'Reintentar';

  @override
  String get notifStayOnTopOfYour => 'Ten tu dinero siempre al día';

  @override
  String get notifNoNotificationsYet => 'Aún no hay notificaciones';

  @override
  String get notifWhenYouReceiveNotificationsThey =>
      'Cuando recibas notificaciones, aparecerán aquí.';

  @override
  String get startupNothingHasBeenChangedOr =>
      'No se ha cambiado ni eliminado nada.';

  @override
  String get sharedIncludeCryptoCurrencies => 'Incluir criptomonedas';

  @override
  String get sharedTotalBalance => 'Saldo total';

  @override
  String get heatmapTitle => 'Ritmo diario';

  @override
  String get heatmapSpentMore => 'Más gastos';

  @override
  String get heatmapEarnedMore => 'Más ingresos';

  @override
  String amountsLeftOutNoRate(int count, String currency) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count movimientos no se muestran: no hay tipo de cambio entre las monedas de sus cuentas y $currency',
      one:
          'Un movimiento no se muestra: no hay tipo de cambio entre la moneda de su cuenta y $currency',
    );
    return '$_temp0.';
  }

  @override
  String get heatmapNothingYet => 'Aún no hay nada registrado en este período.';

  @override
  String get heatmapNetForRange => 'Neto de este período';

  @override
  String get layoutTitle => 'Diseño de inicio';

  @override
  String get layoutSubtitle =>
      'Reordena la pantalla de inicio u oculta lo que no uses';

  @override
  String get layoutExplain =>
      'Arrastra para reordenar. Lo que desactives conserva su lugar y vuelve ahí al activarlo.';

  @override
  String get layoutReset => 'Volver al diseño original';

  @override
  String get layoutAllHidden =>
      'Todas las secciones están ocultas. La pantalla de inicio quedará vacía.';

  @override
  String get layoutSectionGreeting => 'Saludo';

  @override
  String get layoutSectionAccounts => 'Cuentas';

  @override
  String get layoutSectionQuickStats => 'Ingresos y gastos';

  @override
  String get layoutSectionQuickLinks => 'Accesos rápidos';

  @override
  String get layoutSectionSpendingChart => 'Resumen de gastos';

  @override
  String get layoutSectionRecent => 'Movimientos recientes';

  @override
  String get layoutSectionBudgets => 'Avance del presupuesto';

  @override
  String get layoutSectionGoals => 'Metas fijadas';

  @override
  String get shortcutAddExpense => 'Añadir gasto';

  @override
  String get shortcutAddIncome => 'Añadir ingreso';

  @override
  String get shortcutScanReceipt => 'Escanear recibo';

  @override
  String get shortcutTransactions => 'Movimientos';

  @override
  String get backupBusySyncing =>
      'Hay una sincronización en curso. Espera a que termine antes de restaurar.';

  @override
  String get appearanceTitle => 'Apariencia';

  @override
  String get themeSunriseLight => 'Amanecer claro';

  @override
  String get themeSunriseDark => 'Amanecer oscuro';

  @override
  String get themeUnlockAll => 'Desbloquear todos los temas';

  @override
  String get themeAccentSunrise => 'Amanecer';

  @override
  String get themeAccentSapphire => 'Zafiro';

  @override
  String get themeAccentEmerald => 'Esmeralda';

  @override
  String get themeAccentRuby => 'Rubí';

  @override
  String get themeAccentAmethyst => 'Amatista';

  @override
  String get themeAccentGraphite => 'Grafito';

  @override
  String themeAppearanceValue(String accent, String mode) {
    return '$accent · $mode';
  }

  @override
  String get navToday => 'Hoy';

  @override
  String get navAdd => 'Añadir';

  @override
  String get navStats => 'Análisis';

  @override
  String get navMore => 'Más';

  @override
  String get walkthroughAddTitle => 'Anota en segundos';

  @override
  String get walkthroughAddBody =>
      'Toca Añadir para registrar un gasto, un ingreso o una transferencia.';

  @override
  String get walkthroughStatsTitle => 'Mira en qué se va';

  @override
  String get walkthroughStatsBody =>
      'Gráficos por semana, mes y año, por categoría.';

  @override
  String get walkthroughMoreTitle => 'Lo demás está en Más';

  @override
  String get walkthroughMoreBody =>
      'Presupuestos, metas, préstamos, suscripciones, tu coach de dinero y ajustes. ¡Todo listo!';

  @override
  String get walkthroughBalanceTitle => 'Patrimonio y cuentas';

  @override
  String get walkthroughBalanceBody =>
      'Toca la tarjeta para ver el panorama completo, o Cuentas para ver cada una con su saldo.';

  @override
  String get txTransfer => 'Transferencia';

  @override
  String get txUncategorized => 'Sin categoría';

  @override
  String todayGoodMorning(String name) {
    return 'Buenos días, $name';
  }

  @override
  String todayGoodAfternoon(String name) {
    return 'Buenas tardes, $name';
  }

  @override
  String todayGoodEvening(String name) {
    return 'Buenas noches, $name';
  }

  @override
  String get todayGoodMorningPlain => 'Buenos días';

  @override
  String get todayGoodAfternoonPlain => 'Buenas tardes';

  @override
  String get todayGoodEveningPlain => 'Buenas noches';

  @override
  String get todayNetWorth => 'Patrimonio';

  @override
  String todayThisMonthDelta(String amount) {
    return '$amount este mes';
  }

  @override
  String get todayEarned => 'Ingresos';

  @override
  String get todaySpent => 'Gastos';

  @override
  String get todayTitle => 'Hoy';

  @override
  String get todayRecent => 'Reciente';

  @override
  String get todayAllActivity => 'Ver todo';

  @override
  String get todayNothingYet => 'Aún no hay nada hoy';

  @override
  String get todayNothingYetBody => 'Toca Añadir para registrar el primero.';

  @override
  String get todayCoachTitle => 'Pregunta a tu coach de dinero';

  @override
  String get todayCoachBody =>
      'Respuestas y consejos a partir de tus propios gastos';

  @override
  String get todayNotifications => 'Notificaciones';

  @override
  String get todayWithinBudget => 'Dentro del presupuesto';

  @override
  String get todayOverBudget => 'Presupuesto superado';

  @override
  String get todayNetCredit => 'Neto a favor';

  @override
  String get todayNetDebt => 'Deuda neta';

  @override
  String get todayMonthly => 'Mensual';

  @override
  String get walletsTitle => 'Cuentas';

  @override
  String get walletsAddHint => 'Añade banco, efectivo, ahorros…';

  @override
  String get walletsPlanning => 'Planificación';

  @override
  String get walletsUpcoming => 'Próximos';

  @override
  String walletsUpcomingSub(int count, String amount) {
    return '$count por pagar · $amount';
  }

  @override
  String get walletsUpcomingNone => 'Nada vence pronto';

  @override
  String get walletsLendBorrow => 'Deudas y préstamos';

  @override
  String get splitTitle => 'Dividir un gasto';

  @override
  String get splitSubtitle =>
      'Reparte un gasto con amigos; lo que te deben va a Deudas y préstamos';

  @override
  String get splitWhatFor => 'Para qué fue';

  @override
  String get splitTotal => 'Total';

  @override
  String get splitPeople => 'Personas';

  @override
  String get splitYou => 'Tú';

  @override
  String get splitIncludeMe => 'Yo también participo';

  @override
  String get splitIncludeMeSub => 'Desactívalo si solo pagaste por los demás';

  @override
  String get splitAddPerson => 'Añadir persona';

  @override
  String get splitPersonName => 'Nombre';

  @override
  String get splitKnownPeople => 'De Deudas y préstamos';

  @override
  String get splitRemove => 'Quitar';

  @override
  String get splitPaidBy => 'Pagado por';

  @override
  String get splitHow => 'Cómo dividir';

  @override
  String get splitEqual => 'Partes iguales';

  @override
  String get splitExact => 'Importes';

  @override
  String get splitPercent => 'Porcentaje';

  @override
  String get splitShares => 'Partes';

  @override
  String get splitYourShare => 'Tu parte';

  @override
  String get splitOwesYou => 'Te debe';

  @override
  String splitYouOwe(String name) {
    return 'Le debes a $name';
  }

  @override
  String get splitPaidTheBill => 'Pagó el gasto';

  @override
  String splitSettlesWith(String name) {
    return 'Salda con $name';
  }

  @override
  String splitSummaryIPaid(String total, String owed) {
    return '$total de tu cuenta; te deben $owed';
  }

  @override
  String splitSummaryTheyPaid(String name, String amount) {
    return 'Ahora no sale nada de tu cuenta; le debes $amount a $name';
  }

  @override
  String get splitPercentLabel => 'Porcentaje del gasto';

  @override
  String get splitSave => 'Dividir';

  @override
  String get splitSaved => 'División registrada';

  @override
  String get splitNeedCategory => 'Elige primero una categoría.';

  @override
  String get splitThisBill => 'Dividir este gasto';

  @override
  String get splitThisBillSub =>
      'Con amigos; lo que te deben va a Deudas y préstamos';

  @override
  String get splitPartOf => 'Gasto dividido';

  @override
  String walletsOwedToYou(String amount) {
    return 'Te deben $amount';
  }

  @override
  String walletsYouOwe(String amount) {
    return 'Debes $amount';
  }

  @override
  String get walletsAllSettled => 'Todo saldado';

  @override
  String get walletsGoals => 'Metas';

  @override
  String walletsGoalsSub(int count) {
    return 'En curso: $count';
  }

  @override
  String get walletsBudgets => 'Presupuestos';

  @override
  String get walletsSubscriptions => 'Suscripciones';

  @override
  String get walletsTransfer => 'Transferir entre cuentas';

  @override
  String get walletsArchived => 'Archivadas';

  @override
  String walletsDeleteMessage(String name) {
    return '¿Eliminar “$name”? También se eliminan todos los movimientos de esta cuenta.';
  }

  @override
  String walletsDeleted(String name) {
    return '$name se eliminó';
  }

  @override
  String walletsSetDefaultDone(String name) {
    return '$name ahora es tu cuenta predeterminada';
  }

  @override
  String get walletsCreateFailed =>
      'No se pudo crear la cuenta. Inténtalo de nuevo.';

  @override
  String get walletsEmptyBody => 'Crea tu primera cuenta para empezar.';

  @override
  String get walletsTypeBank => 'Cuenta bancaria';

  @override
  String get walletsTypeCard => 'Tarjeta de crédito';

  @override
  String get walletsTypeCash => 'Efectivo';

  @override
  String get walletsTypeOther => 'Cuenta';

  @override
  String get moreTitle => 'Más';

  @override
  String get moreGoPremium => 'Hazte Premium';

  @override
  String get moreGoPremiumBody =>
      'Asistente de IA, sincronización en la nube, temas';

  @override
  String get moreUnlock => 'Desbloquear';

  @override
  String get morePremiumActive => 'Premium está activo';

  @override
  String get sectionPreferences => 'PREFERENCIAS';

  @override
  String get sectionTools => 'HERRAMIENTAS';

  @override
  String get moreAiAssistant => 'Asistente de IA';

  @override
  String get moreAiAssistantSub => 'Haz preguntas sobre tu dinero';

  @override
  String get moreSignOutConfirm => '¿Cerrar tu sesión en este dispositivo?';

  @override
  String get moreSignOutFailed =>
      'No se pudo cerrar sesión. Inténtalo de nuevo.';

  @override
  String get moreDeviceOnlyBody =>
      'Las cuentas gratuitas no se guardan en la nube, así que podrías perder tus datos al reinstalar o cambiar de teléfono. Mejora tu plan para sincronizar en la nube o exporta una copia con regularidad.';

  @override
  String get moreUpgradeToPremium => 'Hazte Premium';

  @override
  String get moreUser => 'Tú';

  @override
  String get statsTitle => 'Análisis';

  @override
  String get statsWeek => 'Semana';

  @override
  String get statsMonth => 'Mes';

  @override
  String get statsYear => 'Año';

  @override
  String get statsSpending => 'Gastos';

  @override
  String get statsIncome => 'Ingresos';

  @override
  String get statsCategories => 'Categorías';

  @override
  String get statsSpent => 'Gastos';

  @override
  String get statsEarned => 'Ingresos';

  @override
  String get statsNet => 'Neto';

  @override
  String get statsThisMonth => 'Este mes';

  @override
  String statsVsLastMonth(String change) {
    return '$change frente al mes pasado';
  }

  @override
  String get statsInsightsSub => 'Resumen, tendencias y consejos de este mes';

  @override
  String get statsAskCoach => 'Pregunta al coach de IA sobre esto';

  @override
  String statsOverBy(String amount) {
    return 'Te pasaste por $amount';
  }

  @override
  String statsRemaining(String percent) {
    return 'Queda el $percent%';
  }

  @override
  String get activityAll => 'Todo';

  @override
  String get activitySpent => 'Gastos';

  @override
  String get activityEarned => 'Ingresos';

  @override
  String get activityTransfers => 'Transferencias';

  @override
  String activitySoFar(String month) {
    return '$month hasta hoy';
  }

  @override
  String activityNet(String amount) {
    return '$amount neto';
  }

  @override
  String activitySearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados en todos los meses',
      one: '1 resultado en todos los meses',
    );
    return '$_temp0';
  }

  @override
  String get statsPeriodLast7Days => 'Últimos 7 días';

  @override
  String get statsPeriodThisMonth => 'Este mes';

  @override
  String get statsPeriodThisYear => 'Este año';

  @override
  String statsCategoryCount(String period, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
    );
    return '$period · $_temp0';
  }

  @override
  String activitySearchNothingTitle(String query) {
    return 'Nada coincide con “$query”';
  }

  @override
  String get activitySearchNothingBody =>
      'Buscamos en todos los meses. Prueba con menos palabras, otra ortografía o quita un filtro.';

  @override
  String get activityIn => 'Entró';

  @override
  String get activityOut => 'Salió';

  @override
  String get activityToday => 'Hoy';

  @override
  String get activityYesterday => 'Ayer';

  @override
  String get activityTomorrow => 'Mañana';

  @override
  String get activityEmptyFutureTitle => 'Sin movimientos previstos';

  @override
  String activityEmptyFutureBody(String month) {
    return 'Añade pagos futuros para $month';
  }

  @override
  String get activityEmptyNowTitle => 'Aún no hay movimientos';

  @override
  String get activityEmptyNowBody => 'Empieza a anotar tus gastos este mes';

  @override
  String get activityEmptyPastTitle => 'No se encontraron movimientos';

  @override
  String activityEmptyPastBody(String month) {
    return 'Sin registros en $month';
  }

  @override
  String activityDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos eliminados',
      one: '1 movimiento eliminado',
    );
    return '$_temp0';
  }

  @override
  String activityMovedToCategory(int count, String name) {
    return 'Pasados a $name: $count';
  }

  @override
  String get activityMixedCurrencies =>
      'Están en monedas distintas, así que no hay una cuenta a la que puedan pasar todos. Selecciona filas de una sola moneda.';

  @override
  String activityMovedPartial(int count) {
    return 'Pasados: $count; las transferencias se quedaron donde estaban';
  }

  @override
  String activityMoved(int count) {
    return 'Pasados a otra cuenta: $count';
  }

  @override
  String activityRedated(int count) {
    return 'Con nueva fecha: $count';
  }

  @override
  String get activityNothingToPay => 'No había nada pendiente de pago';

  @override
  String activityMarkedPaid(int count) {
    return 'Marcados como pagados: $count';
  }

  @override
  String activityCopiedPartial(int count) {
    return 'Copiados: $count; las transferencias no se pueden copiar por separado';
  }

  @override
  String activityCopied(int count) {
    return 'Copiados: $count';
  }

  @override
  String get activityDeleteOneBody =>
      'Se quitará de tus registros y tu saldo se recalculará.';

  @override
  String get activitySearch => 'Buscar';

  @override
  String get addNewExpense => 'Nuevo gasto';

  @override
  String get addNewIncome => 'Nuevo ingreso';

  @override
  String get addNewTransfer => 'Nueva transferencia';

  @override
  String get addEditTitle => 'Editar movimiento';

  @override
  String get addAmount => 'Importe';

  @override
  String get addCategory => 'Categoría';

  @override
  String get addMore => 'Más';

  @override
  String get addWallet => 'Cuenta';

  @override
  String addChangeDate(String date) {
    return 'Cambiar fecha, $date';
  }

  @override
  String addChangeTime(String time) {
    return 'Cambiar hora, $time';
  }

  @override
  String get addSwapAccounts => 'Intercambiar las dos cuentas';

  @override
  String get notifCheckTitle => 'Comprobar notificaciones';

  @override
  String get notifAllowed => 'Las notificaciones están permitidas';

  @override
  String get notifAllowedHint => 'Los recordatorios llegan a este teléfono';

  @override
  String get notifBlocked => 'Las notificaciones están desactivadas';

  @override
  String get notifBlockedHint => 'Toca para permitirlas o no te llegará nada';

  @override
  String get notifSendTest => 'Enviar una notificación de prueba';

  @override
  String get notifSendTestHint =>
      'Sale de nuestro servidor, igual que los recordatorios';

  @override
  String get notifSending => 'Enviando…';

  @override
  String get notifTestSent =>
      'Enviada. Debería aparecer en unos segundos, y también en tu bandeja.';

  @override
  String notifTestFailed(String reason) {
    return 'No se pudo enviar: $reason';
  }

  @override
  String get notifTestOffline => 'sin conexión con el servidor';

  @override
  String get notifDailyPrimerBody =>
      'The Accountant te enviará un aviso amable al día para anotar tus gastos, a la hora que elijas. Necesita permiso para mostrar notificaciones.';

  @override
  String get notifPrimerShow => 'Mostrar recordatorios';

  @override
  String get notifPrimerTime => 'Llegan a la hora que elijas';

  @override
  String get notifPrimerOff => 'Puedes desactivarlo cuando quieras';

  @override
  String get notifPrimerAllow => 'Permitir';

  @override
  String get cardBillsTitle => 'Facturas de tarjeta';

  @override
  String get cardBillsSubtitle =>
      'Extractos, vencimientos y recordatorios de tus tarjetas de crédito';

  @override
  String get cardBillsEmptyTitle => 'Aún no hay tarjetas de crédito';

  @override
  String get cardBillsEmptyBody =>
      'Añade una cuenta de tipo Tarjeta de crédito, fija su día de cierre y su día de pago, y sus facturas aparecerán aquí.';

  @override
  String get cardBillsAddCard => 'Añadir una tarjeta';

  @override
  String get cardStatementDay => 'Día de cierre';

  @override
  String get cardStatementDayHint =>
      'El día del mes en que se genera la factura. Incluye todo hasta el final de ese día.';

  @override
  String get cardDueDay => 'Día límite de pago';

  @override
  String get cardDueDayHint =>
      'El último día para pagar la factura: la primera vez que llega ese día después del cierre.';

  @override
  String get cardRemindTitle => 'Recordarme';

  @override
  String get cardRemindHint =>
      'Antes del vencimiento, si queda algo por pagar. Se envía sobre las 9:00.';

  @override
  String get cardRemindOff => 'No';

  @override
  String cardRemindDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días antes',
      one: 'El día antes',
    );
    return '$_temp0';
  }

  @override
  String get cardNotSet => 'Sin definir';

  @override
  String cardDayOfMonth(int day) {
    return 'Día $day';
  }

  @override
  String get cardSetUpBody =>
      'Fija el día de cierre y el día límite de pago para ver las facturas de esta tarjeta y recibir avisos antes de que venzan.';

  @override
  String get cardSetUp => 'Fijar las fechas';

  @override
  String cardDueBy(String date) {
    return 'Queda por pagar hasta el $date';
  }

  @override
  String get cardLeftToPay => 'Queda por pagar';

  @override
  String cardStatementClosed(String date) {
    return 'Extracto del $date';
  }

  @override
  String get cardPaidSince => 'Pagado desde entonces';

  @override
  String cardThisCycle(String date) {
    return 'Gastado desde entonces, próximo cierre el $date';
  }

  @override
  String cardPaymentTitle(String card) {
    return 'Pago de factura de $card';
  }

  @override
  String get cardEdit => 'Editar tarjeta';

  @override
  String get cardEarlierStatements => 'EXTRACTOS ANTERIORES';

  @override
  String get cardPaidShort => 'pagado';

  @override
  String cardUnpaidShort(String amount) {
    return '$amount sin pagar';
  }

  @override
  String get cardStatusNotSetUp => 'Sin fechas';

  @override
  String get cardStatusNothingDue => 'Nada por pagar';

  @override
  String get cardStatusPaid => 'Pagada';

  @override
  String cardStatusDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vence en $days días',
      one: 'Vence mañana',
    );
    return '$_temp0';
  }

  @override
  String get cardStatusDueToday => 'Vence hoy';

  @override
  String get cardStatusOverdue => 'Vencida';

  @override
  String cardPaidOf(String paid, String owed) {
    return '$paid de $owed pagados';
  }

  @override
  String get cardPayBill => 'Pagar factura';

  @override
  String cardPayTitle(String card) {
    return 'Pagar $card';
  }

  @override
  String get cardPayHint =>
      'Paga todo o solo una parte. Lo que pagues cuenta para esta factura y el resto queda pendiente.';

  @override
  String cardPayFull(String amount) {
    return 'Pagar todo, $amount';
  }

  @override
  String get cardPayFullHint => 'Todo lo que queda de esta factura';

  @override
  String get cardPayOther => 'Pagar otro importe';

  @override
  String get cardPayOtherHint => 'Un pago parcial, o más que la factura';

  @override
  String get addNoteHint => 'Añadir una nota';

  @override
  String get addRepeatMonthly => 'Repetir cada mes';

  @override
  String get addMoreOptions => 'Más opciones';

  @override
  String get addMoreOptionsHint =>
      'Repetir, préstamo, dividir, método de pago, presupuesto, meta';

  @override
  String get addForeign => 'Otra moneda';

  @override
  String get addForeignHint =>
      'Dinero recibido o pagado en dólares u otra moneda';

  @override
  String get addForeignIntro =>
      'El importe de arriba es lo que llegó a esta cuenta. Escribe cuánto era en la otra moneda.';

  @override
  String get addForeignCurrency => 'Moneda';

  @override
  String addForeignAmount(String currency) {
    return 'Importe en $currency';
  }

  @override
  String get addForeignFee => 'Comisión cobrada aparte';

  @override
  String get addForeignFeeHelp =>
      'Déjalo vacío si no hubo o si se descontó antes de que llegara el dinero.';

  @override
  String get addForeignFeeAccount => 'Comisión cobrada a';

  @override
  String get addForeignRemove => 'Quitar';

  @override
  String get txnConversion => 'Conversión';

  @override
  String txnRateLine(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String txnFeeLine(String amount) {
    return 'comisión $amount';
  }

  @override
  String get addScanReceipt => 'Escanear recibo';

  @override
  String get addDelete => 'Eliminar movimiento';

  @override
  String get addTypeExpense => 'Gasto';

  @override
  String get addTypeIncome => 'Ingreso';

  @override
  String get addTypeTransfer => 'Transferencia';

  @override
  String get gatePremium => 'Premium';

  @override
  String get gateUnlock => 'Desbloquear con Premium';

  @override
  String get gateFootnote =>
      'De por vida o suscripción · Restaura cuando quieras';

  @override
  String get aiCoachTitle => 'Conoce a tu coach de dinero';

  @override
  String get aiCoachBody =>
      'Pregunta con tus palabras. Recibe respuestas, consejos y planes basados en tus propios gastos.';

  @override
  String get aiAssistantTitle => 'Asistente de IA';

  @override
  String get aiAskAnything => 'Pregunta sobre tu dinero…';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiCopy => 'Copiar';

  @override
  String get aiCopied => 'Copiado';

  @override
  String get aiRetry => 'Reintentar';

  @override
  String get aiDismiss => 'Descartar';

  @override
  String get aiTyping => 'El coach está escribiendo';

  @override
  String aiStarterCategory(String category) {
    return '¿En qué se fue mi dinero de $category?';
  }

  @override
  String get aiStarterBudgets => '¿Voy bien con mis presupuestos?';

  @override
  String get aiStarterUpcoming => '¿Qué facturas vienen pronto?';

  @override
  String get aiStarterAnalyze => 'Analiza mis gastos recientes';

  @override
  String get aiStarterBudgetTips =>
      'Dame consejos para organizar mejor mi presupuesto';

  @override
  String get aiStarterSave => '¿Cómo puedo ahorrar más?';

  @override
  String aiDeleteChatBody(String title) {
    return '“$title” se eliminará para siempre.';
  }

  @override
  String get aiJustNow => 'Ahora mismo';

  @override
  String get aiErrorTitle => 'El coach no pudo responder';

  @override
  String get paywallActiveTagline => '¡Gracias por tu apoyo!';

  @override
  String get paywallProcessing => 'Procesando…';

  @override
  String paywallTriggered(String feature) {
    return '$feature es una función Premium';
  }

  @override
  String paywallDaysRemaining(int days) {
    return 'Quedan $days días';
  }

  @override
  String get paywallFeatSync => 'Sincronización';

  @override
  String get paywallFeatSyncSub => 'En todos tus dispositivos';

  @override
  String get paywallFeatAi => 'Asistente de IA';

  @override
  String get paywallFeatAiSub => 'Ilimitado, sin anuncios';

  @override
  String get paywallFeatOcr => 'Escaneo de recibos';

  @override
  String get paywallFeatOcrSub => 'OCR con IA';

  @override
  String get paywallFeatInsights => 'Análisis de gastos';

  @override
  String get paywallFeatInsightsSub => 'Tendencias del mes';

  @override
  String get paywallFeatThemes => '5 temas';

  @override
  String get paywallFeatThemesSub => 'Exclusivos';

  @override
  String get paywallFeatPdf => 'Informes PDF';

  @override
  String get paywallFeatPdfSub => 'CSV sigue siendo gratis';

  @override
  String get paywallFeatUnlimited => 'Sin límites';

  @override
  String get paywallFeatUnlimitedSub => 'Cuentas, presupuestos';

  @override
  String get paywallFeatSupport => 'Ayuda prioritaria';

  @override
  String get paywallFeatSupportSub => 'Respuestas más rápidas';

  @override
  String get paywallPerMonth => '/mes';

  @override
  String get paywallPerYear => '/año';

  @override
  String get paywallOnce => 'una vez';

  @override
  String get paywallMonthlyDesc => 'Se cobra cada mes';

  @override
  String get paywallYearlyDesc => 'Se cobra cada año';

  @override
  String paywallTrial(String trial, String rest) {
    return '$trial gratis, luego $rest';
  }

  @override
  String get paywallCtaLifetime => 'Obtener acceso de por vida';

  @override
  String get paywallCtaYearly => 'Empezar plan anual';

  @override
  String get paywallCtaMonthly => 'Empezar plan mensual';

  @override
  String get paywallFootLifetime => 'Pago único · Sin suscripción';

  @override
  String get paywallFootSubscription =>
      'Se renueva sola · Cancela cuando quieras en la tienda';

  @override
  String get paywallTerms =>
      'Las suscripciones se cobran a tu cuenta de App Store o Google Play y se renuevan automáticamente, salvo que las canceles al menos 24 horas antes de que termine el período actual.';

  @override
  String get paywallIapUnavailable =>
      'Las compras en la app no están disponibles en este dispositivo. Comprueba que Google Play Services esté instalado y que la app venga de Play Store.';

  @override
  String get paywallLoadingPlans => 'Cargando planes…';

  @override
  String get paywallPlansFailed =>
      'No se pudieron cargar los planes. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get paywallTryAgain => 'Reintentar';

  @override
  String get paywallRestored => 'Compras restauradas';

  @override
  String get paywallPurchased => '¡Te damos la bienvenida a Premium!';

  @override
  String get paywallLifetimeNever => 'El acceso de por vida no caduca nunca';

  @override
  String get helpSearchQuestions => 'Buscar preguntas';

  @override
  String get helpStepWallets => 'Añade cuentas';

  @override
  String get helpStepCategories => 'Elige categorías';

  @override
  String get helpStepTrack => 'Anota cada día';

  @override
  String get splashTagline => 'Tu dinero, más claro.';

  @override
  String get introStep1 => 'Contando tus monedas…';

  @override
  String get introStep2 => 'Despertando tus cuentas…';

  @override
  String get introStep3 => 'Puliendo los gráficos…';

  @override
  String get introStep4 => 'Ya casi está…';

  @override
  String get introTipLabel => 'Consejo de dinero';

  @override
  String get introTip1 =>
      'Págate primero: aparta tus ahorros el mismo día que cobras.';

  @override
  String get introTip2 =>
      'Los pequeños gastos diarios suman. Anotarlos es la mitad del trabajo.';

  @override
  String get introTip3 =>
      'Un fondo de emergencia de 3 meses convierte los sustos en simples molestias.';

  @override
  String get introTip4 =>
      'Revisa tus suscripciones cada mes: cancela lo que no usaste.';

  @override
  String get introTip5 =>
      'Dale una tarea a cada moneda antes de que empiece el mes.';

  @override
  String get introTip6 =>
      'Espera 24 horas antes de cualquier compra no planeada.';

  @override
  String get introTip7 =>
      'Un presupuesto no es un límite: es permiso para gastar en lo que importa.';

  @override
  String get introTip8 =>
      'Celebra lo pequeño: toda meta empieza con el primer depósito.';

  @override
  String get adConfirmTitleAiCall => 'Consigue otra consulta de IA';

  @override
  String get adConfirmTitleTheme => 'Prueba los temas Premium 24 horas';

  @override
  String get adConfirmTitlePdf => 'Exporta un informe PDF';

  @override
  String get adConfirmBodyAiCall =>
      'Ya usaste las consultas gratis de IA de este mes. Mira un anuncio corto y consigue otra.';

  @override
  String get adConfirmBodyTheme =>
      'Mira un anuncio corto y todos los temas Premium serán tuyos durante 24 horas.';

  @override
  String get adConfirmBodyPdf =>
      'Mira un anuncio corto para exportar un informe PDF.';

  @override
  String get adConfirmWarning => 'Vas a ver un anuncio. ¿Continuar?';

  @override
  String adConfirmLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count anuncios disponibles este mes',
      one: 'Queda 1 anuncio disponible este mes',
    );
    return '$_temp0';
  }

  @override
  String get adPremiumPitch =>
      'Los miembros Premium tienen IA ilimitada, todos los temas e informes PDF, sin ningún anuncio.';

  @override
  String get adWatch => 'Ver anuncio';

  @override
  String get adGetPremium => 'Obtener Premium';

  @override
  String get adNotNow => 'Ahora no';

  @override
  String get adLoading => 'Cargando el anuncio…';

  @override
  String get adVerifying => 'Confirmando tu recompensa…';

  @override
  String get adUnavailable =>
      'No hay anuncios disponibles ahora. Inténtalo de nuevo en un rato.';

  @override
  String get adSkipped =>
      'El anuncio se cerró antes de terminar, así que no se desbloqueó nada.';

  @override
  String get adRewardAiCall => '¡Listo! Tienes una consulta de IA más.';

  @override
  String get adRewardTheme => 'Temas Premium desbloqueados por 24 horas.';

  @override
  String get adRewardPdf => 'Una exportación a PDF desbloqueada.';

  @override
  String get adMonthlyCapReached =>
      'Esos son todos los anuncios de este mes. Tus consultas gratis vuelven el día 1, o hazte Premium y no tendrás límites.';

  @override
  String get adRewardPending =>
      '¡Gracias! Tu recompensa aparecerá en un momento.';

  @override
  String aiQuotaLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te quedan $count consultas gratis de IA este mes',
      one: 'Te queda 1 consulta gratis de IA este mes',
      zero: 'No te quedan consultas gratis de IA este mes',
    );
    return '$_temp0';
  }

  @override
  String get aiQuotaPremiumUnlimited => 'Premium: sin límites';

  @override
  String get aiToolSearching => 'Buscando en tus movimientos…';

  @override
  String get aiToolSummarizing => 'Sumando las cifras…';

  @override
  String get aiToolAccounts => 'Revisando tus cuentas…';

  @override
  String get aiToolCategories => 'Mirando tus categorías…';

  @override
  String get aiToolCards => 'Revisando las facturas de tarjeta…';

  @override
  String get aiToolPlans => 'Revisando EMI y ahorros…';

  @override
  String get aiToolSaving => 'Guardando…';

  @override
  String get aiActionAddTitle => '¿Añadir este movimiento?';

  @override
  String get aiActionUpdateTitle => '¿Cambiar este movimiento?';

  @override
  String get aiActionDeleteTitle => '¿Eliminar este movimiento?';

  @override
  String get aiActionPayCardTitle => 'Pagar una factura de tarjeta';

  @override
  String get aiActionCardSettingsTitle => 'Cambiar fechas de la tarjeta';

  @override
  String get aiActionCreatePlanTitle => 'Empezar un plan';

  @override
  String get aiActionPayPlanTitle => 'Registrar un pago del plan';

  @override
  String get aiActionClosePlanTitle => 'Terminar un plan antes de tiempo';

  @override
  String get aiActionUpdatePlanTitle => 'Cambiar un plan';

  @override
  String get aiActionCreateInvestmentTitle => 'Añadir una inversión';

  @override
  String get aiActionTradeInvestmentTitle => 'Registrar una operación';

  @override
  String get aiActionUpdateInvestmentTitle => 'Actualizar un precio';

  @override
  String get aiActionConfirm => 'Confirmar';

  @override
  String get aiActionClosePlan => 'Terminarlo';

  @override
  String get aiActionFrom => 'De';

  @override
  String get aiActionTo => 'A';

  @override
  String get aiActionBill => 'Factura';

  @override
  String get aiActionLeftAfter => 'Queda después';

  @override
  String get aiActionRemindDays => 'Avisar, días antes';

  @override
  String get aiActionPay => 'Pagar';

  @override
  String get plansTitle => 'EMI, préstamos y ahorros';

  @override
  String get investmentsTitle => 'Inversiones';

  @override
  String get investmentsSubtitle =>
      'Fondos, acciones y SIP, valorados a su último precio';

  @override
  String get forecastTitle => 'Previsión de efectivo';

  @override
  String get forecastSubtitle =>
      'Hacia dónde va tu dinero en efectivo y en el banco, y qué día podría faltarte';

  @override
  String forecastRangeDays(int days) {
    return '$days días';
  }

  @override
  String get forecastNow => 'Efectivo y banco ahora';

  @override
  String get forecastMoneyIn => 'Entrará';

  @override
  String get forecastMoneyOut => 'Saldrá';

  @override
  String get forecastLowest => 'Mínimo';

  @override
  String forecastLowestOn(String date) {
    return 'el $date';
  }

  @override
  String get forecastChartTitle => 'Saldo previsto';

  @override
  String forecastShortfallTitle(String date, String amount) {
    return 'El $date te faltarían $amount';
  }

  @override
  String get forecastShortfallCause => 'Sale ese día:';

  @override
  String get forecastAlreadyShort =>
      'Tus cuentas de efectivo y banco ya están por debajo de cero.';

  @override
  String forecastAllCoveredTitle(int days) {
    return 'No te faltará dinero en los próximos $days días';
  }

  @override
  String get forecastAllCoveredBody =>
      'Lo programado queda cubierto con tu efectivo y tu banco.';

  @override
  String get forecastScheduledOnly =>
      'Solo cuenta lo programado: planes, facturas de tarjeta, suscripciones, pagos recurrentes y próximos, y préstamos con fecha de vencimiento. No incluye los gastos del día a día.';

  @override
  String get forecastEventsTitle => 'Próximamente';

  @override
  String forecastDayBalance(String amount) {
    return 'Saldo $amount';
  }

  @override
  String get forecastEmptyTitle => 'Nada programado';

  @override
  String get forecastEmptyBody =>
      'Los planes, facturas de tarjeta, suscripciones y próximos pagos de este período aparecen aquí.';

  @override
  String get forecastOverdue => 'Vencido';

  @override
  String get forecastExpected => 'Previsto';

  @override
  String get forecastEventWhen => 'Cuándo';

  @override
  String get forecastEventKind => 'Tipo';

  @override
  String get forecastEventAccount => 'Cuenta';

  @override
  String get forecastEventOpen => 'Abrir';

  @override
  String get forecastEventOverdueNote =>
      'Su fecha ya pasó y sigue abierto, así que cuenta como si venciera hoy.';

  @override
  String get forecastKindInstallment => 'Cuota';

  @override
  String get forecastKindPremium => 'Prima';

  @override
  String get forecastKindDeposit => 'Depósito';

  @override
  String get forecastKindSipBuy => 'Compra SIP';

  @override
  String get forecastKindProfit => 'Rendimiento';

  @override
  String get forecastKindMaturity => 'Vencimiento';

  @override
  String get forecastKindCardBill => 'Factura de tarjeta';

  @override
  String get forecastKindCardBillNext => 'Próxima factura, hasta hoy';

  @override
  String get forecastKindSubscription => 'Suscripción';

  @override
  String get forecastKindRecurringBill => 'Pago recurrente';

  @override
  String get forecastKindRecurringIncome => 'Ingreso recurrente';

  @override
  String get forecastKindUpcoming => 'Próximo';

  @override
  String get forecastKindBorrowed => 'Préstamo por devolver';

  @override
  String get forecastKindLent => 'Préstamo que te devuelven';

  @override
  String forecastHomeWarning(String date, String amount) {
    return 'Podrían faltarte $amount el $date';
  }

  @override
  String get forecastHomeWarningBody => 'Mira lo que viene';

  @override
  String get forecastDismiss => 'Descartar';

  @override
  String forecastNotifTitle(String day) {
    return 'Podría faltarte dinero el $day';
  }

  @override
  String get settingsBillReminders => 'Recordatorios de facturas y cuotas';

  @override
  String get settingsBillRemindersSub =>
      'Facturas de tarjeta por vencer y próximas cuotas de EMI o ahorro';

  @override
  String get settingsBillRemindersNote =>
      'La app calcula las facturas de tarjeta y las cuotas en tu teléfono, así tus importes siguen siendo privados. Si pasas unos días sin abrirla, un recordatorio puede llegar tarde o perderse.';

  @override
  String get forecastNotifNowTitle => 'Hoy te falta dinero';

  @override
  String forecastNotifNowBody(String amount) {
    return 'Lo que vence ahora supera en $amount lo que hay en tus cuentas. Toca para ver lo que viene.';
  }

  @override
  String forecastNotifBody(String amount) {
    return 'Con los pagos programados te faltarían $amount. Toca para ver lo que viene.';
  }

  @override
  String get investmentsEmptyTitle => 'Aún no hay inversiones';

  @override
  String get investmentsEmptyBody =>
      'Sigue un fondo, acciones u oro: lo que pagaste, lo que vale ahora y la ganancia.';

  @override
  String get investmentsSold => 'Vendidas';

  @override
  String get investmentsWorth => 'Vale ahora';

  @override
  String get investmentNew => 'Nueva inversión';

  @override
  String get investmentNewHint =>
      'Participaciones de un fondo, acciones de una empresa o cualquier cosa que se compre por unidad, como oro por gramo.';

  @override
  String get investmentKindFund => 'Fondo';

  @override
  String get investmentKindStock => 'Acciones';

  @override
  String get investmentKindOther => 'Otro';

  @override
  String get investmentNameHintFund => 'p. ej., Fondo de renta fija';

  @override
  String get investmentNameHintStock => 'p. ej., Empresa de telefonía';

  @override
  String get investmentNameHintOther => 'p. ej., Oro, 22 quilates';

  @override
  String get investmentSymbol => 'Símbolo o código (opcional)';

  @override
  String get investmentFirstBuy => 'Lo que compraste';

  @override
  String get investmentFirstBuyHint =>
      'Deja el importe vacío para añadirla sin comprar nada todavía.';

  @override
  String get investmentPaid => 'Pagado';

  @override
  String get investmentReceived => 'Recibido';

  @override
  String get investmentPaidInto => 'Abonado en';

  @override
  String get investmentFee => 'Comisión';

  @override
  String get investmentUnits => 'Unidades';

  @override
  String get investmentUnitsSold => 'Unidades vendidas';

  @override
  String investmentUnitsShort(String units) {
    return '$units unidades';
  }

  @override
  String investmentPerUnit(String price) {
    return '$price por unidad';
  }

  @override
  String get investmentNeedUnits => 'Escribe cuántas unidades compraste.';

  @override
  String get investmentSave => 'Añadir inversión';

  @override
  String get investmentAdded => 'Inversión añadida';

  @override
  String get investmentGone => 'Esta inversión se eliminó.';

  @override
  String get netWorthSubtitle =>
      'Todo lo que tienes, menos lo que debes, y cómo ha cambiado';

  @override
  String get netWorthToday => 'Tu patrimonio es';

  @override
  String netWorthSinceLastMonth(String amount) {
    return '$amount desde el mes pasado';
  }

  @override
  String get netWorthBreakdown => 'De qué se compone';

  @override
  String get netWorthCash => 'Efectivo y banco';

  @override
  String get netWorthCards => 'Tarjetas de crédito';

  @override
  String get netWorthDeposits => 'Depósitos de ahorro';

  @override
  String get netWorthAssets => 'Bienes';

  @override
  String get netWorthLent => 'Prestado a otros';

  @override
  String get netWorthBorrowed => 'Lo que me prestaron';

  @override
  String get netWorthLoansNote =>
      'El dinero que prestaste cuenta como tuyo hasta que te lo devuelvan, y el que te prestaron resta hasta que lo devuelvas.';

  @override
  String get netWorthCardsLeftOut =>
      'Las tarjetas de crédito no cuentan; puedes cambiarlo en Ajustes.';

  @override
  String get netWorthHistory => 'Al final de cada mes';

  @override
  String get netWorthSixMonths => '6 meses';

  @override
  String get netWorthOneYear => '1 año';

  @override
  String get netWorthAllTime => 'Todo';

  @override
  String get netWorthHistoryEmpty =>
      'La línea empieza cuando termina un mes con registros tuyos.';

  @override
  String get assetNew => 'Añadir bien';

  @override
  String get assetNewHint =>
      'Un terreno, una casa o un apartamento, un vehículo, oro o cualquier otra cosa que tengas. Su valor suma a tu patrimonio.';

  @override
  String get assetKind => 'Qué es';

  @override
  String get assetKindLand => 'Terreno';

  @override
  String get assetKindHome => 'Casa o apartamento';

  @override
  String get assetKindCar => 'Vehículo';

  @override
  String get assetKindGold => 'Oro y joyas';

  @override
  String get assetKindOther => 'Otra cosa';

  @override
  String get assetNameHintLand => 'p. ej., Terreno familiar';

  @override
  String get assetNameHintHome => 'p. ej., Casa en el centro';

  @override
  String get assetNameHintCar => 'p. ej., Vehículo familiar';

  @override
  String get assetNameHintGold => 'p. ej., Joyas de boda';

  @override
  String get assetNameHintOther => 'p. ej., Cámara';

  @override
  String get assetWorthNow => 'Vale ahora';

  @override
  String get assetBoughtNow => 'Se pagó desde una cuenta';

  @override
  String get assetBoughtNowHint =>
      'Desactivado: ya es tuyo y no se mueve dinero.';

  @override
  String get assetSave => 'Añadir bien';

  @override
  String get assetAdded => 'Bien añadido';

  @override
  String get assetsEmptyTitle => 'Aún no hay bienes';

  @override
  String get assetsEmptyBody =>
      'Añade un terreno, una casa, un vehículo u oro para ver todo tu patrimonio.';

  @override
  String get assetsSold => 'Vendidos';

  @override
  String assetCostLine(String amount) {
    return 'Costó $amount';
  }

  @override
  String get assetUpdateValue => 'Actualizar valor';

  @override
  String get assetSell => 'Vender';

  @override
  String get assetDelete => 'Quitar';

  @override
  String get assetValueUpdated => 'Valor actualizado';

  @override
  String get assetSold => 'Vendido, y el dinero registrado';

  @override
  String assetDeleteTitle(String name) {
    return '¿Quitar $name?';
  }

  @override
  String get assetDeleteBody =>
      'Ya no se cuenta. Su historial se queda en tus registros.';

  @override
  String get assetDeleted => 'Bien quitado';

  @override
  String get aiActionCreateAssetTitle => 'Añadir un bien';

  @override
  String get aiActionUpdateAssetTitle => 'Actualizar el valor de un bien';

  @override
  String get aiActionSellAssetTitle => 'Vender un bien';

  @override
  String get investmentWorthNow => 'Vale ahora';

  @override
  String investmentGainLine(String gain) {
    return '$gain en total';
  }

  @override
  String get investmentPrice => 'Precio';

  @override
  String get investmentPutIn => 'Invertido';

  @override
  String get investmentTakenOut => 'Retirado';

  @override
  String get investmentBuy => 'Comprar';

  @override
  String get investmentSell => 'Vender';

  @override
  String investmentBuyTitle(String name) {
    return 'Comprar $name';
  }

  @override
  String investmentSellTitle(String name) {
    return 'Vender $name';
  }

  @override
  String investmentDividendTitle(String name) {
    return 'Dividendo de $name';
  }

  @override
  String get investmentDividend => 'Dividendo';

  @override
  String get investmentRecordDividend => 'Registrar un dividendo';

  @override
  String investmentHeldNow(String units) {
    return 'Tienes $units unidades ahora.';
  }

  @override
  String get investmentRecorded => 'Registrado';

  @override
  String get investmentUpdatePrice => 'Actualizar el precio';

  @override
  String get investmentUpdatePriceHint =>
      'Valor liquidativo o precio de la acción hoy, por unidad';

  @override
  String get investmentPriceUpdated => 'Precio actualizado';

  @override
  String get investmentStartSip => 'Empezar un SIP';

  @override
  String get investmentStartSipHint =>
      'Compra un importe fijo cada mes, automáticamente';

  @override
  String get investmentHistory => 'Historial';

  @override
  String investmentBought(String units) {
    return 'Compraste $units unidades';
  }

  @override
  String investmentSold(String units) {
    return 'Vendiste $units unidades';
  }

  @override
  String get investmentPriceRose => 'El precio subió';

  @override
  String get investmentPriceFell => 'El precio bajó';

  @override
  String get investmentUnitsUnknown =>
      'faltan las unidades, toca para añadirlas';

  @override
  String get investmentCorrectUnits => 'Unidades de esta operación';

  @override
  String get investmentCorrectUnitsHint =>
      'Como aparecen en el extracto de tu fondo o bróker.';

  @override
  String get investmentUnitsCorrected => 'Unidades corregidas';

  @override
  String get investmentDelete => 'Eliminar esta inversión';

  @override
  String investmentDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get investmentDeleteBody =>
      'Sus operaciones se quedan en tu historial. Solo es posible cuando todo está vendido.';

  @override
  String get investmentDeleted => 'Inversión eliminada';

  @override
  String get plansSubtitle =>
      'EMI, préstamos, DPS, FDR, seguros, bonos y SIP, pagados y cobrados a tiempo';

  @override
  String get planNew => 'Empezar un plan';

  @override
  String get planNewTitle => '¿Qué vas a empezar?';

  @override
  String get plansEmptyTitle => 'Aún no hay EMI, préstamos ni ahorros';

  @override
  String get plansEmptyBody =>
      'Sigue algo comprado en cuotas, un préstamo, un DPS o un FDR. Las cuotas se registran en su día y te avisamos antes de cada una.';

  @override
  String get plansEnded => 'Terminados';

  @override
  String get planKindEmi => 'EMI';

  @override
  String get planKindLoan => 'Préstamo';

  @override
  String get planKindDps => 'DPS';

  @override
  String get planKindFdr => 'FDR';

  @override
  String get planKindInsurance => 'Seguro';

  @override
  String get planKindBond => 'Bono o certificado';

  @override
  String get planKindSip => 'SIP';

  @override
  String get planKindEmiHint =>
      'Algo comprado en cuotas, pagado con efectivo, cuenta bancaria o tarjeta';

  @override
  String get planKindLoanHint =>
      'Dinero que te prestaron y devuelves en cuotas, con intereses';

  @override
  String get planKindDpsHint =>
      'Ahorra un importe fijo cada mes durante un plazo fijo y recupéralo con rendimiento';

  @override
  String get planKindFdrHint =>
      'Deja una suma en un banco por un plazo fijo, con rendimiento mensual, cada tres meses o al final';

  @override
  String get planKindInsuranceHint =>
      'Una póliza con prima mensual, trimestral o anual, y un pago al final si lo incluye';

  @override
  String get planKindBondHint =>
      'Un bono o certificado de ahorro: una suma durante años, con rendimiento mensual, cada tres meses o al final, después de impuestos';

  @override
  String get planKindSipHint =>
      'Una suma fija cada mes a un fondo o acciones, comprada al último precio';

  @override
  String get planWeekly => 'Semanal';

  @override
  String get planMonthly => 'Mensual';

  @override
  String get planQuarterly => 'Trimestral';

  @override
  String get planHalfYearly => 'Semestral';

  @override
  String get planYearly => 'Anual';

  @override
  String get planMonths => 'Meses';

  @override
  String get planYears => 'Años';

  @override
  String planFdrLine(String amount, String date) {
    return '$amount hasta el $date';
  }

  @override
  String planSavedLine(String saved, String total) {
    return '$saved de $total ahorrados';
  }

  @override
  String planPaidLine(String paid, String total) {
    return '$paid de $total pagados';
  }

  @override
  String planNextLine(String amount, String date) {
    return 'Próximo: $amount el $date';
  }

  @override
  String get planStatusCompleted => 'Completado';

  @override
  String get planStatusClosed => 'Cerrado';

  @override
  String get planStatusOverdue => 'Vencido';

  @override
  String get planStatusRunning => 'En curso';

  @override
  String planInstallmentsDone(int done, int total) {
    return '$done de $total';
  }

  @override
  String get planGone => 'Este plan se eliminó.';

  @override
  String get planAccount => 'Cuenta';

  @override
  String get planAccountEmi => 'Se paga desde';

  @override
  String get planAccountLoan => 'Se recibe en y se paga desde';

  @override
  String get planAccountSaving => 'Desde la cuenta';

  @override
  String get planPrice => 'Precio';

  @override
  String get planBorrowed => 'Importe prestado';

  @override
  String get planDeposited => 'Importe depositado';

  @override
  String get planDeposit => 'Cada depósito';

  @override
  String get planInstallment => 'Cada cuota';

  @override
  String get planWorkedOut => 'Calculado con el precio, la tasa y el plazo';

  @override
  String get planProgress => 'Avance';

  @override
  String get planSavedSoFar => 'Ahorrado hasta ahora';

  @override
  String get planPaidSoFar => 'Pagado hasta ahora';

  @override
  String get planLeft => 'Queda';

  @override
  String get planTotal => 'En total';

  @override
  String get planInterestCharges => 'Intereses y cargos';

  @override
  String get planRate => 'Tasa';

  @override
  String get planRateLabel => 'Tasa % anual';

  @override
  String get planRateOptional => 'Opcional';

  @override
  String get planPayout => 'Pago del rendimiento';

  @override
  String get planPayoutMonthly => 'Cada mes';

  @override
  String get planPayoutQuarterly => 'Cada 3 meses';

  @override
  String get planPayoutAtMaturity => 'Al final';

  @override
  String get planMaturesOn => 'Vence el';

  @override
  String get planMaturity => 'Se devuelve al final';

  @override
  String get planEstimated =>
      'Estimado con la tasa; toca para escribir la cifra del banco';

  @override
  String get planHolding => 'En el depósito ahora';

  @override
  String get planEnds => 'Última cuota';

  @override
  String planTakeMaturity(String amount) {
    return 'Cobrar al vencimiento, $amount';
  }

  @override
  String planRecordProfit(String amount) {
    return 'Registrar el rendimiento, $amount';
  }

  @override
  String planPayNow(int number, String amount) {
    return 'Pagar la cuota $number ahora, $amount';
  }

  @override
  String planPayPremiumNow(int number, String amount) {
    return 'Pagar la prima $number ahora, $amount';
  }

  @override
  String planDepositNow(int number, String amount) {
    return 'Hacer el depósito $number ahora, $amount';
  }

  @override
  String get planRecorded => 'Registrado.';

  @override
  String get planSaved => 'Guardado.';

  @override
  String get planPayOff => 'Liquidar antes';

  @override
  String get planEncash => 'Cobrar antes';

  @override
  String get planSurrender => 'Rescatar la póliza';

  @override
  String planSurrenderTitle(String name) {
    return '¿Rescatar $name?';
  }

  @override
  String get planSurrenderBody =>
      'Dejas de pagar primas. Lo que devuelva la aseguradora se registra como ingreso.';

  @override
  String get planSurrenderNothing => 'No devuelven nada';

  @override
  String get planSurrenderValue => 'Escribir el valor de rescate';

  @override
  String get planSurrenderValueLabel => 'Valor de rescate';

  @override
  String get planStopSip => 'Detener el SIP';

  @override
  String planStopSipTitle(String name) {
    return '¿Detener $name?';
  }

  @override
  String get planStopSipBody =>
      'No habrá más compras. Lo que compró se queda en la inversión.';

  @override
  String get planSipStopped => 'SIP detenido';

  @override
  String get planSave => 'Guardar';

  @override
  String get planSurrendered => 'Póliza rescatada';

  @override
  String planPayOffTitle(String name) {
    return '¿Liquidar $name?';
  }

  @override
  String get planPayOffHint =>
      'Un solo pago por lo que queda y el plan termina.';

  @override
  String planPayOffLeft(String amount) {
    return 'Pagar lo que queda, $amount';
  }

  @override
  String get planPayOffOther => 'La entidad me dio otro importe';

  @override
  String planEncashTitle(String name) {
    return '¿Cobrar $name?';
  }

  @override
  String get planEncashBody =>
      'Lo que hay en el depósito vuelve a su cuenta y el plan termina.';

  @override
  String get planEncashNoProfit => 'Cobrar, sin rendimiento';

  @override
  String get planEncashWithProfit =>
      'Cobrar, con el rendimiento que pagó el banco';

  @override
  String get planEncashed => 'Cobrado. El dinero ha vuelto a su cuenta.';

  @override
  String get planPaidOff => 'Liquidado.';

  @override
  String get planAutoCollect => 'Registrar automáticamente';

  @override
  String get planAutoCollectHint =>
      'Cada cuota, rendimiento y vencimiento se registra en su día';

  @override
  String get planSchedule => 'CALENDARIO';

  @override
  String get planDelete => 'Eliminar este plan';

  @override
  String planDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get planDeleteBody =>
      'Lo que registró se queda en tus movimientos. No se registrará ni recordará nada más.';

  @override
  String get planDeleted => 'Eliminado.';

  @override
  String planEventInstallment(int number, int total) {
    return 'Cuota $number de $total';
  }

  @override
  String planEventPremium(int number, int total) {
    return 'Prima $number de $total';
  }

  @override
  String get planEventPayout => 'La póliza paga';

  @override
  String planEventProfit(int number) {
    return 'Rendimiento, mes $number';
  }

  @override
  String get planEventMaturity => 'Vencimiento';

  @override
  String get planEventDone => 'Hecho';

  @override
  String get planEventLate => 'Vencido';

  @override
  String get planEventUpcoming => 'Próximo';

  @override
  String get planNeedAccount => 'Elige primero una cuenta.';

  @override
  String get planCreated =>
      'Empezado. Lo que ya había vencido se ha registrado.';

  @override
  String planSummaryInstallments(
    int count,
    String installment,
    String total,
    String interest,
  ) {
    return '$count × $installment = $total, de los que $interest son intereses y cargos.';
  }

  @override
  String planSummaryNoInterest(int count, String installment, String total) {
    return '$count × $installment = $total, sin intereses.';
  }

  @override
  String planSummaryDps(String deposited, String maturity, String date) {
    return 'Aportas $deposited y recuperas unos $maturity el $date.';
  }

  @override
  String planSummaryFdr(String principal, String maturity, String date) {
    return '$principal crecen hasta unos $maturity para el $date.';
  }

  @override
  String planSummaryFdrMonthly(String profit, String principal, String date) {
    return '$profit de rendimiento cada mes, y recuperas $principal el $date.';
  }

  @override
  String planSummaryInsurance(int count, String premium, String total) {
    return '$count primas de $premium, $total en total.';
  }

  @override
  String planSummaryInsurancePayout(
    int count,
    String premium,
    String total,
    String payout,
    String date,
  ) {
    return '$count primas de $premium, $total en total, y recuperas $payout el $date.';
  }

  @override
  String planSummaryQuarterly(String profit, String principal, String date) {
    return '$profit de rendimiento cada tres meses, y recuperas $principal el $date.';
  }

  @override
  String planSummarySip(int count, String amount, String total, String fund) {
    return '$count × $amount en $fund, $total en total.';
  }

  @override
  String planNewKind(String kind) {
    return 'Nuevo plan: $kind';
  }

  @override
  String get planName => 'Nombre';

  @override
  String get planNameHintEmi => 'p. ej., Teléfono en cuotas';

  @override
  String get planNameHintLoan => 'p. ej., Préstamo de la moto';

  @override
  String get planNameHintDps => 'p. ej., DPS del banco';

  @override
  String get planNameHintFdr => 'p. ej., FDR a un año';

  @override
  String get planNameHintInsurance => 'p. ej., Seguro de vida';

  @override
  String get planNameHintBond => 'p. ej., Bono a 5 años';

  @override
  String get planNameHintSip => 'p. ej., SIP mensual del fondo';

  @override
  String get planSipFund => 'Compra';

  @override
  String get planSipAmount => 'Cada SIP';

  @override
  String get planSipNoFund =>
      'Añade primero el fondo o las acciones en Inversiones.';

  @override
  String get planProvider => 'Banco o empresa';

  @override
  String get planReference => 'N.º de póliza o cuenta';

  @override
  String get planSumAssured => 'Suma asegurada';

  @override
  String get planPremium => 'Prima';

  @override
  String get planPremiums => 'Primas';

  @override
  String get planTaxLabel => 'Retención fiscal %';

  @override
  String get planTax => 'Retención fiscal';

  @override
  String get planFirstPremium => 'Primera prima';

  @override
  String get planLastPremium => 'Última prima';

  @override
  String get planInsurancePayout => 'Se devuelve al final';

  @override
  String get planNone => 'Ninguno';

  @override
  String get planHowMany => 'Cuántas';

  @override
  String get planTerm => 'Plazo';

  @override
  String get planOpenedOn => 'Abierto el';

  @override
  String get planFirstDue => 'Primera cuota';

  @override
  String get planCategory => 'Categoría';

  @override
  String get planCategoryDefault => 'Pago de préstamo';

  @override
  String get planCategoryInsurance => 'Seguro';

  @override
  String get planLoanReceived => 'Dinero recibido en esta cuenta';

  @override
  String get planLoanReceivedHint => 'Desactívalo si fue directo al vendedor';

  @override
  String get planStart => 'Empezar';

  @override
  String get aiActionDeleteNote =>
      'Va a Eliminados recientemente, donde puedes restaurarlo durante 30 días.';

  @override
  String get aiActionAdd => 'Añadirlo';

  @override
  String get aiActionSave => 'Guardar cambio';

  @override
  String get aiActionDelete => 'Eliminarlo';

  @override
  String get aiActionCancel => 'No, dejarlo';

  @override
  String get aiActionAmount => 'Importe';

  @override
  String get aiActionKind => 'Tipo';

  @override
  String get aiActionTitle => 'Concepto';

  @override
  String get aiActionCategory => 'Categoría';

  @override
  String get aiActionAccount => 'Cuenta';

  @override
  String get aiActionDate => 'Fecha';

  @override
  String get aiActionNotes => 'Notas';

  @override
  String get aiReport => 'Informar de un problema';

  @override
  String get aiReportWrongAnswer => 'El coach se equivocó';

  @override
  String get aiReportWrongAnswerHint =>
      'Una cifra incorrecta, un dato inventado o un cambio que no pediste';

  @override
  String get aiReportWrongAnswerSubject =>
      'Coach de dinero: respuesta incorrecta';

  @override
  String get aiReportBug => 'Informar de un error';

  @override
  String get aiReportBugHint => 'Algo falló, se congeló o no cargó';

  @override
  String get aiReportBugSubject => 'Coach de dinero: informe de error';

  @override
  String get aiAboutCoach => 'Cómo funciona el coach';

  @override
  String get aiDisclaimerTitle => 'Antes de preguntar al coach';

  @override
  String get aiDisclaimerMistakes =>
      'El coach es una IA. Puede equivocarse en una cifra, entender mal una pregunta o afirmar algo que no es cierto, así que comprueba lo importante con tus propios movimientos.';

  @override
  String get aiDisclaimerData =>
      'Tus cifras se leen en tu teléfono. Para responder, la app envía tu pregunta y las cifras necesarias a nuestro servidor y a su modelo de IA.';

  @override
  String get aiDisclaimerChanges =>
      'Nunca cambia tu dinero por su cuenta. Cada alta, edición o eliminación se te muestra primero y solo se hace si la confirmas.';

  @override
  String get aiDisclaimerReport =>
      'Si una respuesta parece incorrecta, toca la bandera de arriba para avisarnos.';

  @override
  String get aiDisclaimerAccept => 'Entendido';

  @override
  String get aiOutOfRequestsTitle =>
      'Ya usaste las consultas gratis de este mes';

  @override
  String get aiOutOfRequestsBody =>
      'Mira un anuncio corto para hacer esta pregunta, o hazte Premium y ten respuestas ilimitadas sin anuncios. Las consultas gratis vuelven el día 1.';

  @override
  String get ocrNoCamera => 'No se pudo abrir la cámara.';

  @override
  String get ocrNoGallery => 'No se pudo abrir la galería.';

  @override
  String get ocrScanTitle => 'Escanear un recibo';

  @override
  String get ocrScanAnother => 'Escanear otro';

  @override
  String get ocrScanBody =>
      'Toma una foto o elige una. La app la lee y la IA completa los detalles.';

  @override
  String get ocrReadingWithAi => 'La IA está leyendo tu recibo…';

  @override
  String get ocrNothingRead =>
      'No se pudo leer texto en esa foto. Inténtalo de nuevo con mejor luz y el recibo completo a la vista.';

  @override
  String get ocrAiOfferTitle => 'Deja que la IA lo lea bien';

  @override
  String get ocrAiOfferBody =>
      'Encuentra el total real, la fecha, cada artículo y la categoría correcta, incluso en un recibo confuso.';

  @override
  String get ocrReadWithAi => 'Leer con IA';

  @override
  String get ocrReadByAi => 'Leído por la IA. Compruébalo antes de guardar.';

  @override
  String get ocrItems => 'Artículos';

  @override
  String get quickAddTitle => 'Descríbelo';

  @override
  String get quickAddSubtitle =>
      'Escríbelo como lo dirías. La IA completa el formulario para que lo revises.';

  @override
  String get quickAddHint => 'p. ej., almuerzo 25 ayer con tarjeta';

  @override
  String get quickAddFill => 'Completar';

  @override
  String get summaryTitle => 'Resumen mensual';

  @override
  String get summarySpent => 'Gastado este mes';

  @override
  String summaryEarned(String amount) {
    return 'Ingresos: $amount';
  }

  @override
  String summaryLessThanLast(int percent) {
    return '$percent% menos que el mes pasado';
  }

  @override
  String summaryMoreThanLast(int percent) {
    return '$percent% más que el mes pasado';
  }

  @override
  String get summaryAiTitle => 'Tu mes, en pocas palabras';

  @override
  String get summaryAiBody =>
      'La IA compara tu mes con el anterior y destaca lo más llamativo, con una cosa que probar.';

  @override
  String get summaryWrite => 'Escribir mi resumen';

  @override
  String get summaryOutdated =>
      'Tus movimientos han cambiado desde que se escribió este resumen.';

  @override
  String get summaryUpdate => 'Actualizar mi resumen';

  @override
  String get summaryWriting => 'Escribiendo tu resumen…';

  @override
  String get summaryByCategory => 'Por categoría';

  @override
  String get summaryNoSpending => 'Aún no hay gastos este mes.';

  @override
  String themeTrialUntil(String time) {
    return 'Temas Premium desbloqueados hasta $time';
  }

  @override
  String get zakatTitle => 'Zakat';

  @override
  String get zakatSubtitle =>
      'Calcula lo que corresponde a tu riqueza y registra lo que pagas';

  @override
  String get zakatSubtitleOff =>
      'No pagas zakat. Toca para consultarlo de todos modos';

  @override
  String get zakatAskTitle => '¿Pagas zakat?';

  @override
  String get zakatAskBody =>
      'No todo el mundo lo hace. Si no lo pagas, la app lo deja a un lado: nada pendiente y sin recordatorios.';

  @override
  String get zakatIPay => 'Pago zakat';

  @override
  String get zakatIDontPay => 'No pago zakat';

  @override
  String get zakatOffTitle => 'No pagas zakat';

  @override
  String get zakatOffBody =>
      'Por eso no aparece nada pendiente ni hay recordatorios de zakat. Puedes ver cuánto sería cuando quieras; mirarlo no cambia tu respuesta.';

  @override
  String get zakatOffPeek => 'Ver cuánto sería';

  @override
  String get zakatPeekBanner =>
      'Solo una consulta. Indicaste que no pagas zakat.';

  @override
  String get zakatOptOutTitle => '¿Dejar de seguir el zakat?';

  @override
  String get zakatOptOutBody =>
      'No aparecerá nada pendiente ni habrá recordatorios de zakat. Tus cifras se conservan y puedes consultarlas aquí cuando quieras.';

  @override
  String get zakatDue => 'Zakat a pagar';

  @override
  String zakatAboveNisab(String amount) {
    return 'Por encima del nisab: 2,5% de $amount de riqueza neta';
  }

  @override
  String zakatBelowNisab(String amount) {
    return 'Te faltan $amount para el nisab, así que no debes zakat';
  }

  @override
  String get zakatNeedPrice =>
      'Escribe el precio por gramo para comprobar el nisab';

  @override
  String get zakatPaidSoFar => 'Pagado este año';

  @override
  String get zakatLeftToPay => 'Queda por pagar';

  @override
  String zakatNextDate(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Fecha de zakat: $date, en $days días',
      one: 'Fecha de zakat mañana, $date',
      zero: 'Tu fecha de zakat es hoy',
    );
    return '$_temp0';
  }

  @override
  String get zakatNoDate =>
      'Fija tu fecha de zakat para seguir el año y recibir un aviso';

  @override
  String get zakatPay => 'Pagar zakat';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatBasisGold => 'Oro';

  @override
  String get zakatBasisSilver => 'Plata';

  @override
  String get zakatBasisHint =>
      'La plata da un nisab más bajo y es la opción más prudente cuando tu riqueza es sobre todo efectivo. Escribe el precio local de hoy por gramo.';

  @override
  String zakatPricePerGram(String metal) {
    return 'Precio por gramo ($metal)';
  }

  @override
  String zakatNisabWeight(String grams) {
    return '$grams g a ese precio';
  }

  @override
  String get zakatGroupCash => 'Efectivo y banco';

  @override
  String get zakatGroupDeposits => 'Depósitos de ahorro';

  @override
  String get zakatGroupInvestments => 'Inversiones';

  @override
  String get zakatGroupMetals => 'Oro y plata';

  @override
  String get zakatGroupLent => 'Dinero prestado a otros';

  @override
  String get zakatGroupOtherAssets => 'Otros bienes';

  @override
  String get zakatGroupPaid => 'Zakat pagado este año';

  @override
  String get zakatGroupManual => 'Añadido por ti';

  @override
  String get zakatGroupBorrowed => 'Menos: dinero que debes';

  @override
  String get zakatGroupCards => 'Menos: deuda de tarjetas';

  @override
  String get zakatOtherAssetsNote =>
      'Un terreno, una casa o un vehículo que usas no pagan zakat. Activa uno solo si lo tienes para comerciar.';

  @override
  String get zakatPaidNote =>
      'Se vuelve a sumar porque salió de tus cuentas después de contar la riqueza del año.';

  @override
  String get zakatNoMetals =>
      'No hay oro ni plata registrados. Añádelos como bien o suma su valor abajo.';

  @override
  String get zakatAddAmount => 'Añadir un importe';

  @override
  String get zakatAmountLabel => '¿Qué es?';

  @override
  String get zakatAmountHint => 'Mercancía, efectivo en casa…';

  @override
  String get zakatAmountDeduct => 'Es una deuda que vence ahora';

  @override
  String get zakatWealth => 'Riqueza sujeta a zakat';

  @override
  String get zakatDeductions => 'Deudas que vencen ahora';

  @override
  String get zakatNet => 'Riqueza neta';

  @override
  String get zakatRate => '2,5% de la riqueza neta';

  @override
  String get zakatYear => 'Año de zakat';

  @override
  String get zakatDate => 'Fecha de zakat';

  @override
  String get zakatDateHint =>
      'El día en que se completa tu año de zakat. Llega cada año lunar, 354 días.';

  @override
  String get zakatRemind => 'Recordarme';

  @override
  String get zakatRemindHint => '3 días antes y el mismo día';

  @override
  String get zakatDisclaimer =>
      'Es una guía para ayudarte a calcular el zakat, no un dictamen religioso. Los expertos difieren en algunos detalles; si tienes dudas, consulta a uno de tu zona.';

  @override
  String get zakatPayNote =>
      'Se registra como gasto en Zakat y cuenta para este año.';

  @override
  String get zakatPayRecord => 'Registrar pago';

  @override
  String get zakatPaidSnack => 'Zakat registrado';

  @override
  String get aiToolZakat => 'Calculando el zakat…';

  @override
  String get voiceButton => 'Dictar un movimiento';

  @override
  String get voiceTitle => 'Dilo';

  @override
  String get voiceUnlimited => 'Sin límites';

  @override
  String get voiceTapToTalk => 'Toca la esfera y di lo que gastaste';

  @override
  String get voiceListening => 'Escuchando…';

  @override
  String get voiceStop => 'Dejar de escuchar';

  @override
  String get voiceTypeInstead => 'Escribir';

  @override
  String get voiceSpeakInstead => 'Hablar';

  @override
  String get voiceSend => 'Listo';

  @override
  String get voiceTrySaying => 'Prueba a decir';

  @override
  String get voiceExample1 => 'Almuerzo 12, taxi 8';

  @override
  String get voiceExample2 => 'Cobré mi sueldo, 1500';

  @override
  String get voiceExample3 => 'El café de ayer fue 3, no 2';

  @override
  String get voiceExample4 => 'Elimina el almuerzo de hoy';

  @override
  String get voiceTypeHint => 'Almuerzo 12 y taxi 8 con tarjeta';

  @override
  String get voiceThinking => 'Procesando…';

  @override
  String get voiceTryAgain => 'Otra vez';

  @override
  String get voiceSaving => 'Guardando…';

  @override
  String get voiceEdit => 'Editar';

  @override
  String get voiceNeedsYou => 'Falta algo';

  @override
  String get voiceNew => 'Nuevo';

  @override
  String get voiceChange => 'Cambio';

  @override
  String get voiceRemove => 'Quitar';

  @override
  String get voiceNeedsAmount =>
      'No dijiste ningún importe. Complétalo para añadir este.';

  @override
  String get voiceAdjust => 'Ajustar';

  @override
  String get voiceFillIn => 'Completar';

  @override
  String get voiceTime => 'Hora';

  @override
  String get voiceUndo => 'Deshacer';

  @override
  String get voiceUndone => 'Todo quedó como estaba';

  @override
  String get voiceNoSpeech => 'No te entendí. Inténtalo de nuevo o escríbelo.';

  @override
  String get voiceNeedsConnection =>
      'La voz necesita conexión. Puedes escribirlo.';

  @override
  String get voiceMicOff =>
      'El micrófono no tiene permiso. Actívalo en Ajustes o escríbelo.';

  @override
  String get voiceUnavailable =>
      'La voz no está disponible en este teléfono. Puedes escribirlo.';

  @override
  String get voiceSomethingWrong => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get voiceFabSetting => 'Micrófono flotante en Hoy';

  @override
  String get amountHidden => 'Importe oculto';

  @override
  String get privacyShowAmounts => 'Mostrar importes';

  @override
  String get privacyHideAmounts => 'Ocultar importes';

  @override
  String get privacyAmounts => 'Importes en pantalla';

  @override
  String get privacyAmountsFooter =>
      'Los saldos y totales se difuminan para que nadie cerca pueda leerlos. Los movimientos individuales siguen visibles. El ojo de Hoy también los muestra u oculta.';

  @override
  String get privacyHideTitle => 'Ocultar saldos y totales';

  @override
  String get privacyHideSub => 'Difumínalos hasta que decidas mostrarlos';

  @override
  String get privacyTapTitle => 'Toca un importe oculto para verlo';

  @override
  String get privacyTapSub => 'Si no, solo se muestran con el ojo de Hoy';

  @override
  String get privacyStartTitle => 'Al abrir la app';

  @override
  String get privacyStartHidden => 'Ocultos';

  @override
  String get privacyStartHiddenSub =>
      'Abrir siempre con saldos y totales ocultos';

  @override
  String get privacyStartShown => 'Visibles';

  @override
  String get privacyStartShownSub =>
      'Abrir siempre con saldos y totales a la vista';

  @override
  String get privacyStartRemember => 'Como lo dejé';

  @override
  String get privacyStartRememberSub => 'Abrir como quedó el ojo la última vez';

  @override
  String get privacyIntroTitle => 'Nuevo: oculta tus saldos';

  @override
  String get privacyIntroBody =>
      'Los saldos y totales ahora están ocultos para que nadie cerca pueda leerlos. Toca el ojo de Hoy para mostrarlos u ocultarlos; la app recuerda cómo lo dejas. En Ajustes puedes elegir cómo se abre la app.';

  @override
  String get privacyIntroOk => 'Entendido';

  @override
  String get privacyIntroSettings => 'Elegir en Ajustes';

  @override
  String get ppTitle => 'Protección con frase';

  @override
  String get ppRowOn => 'Activada';

  @override
  String get ppRowOff => 'Desactivada';

  @override
  String get ppRowLocked => 'Bloqueada en este teléfono';

  @override
  String get ppIntro =>
      'Tus datos ya están cifrados en este teléfono y en tus copias de seguridad. Una frase de contraseña añade un candado más, para que solo tú puedas abrir tus datos sincronizados y tus copias. Ni siquiera nosotros podemos.';

  @override
  String get ppWithoutTitle => 'Sin frase de contraseña (como ahora)';

  @override
  String get ppWithout1 => 'Todo lo que hay en este teléfono está cifrado.';

  @override
  String get ppWithout2 =>
      'Las copias y los datos sincronizados se cifran con una clave vinculada a tu cuenta.';

  @override
  String get ppWithout3 =>
      'Inicia sesión en un teléfono nuevo y todo vuelve, sin nada que recordar.';

  @override
  String get ppWithout4 =>
      'Nuestro servidor guarda esa clave, así que en teoría podríamos abrir tus datos sincronizados.';

  @override
  String get ppWithTitle => 'Con frase de contraseña';

  @override
  String get ppWith1 =>
      'Solo tu frase de contraseña o tu código de recuperación pueden abrir tus datos sincronizados y tus copias.';

  @override
  String get ppWith2 =>
      'Nuestro servidor solo guarda copias bloqueadas de tu clave. No podemos leer tus datos, ni tampoco quien entre en nuestros servidores.';

  @override
  String get ppWith3 =>
      'En un teléfono nuevo, o tras reinstalar, escribes tu frase de contraseña una vez.';

  @override
  String get ppWith4 =>
      'Este teléfono sigue funcionando igual que ahora, incluso sin conexión.';

  @override
  String get ppCatchTitle => 'Lo que debes saber';

  @override
  String get ppCatchBody =>
      'Si olvidas tu frase de contraseña y además pierdes tu código de recuperación, nadie podrá recuperar tus datos sincronizados ni tus copias: ni nosotros ni nadie. Lo que ya está en este teléfono se podrá seguir leyendo aquí.';

  @override
  String get ppAiNote =>
      'Las funciones de IA siguen enviando un resumen de tus finanzas para poder responderte. La frase de contraseña no cambia eso.';

  @override
  String get ppSetButton => 'Crear frase de contraseña';

  @override
  String get ppSetTitle => 'Elige una frase de contraseña';

  @override
  String get ppSetHint =>
      'Usa al menos 10 caracteres. Unas cuantas palabras sin relación son fáciles de recordar y difíciles de adivinar.';

  @override
  String get ppPassphraseLabel => 'Frase de contraseña';

  @override
  String get ppConfirmLabel => 'Escríbela otra vez';

  @override
  String get ppTooShort => 'Usa al menos 10 caracteres.';

  @override
  String get ppMismatch => 'Las dos frases no coinciden.';

  @override
  String get ppUnderstand =>
      'Entiendo que si pierdo tanto mi frase de contraseña como mi código de recuperación, mis datos sincronizados y mis copias no se podrán recuperar.';

  @override
  String get ppTurnOn => 'Activar protección';

  @override
  String get ppWorking => 'Protegiendo tu clave. Tarda unos segundos…';

  @override
  String get ppMaybeSaved =>
      'Se cortó la conexión, así que puede que el servidor ya lo haya guardado. Repítelo hasta que veas un código de recuperación y guarda ese.';

  @override
  String get ppRecoveryTitle => 'Tu código de recuperación';

  @override
  String get ppRecoveryBody =>
      'Es la única otra forma de entrar en tus datos si olvidas tu frase de contraseña. Anótalo o guárdalo en un gestor de contraseñas, en algún lugar que no sea este teléfono.';

  @override
  String get ppCopy => 'Copiar';

  @override
  String get ppCopied => 'Código de recuperación copiado';

  @override
  String get ppSavedIt => 'Guardé mi código de recuperación en un lugar seguro';

  @override
  String get ppDone => 'Listo';

  @override
  String get ppOnTitle => 'La protección está activada';

  @override
  String get ppOnBody =>
      'Solo tu frase de contraseña o tu código de recuperación pueden abrir tus datos sincronizados y tus copias.';

  @override
  String get ppChange => 'Cambiar frase de contraseña';

  @override
  String get ppNewCode => 'Obtener un nuevo código de recuperación';

  @override
  String get ppNewCodeWarn =>
      'Tu código de recuperación actual dejará de funcionar. Asegúrate de guardar el nuevo.';

  @override
  String get ppTurnOff => 'Desactivar protección';

  @override
  String get ppTurnOffBody =>
      'Nuestro servidor volverá a guardar tu clave, como antes. Tus datos siguen cifrados, pero en teoría podríamos abrir tus datos sincronizados.';

  @override
  String get ppLockedTitle => 'Desbloquea tus datos';

  @override
  String get ppLockedBody =>
      'Tus datos están protegidos con una frase de contraseña. Escríbela una vez en este teléfono para abrir tus datos sincronizados y tus copias.';

  @override
  String get ppUnlock => 'Desbloquear';

  @override
  String get ppUseRecovery => 'Usar mi código de recuperación';

  @override
  String get ppUsePassphrase => 'Usar mi frase de contraseña';

  @override
  String get ppRecoveryLabel => 'Código de recuperación';

  @override
  String get ppWrongPassphrase => 'Esa frase de contraseña no es correcta.';

  @override
  String get ppWrongRecovery => 'Ese código de recuperación no es correcto.';

  @override
  String get ppUnlocked => 'Desbloqueado en este teléfono';

  @override
  String get ppChanged => 'Frase de contraseña cambiada';

  @override
  String get ppTurnedOn => 'La protección está activada';

  @override
  String get ppTurnedOff => 'Protección desactivada';

  @override
  String get encIntroTitle => 'Tus datos ahora están cifrados';

  @override
  String get encIntroBody =>
      'Todo en este teléfono se guarda cifrado, y tus copias y datos sincronizados se cifran antes de salir de él. No tienes que hacer nada.';

  @override
  String get encIntroPassphrase =>
      '¿Quieres un candado más? Crea una frase de contraseña y solo tú podrás abrir tus datos sincronizados y tus copias; ni siquiera nosotros podremos. Es opcional, y si pierdes la frase y su código de recuperación, esos datos no se pueden recuperar.';

  @override
  String get encIntroSetUp => 'Crear frase de contraseña';

  @override
  String get encIntroNotNow => 'Ahora no';

  @override
  String get voiceFabSettingSub =>
      'Un micrófono que flota sobre Hoy para dictar un movimiento';

  @override
  String get voiceFabAskTitle => '¿Añadir un micrófono a la pantalla Hoy?';

  @override
  String get voiceFabAskBody =>
      'Tócalo y di lo que gastaste, por ejemplo “almuerzo 12 y un taxi 8”. Lo revisas todo antes de guardar. Arrástralo a donde quieras.';

  @override
  String get voiceFabAskYes => 'Sí, añadir el micrófono';

  @override
  String get voiceFabAskNo => 'Ahora no';

  @override
  String get voiceFabAskLater =>
      'Puedes activarlo o desactivarlo cuando quieras en Más.';

  @override
  String get voiceFabHideTitle => '¿Ocultar el micrófono flotante?';

  @override
  String get voiceFabHideBody =>
      'El micrófono de arriba en Hoy se queda. Puedes recuperar este en Más.';

  @override
  String get voiceFabHide => 'Ocultarlo';

  @override
  String voiceReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count LISTOS PARA GUARDAR',
      one: '1 LISTO PARA GUARDAR',
      zero: 'NADA LISTO',
    );
    return '$_temp0';
  }

  @override
  String voiceSaveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count',
      one: 'Guardar 1',
      zero: 'Nada seleccionado',
    );
    return '$_temp0';
  }

  @override
  String voiceSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos guardados',
      one: '1 movimiento guardado',
    );
    return '$_temp0';
  }

  @override
  String get ppNeedsConnection =>
      'Los ajustes de la frase de contraseña necesitan internet. Conéctate a una red y vuelve a abrir esta pantalla.';

  @override
  String get offlineToast =>
      'Estás sin conexión. Todo lo que añadas se guarda en este teléfono y se sincroniza cuando vuelvas a conectarte.';

  @override
  String get backupLockedTitle => 'Desbloquear esta copia';

  @override
  String get backupLockedBody =>
      'Esta copia está protegida con una frase de contraseña. Escríbela, o usa tu código de recuperación, para abrirla. Funciona sin conexión a internet.';

  @override
  String get settingsSupportDescribeFirst => 'Primero describe tu problema';

  @override
  String get settingsSupportSent => '¡Gracias! Tu mensaje se ha enviado.';

  @override
  String get settingsSupportSendFailed =>
      'No se pudo enviar ahora. Inténtalo de nuevo o escríbenos por correo.';

  @override
  String get settingsSupportSubjectHint => '¿De qué se trata?';

  @override
  String get settingsSupportMessageHint =>
      'Describe tu pregunta, problema o sugerencia…';

  @override
  String get settingsSupportHeroBody =>
      'Preguntas, errores o sugerencias: escríbenos y te responderemos.';

  @override
  String get settingsSupportTipDescription =>
      'Una descripción clara del problema';

  @override
  String get settingsSupportTipSteps =>
      'Los pasos para repetirlo (si es un error)';

  @override
  String get settingsSupportTipDevice =>
      'El modelo de tu dispositivo y la versión de Android';

  @override
  String settingsSupportPreferEmail(String email) {
    return '¿Prefieres el correo? $email';
  }

  @override
  String get settingsSupportEmailCopied => 'Correo copiado';

  @override
  String get settingsAboutTagline => 'Tu compañero de finanzas personales';

  @override
  String settingsAboutVersion(String version) {
    return 'Versión: $version';
  }

  @override
  String get settingsAboutDescription =>
      'Una app de finanzas personales centrada\nen la privacidad y un diseño cuidado.';

  @override
  String settingsBaseCurrencyLabel(String currency) {
    return 'Moneda base: $currency';
  }

  @override
  String settingsRatesLastUpdated(String when) {
    return 'Última actualización: $when';
  }

  @override
  String settingsEditRateTitle(String base, String target) {
    return 'Editar tasa: $base → $target';
  }

  @override
  String settingsCurrentApiRate(String rate) {
    return 'Tasa automática actual: $rate';
  }

  @override
  String settingsMinutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String settingsHoursAgo(int count) {
    return 'hace $count h';
  }

  @override
  String settingsDaysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String get settingsExportSectionDateRange => 'RANGO DE FECHAS';

  @override
  String get settingsExportSectionFormat => 'FORMATO';

  @override
  String get settingsExportSectionInclude => 'INCLUIR';

  @override
  String get settingsExportAllTime => 'Todo';

  @override
  String get settingsExportThisMonth => 'Este mes';

  @override
  String get settingsExportLastMonth => 'Mes pasado';

  @override
  String get settingsExportLast3Months => 'Últimos 3 meses';

  @override
  String get settingsExportThisYear => 'Este año';

  @override
  String get settingsExportPdfPremiumBody =>
      'Exportar a CSV es gratis: tus datos siempre son tuyos. El informe PDF con formato, resúmenes y desgloses por categoría y cuenta, es una función Premium.';

  @override
  String settingsExportButton(String format) {
    return 'Exportar $format';
  }

  @override
  String settingsExportFailed(String error) {
    return 'No se pudo exportar: $error';
  }

  @override
  String get settingsExportShareSubject => 'The Accountant - Exportación';

  @override
  String settingsExportedCount(int count) {
    return 'Movimientos exportados: $count';
  }

  @override
  String get settingsExportPdfShareSubject =>
      'The Accountant - Informe financiero';

  @override
  String settingsExportPdfGenerated(int count) {
    return 'Informe PDF creado. Movimientos: $count';
  }

  @override
  String get settingsNumberFormatCommaThousands => 'Coma para los miles';

  @override
  String get settingsNumberFormatDotThousands => 'Punto para los miles';

  @override
  String get settingsNumberFormatSpaceThousands => 'Espacio para los miles';

  @override
  String get settingsNumberFormatNoSeparator => 'Sin separador';

  @override
  String get settingsAutoLockImmediately => 'De inmediato';

  @override
  String settingsAutoLockMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoLockNever => 'Nunca';

  @override
  String get settingsBiometricUnavailable =>
      'La autenticación biométrica no está disponible en este dispositivo';

  @override
  String get settingsSetPassword => 'Crear contraseña';

  @override
  String get settingsChangePassword => 'Cambiar contraseña';

  @override
  String get settingsAddPasswordSubtitle => 'Añade una contraseña a tu cuenta';

  @override
  String get settingsPasswordChanged => 'Contraseña cambiada';

  @override
  String get settingsPasswordSet => 'Contraseña creada';

  @override
  String get settingsClearCacheBody =>
      'Se borrarán los datos en caché y se volverá a sincronizar la próxima vez que abras la app. Tus datos no se eliminarán.';

  @override
  String get settingsClearingCache => 'Borrando caché...';

  @override
  String get settingsCacheCleared => 'Caché borrada y sincronización iniciada';

  @override
  String get settingsClearCacheFailed => 'No se pudo borrar la caché';

  @override
  String get settingsClearAllDataBody =>
      'Se eliminarán para siempre TODOS tus movimientos, presupuestos, cuentas, categorías y ajustes. ¡Esta acción no se puede deshacer!';

  @override
  String get settingsClearAllDataConfirmBody =>
      'Todos tus datos financieros se borrarán para siempre.';

  @override
  String get settingsClearingAllData => 'Borrando todos los datos...';

  @override
  String get settingsAllDataCleared => 'Todos los datos se borraron';

  @override
  String settingsClearDataFailed(String error) {
    return 'No se pudieron borrar los datos: $error';
  }

  @override
  String get settingsDeleteAccountBody =>
      'Te llevaremos a un formulario para solicitar la eliminación de tu cuenta. El proceso tarda unos días. Al terminar, todos los datos del servidor se eliminarán para siempre.';

  @override
  String get settingsLockAuthFailed =>
      'No se pudo verificar tu identidad. Inténtalo de nuevo.';

  @override
  String get settingsLockError => 'Ocurrió un error. Inténtalo de nuevo.';

  @override
  String get settingsLockAuthenticating => 'Verificando...';

  @override
  String get settingsProfileNameEmpty => 'El nombre no puede estar vacío';

  @override
  String get settingsProfileUpdated => 'Perfil actualizado';

  @override
  String get settingsProfileUpdateFailed => 'No se pudo actualizar el perfil';

  @override
  String get settingsProfileSaveChanges => 'Guardar cambios';

  @override
  String get settingsProfileSaved => 'Guardado';

  @override
  String get settingsProfilePhotoSoon => 'Pronto podrás subir una foto';

  @override
  String get settingsProfileAccountInformation => 'Información de la cuenta';

  @override
  String get settingsProfileMemberSince => 'Miembro desde';

  @override
  String get settingsProfileUnknown => 'Desconocido';

  @override
  String get settingsProfileFree => 'Gratis';

  @override
  String get settingsProfileUserId => 'ID de usuario';

  @override
  String get settingsProfileUserIdCopied => 'ID de usuario copiado';

  @override
  String get settingsPremiumMonthly => 'Premium mensual';

  @override
  String get settingsPremiumYearly => 'Premium anual';

  @override
  String get settingsPremiumLifetime => 'Premium de por vida';

  @override
  String get settingsUnsavedChangesBody =>
      'Tienes cambios sin guardar. ¿Seguro que quieres salir?';

  @override
  String settingsShareAppText(String url) {
    return 'Mira The Accountant, ¡una app de finanzas personales preciosa!\n\n$url';
  }

  @override
  String get settingsShareAppSubject =>
      'The Accountant - App de finanzas personales';

  @override
  String get settingsCloudSyncGateBody =>
      'Mantén tus datos financieros sincronizados en todos tus dispositivos. No vuelvas a perderlos nunca.';

  @override
  String settingsSyncPushed(int count) {
    return 'Enviados: $count';
  }

  @override
  String settingsSyncPulled(int count) {
    return 'Recibidos: $count';
  }

  @override
  String settingsSyncConflicts(int count) {
    return 'Conflictos: $count';
  }

  @override
  String get settingsSyncNowSubtitle => 'Enviar y recibir todos los cambios';

  @override
  String settingsSyncComplete(int pushed, int pulled) {
    return 'Sincronizado: $pushed enviados, $pulled recibidos';
  }

  @override
  String settingsSyncIncomplete(int count, String details) {
    return 'Sincronización incompleta. Registros sin guardar: $count. Se volverá a intentar. $details';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'No se pudo sincronizar: $error';
  }

  @override
  String get settingsRestoreFromCloudSubtitle =>
      'Reemplaza los datos de este dispositivo con los de la nube';

  @override
  String get settingsRestoreFromCloudBody =>
      'Se borran TODOS los datos de este dispositivo y se reemplazan con los de la nube. Los cambios de este dispositivo que aún no se hayan sincronizado se perderán. No se puede deshacer.';

  @override
  String settingsRestoredFromCloud(int count) {
    return 'Elementos restaurados desde la nube: $count';
  }

  @override
  String settingsRestoreCancelled(String details) {
    return 'Restauración cancelada. Tus datos locales no han cambiado. $details';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'No se pudo restaurar: $error';
  }

  @override
  String get settingsSyncInfoBody =>
      'Tus datos se sincronizan solos cada 15 minutos y al abrir la app. Los importes, nombres y notas se cifran en este teléfono antes de sincronizarse, así que nuestro servidor no puede leerlos.';

  @override
  String settingsSyncCompletedSeconds(int seconds) {
    return 'Completado en $seconds s';
  }

  @override
  String settingsSyncCompletedMinutes(int minutes, int seconds) {
    return 'Completado en $minutes min $seconds s';
  }

  @override
  String settingsReconcileQuestion(String name) {
    return '¿Es esta tu categoría “$name”?';
  }

  @override
  String get settingsReconcileSavedPending =>
      'Guardado. Se aplicará la próxima vez que sincronices.';

  @override
  String settingsReconcileBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tu cuenta ya tiene $count categorías llamadas “$name”. Dinos si usamos una de ellas como categoría integrada o si la mantenemos aparte. Nada cambia hasta que elijas.',
      one:
          'Tu cuenta ya tiene una categoría llamada “$name”. Dinos si la usamos como categoría integrada o si la mantenemos aparte. Nada cambia hasta que elijas.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepMine => 'No, conservar la mía y añadir otra';

  @override
  String get settingsReconcileNoneOfThese => 'Ninguna de estas, añadir otra';

  @override
  String settingsReconcileKeepSeparateBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tus categorías “$name” se quedan tal como están, con todos sus movimientos. Se añadirá al lado una nueva “$name” integrada.',
      one:
          'Tu categoría “$name” se queda tal como está, con todos sus movimientos. Se añadirá al lado una nueva “$name” integrada.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileKeepSeparate => 'Mantener aparte';

  @override
  String settingsReconcileTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
      zero: 'Sin movimientos',
    );
    return '$_temp0';
  }

  @override
  String settingsReconcileUseTitle(String name) {
    return '¿Usar “$name”?';
  }

  @override
  String settingsReconcileUseBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Pasa a ser la categoría integrada “$name” y conserva sus movimientos ($count), junto con sus subcategorías. No se elimina nada.',
      zero:
          'Pasa a ser la categoría integrada “$name” y conserva todo lo que contiene, junto con sus subcategorías. No se elimina nada.',
    );
    return '$_temp0';
  }

  @override
  String get settingsReconcileUseThisOne => 'Usar esta';

  @override
  String settingsReconcileWillUse(String name) {
    return 'Se usará “$name”.';
  }

  @override
  String settingsReconcileWillAdd(String name) {
    return 'Se añadirá otra “$name”.';
  }

  @override
  String get settingsChangePasswordSubtitle =>
      'Escribe tu contraseña actual y elige una nueva';

  @override
  String get settingsSetPasswordSubtitle =>
      'Añade una contraseña a tu cuenta para mayor seguridad';

  @override
  String get settingsEnterCurrentPassword => 'Escribe tu contraseña actual';

  @override
  String get settingsEnterNewPassword => 'Escribe una nueva contraseña';

  @override
  String get settingsPasswordMinLength =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get settingsConfirmYourPassword => 'Confirma tu contraseña';

  @override
  String get settingsPasswordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get settingsPleaseWait => 'Espera un momento...';

  @override
  String settingsTypeToConfirm(String word) {
    return 'Escribe \"$word\" para confirmar';
  }

  @override
  String settingsPercentOfBudget(int percent) {
    return '$percent% del presupuesto';
  }

  @override
  String get authTooManyAttempts =>
      'Demasiados intentos. Espera un minuto e inténtalo de nuevo.';

  @override
  String get authServerDown =>
      'No pudimos conectar con nuestros servidores. El problema es nuestro; inténtalo de nuevo en unos minutos.';

  @override
  String get authInitFailed => 'No se pudo iniciar la autenticación';

  @override
  String get authSignInError => 'Ocurrió un error al iniciar sesión';

  @override
  String get authSignUpError => 'Ocurrió un error al crear la cuenta';

  @override
  String get authGoogleCancelled =>
      'El inicio de sesión con Google se canceló o falló';

  @override
  String get authFirebaseTokenFailed =>
      'No se pudo obtener el token de Firebase';

  @override
  String get authGoogleSignInError =>
      'Ocurrió un error al iniciar sesión con Google';

  @override
  String get authAccountExistsDifferentCredential =>
      'Ya existe una cuenta con el mismo correo pero con otro método de inicio de sesión.';

  @override
  String get authInvalidCredential =>
      'Los datos de acceso no son válidos o han caducado.';

  @override
  String get authGoogleDisabled =>
      'El inicio de sesión con Google está desactivado.';

  @override
  String get authUserDisabled => 'Esta cuenta de usuario se ha desactivado.';

  @override
  String get authAppleSignInError =>
      'Ocurrió un error al iniciar sesión con Apple';

  @override
  String get authAppleDisabled =>
      'El inicio de sesión con Apple está desactivado.';

  @override
  String get authNoPendingLink => 'No hay ninguna cuenta pendiente de vincular';

  @override
  String get authLinkFailed => 'No se pudo vincular la cuenta';

  @override
  String get authIncorrectPassword =>
      'Contraseña incorrecta. Inténtalo de nuevo.';

  @override
  String get authSignOutError => 'Ocurrió un error al cerrar sesión';

  @override
  String get authLinkSubtitle =>
      'Ya existe una cuenta con este correo. Escribe tu contraseña para vincular tu cuenta de Google.';

  @override
  String get authEnterYourPasswordHint => 'Escribe tu contraseña';

  @override
  String get authEnterYourPassword => 'Escribe tu contraseña';

  @override
  String get authLinkInfo =>
      'Una vez vinculada, podrás iniciar sesión con correo y contraseña o con Google.';

  @override
  String get authEnterYourEmail => 'Escribe tu correo';

  @override
  String get authEnterValidEmail => 'Escribe un correo válido';

  @override
  String get authPasswordMin6 =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get authNoAccountPrompt => '¿No tienes una cuenta? ';

  @override
  String get authForgotPasswordTitle => 'Recuperar contraseña';

  @override
  String get authCheckYourEmail => 'Revisa tu correo';

  @override
  String get authForgotPasswordSubtitle =>
      'Escribe tu correo y te enviaremos un código para restablecer tu contraseña.';

  @override
  String authCodeSentSubtitle(String email) {
    return 'Enviamos un código de 6 dígitos a $email. Escríbelo abajo junto con tu nueva contraseña.';
  }

  @override
  String get authEnterYourEmailHint => 'Escribe tu correo';

  @override
  String get authSixDigitCodeHint => 'Código de 6 dígitos';

  @override
  String get authEnterTheCode => 'Escribe el código';

  @override
  String get authCodeIsSixDigits => 'El código tiene 6 dígitos';

  @override
  String get authCreateNewPasswordHint => 'Crea una nueva contraseña';

  @override
  String get authReenterNewPasswordHint => 'Repite tu nueva contraseña';

  @override
  String get authEnterYourNameHint => 'Escribe tu nombre';

  @override
  String get authEnterFullName => 'Escribe tu nombre completo';

  @override
  String get authNameMin2 => 'El nombre debe tener al menos 2 caracteres';

  @override
  String get authCreatePasswordHint => 'Crea una contraseña';

  @override
  String get authPasswordComplexity =>
      'Debe incluir mayúscula, minúscula y número';

  @override
  String get authReenterPasswordHint => 'Repite tu contraseña';

  @override
  String get authStrengthWeak => 'Débil';

  @override
  String get authStrengthFair => 'Regular';

  @override
  String get authStrengthGood => 'Buena';

  @override
  String get authStrengthStrong => 'Fuerte';

  @override
  String authAgreeToTerms(String terms, String privacy) {
    return 'Acepto los $terms y la $privacy';
  }

  @override
  String get authDefaultUserName => 'Usuario';

  @override
  String authMemberSince(String date) {
    return 'Miembro desde $date';
  }

  @override
  String get authFieldRequired => 'Este campo es obligatorio';

  @override
  String authSignOutFailed(String error) {
    return 'No se pudo cerrar sesión: $error';
  }

  @override
  String authPickImageFailed(String error) {
    return 'No se pudo elegir la imagen: $error';
  }

  @override
  String authUpdateProfileFailed(String error) {
    return 'No se pudo actualizar el perfil: $error';
  }

  @override
  String get premiumSaveAbout44 => 'Ahorra ~44%';

  @override
  String get premiumBestValue => 'Mejor precio';

  @override
  String get premiumIapUnavailable => 'Compras no disponibles';

  @override
  String get premiumProductNotFound => 'Producto no encontrado';

  @override
  String get premiumPlanUnavailable =>
      'Este plan no está disponible ahora en tu cuenta';

  @override
  String get premiumRestoreFailed => 'No se pudieron restaurar las compras';

  @override
  String get premiumPurchaseFailed => 'La compra falló';

  @override
  String get premiumVerificationFailed => 'La verificación falló';

  @override
  String premiumPeriodDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String premiumPeriodYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String premiumLimitUsed(int count, int limit, String items) {
    return 'Has usado $count de $limit $items gratis.';
  }

  @override
  String premiumLimitUpgrade(String items) {
    return '¡Hazte Premium y ten $items sin límite y mucho más!';
  }

  @override
  String premiumFreeLimitMessage(int limit, String items) {
    return 'Has llegado al límite gratuito de $limit $items. Hazte Premium y ten $items sin límite.';
  }

  @override
  String get premiumLimitWallets => 'cuentas';

  @override
  String get premiumLimitCategories => 'categorías propias';

  @override
  String get premiumLimitBudgets => 'presupuestos activos';

  @override
  String get premiumLimitObjectives => 'metas activas';

  @override
  String get premiumLimitPaymentMethods => 'métodos de pago';

  @override
  String get backupErrNotJson =>
      'Este archivo no es una copia de seguridad: no se pudo leer como JSON.';

  @override
  String get backupErrNotOurs =>
      'Este archivo no es una copia de seguridad de The Accountant.';

  @override
  String get backupErrNewerVersion =>
      'Esta copia se hizo con una versión más nueva de la app. Actualiza The Accountant e inténtalo de nuevo.';

  @override
  String backupErrTooOld(int version, int oldest) {
    return 'Esta copia es de una versión de la app demasiado antigua para poder leerla (base de datos $version, la más antigua compatible es $oldest).';
  }

  @override
  String get backupErrNoData => 'Esta copia no contiene datos.';

  @override
  String backupErrSectionDamaged(String section) {
    return 'La sección “$section” de esta copia está dañada.';
  }

  @override
  String get backupErrNoHeader =>
      'A esta copia le falta el encabezado que indica qué es.';

  @override
  String get backupErrNoSchemaVersion =>
      'Esta copia no indica de qué versión de la base de datos procede, así que no se puede restaurar con seguridad.';

  @override
  String get backupErrNoDate => 'Esta copia no indica cuándo se hizo.';

  @override
  String get backupErrDamaged => 'Este archivo de copia está dañado.';

  @override
  String get backupErrWrongKey =>
      'Esta copia pertenece a otra cuenta o el archivo se ha modificado. Para restaurarla, inicia sesión con la cuenta que la creó.';

  @override
  String get backupErrNoPassphraseLock =>
      'Esta copia no se puede abrir con una frase de contraseña.';

  @override
  String get backupErrNeedsSecret =>
      'Esta copia está protegida con una frase de contraseña. Escríbela, o usa el código de recuperación, para restaurarla.';

  @override
  String get backupErrWrongSecret =>
      'Esa frase de contraseña o código de recuperación no abre esta copia.';

  @override
  String backupErrNewerSchema(int version, int supported) {
    return 'Esta copia se hizo con una versión más nueva de la app (base de datos $version, esta versión lee hasta la $supported). Actualiza The Accountant e inténtalo de nuevo.';
  }

  @override
  String backupDriveUnreachable(String error) {
    return 'No se pudo conectar con Google Drive: $error';
  }

  @override
  String get backupDriveNotAllowed =>
      'The Accountant aún no tiene permiso para usar Google Drive.';

  @override
  String get backupDriveNoFolder =>
      'Google Drive no pudo crear una carpeta para las copias.';

  @override
  String get backupDriveNoFileId =>
      'Google Drive aceptó la copia, pero no indicó dónde la guardó.';

  @override
  String get backupDriveTimeout =>
      'Google Drive tarda demasiado en responder. Inténtalo más tarde.';

  @override
  String get backupDriveOffline =>
      'Sin conexión con Google Drive. Inténtalo de nuevo cuando tengas internet.';

  @override
  String get backupDriveDenied =>
      'Google Drive rechazó la solicitud. Vuelve a dar acceso e inténtalo de nuevo.';

  @override
  String get backupDriveFileGone => 'Esa copia ya no está en Google Drive.';

  @override
  String backupDriveHttpError(int status, String reason) {
    return 'Google Drive respondió $status. $reason';
  }

  @override
  String get backupDriveTryAgainSoon => 'Inténtalo de nuevo en un momento.';

  @override
  String backupTakeFailed(String error) {
    return 'No se pudo hacer la copia: $error';
  }

  @override
  String get backupUnrestorableNewer =>
      'Hecha con una versión más nueva de la app.';

  @override
  String get backupUnrestorableOlder =>
      'Demasiado antigua para esta versión de la app.';

  @override
  String get backupKeyUnusable =>
      'El servidor envió una clave de cifrado no válida. Inténtalo más tarde.';

  @override
  String get backupKeyNeedsSignIn =>
      'Inicia sesión para hacer o restaurar una copia: las copias se cifran con tu cuenta.';

  @override
  String get backupKeyNeedsInternet =>
      'Conéctate a internet una vez para poder cifrar tus datos y vuelve a intentarlo.';

  @override
  String get backupKeyLocked =>
      'Tus datos están protegidos con una frase de contraseña. Desbloquéalos primero en este dispositivo.';

  @override
  String get backupFrequencyManual => 'Solo cuando lo pida';

  @override
  String get backupFrequencyDaily => 'Cada día';

  @override
  String get backupFrequencyWeekly => 'Cada semana';

  @override
  String get backupFrequencyMonthly => 'Cada mes';

  @override
  String get backupIntro =>
      'Una copia de seguridad es un solo archivo con todo lo que hay en este dispositivo: cada movimiento, cuenta, presupuesto y meta. Guarda una en un lugar seguro y nunca perderás nada para siempre.';

  @override
  String get backupSectionOnDevice => 'EN ESTE DISPOSITIVO';

  @override
  String get backupSectionGoogleDrive => 'Google Drive';

  @override
  String get backupSectionInDrive => 'Copias en Drive';

  @override
  String backupBackedUpCount(int count) {
    return 'Registros copiados: $count.';
  }

  @override
  String get backupSaveDialogTitle => 'Guardar copia';

  @override
  String get backupChooseFileTitle => 'Elige un archivo de copia';

  @override
  String backupFileUnreadable(String error) {
    return 'No se pudo leer ese archivo: $error';
  }

  @override
  String backupTakenOn(String date) {
    return 'Hecha el $date.';
  }

  @override
  String backupTakenOnDevice(String date, String device) {
    return 'Hecha el $date en $device.';
  }

  @override
  String backupBelongedTo(String email) {
    return 'Pertenecía a $email.';
  }

  @override
  String get backupDifferentAccountWarning =>
      'Esa no es la cuenta con la que iniciaste sesión aquí. Si restauras, los registros de otra persona quedarán en este dispositivo.';

  @override
  String get backupRestoreEraseWarning =>
      'Todo lo que hay ahora en este dispositivo se borra y se reemplaza. Lo que aún no se haya sincronizado se pierde. No se puede deshacer.';

  @override
  String backupRestoredCount(int count) {
    return 'Registros restaurados: $count.';
  }

  @override
  String backupRestoredPartial(int count) {
    return 'Registros restaurados: $count. Parte del archivo no era compatible con esta versión y se dejó fuera.';
  }

  @override
  String backupRestoreFailed(String error) {
    return 'No ha cambiado nada. La restauración falló: $error';
  }

  @override
  String get backupConnectDriveSubtitle =>
      'Las copias van a una carpeta privada que solo esta app puede abrir. Tus otros archivos nunca se leen.';

  @override
  String get backupDriveConnectedTitle => 'Google Drive conectado';

  @override
  String backupDriveFolderFirst(String folder) {
    return 'Las copias de este dispositivo irán a una carpeta llamada “$folder” en tu Drive.';
  }

  @override
  String backupDriveFolder(String folder) {
    return 'Las copias van a “$folder” en tu Drive.';
  }

  @override
  String get backupNoneYet =>
      'Aún no se ha subido ninguna copia desde este dispositivo';

  @override
  String backupLastBackedUp(String date) {
    return 'Última copia: $date';
  }

  @override
  String backupKeepSubtitle(int count) {
    return '$count copias; las más antiguas se eliminan cuando llega una nueva';
  }

  @override
  String get backupDisconnectSubtitle =>
      'Detiene las copias automáticas. No se elimina nada de lo ya guardado.';

  @override
  String backupListFailed(String error) {
    return 'No se pudieron listar tus copias: $error';
  }

  @override
  String get backupDriveNotGranted => 'No se dio acceso a Google Drive.';

  @override
  String get backupDriveConnected => 'Google Drive conectado.';

  @override
  String backupDriveConnectFailed(String error) {
    return 'No se pudo conectar Google Drive: $error';
  }

  @override
  String get backupDisconnectBody =>
      'Las copias automáticas se detienen. Las que ya están en Drive se quedan donde están y puedes volver a conectar cuando quieras.';

  @override
  String backupSavedToDrive(String name) {
    return '$name se guardó en Google Drive.';
  }

  @override
  String backupCopyFailed(String error) {
    return 'No se pudo guardar esa copia: $error';
  }

  @override
  String get backupDeleteBody => 'Se elimina de Google Drive para siempre.';

  @override
  String get backupRefresh => 'Actualizar';

  @override
  String get ppErrKdfParams => 'Parámetros de derivación de clave no válidos.';

  @override
  String get ppErrKdfAlgorithm =>
      'Algoritmo de derivación de clave desconocido.';

  @override
  String get onboardingIntroAccountsTitle => 'Todas tus cuentas, un solo saldo';

  @override
  String get onboardingIntroAccountsBody =>
      'Ten efectivo, tarjetas y ahorros juntos, y mira cuánto te queda de verdad.';

  @override
  String get onboardingIntroBudgetsTitle => 'Presupuestos que avisan a tiempo';

  @override
  String get onboardingIntroBudgetsBody =>
      'Pon un límite por categoría. La app vigila el total y te avisa antes de pasarte, no después.';

  @override
  String get onboardingIntroAskTitle => 'Pregunta sobre tus propios gastos';

  @override
  String get onboardingIntroAskBody =>
      'Escanea un recibo o pregunta en qué se fue el dinero el mes pasado, y recibe una respuesta sacada de tus registros.';

  @override
  String get onboardingIntroThemeTitle => 'Dale tu estilo';

  @override
  String get onboardingIntroThemeBody =>
      'Elige un tema ahora o cámbialo cuando quieras en Ajustes.';

  @override
  String get onboardingCreateYourAccount => 'Crea tu cuenta';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingCurrencyInfo =>
      'Será tu moneda principal. Más adelante puedes añadir cuentas en otras monedas.';

  @override
  String get onboardingTypeCash => 'Efectivo';

  @override
  String get onboardingTypeBank => 'Cuenta bancaria';

  @override
  String get onboardingTypeCard => 'Tarjeta de crédito';

  @override
  String get onboardingTypeDeposit => 'Depósito';

  @override
  String get onboardingTypeInvestment => 'Inversión';

  @override
  String get onboardingTypeAsset => 'Bien';

  @override
  String onboardingDayN(int day) {
    return 'Día $day';
  }

  @override
  String get onboardingAllSet => '¡Todo listo!';

  @override
  String onboardingCompleteFailed(String error) {
    return 'No se pudo completar la configuración inicial: $error';
  }

  @override
  String get onboardingSkipFailed =>
      'No se pudo omitir la configuración inicial';

  @override
  String get startupOfflineConfirmBody =>
      'Tus datos se quedan exactamente donde están: no se eliminará nada de este dispositivo ni de la nube.\n\nPero si la cuenta tiene datos guardados, lo que añadas ahora se juntará con ellos cuando restaures, y quizá tengas duplicados que ordenar.';

  @override
  String get startupDataInCloudTitle => 'Tus datos te esperan en la nube';

  @override
  String get startupLoadFailedTitle =>
      'No pudimos terminar de cargar tu cuenta';

  @override
  String get startupGenericReason => 'Algo salió mal al comprobar esta cuenta.';

  @override
  String get startupUseWithoutRestoring => 'Usar la app sin restaurar';

  @override
  String get legalTermsTab => 'Términos';

  @override
  String get legalConsent =>
      'He leído y acepto la Política de privacidad y los Términos y condiciones';

  @override
  String get walkthroughGotIt => '¡Entendido!';

  @override
  String get settingsFaqSectionGettingStarted => 'Primeros pasos';

  @override
  String get settingsFaq01Question => '¿Cómo añado un movimiento?';

  @override
  String get settingsFaq01Answer =>
      'Toca el botón + en la parte inferior de la pantalla de inicio. Escribe el importe, elige una categoría y una cuenta y, si quieres, añade notas. Toca Guardar para registrar el movimiento.';

  @override
  String get settingsFaq02Question =>
      '¿Qué diferencia hay entre cuentas y categorías?';

  @override
  String get settingsFaq02Answer =>
      'Las cuentas representan dónde está tu dinero (p. ej., efectivo, cuenta bancaria, tarjeta de crédito). Las categorías describen en qué se gastó o de dónde vino (p. ej., comida, sueldo, entretenimiento).';

  @override
  String get settingsFaq03Question =>
      '¿Cómo personalizo el formato de fecha y de números?';

  @override
  String get settingsFaq03Answer =>
      'Ve a Ajustes > Ajustes regionales. Puedes cambiar tu moneda predeterminada, el formato de fecha (p. ej., DD/MM/YYYY o MM/DD/YYYY) y el formato de números (p. ej., 1,234.56 o 1.234,56). Una vista previa muestra cómo quedará.';

  @override
  String get settingsFaqSectionTransactions => 'Movimientos';

  @override
  String get settingsFaq04Question =>
      '¿Puedo registrar movimientos recurrentes?';

  @override
  String get settingsFaq04Answer =>
      '¡Sí! Al añadir un movimiento, activa la opción “Recurrente”. Puedes hacer que se repita cada día, semana, mes o año. La app creará esos movimientos por ti automáticamente.';

  @override
  String get settingsFaq05Question => '¿Cómo transfiero dinero entre cuentas?';

  @override
  String get settingsFaq05Answer =>
      'Al añadir un movimiento, elige el tipo “Transferencia”. Selecciona la cuenta de origen, la de destino y escribe el importe. La app lo descuenta de una y lo suma a la otra automáticamente.';

  @override
  String get settingsFaq06Question => '¿Qué son los movimientos próximos?';

  @override
  String get settingsFaq06Answer =>
      'Son gastos o ingresos futuros que esperas pero que aún no se han pagado. No afectan al saldo de tu cuenta hasta que los marques como pagados. Los próximos y vencidos están en la sección de movimientos.';

  @override
  String get settingsFaq07Question => '¿Cómo controlo mis suscripciones?';

  @override
  String get settingsFaq07Answer =>
      'Al añadir un movimiento, elige el tipo especial Suscripción. Así queda marcado como pago recurrente de un servicio. Puedes ver todas tus suscripciones en un solo lugar y saber cuánto gastas en ellas al mes.';

  @override
  String get settingsFaq08Question =>
      '¿Cómo funciona el control de deudas y préstamos?';

  @override
  String get settingsFaq08Answer =>
      'Usa “Presté” para el dinero que prestaste a alguien y “Me prestaron” para el dinero que debes. Cada entrada guarda el importe, quién debe a quién y el avance de los pagos. Puedes registrar pagos parciales y marcar la deuda como saldada cuando se devuelva por completo.';

  @override
  String get settingsFaq09Question =>
      '¿Puedo añadir notas o recibos a los movimientos?';

  @override
  String get settingsFaq09Answer =>
      '¡Sí! Al añadir o editar un movimiento puedes escribir en el campo de notas. También puedes escanear un recibo: el importe, la fecha y la tienda se rellenan y solo tienes que revisarlos.';

  @override
  String get settingsFaqSectionWalletsCurrencies => 'Cuentas y monedas';

  @override
  String get settingsFaq10Question => '¿Cómo gestiono varias cuentas?';

  @override
  String get settingsFaq10Answer =>
      'Abre Más > Cuentas, o toca Cuentas en la tarjeta de patrimonio de Hoy. Añade todas las que quieras: efectivo, cuentas bancarias, tarjetas de crédito y más. Cada una tiene su nombre, icono, color y moneda. Las tarjetas también tienen límite y día de corte, para ver cuánto te queda disponible.';

  @override
  String get settingsFaq11Question => '¿Puedo usar varias monedas?';

  @override
  String get settingsFaq11Answer =>
      '¡Sí! Cada cuenta puede tener su propia moneda. La app convierte los importes automáticamente con tipos de cambio en vivo. También puedes fijar tus propias tasas en Ajustes > Ajustes regionales.';

  @override
  String get settingsFaq12Question =>
      '¿Cómo funciona la conversión de monedas?';

  @override
  String get settingsFaq12Answer =>
      'Cada cuenta puede tener una moneda distinta, y la app convierte los importes automáticamente con tipos de cambio en vivo que se actualizan cada pocas horas. También puedes fijar tu propia tasa para cualquier par de monedas en Ajustes > Ajustes regionales. La app admite más de 150 monedas con tasas automáticas.';

  @override
  String get settingsFaq13Question =>
      '¿Qué pasa si elimino una categoría con movimientos?';

  @override
  String get settingsFaq13Answer =>
      'Esos movimientos pasan a “Sin categoría”. Después puedes asignarles otra categoría o dejarlos así.';

  @override
  String get settingsFaq14Question =>
      '¿Qué son las subcategorías y cómo las uso?';

  @override
  String get settingsFaq14Answer =>
      'Puedes crear subcategorías dentro de cualquier categoría principal para llevar un control más detallado. Por ejemplo, dentro de “Comida” podrías tener “Supermercado”, “Restaurantes” y “Café”. Te ayudan a ver exactamente en qué se va tu dinero.';

  @override
  String get settingsFaq15Question => '¿Qué es un ajuste de saldo?';

  @override
  String get settingsFaq15Answer =>
      'Un ajuste de saldo corrige el saldo de una cuenta cuando no coincide con el real. Crea un movimiento especial que iguala el saldo registrado con la realidad, sin añadir ingresos o gastos a mano.';

  @override
  String get settingsFaqSectionBudgetsGoals => 'Presupuestos y metas';

  @override
  String get settingsFaq16Question => '¿Cómo creo un presupuesto?';

  @override
  String get settingsFaq16Answer =>
      'Ve a Más > Presupuestos y crea uno. Elige el nombre, el límite, el periodo (diario, semanal, mensual, anual o a tu medida) y las categorías. Recibes un aviso al acercarte al límite y otro si lo superas.';

  @override
  String get settingsFaq17Question => '¿Qué son las metas de ahorro?';

  @override
  String get settingsFaq17Answer =>
      'Las metas de ahorro te permiten fijar una cantidad que quieres ahorrar. Crea una en la sección Metas, fija tu objetivo y vincula movimientos para ver tu avance. La app muestra una barra de progreso y el porcentaje alcanzado.';

  @override
  String get settingsFaq18Question => '¿Cómo sigo un préstamo?';

  @override
  String get settingsFaq18Answer =>
      'Crea una meta de tipo Préstamo en la sección Metas con el total que debes. A medida que pagues, vincula esos movimientos al préstamo para ver tu avance. La app muestra cuánto has pagado y cuánto queda.';

  @override
  String get settingsFaqSectionDataSync => 'Datos y sincronización';

  @override
  String get settingsFaq19Question =>
      '¿Cómo funciona la sincronización en la nube?';

  @override
  String get settingsFaq19Answer =>
      'Mantiene tus datos sincronizados entre dispositivos. Ve a Ajustes > Gestión de datos > Sincronización en la nube para activarla. Se ejecuta sola cada 15 minutos y al abrir la app. También puedes tocar “Sincronizar ahora” para hacerlo al momento. Es una función Premium.';

  @override
  String get settingsFaq20Question => '¿Cómo exporto mis datos?';

  @override
  String get settingsFaq20Answer =>
      'Ve a Más > Exportar datos. Elige las fechas y toca Exportar. El CSV, para hojas de cálculo, es gratis. El informe en PDF es parte de Premium, o puedes desbloquear uno viendo un anuncio corto.';

  @override
  String get settingsFaq21Question => '¿Qué pasa si borro mis datos?';

  @override
  String get settingsFaq21Answer =>
      'Ve a Ajustes > Privacidad y seguridad. “Borrar caché” quita los datos temporales y vuelve a sincronizar sin eliminar tus movimientos. “Borrar todos los datos” lo elimina todo para siempre; tendrás que escribir DELETE para confirmar. Esta acción no se puede deshacer.';

  @override
  String get settingsFaqSectionPremiumAiFeatures => 'Premium y funciones de IA';

  @override
  String get settingsFaq22Question => '¿Qué incluye Premium?';

  @override
  String get settingsFaq22Answer =>
      'Premium te da IA ilimitada (el coach, resúmenes mensuales, lectura de recibos y añadir describiendo), sincronización en la nube entre dispositivos, informes en PDF y todos los temas premium, sin anuncios.';

  @override
  String get settingsFaq23Question =>
      '¿Cuáles son los límites de la versión gratuita?';

  @override
  String get settingsFaq23Answer =>
      'No hay límites de cuentas, categorías, presupuestos, metas ni métodos de pago. Las copias de seguridad y la exportación a CSV también son gratis. La versión gratuita incluye 10 consultas de IA al mes, y puedes conseguir más viendo un anuncio corto.';

  @override
  String get settingsFaq24Question => '¿Qué puede hacer el asistente de IA?';

  @override
  String get settingsFaq24Answer =>
      'El coach de dinero responde preguntas sobre tu propio dinero: en qué se fue, si vas bien con tus presupuestos y metas, qué facturas vienen y cómo gastar menos o ahorrar más. Ve un resumen de tus cifras (totales, categorías, presupuestos, metas, facturas y movimientos recientes), así que sus respuestas usan tus números reales, y te sugiere más preguntas después de cada respuesta. Da orientación general, no asesoramiento financiero profesional. Tus conversaciones se guardan para que sigas donde lo dejaste, y puedes eliminarlas cuando quieras.';

  @override
  String get settingsFaq25Question => '¿Cómo funciona el análisis con IA?';

  @override
  String get settingsFaq25Answer =>
      'El resumen mensual (Análisis > Análisis de gastos) compara este mes con el anterior: lo que ingresaste y gastaste, y cómo cambió cada categoría. Toca Escribir mi resumen y la IA destaca lo más llamativo y sugiere una cosa que probar. Las cifras son gratis para todos; el texto de la IA usa una consulta de IA.';

  @override
  String get settingsFaq26Question => '¿Qué es la categorización inteligente?';

  @override
  String get settingsFaq26Answer =>
      'Cuando clasificas un movimiento a mano, la app recuerda qué categoría corresponde a ese concepto y la elige por ti la próxima vez (puedes ver y editar esto en Reglas por concepto). Para algo nuevo, toca el botón de destellos en la pantalla de añadir y usa Descríbelo: escribe algo como “almuerzo 25 ayer con tarjeta” y la IA completa el importe, la fecha, la categoría y la cuenta para que lo revises.';

  @override
  String get settingsFaq27Question =>
      '¿Cómo funciona el escáner de recibos con IA?';

  @override
  String get settingsFaq27Answer =>
      'Toma o elige una foto de un recibo. Tu teléfono lee el texto en el propio dispositivo y sugiere el comercio y el total. Toca Leer con IA y la IA encuentra el total real, la fecha, cada artículo y la categoría correcta, incluso en un recibo confuso; solo se envía el texto, nunca la foto. Puedes revisar y editar antes de guardar. Leer con IA usa una consulta de IA.';

  @override
  String get settingsFaq28Question =>
      '¿Cuántas consultas de IA tengo y para qué son los anuncios?';

  @override
  String get settingsFaq28Answer =>
      'Todos tienen 10 consultas gratis de IA al mes, que vuelven el día 1. Si quieres más, puedes ver un anuncio corto a cambio de una consulta extra, hasta 10 más al mes. Los anuncios también pueden desbloquear una prueba de 24 horas de los temas Premium o una exportación a PDF. Un anuncio solo se muestra después de que toques un botón y confirmes; no hay banners ni nada que aparezca por su cuenta. Los miembros Premium tienen IA ilimitada y todo lo demás sin ningún anuncio.';

  @override
  String get settingsFaq29Question => '¿Cómo gestiono mi compra Premium?';

  @override
  String get settingsFaq29Answer =>
      'Tu plan se cobra a través de la tienda de donde descargaste la app. Abre allí los ajustes de suscripciones para verlo, cambiarlo o cancelarlo. Premium se puede comprar por mes, por año o con un pago único de por vida.';

  @override
  String get settingsFaqSectionPrivacySecurity => 'Privacidad y seguridad';

  @override
  String get settingsFaq30Question => '¿Cómo activo el bloqueo biométrico?';

  @override
  String get settingsFaq30Answer =>
      'Ve a Ajustes > Privacidad y seguridad y activa Bloqueo biométrico. Desde entonces necesitarás tu huella o tu rostro para abrir la app. También puedes elegir un tiempo de bloqueo automático para que se bloquee tras un rato sin usarla.';

  @override
  String get settingsFaq31Question => '¿Están seguros mis datos financieros?';

  @override
  String get settingsFaq31Answer =>
      'Sí. Todos tus datos se guardan en tu dispositivo. Si activas la sincronización en la nube, tus datos se cifran durante el envío. Nunca compartimos tus datos financieros con terceros. Puedes leer nuestra Política de privacidad en Ajustes > Acerca de.';

  @override
  String get txnLoadPaymentMethodsFailed =>
      'No se pudieron cargar los métodos de pago';

  @override
  String get txnAddPaymentMethodFailed => 'No se pudo añadir el método de pago';

  @override
  String get txnPaymentMethodNotFound => 'Método de pago no encontrado';

  @override
  String get txnUpdatePaymentMethodFailed =>
      'No se pudo actualizar el método de pago';

  @override
  String get txnDeletePaymentMethodFailed =>
      'No se pudo eliminar el método de pago';

  @override
  String txnLoadFailed(String error) {
    return 'No se pudieron cargar los movimientos: $error';
  }

  @override
  String get txnAddFailed => 'No se pudo añadir el movimiento';

  @override
  String txnAddFailedWithError(String error) {
    return 'No se pudo añadir el movimiento: $error';
  }

  @override
  String get txnNotFound => 'Movimiento no encontrado';

  @override
  String get txnUpdateFailed => 'No se pudo actualizar el movimiento';

  @override
  String txnNotATransfer(String id) {
    return 'El movimiento $id no es una transferencia';
  }

  @override
  String txnUpdateTransferFailed(String error) {
    return 'No se pudo actualizar la transferencia: $error';
  }

  @override
  String get txnDeleteFailed => 'No se pudo eliminar el movimiento';

  @override
  String txnLoadTransfersFailed(String error) {
    return 'No se pudieron cargar las transferencias: $error';
  }

  @override
  String txnCreateTransferFailed(String error) {
    return 'No se pudo crear la transferencia: $error';
  }

  @override
  String txnDeleteTransferFailed(String error) {
    return 'No se pudo eliminar la transferencia: $error';
  }

  @override
  String txnLoadDataFailed(String error) {
    return 'No se pudieron cargar los datos: $error';
  }

  @override
  String txnMarkPaidFailed(String error) {
    return 'No se pudo marcar como pagado: $error';
  }

  @override
  String txnMarkUnpaidFailed(String error) {
    return 'No se pudo marcar como no pagado: $error';
  }

  @override
  String txnSkipFailed(String error) {
    return 'No se pudo omitir el movimiento: $error';
  }

  @override
  String creditReceivedTitle(String title) {
    return 'Recibido: $title';
  }

  @override
  String creditPaidTitle(String title) {
    return 'Pagado: $title';
  }

  @override
  String creditReversedTitle(String title) {
    return 'Revertido: $title';
  }

  @override
  String creditMarkSettledFailed(String error) {
    return 'No se pudo marcar como saldado: $error';
  }

  @override
  String get creditPaymentMustBePositive =>
      'El importe del pago debe ser mayor que cero';

  @override
  String creditRecordPaymentFailed(String error) {
    return 'No se pudo registrar el pago: $error';
  }

  @override
  String creditMarkPendingFailed(String error) {
    return 'No se pudo marcar como pendiente: $error';
  }

  @override
  String creditRemaining(String amount) {
    return 'Queda: $amount';
  }

  @override
  String creditPaymentRecorded(String amount) {
    return 'Pago de $amount registrado';
  }

  @override
  String creditMarkedCollected(String title) {
    return 'Marcado como cobrado: “$title”';
  }

  @override
  String get importFieldDescription => 'Descripción';

  @override
  String get importFieldDirection => 'Tipo (abono/cargo)';

  @override
  String get importMissingDate => 'una columna de fecha';

  @override
  String get importMissingAmount => 'una columna de importe';

  @override
  String importColumnN(int index) {
    return 'Columna $index';
  }

  @override
  String get importNoDate => 'Sin fecha';

  @override
  String importDateMismatch(String date, String format) {
    return 'La fecha “$date” no coincide con $format';
  }

  @override
  String get importAnyKnownFormat => 'ningún formato conocido';

  @override
  String get importNoAmount => 'Sin importe';

  @override
  String get importIntro =>
      'Exporta un CSV de tu banco y ábrelo aquí. Las columnas se reconocen solas y no se añade nada hasta que veas exactamente qué será.';

  @override
  String get importSavedBanks => 'BANCOS GUARDADOS';

  @override
  String get importChooseStatement => 'Elige un extracto';

  @override
  String get importNoRows => 'Ese archivo no tiene filas.';

  @override
  String importUsingSavedMapping(String name) {
    return 'Usando tu configuración guardada de $name.';
  }

  @override
  String importCouldNotRead(String error) {
    return 'No se pudo leer ese archivo: $error';
  }

  @override
  String importForgetTitle(String name) {
    return '¿Olvidar $name?';
  }

  @override
  String get importForgetBody =>
      'La próxima vez tendrás que indicar las columnas de nuevo.';

  @override
  String get importColumnsHeader => 'COLUMNAS';

  @override
  String get importHowToRead => 'CÓMO LEER LOS VALORES';

  @override
  String get importWhereItGoes => 'A DÓNDE VA';

  @override
  String get importWhatWillBeAdded => 'QUÉ SE AÑADIRÁ';

  @override
  String importRowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas',
      one: '1 fila',
    );
    return '$_temp0';
  }

  @override
  String importColumnsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count columnas',
      one: '1 columna',
    );
    return '$_temp0';
  }

  @override
  String importSeparatedBy(String separator) {
    return 'separado por $separator';
  }

  @override
  String importMappedAs(String name) {
    return 'configurado como $name';
  }

  @override
  String get importDelimCommas => 'comas';

  @override
  String get importDelimSemicolons => 'punto y coma';

  @override
  String get importDelimTabs => 'tabulaciones';

  @override
  String get importDelimPipes => 'barras verticales';

  @override
  String get importRequired => 'Obligatorio';

  @override
  String get importNotImported => 'No se importa';

  @override
  String get importEmptySample => 'vacío';

  @override
  String get importPickDateColumnFirst => 'Elige primero una columna de fecha.';

  @override
  String importDateDoesNotFit(String sample) {
    return '“$sample” no encaja con este formato.';
  }

  @override
  String importDateReadsAs(String sample, String date) {
    return '“$sample” se lee como $date';
  }

  @override
  String get importDecimalAuto => 'Según el archivo';

  @override
  String get importDecimalFullStop => 'Un punto, como en 1,234.56';

  @override
  String get importDecimalComma => 'Una coma, como en 1.234,56';

  @override
  String get importDuplicatesHint =>
      'Compara el día, el importe y la descripción, así que volver a importar un extracto que se solapa no duplica nada';

  @override
  String importStillNeeds(String item) {
    return 'Falta $item.';
  }

  @override
  String importStillNeedsBoth(String first, String second) {
    return 'Faltan $first y $second.';
  }

  @override
  String get importNothingReadable =>
      'Con estos ajustes no se puede leer nada de este archivo. Revisa el formato de fecha y qué columna tiene el importe.';

  @override
  String importTransactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
    );
    return '$_temp0';
  }

  @override
  String importAmountIn(String amount) {
    return 'Entran $amount';
  }

  @override
  String importAmountOut(String amount) {
    return 'Salen $amount';
  }

  @override
  String importAndMore(int count) {
    return 'y $count más';
  }

  @override
  String importLinesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se omitirán $count líneas',
      one: 'Se omitirá 1 línea',
    );
    return '$_temp0';
  }

  @override
  String importLinesSkippedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se omitirán $count líneas.',
      one: 'Se omitirá 1 línea.',
    );
    return '$_temp0';
  }

  @override
  String importLineProblem(int line, String problem) {
    return 'Línea $line: $problem';
  }

  @override
  String get importAddAccountFirst => 'Añade antes una cuenta';

  @override
  String importImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importar $count movimientos',
      one: 'Importar 1 movimiento',
    );
    return '$_temp0';
  }

  @override
  String importConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Importar $count movimientos?',
      one: '¿Importar 1 movimiento?',
    );
    return '$_temp0';
  }

  @override
  String get importConfirmBody =>
      'Se añaden a tus registros y se suben en la próxima sincronización.';

  @override
  String get importConfirmDuplicates =>
      'Lo que ya esté aquí con el mismo día, importe y descripción no se toca.';

  @override
  String importFailed(String error) {
    return 'No se pudo importar: $error';
  }

  @override
  String importImportedTitle(int count) {
    return 'Importados: $count';
  }

  @override
  String importSkippedDuplicates(int count) {
    return 'Ya estaban aquí y no se tocaron: $count.';
  }

  @override
  String importUnreadableLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas no se pudieron leer.',
      one: '1 línea no se pudo leer.',
    );
    return '$_temp0';
  }

  @override
  String importNewCategories(String names) {
    return 'Categorías nuevas: $names.';
  }

  @override
  String importUnmatchedAccounts(String names) {
    return 'Estos nombres de cuenta no coincidían con ninguna de aquí, así que sus filas fueron a la cuenta que elegiste: $names.';
  }

  @override
  String get importRememberBody =>
      'El próximo archivo con estas mismas columnas se configurará así sin preguntar.';

  @override
  String get importNoHeaderCannotSave =>
      'Un archivo sin títulos de columna no se puede reconocer otra vez, así que no hay con qué compararlo.';

  @override
  String get importTemplateSaved =>
      'Guardado. Los archivos con estas columnas lo usarán a partir de ahora.';

  @override
  String get txnTransferSameWallet =>
      'Las cuentas de origen y destino deben ser distintas';

  @override
  String get txnTransferAmountPositive =>
      'El importe de la transferencia debe ser mayor que cero';

  @override
  String get txnTransferFeeNegative =>
      'La comisión de transferencia no puede ser negativa';

  @override
  String txnSourceWalletNotFound(String id) {
    return 'Cuenta de origen no encontrada: $id';
  }

  @override
  String txnDestinationWalletNotFound(String id) {
    return 'Cuenta de destino no encontrada: $id';
  }

  @override
  String txnTransferTitle(String from, String to) {
    return 'Transferencia: $from → $to';
  }

  @override
  String txnTransferWalletsMissing(String source, String destination) {
    return 'Las dos cuentas deben existir para transferir entre ellas (origen: $source, destino: $destination).';
  }

  @override
  String txnTransferSameCurrencyReceived(
    String source,
    String destination,
    String currency,
  ) {
    return 'Una transferencia en una misma moneda mueve una sola cifra: $source y $destination están en $currency, así que el importe recibido no puede ser distinto.';
  }

  @override
  String txnTransferNoRate(String from, String to, String destination) {
    return 'No hay tipo de cambio entre $from y $to, así que escribe lo que llegó realmente a $destination.';
  }

  @override
  String txnTransferReceivedPositive(String destination) {
    return 'El importe recibido tiene que ser mayor que cero. Escribe lo que llegó realmente a $destination.';
  }

  @override
  String txnFeeTitle(String title) {
    return 'Comisión: $title';
  }

  @override
  String txnNotFoundWithId(String id) {
    return 'Movimiento no encontrado: $id';
  }

  @override
  String get txnNotATransferNoPair =>
      'El movimiento no es una transferencia (no tiene pareja)';

  @override
  String txnPairedNotFound(String id) {
    return 'No se encontró el movimiento emparejado $id; no se puede editar media transferencia.';
  }

  @override
  String walletNoSuchAccount(String id) {
    return 'No existe esa cuenta: $id';
  }

  @override
  String get walletCorrectionTitle => 'Ajuste de saldo';

  @override
  String walletCorrectionNote(String name) {
    return 'Se ajustó $name para que coincida con su saldo real.';
  }

  @override
  String get walletMergeIntoItself =>
      'Una cuenta no se puede unir consigo misma.';

  @override
  String get walletMergeBothMustExist =>
      'Las dos cuentas deben existir para unirlas.';

  @override
  String walletMergeNoRate(String from, String to) {
    return 'No hay tipo de cambio entre $from y $to, así que estas cuentas aún no se pueden unir.';
  }

  @override
  String get walletMergeAdjustmentTitle => 'Ajuste por unión';

  @override
  String walletMergeAdjustmentNote(String name) {
    return 'El tipo de cambio de una transferencia entre estas cuentas no es el mismo con el que se unió $name. Esto registra la diferencia para que el total no cambie.';
  }

  @override
  String get splitErrNoTotal => 'Escribe el importe del gasto.';

  @override
  String get splitErrNoPeople => 'Añade a alguien con quien dividirlo.';

  @override
  String splitErrPayerNotOnBill(String name) {
    return '$name no participa en este gasto.';
  }

  @override
  String get splitErrNothingToRecord =>
      'Pagó otra persona y tú no participaste, así que no hay nada que registrar.';

  @override
  String get splitErrGiveOwnShare => 'Indica tu parte.';

  @override
  String splitErrGiveShare(String name) {
    return 'Indica la parte de $name.';
  }

  @override
  String get splitErrNegativeShare => 'Una parte no puede ser negativa.';

  @override
  String splitErrSharesSum(String sum, String total) {
    return 'Las partes suman $sum, no $total.';
  }

  @override
  String splitErrPercentSum(String sum) {
    return 'Los porcentajes suman $sum%, no 100%.';
  }

  @override
  String get splitErrNameTooLong => 'Usa nombres de menos de 100 caracteres.';

  @override
  String splitErrDuplicateName(String name) {
    return '$name aparece dos veces en el gasto.';
  }

  @override
  String get splitErrTitleTooLong =>
      'Usa un concepto de menos de 200 caracteres.';

  @override
  String get splitErrChooseAccount => 'Elige la cuenta desde la que se pagó.';

  @override
  String get splitErrOrdinaryAccount => 'Elige una cuenta normal.';

  @override
  String get splitErrYourShareNothing =>
      'Tu parte es cero, así que no debes nada.';

  @override
  String get splitErrEveryShareNothing => 'Todas las partes son cero.';

  @override
  String get recurringDaily => 'Diario';

  @override
  String recurringEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count semanas',
      one: 'Cada semana',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count años',
      one: 'Cada año',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryOther(int count, String unit) {
    return 'Cada $count $unit';
  }

  @override
  String get recurringUntitled => 'Movimiento recurrente';

  @override
  String recurringInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count días',
      one: 'En 1 día',
    );
    return '$_temp0';
  }

  @override
  String get recurringNextWeek => 'La próxima semana';

  @override
  String recurringInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count semanas',
      one: 'En 1 semana',
    );
    return '$_temp0';
  }

  @override
  String get txnPmKindCard => 'Tarjeta';

  @override
  String get txnPmKindDigitalWallet => 'Billetera digital';

  @override
  String get txnPmEmptyHint =>
      'Añade las tarjetas y cuentas con las que pagas y podrás elegir una en cada movimiento.';

  @override
  String get txnPmDeleteBody =>
      'Los movimientos que ya lo usan se conservan. Simplemente dejan de indicar un método de pago.';

  @override
  String get txnPmNew => 'Nuevo método de pago';

  @override
  String get txnPmEdit => 'Editar método de pago';

  @override
  String get txnRecentlyDeletedFooter =>
      'Los movimientos eliminados se guardan treinta días y luego se borran para siempre.';

  @override
  String get txnUnknownCategory => 'Desconocida';

  @override
  String txnRuleSubtitle(String match, String category) {
    return '$match → $category';
  }

  @override
  String get txnRuleExactly => 'Exactamente esto';

  @override
  String get txnRuleContaining => 'Todo lo que contenga esto';

  @override
  String get txnRulesFooter =>
      'Una regla coincide con cualquier parte del concepto, salvo que la hagas exacta. La app añade una por ti cada vez que clasificas algo a mano.';

  @override
  String get txnRulesEmptyHint =>
      'Enséñale una vez a la app dónde va algo y lo clasificará así a partir de entonces.';

  @override
  String get txnRuleNew => 'Nueva regla';

  @override
  String get txnRuleEdit => 'Editar regla';

  @override
  String get txnRuleExactHint => 'Solo conceptos que sean exactamente esto';

  @override
  String get txnRuleContainingHint => 'Cualquier concepto que lo contenga';

  @override
  String get txnKindTransfer => 'Transferencia entre cuentas';

  @override
  String get txnKindRecurring => 'De un movimiento recurrente';

  @override
  String get txnMoneyIn => 'Dinero que entra';

  @override
  String get txnMoneyOut => 'Dinero que sale';

  @override
  String get txnNotYetPaid => 'Sin pagar';

  @override
  String get txnLentOut => 'Dinero prestado';

  @override
  String get txnSettledInFull => 'Saldado por completo.';

  @override
  String txnLoanProgress(String paid, String owed) {
    return '$paid devueltos, faltan $owed.';
  }

  @override
  String get txnUncategorised => 'Sin categoría';

  @override
  String get txnUnknownAccount => 'Desconocida';

  @override
  String get txnTransferCannotCopy =>
      'Una transferencia no se puede copiar por separado.';

  @override
  String get txnCopied => 'Copiado.';

  @override
  String get txnDeleteOneBody =>
      'El saldo de la cuenta se recalcula. Si es la mitad de una transferencia, la otra mitad también se elimina.';

  @override
  String txnUpcomingTab(int count) {
    return 'Próximos ($count)';
  }

  @override
  String txnOverdueTab(int count) {
    return 'Vencidos ($count)';
  }

  @override
  String get txnNoOverdue => 'Sin movimientos vencidos';

  @override
  String get txnNoUpcoming => 'Sin próximos movimientos';

  @override
  String get txnNoOverdueBody => '¡Todos tus pagos están al día!';

  @override
  String get txnNoUpcomingBody => 'No tienes pagos pendientes programados';

  @override
  String get txnTotalOverdue => 'Total vencido';

  @override
  String get txnTotalUpcoming => 'Total próximo';

  @override
  String txnItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String txnDaysOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días de retraso',
      one: '1 día de retraso',
    );
    return '$_temp0';
  }

  @override
  String txnMarkedPaid(String title) {
    return '“$title” marcado como pagado';
  }

  @override
  String txnSkippedTitle(String title) {
    return '“$title” omitido';
  }

  @override
  String txnDateHeaderToday(String date) {
    return 'Hoy, $date';
  }

  @override
  String txnDateHeaderYesterday(String date) {
    return 'Ayer, $date';
  }

  @override
  String txnDateHeaderTomorrow(String date) {
    return 'Mañana, $date';
  }

  @override
  String txnDeleteError(String error) {
    return 'Error al eliminar el movimiento: $error';
  }

  @override
  String txnFilterTitle(String title) {
    return 'Filtrar $title';
  }

  @override
  String get txnMonthlyIncome => 'Ingresos mensuales';

  @override
  String get txnMonthlyExpenses => 'Gastos mensuales';

  @override
  String txnStatTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'movimientos',
      one: 'movimiento',
    );
    return '$_temp0';
  }

  @override
  String get txnAvgPerTransaction => 'media por movimiento';

  @override
  String get txnNoPlannedIncome => 'Sin ingresos previstos';

  @override
  String get txnNoPlannedExpenses => 'Sin gastos previstos';

  @override
  String txnAddFutureIncome(String month) {
    return 'Añade ingresos futuros para $month';
  }

  @override
  String txnAddFutureExpenses(String month) {
    return 'Añade gastos futuros para $month';
  }

  @override
  String get txnNoIncomeYet => 'Aún no hay ingresos este mes';

  @override
  String get txnNoExpensesYet => 'Aún no hay gastos este mes';

  @override
  String get txnStartTrackingIncome => 'Empieza a anotar tus ingresos este mes';

  @override
  String get txnStartTrackingExpenses => 'Empieza a anotar tus gastos este mes';

  @override
  String txnNoIncomeIn(String month) {
    return 'Sin ingresos en $month';
  }

  @override
  String txnNoExpensesIn(String month) {
    return 'Sin gastos en $month';
  }

  @override
  String txnNoRecordsFor(String month) {
    return 'Sin registros en $month';
  }

  @override
  String get txnOtherCategory => 'Otros';

  @override
  String get txnSearchIncome => 'Buscar ingresos';

  @override
  String get txnSearchExpenses => 'Buscar gastos';

  @override
  String txnErrorWith(String error) {
    return 'Error: $error';
  }

  @override
  String get txnTapToEditAmount => 'Toca para editar el importe';

  @override
  String get txnTapToEnterAmount => 'Toca para escribir el importe';

  @override
  String get txnSpecialDefault => 'Normal';

  @override
  String get txnSpecialRepetitive => 'Recurrente';

  @override
  String get txnRepeatSettings => 'Ajustes de repetición';

  @override
  String get txnSubscriptionSettings => 'Ajustes de suscripción';

  @override
  String txnEndsOn(String date) {
    return 'Termina: $date';
  }

  @override
  String get txnNoEndDate => 'Sin fecha de fin';

  @override
  String get txnEditTransaction => 'Editar movimiento';

  @override
  String get txnNewTransaction => 'Nuevo movimiento';

  @override
  String get txnFromAccount => 'Desde la cuenta';

  @override
  String get txnToAccount => 'A la cuenta';

  @override
  String get txnAmountReceived => 'Importe recibido';

  @override
  String txnAmountReceivedHint(String account) {
    return 'Estas cuentas usan monedas distintas. Escribe lo que llegó realmente a $account o déjalo en blanco para usar la tasa de la app.';
  }

  @override
  String txnInCurrency(String currency) {
    return 'En $currency';
  }

  @override
  String get txnTransferTitleHint => 'p. ej., Pasar a ahorros (opcional)';

  @override
  String get txnTitleHint => '¿Para qué fue?';

  @override
  String get txnUpdate => 'Actualizar';

  @override
  String get txnSelectCategory => 'Elige una categoría';

  @override
  String get txnSearchTransactions => 'Buscar movimientos';

  @override
  String get txnSpecialRegular => 'Normal';

  @override
  String get txnSpecialLend => 'Presté';

  @override
  String get txnSpecialBorrow => 'Me prestaron';

  @override
  String get txnSpecialRegularDesc => 'Movimiento normal';

  @override
  String get txnSpecialUpcomingDesc => 'Pago futuro que seguir';

  @override
  String get txnSpecialSubscriptionDesc => 'Pago recurrente de un servicio';

  @override
  String get txnSpecialRepetitiveDesc => 'Movimiento que se repite';

  @override
  String get txnSpecialLendDesc => 'Dinero que prestaste (te lo deben)';

  @override
  String get txnSpecialBorrowDesc => 'Dinero que te prestaron (lo debes)';

  @override
  String txnFilterBoundsInverted(String min, String max) {
    return 'El mínimo es mayor que el máximo, así que nada puede coincidir. De $min a $max.';
  }

  @override
  String get walletMyWallet => 'Mi cuenta';

  @override
  String walletCreateFailed(String error) {
    return 'No se pudo crear la cuenta: $error';
  }

  @override
  String get walletTypeBankAccount => 'Cuenta bancaria';

  @override
  String get walletTypeCreditCard => 'Tarjeta de crédito';

  @override
  String get walletTypeSubscription => 'Suscripción';

  @override
  String get walletTypeDeposit => 'Depósito';

  @override
  String get walletTypeInvestment => 'Inversión';

  @override
  String get walletTypeAsset => 'Bien';

  @override
  String get walletEnterAccountName => 'Escribe un nombre para la cuenta';

  @override
  String get walletCreditLimitRequired => 'El límite de crédito es obligatorio';

  @override
  String get walletEnterValidCreditLimit =>
      'Escribe un límite de crédito válido';

  @override
  String get walletEnterValidCreditLimitAboveZero =>
      'Escribe un límite de crédito mayor que 0';

  @override
  String get walletEditWallet => 'Editar cuenta';

  @override
  String get walletAddNewWallet => 'Añadir cuenta nueva';

  @override
  String get walletEnterWalletNameError => 'Escribe un nombre para la cuenta';

  @override
  String get walletEnterValidNumber => 'Escribe un número válido';

  @override
  String get walletShowCents => 'Mostrar decimales (p. ej., \$1,234.56)';

  @override
  String get walletWholeNumbersOnly => 'Solo números enteros (p. ej., \$1,235)';

  @override
  String get walletCreateWallet => 'Crear cuenta';

  @override
  String get walletClosedPill =>
      'Cerrada. Su historial se conserva, pero no se ofrece ni se cuenta.';

  @override
  String get walletExcludedPill => 'Fuera del total de tus cuentas.';

  @override
  String get walletReopen => 'Reabrir';

  @override
  String get walletCloseAccount => 'Cerrar cuenta';

  @override
  String get walletReopenSubtitle => 'Vuelve a ofrecerla y a contarla';

  @override
  String get walletCloseAccountSubtitle =>
      'Conserva su historial y deja de contarla';

  @override
  String get walletIncludeInTotal => 'Incluir en el total';

  @override
  String get walletLeaveOutOfTotal => 'Dejar fuera del total';

  @override
  String get walletAlreadyTheBalance => 'Ese ya es el saldo.';

  @override
  String get walletCorrectionRecorded =>
      'La diferencia se registró como ajuste.';

  @override
  String walletMergeConfirmBody(String name) {
    return 'Todo lo registrado en $name pasa a la otra cuenta, y $name se cierra. No se elimina nada.';
  }

  @override
  String walletMergeConfirmBodyConverted(String name, String from, String to) {
    return 'Los importes se convierten de $from a $to al pasar. No se elimina nada: $name se cierra, pero no se borra.';
  }

  @override
  String walletCardInCredit(String amount, String available) {
    return '$amount a favor · $available disponibles';
  }

  @override
  String walletCardOwed(String amount, String available) {
    return 'Debes $amount · $available aún disponibles';
  }

  @override
  String walletCorrectBalanceBody(String name) {
    return 'Escribe lo que hay realmente en $name. La diferencia se registra como un movimiento, para que la cuenta siga cuadrando con su historial.';
  }

  @override
  String get apiUpdateRequired =>
      'Actualiza The Accountant para seguir sincronizando. Mientras tanto, todo se queda en este teléfono.';

  @override
  String get apiAccountExistsLink =>
      'Ya existe una cuenta con este correo. Vincula tus cuentas.';

  @override
  String get apiServerTrouble =>
      'Nuestro servidor tiene problemas ahora mismo. Todo está a salvo en este teléfono; inténtalo de nuevo en unos minutos.';

  @override
  String apiRequestFailedHttp(String status) {
    return 'La solicitud falló (HTTP $status).';
  }

  @override
  String get apiServerTimeout =>
      'Nuestro servidor tardó demasiado en responder. Revisa tu conexión o inténtalo de nuevo en unos minutos.';

  @override
  String get apiCannotReachServer =>
      'No se puede conectar con nuestro servidor. Revisa tu conexión; si tienes internet, inténtalo de nuevo en unos minutos.';

  @override
  String get apiSomethingWentWrong =>
      'Algo salió mal al conectar con nuestro servidor. Inténtalo de nuevo.';

  @override
  String get syncAlreadyInProgress => 'Ya hay una sincronización en curso';

  @override
  String get syncRequiresPremium =>
      'La sincronización en la nube requiere Premium';

  @override
  String get syncNoInternet => 'Sin conexión a internet';

  @override
  String get syncNotAuthenticated => 'Sesión no iniciada';

  @override
  String get syncCouldNotFetchCloud =>
      'No se pudieron descargar tus datos de la nube. Los datos locales no han cambiado.';

  @override
  String get syncAccountUnknown =>
      'No se pudo identificar la cuenta con la sesión iniciada; sincronización cancelada.';

  @override
  String get syncStoreOtherAccount =>
      'Los datos de este dispositivo son de otra cuenta. Inicia sesión con esa cuenta, o borra los datos locales, antes de sincronizar.';

  @override
  String syncRecordsNotSaved(String record) {
    return 'Algunos registros de la nube no se pudieron guardar en este dispositivo: $record. Se volverá a intentar en la próxima sincronización.';
  }

  @override
  String syncRecordsNotSavedMore(String record, int count) {
    return 'Algunos registros de la nube no se pudieron guardar en este dispositivo: $record (y $count más). Se volverá a intentar en la próxima sincronización.';
  }

  @override
  String notifCardStatementReady(String name) {
    return 'El extracto de $name está listo';
  }

  @override
  String notifCardStatementPaid(String amount) {
    return 'El total fue $amount y ya está pagado. No debes nada más.';
  }

  @override
  String notifCardDueBy(String amount, String date) {
    return '$amount vence el $date.';
  }

  @override
  String notifCardPaidSoFar(String paid, String owed) {
    return 'Ya pagaste $paid de $owed.';
  }

  @override
  String notifCardDueTomorrow(String name) {
    return 'La factura de $name vence mañana';
  }

  @override
  String notifCardDueInDays(String name, int days) {
    return 'La factura de $name vence en $days días';
  }

  @override
  String notifPayBy(String amount, String date) {
    return 'Paga $amount antes del $date.';
  }

  @override
  String notifCardDueToday(String name) {
    return 'La factura de $name vence hoy';
  }

  @override
  String notifCardStillUnpaid(String amount, String paidSoFar) {
    return 'Aún quedan $amount sin pagar.$paidSoFar Pagar hoy evita recargos.';
  }

  @override
  String get notifWhenToday => 'hoy';

  @override
  String get notifWhenTomorrow => 'mañana';

  @override
  String notifWhenInDays(int days) {
    return 'en $days días';
  }

  @override
  String notifPlanPaysOut(String name, String when) {
    return '$name paga $when';
  }

  @override
  String notifPlanPayoutBody(String amount, String account, String date) {
    return '$amount llegarán a $account el $date.';
  }

  @override
  String notifPlanMatures(String name, String when) {
    return '$name vence $when';
  }

  @override
  String notifPlanMaturityBody(String amount, String account, String date) {
    return '$amount vuelven a $account el $date.';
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
      'dps': 'depósito',
      'insurance': 'prima',
      'sip': 'SIP',
      'other': 'cuota',
    });
    return '$name: $_temp0 $number de $total vence $when';
  }

  @override
  String notifInvestBy(String amount, String date) {
    return 'Invierte $amount antes del $date.';
  }

  @override
  String notifWillBeInvested(String amount, String account, String date) {
    return 'Se invertirán $amount desde $account el $date.';
  }

  @override
  String notifWillBeRecorded(String amount, String account, String date) {
    return 'Se registrarán $amount desde $account el $date.';
  }

  @override
  String get notifYourAccount => 'tu cuenta';

  @override
  String get notifPlansUpdatedTitle => 'EMI y ahorros actualizados';

  @override
  String notifPlansUpdatedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos de planes registrados en su día.',
      one: '1 pago de plan registrado en su día.',
    );
    return '$_temp0';
  }

  @override
  String get notifRecurringRecordedTitle =>
      'Movimientos recurrentes registrados';

  @override
  String notifRecurringRecordedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos recurrentes registrados.',
      one: '1 movimiento recurrente registrado.',
    );
    return '$_temp0';
  }

  @override
  String notifPaymentsToConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos por confirmar',
      one: '1 pago por confirmar',
    );
    return '$_temp0';
  }

  @override
  String get notifPaymentsToConfirmBody =>
      'Confirma lo que te cobraron, u omítelo, en Próximos.';

  @override
  String notifPaymentsToConfirmBodyNames(String names) {
    return '$names: confirma lo que te cobraron, u omítelo, en Próximos.';
  }

  @override
  String get notifUpcomingFallbackTitle => 'Próximo movimiento';

  @override
  String notifUpcomingTitle(String title) {
    return 'Próximo: $title';
  }

  @override
  String notifUpcomingIncomeBody(String amount) {
    return 'Pronto recibirás un ingreso de $amount.';
  }

  @override
  String notifUpcomingExpenseBody(String amount) {
    return 'Un gasto de $amount vence pronto.';
  }

  @override
  String get notifCreditFallback => 'Préstamo';

  @override
  String get notifDebtFallback => 'Deuda';

  @override
  String notifOverdueCreditTitle(String title) {
    return 'Préstamo sin devolver: $title';
  }

  @override
  String notifOverdueDebtTitle(String title) {
    return 'Deuda vencida: $title';
  }

  @override
  String notifOutstandingBody(String amount) {
    return 'Aún hay $amount pendientes. Toca para revisar.';
  }

  @override
  String get notifRecurringFallbackTitle => 'Movimiento recurrente';

  @override
  String notifUpcomingRecurringTitle(String title) {
    return 'Próximo recurrente: $title';
  }

  @override
  String notifDueOnBody(String amount, String date) {
    return '$amount vence el $date.';
  }

  @override
  String notifCreditDueTitle(String title) {
    return 'Te deben pagar: $title';
  }

  @override
  String notifDebtDueTitle(String title) {
    return 'Deuda por pagar: $title';
  }

  @override
  String notifSubscriptionDueTitle(String title) {
    return 'Suscripción por pagar: $title';
  }

  @override
  String notifBillDueTitle(String title) {
    return 'Factura por pagar: $title';
  }

  @override
  String notifDueSoonTitle(String title) {
    return 'Vence pronto: $title';
  }

  @override
  String get notifRepetitiveBillFallback => 'Factura recurrente';

  @override
  String notifDueSoonBody(String amount) {
    return '$amount vence pronto. Toca para revisar.';
  }

  @override
  String get notifChannelRecurring => 'Movimientos recurrentes';

  @override
  String get notifChannelRecurringDesc =>
      'Avisos de movimientos recurrentes creados automáticamente';

  @override
  String get notifChannelUpcoming => 'Próximos movimientos';

  @override
  String get notifChannelUpcomingDesc =>
      'Recordatorios de próximos movimientos';

  @override
  String get notifChannelLoan => 'Recordatorios de préstamos';

  @override
  String get notifChannelLoanDesc =>
      'Recordatorios de préstamos y deudas vencidos';

  @override
  String get notifChannelDueDate => 'Recordatorios de vencimiento';

  @override
  String get notifChannelDueDateDesc =>
      'Recordatorios puntuales de la fecha de un movimiento';

  @override
  String get notifChannelBillsDesc =>
      'Facturas de tarjeta y cuotas de planes por vencer';

  @override
  String get notifOffset1Hour => '1 hora antes';

  @override
  String get notifOffset1Day => '1 día antes';

  @override
  String get notifOffset3Days => '3 días antes';

  @override
  String get notifOffset1Week => '1 semana antes';

  @override
  String notifOffsetMinutes(int minutes) {
    return '$minutes minutos antes';
  }

  @override
  String get notifChannelGeneral => 'General';

  @override
  String get notifChannelGeneralDesc => 'Avisos de la cuenta y de la app';

  @override
  String get notifChannelReminders => 'Recordatorios diarios';

  @override
  String get notifChannelRemindersDesc =>
      'Un aviso para anotar los gastos del día';

  @override
  String get notifChannelBillsStatementsDesc =>
      'Extractos y vencimientos de tarjetas de crédito';

  @override
  String get notifChannelBudgets => 'Alertas de presupuesto';

  @override
  String get notifChannelBudgetsDesc =>
      'Cuando un presupuesto está casi o del todo gastado';

  @override
  String notifOverBudgetTitle(String name) {
    return 'Presupuesto superado: $name';
  }

  @override
  String notifBudgetAlertTitle(String name) {
    return 'Alerta de presupuesto: $name';
  }

  @override
  String notifOverBudgetBody(String percent, String name) {
    return 'Has gastado el $percent% de tu presupuesto $name de este período.';
  }

  @override
  String notifBudgetAlertBody(String percent, String name) {
    return 'Has usado el $percent% de tu presupuesto $name.';
  }

  @override
  String get notifPremiumEndingTitle => 'Premium termina pronto';

  @override
  String get notifPremiumEndsTomorrow =>
      'Tu Premium termina mañana. Renueva para conservar tus funciones Premium.';

  @override
  String notifPremiumEndsInDays(int days) {
    return 'Tu Premium termina en $days días. Renueva para conservar tus funciones Premium.';
  }

  @override
  String get notifLargeIncomeTitle => 'Alerta de ingreso grande';

  @override
  String get notifLargeExpenseTitle => 'Alerta de gasto grande';

  @override
  String notifLargeIncomeBodyTitled(String amount, String title) {
    return 'Ingreso de $amount registrado: $title';
  }

  @override
  String notifLargeIncomeBody(String amount) {
    return 'Ingreso de $amount registrado';
  }

  @override
  String notifLargeExpenseBodyTitled(String amount, String title) {
    return 'Gasto de $amount registrado: $title';
  }

  @override
  String notifLargeExpenseBody(String amount) {
    return 'Gasto de $amount registrado';
  }

  @override
  String get notifChannelDailyRemindersDesc =>
      'Recordatorio diario para anotar tus gastos';

  @override
  String get notifDailyReminderTitle => 'Recordatorio diario de gastos';

  @override
  String get notifDailyReminderBody =>
      '¡No olvides anotar tus gastos de hoy! Mantén tu dinero bajo control.';

  @override
  String get notifTestTitle => 'Notificación de prueba';

  @override
  String get notifTestBody => 'Si ves esto, ¡las notificaciones funcionan!';

  @override
  String get notifActionSnooze1Day => 'Posponer 1 d';

  @override
  String get notifActionSnooze1Week => 'Posponer 1 sem.';

  @override
  String get notifGroupThisWeek => 'Esta semana';

  @override
  String get notifGroupThisMonth => 'Este mes';

  @override
  String notifDateAtTime(String date, String time) {
    return '$date a las $time';
  }

  @override
  String notifMinutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String notifHoursAgo(int count) {
    return 'hace $count h';
  }

  @override
  String notifDaysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String get notifPrimerSheetBody =>
      'Activa las notificaciones y te avisaremos de lo que importa.';

  @override
  String get notifPrimerBudgetsBody =>
      'Entérate antes de pasarte de un presupuesto.';

  @override
  String get notifPrimerBillsTitle =>
      'Recordatorios de facturas y suscripciones';

  @override
  String get notifPrimerBillsBody => 'No olvides nunca un pago recurrente.';

  @override
  String get notifPrimerLargeTitle => 'Movimientos grandes';

  @override
  String get notifPrimerLargeBody =>
      'Recibe avisos de actividad poco habitual.';

  @override
  String get notifLoadFailed => 'No se pudieron cargar las notificaciones';

  @override
  String get startupReasonSomethingWrong =>
      'Algo salió mal al iniciar. Tus datos están a salvo en este dispositivo.';

  @override
  String get startupReasonCouldNotOpenLocal =>
      'No se pudieron abrir los datos locales de esta cuenta.';

  @override
  String get startupReasonSetupFailed =>
      'No pudimos terminar de configurar esta cuenta en este dispositivo. No se ha eliminado nada.';

  @override
  String get startupReasonOffline =>
      'No pudimos conectar con tu cuenta y este dispositivo aún no tiene sus datos. Si ya usabas The Accountant, conéctate a internet y recuperaremos tus datos. ¿Es tu primera vez? Puedes empezar en este dispositivo ahora.';

  @override
  String get startupReasonNeedsSubscription =>
      'Esta cuenta tiene datos guardados en la nube. Para restaurarlos hace falta una suscripción activa. No se ha eliminado nada.';

  @override
  String get startupReasonConfirmingSubscription =>
      'Esta cuenta tiene datos en la nube. Aún estamos confirmando tu suscripción para poder restaurarlos.';

  @override
  String startupReasonRestoreFailed(String error) {
    return 'No se pudo restaurar: $error';
  }

  @override
  String get startupReasonNotRestoredYet =>
      'Esta cuenta tiene datos en la nube, pero aún no se pudieron restaurar.';

  @override
  String get commonBiometricReason =>
      'Confirma tu identidad para desbloquear The Accountant';

  @override
  String get commonLoadCurrenciesFailed => 'No se pudieron cargar las monedas';

  @override
  String get commonLoadRatesFailed =>
      'No se pudieron cargar los tipos de cambio';

  @override
  String get commonRefreshRatesFailed =>
      'No se pudieron actualizar los tipos de cambio';

  @override
  String get commonAllCategories => 'Todas las categorías';

  @override
  String commonCategoryCount(int count) {
    return '$count categorías';
  }

  @override
  String get commonTierFree => 'Gratis';

  @override
  String get commonTierMonthly => 'Premium mensual';

  @override
  String get commonTierYearly => 'Premium anual';

  @override
  String get commonTierLifetime => 'Premium de por vida';

  @override
  String get commonCategoryMergeSelf =>
      'Una categoría no se puede unir consigo misma.';

  @override
  String get commonCategoryMergeMissing =>
      'Las dos categorías deben existir para unirlas.';

  @override
  String get commonCategoryMergeSystem =>
      'Las categorías propias de la app no se pueden unir.';

  @override
  String get commonCategoryMergeKinds =>
      'Las categorías de ingresos y de gastos no se pueden unir entre sí.';

  @override
  String get commonCategoryOneLevel =>
      'Esa categoría está dentro de otra, y las categorías solo tienen un nivel.';

  @override
  String get commonCategoryMoveSame =>
      'Elige otra categoría a la que pasarlos.';

  @override
  String get commonCategoryMoveMissing =>
      'Las dos categorías deben existir para pasar movimientos entre ellas.';

  @override
  String get commonCategoryMoveSystem =>
      'No se pueden pasar movimientos entre las categorías propias de la app.';

  @override
  String get commonCategoryMoveKinds =>
      'Los ingresos y los gastos no pueden intercambiar categorías.';

  @override
  String get commonCategoryGone => 'Esa categoría ya no existe.';

  @override
  String get commonCategoryParentSystem =>
      'Las categorías propias de la app no se pueden mover.';

  @override
  String get commonCategoryParentSelf =>
      'Una categoría no puede estar dentro de sí misma.';

  @override
  String get commonCategoryParentIntoSystem =>
      'No se puede poner nada dentro de las categorías propias de la app.';

  @override
  String get commonCategoryParentKinds =>
      'Una categoría de ingresos y una de gastos no pueden ir una dentro de otra.';

  @override
  String get commonCategoryHasChildren =>
      'Esta categoría tiene sus propias subcategorías, así que se queda en el nivel principal.';

  @override
  String get commonTapToChange => 'Toca para cambiar';

  @override
  String get commonSelectColor => 'Elegir color';

  @override
  String get commonShowPalette => 'Mostrar paleta';

  @override
  String get commonCustomColor => 'Color personalizado';

  @override
  String get commonSelectCurrency => 'Elegir moneda';

  @override
  String get commonEnableCryptoHint =>
      'Activa “Incluir criptomonedas” para buscar criptomonedas.';

  @override
  String get commonSearchHint => 'Buscar...';

  @override
  String get aiLoadConversationsFailed =>
      'No se pudieron cargar las conversaciones.';

  @override
  String get aiLoadHistoryFailed => 'No se pudo cargar el historial del chat.';

  @override
  String get aiPremiumRequired =>
      'El asistente de IA requiere una suscripción Premium';

  @override
  String get aiUnexpectedError =>
      'Ocurrió un error inesperado. Inténtalo de nuevo.';

  @override
  String get aiResponseFailed => 'La IA no pudo responder. Inténtalo de nuevo.';

  @override
  String get aiServiceNotAnswering => 'El servicio de IA no responde.';

  @override
  String get aiReplyCutOff => 'La respuesta se cortó. Inténtalo de nuevo.';

  @override
  String get aiCouldNotReachServer =>
      'No se pudo conectar con el servidor. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get aiSomethingWentWrong => 'Algo salió mal.';

  @override
  String get aiOpenConversationFailed => 'No se pudo abrir la conversación.';

  @override
  String aiChangesSavedReplyLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tus $count cambios se guardaron, pero el coach no pudo terminar su respuesta. Compruébalos en tus registros antes de volver a preguntar.',
      one:
          'Tu cambio se guardó, pero el coach no pudo terminar su respuesta. Compruébalo en tus registros antes de volver a preguntar.',
    );
    return '$_temp0';
  }

  @override
  String get aiServiceNotAnsweringNow =>
      'El servicio de IA no responde ahora mismo. Inténtalo de nuevo.';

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
    return '$count d';
  }

  @override
  String get aiOcrTextFailed => 'No se pudo extraer el texto de la imagen';

  @override
  String get aiOcrReceiptFailed =>
      'No se pudieron extraer los datos del recibo';

  @override
  String get coachYes => 'sí';

  @override
  String get coachNo => 'no';

  @override
  String get coachTradeBuy => 'compra';

  @override
  String get coachTradeSell => 'venta';

  @override
  String get coachTradeDividend => 'dividendo';

  @override
  String get planAccountGone => 'Esa cuenta ya no existe.';

  @override
  String get planPaidFromOrdinary =>
      'Un plan se paga desde una cuenta normal, no desde un depósito.';

  @override
  String get planSipChooseHolding =>
      'Elige el fondo o la acción que compra el SIP.';

  @override
  String get planSipPayFromOther => 'Paga el SIP desde otra cuenta.';

  @override
  String get planNeedNameError => 'Ponle un nombre al plan.';

  @override
  String get planInstallmentCountRange =>
      'El número de cuotas debe estar entre 1 y 1200.';

  @override
  String get planIntervalMin => 'El intervalo debe ser al menos 1.';

  @override
  String get planRateRange => 'La tasa debe estar entre 0 y 100 por ciento.';

  @override
  String get planTaxRange => 'El impuesto debe estar entre 0 y 100 por ciento.';

  @override
  String get planProviderTooLong =>
      'La empresa y el número deben tener menos de 100 caracteres.';

  @override
  String get planNeedPremium => 'Escribe la prima.';

  @override
  String get planNeedInstallmentAmount => 'Escribe el importe de cada cuota.';

  @override
  String get planNeedDeposited => 'Escribe el importe depositado.';

  @override
  String get planTermMonthsOrYears => 'Su plazo es en meses o años.';

  @override
  String get planAmountNotNegative => 'El importe no puede ser negativo.';

  @override
  String planMaturesOnCloseEarly(String name, String date) {
    return '$name vence el $date. Para sacar el dinero antes, ciérralo por adelantado.';
  }

  @override
  String get planNoLongerExists => 'Ese plan ya no existe.';

  @override
  String get planReminderDaysRange =>
      'Los recordatorios pueden ser de 0 (desactivado) a 30 días antes.';

  @override
  String planStillHoldsMoney(String name, String account) {
    return '$name todavía tiene dinero. Ciérralo primero para que el dinero vuelva a $account.';
  }

  @override
  String get planItsAccount => 'su cuenta';

  @override
  String planAlreadyEnded(String name) {
    return '$name ya terminó.';
  }

  @override
  String get investNeedName => 'Ponle un nombre a la inversión.';

  @override
  String get investNameTooLong =>
      'El nombre debe tener menos de 100 caracteres.';

  @override
  String get investSymbolTooLong =>
      'El símbolo debe tener menos de 20 caracteres.';

  @override
  String get investPriceNotNegative => 'Un precio no puede ser negativo.';

  @override
  String investAlreadyTracked(String name) {
    return 'Ya estás siguiendo $name.';
  }

  @override
  String get investNeedPaid => 'Escribe lo que se pagó.';

  @override
  String get investUnitsBoughtPositive =>
      'Las unidades compradas deben ser más de cero.';

  @override
  String get investPayFromOther => 'Págala desde otra cuenta.';

  @override
  String get investNeedSaleAmount => 'Escribe lo que recibiste por la venta.';

  @override
  String get investUnitsSoldPositive =>
      'Las unidades vendidas deben ser más de cero.';

  @override
  String get investSellIntoOther => 'Ingresa la venta en otra cuenta.';

  @override
  String investOnlyUnitsHeld(String units, String name) {
    return 'Solo tienes $units unidades de $name.';
  }

  @override
  String get investNeedDividend => 'Escribe el dividendo recibido.';

  @override
  String get investReceiveIntoOrdinary => 'Recíbelo en una cuenta normal.';

  @override
  String get investPricePositive => 'Un precio debe ser mayor que cero.';

  @override
  String get investUnitsPositive => 'Las unidades deben ser más de cero.';

  @override
  String get investNotATrade => 'Eso no es una operación de una inversión.';

  @override
  String investStillHoldsUnits(String name) {
    return '$name todavía tiene unidades. Véndelas primero.';
  }

  @override
  String get investNoLongerExists => 'Esa inversión ya no existe.';

  @override
  String get networthNeedAssetName => 'Ponle un nombre al bien.';

  @override
  String get networthValueNotNegative => 'Un valor no puede ser negativo.';

  @override
  String get networthNeedPaidFor => 'Escribe lo que se pagó por él.';

  @override
  String get networthPayFromOrdinary => 'Págalo desde una cuenta normal.';

  @override
  String get networthNeedWorth => 'Escribe cuánto vale.';

  @override
  String get networthNeedSoldFor => 'Escribe por cuánto se vendió.';

  @override
  String get networthReceiveIntoOrdinary =>
      'Recibe el dinero en una cuenta normal.';

  @override
  String networthStillWorth(String name) {
    return '$name todavía tiene valor. Véndelo o pon su valor en cero primero.';
  }

  @override
  String get networthAssetGone => 'Ese bien ya no se sigue.';

  @override
  String get zakatNeedAmountPaid => 'Escribe el importe pagado.';

  @override
  String get zakatPayFromOrdinary => 'Págalo desde una cuenta normal.';

  @override
  String get zakatReminderTitleToday => 'Tu zakat vence hoy';

  @override
  String zakatReminderTitleIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tu zakat vence en $count días',
      one: 'Tu zakat vence en 1 día',
    );
    return '$_temp0';
  }

  @override
  String get zakatReminderBodyToday =>
      'Tu año de zakat se completa hoy. Toca para ver lo que corresponde.';

  @override
  String zakatReminderBodyOn(String date) {
    return 'Tu año de zakat se completa el $date. Toca para ver lo que corresponde.';
  }

  @override
  String get budgetLoadFailed => 'No se pudieron cargar los presupuestos';

  @override
  String get budgetAddFailed => 'No se pudo añadir el presupuesto';

  @override
  String get budgetNotFound => 'Presupuesto no encontrado';

  @override
  String get budgetUpdateFailed => 'No se pudo actualizar el presupuesto';

  @override
  String get budgetDeleteFailed => 'No se pudo eliminar el presupuesto';

  @override
  String get budgetEdit => 'Editar presupuesto';

  @override
  String get budgetNeedName => 'Ponle un nombre al presupuesto';

  @override
  String get budgetEnterAmount => 'Escribe un importe';

  @override
  String get budgetAmountMoreThanZero => 'El importe debe ser mayor que cero';

  @override
  String get budgetTrackingEarnings => 'Sigue los ingresos';

  @override
  String get budgetTrackingSpending => 'Sigue los gastos';

  @override
  String get budgetRepeats => 'Se repite';

  @override
  String get budgetTooBig => 'Demasiado grande';

  @override
  String get budgetStarts => 'Empieza';

  @override
  String get budgetEnds => 'Termina';

  @override
  String get budgetStopsRepeating => 'Deja de repetirse';

  @override
  String get budgetNever => 'Nunca';

  @override
  String get budgetCategoriesAll => 'Categorías: todas';

  @override
  String budgetCategoriesSelected(int count) {
    return 'Categorías: $count elegidas';
  }

  @override
  String get budgetNoIncomeCategories => 'Aún no hay categorías de ingresos.';

  @override
  String get budgetNoExpenseCategories => 'Aún no hay categorías de gastos.';

  @override
  String get budgetCategoriesHint =>
      'Déjalo vacío para seguir todas las categorías. Lo que esté dentro de una categoría elegida también cuenta.';

  @override
  String get budgetAccountsAll => 'Cuentas: todas';

  @override
  String budgetAccountsSelected(int count) {
    return 'Cuentas: $count elegidas';
  }

  @override
  String get budgetRolloverHint =>
      'Lo que no gastes se suma al siguiente período. Si te pasas, no se arrastra la deuda.';

  @override
  String get budgetPeriodDaily => 'Diario';

  @override
  String get budgetPeriodFortnightly => 'Quincenal';

  @override
  String get budgetPeriodOneOff => 'Único';

  @override
  String get budgetUnitDays => 'días';

  @override
  String get budgetUnitWeeks => 'semanas';

  @override
  String get budgetUnitFortnights => 'quincenas';

  @override
  String get budgetUnitMonths => 'meses';

  @override
  String get budgetUnitYears => 'años';

  @override
  String get budgetOneOffNeedsEnd =>
      'Un presupuesto único necesita una fecha de fin.';

  @override
  String get budgetEndAfterStart =>
      'La fecha de fin debe ser posterior a la de inicio.';

  @override
  String get budgetSaveFailed => 'No se pudo guardar el presupuesto.';

  @override
  String get budgetThisPeriod => 'Este período';

  @override
  String budgetPeriodsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count períodos',
      one: 'Hace 1 período',
    );
    return '$_temp0';
  }

  @override
  String budgetDateRange(String start, String end) {
    return '$start a $end';
  }

  @override
  String budgetOfLimit(String limit) {
    return 'de $limit';
  }

  @override
  String budgetOfLimitCarried(String limit, String carried) {
    return 'de $limit, con $carried del período anterior';
  }

  @override
  String get budgetUncategorised => 'Sin categoría';

  @override
  String budgetOverTheLimit(String amount) {
    return '$amount por encima del límite.';
  }

  @override
  String budgetLeftPerDay(String left, String daily) {
    return 'Quedan $left, unos $daily al día.';
  }

  @override
  String budgetLeftPlain(String left) {
    return 'Quedan $left.';
  }

  @override
  String budgetAveraging(String amount) {
    return 'Media de $amount por período.';
  }

  @override
  String budgetHeadingOver(String amount) {
    return 'Vas camino de pasarte por $amount';
  }

  @override
  String budgetForecastScheduled(String scheduled) {
    return 'A este ritmo, y contando $scheduled ya programados antes de que termine el período.';
  }

  @override
  String get budgetForecastPlain => 'A este ritmo, al final del período.';

  @override
  String get budgetCapsExplain =>
      'Un presupuesto te dice si gastas de más en el período. Un tope te dice dónde: un presupuesto de comida que va bien en general puede irse casi todo en comida a domicilio.';

  @override
  String get budgetPercentOfBudget => 'Porcentaje del presupuesto';

  @override
  String get budgetArchivedTitle => 'Presupuestos archivados';

  @override
  String get budgetShowActive => 'Ver activos';

  @override
  String get budgetShowArchived => 'Ver archivados';

  @override
  String get budgetUnpin => 'Desfijar';

  @override
  String get budgetPinToTop => 'Fijar arriba';

  @override
  String get budgetStartCounting => 'Volver a contarlo';

  @override
  String get budgetStopCounting => 'Conserva su historial y deja de contarlo';

  @override
  String get budgetDeleteBody =>
      'El presupuesto se elimina, tus movimientos se quedan. No se quita nada de lo que has registrado.';

  @override
  String get budgetNothingArchived => 'Nada archivado';

  @override
  String get budgetNoneYet => 'Aún no hay presupuestos';

  @override
  String get budgetArchivedEmptyHint =>
      'Los presupuestos que archives se guardan aquí.';

  @override
  String get budgetEmptyHint =>
      'Pon un límite a una categoría y mira cómo va el mes.';

  @override
  String dashLoadFailed(String error) {
    return 'No se pudieron cargar los datos financieros: $error';
  }

  @override
  String get categoryUnknown => 'Desconocida';

  @override
  String dashCardAvailable(String amount) {
    return 'Disponible: $amount';
  }

  @override
  String dashCardInCreditAvailable(String amount) {
    return 'A favor · Disponible: $amount';
  }

  @override
  String get dashTypeBank => 'Banco';

  @override
  String get dashTypeCredit => 'Crédito';

  @override
  String get dashTypeSubs => 'Suscr.';

  @override
  String get dashTypeDeposit => 'Depósito';

  @override
  String get dashTypeInvest => 'Inversión';

  @override
  String get dashTypeAsset => 'Bien';

  @override
  String get dashAddAccountTile => 'Añadir\ncuenta';

  @override
  String get categoryLoadFailed => 'No se pudieron cargar las categorías';

  @override
  String get categoryAddFailed => 'No se pudo añadir la categoría';

  @override
  String get categoryNotFound => 'Categoría no encontrada';

  @override
  String get categoryUpdateFailed => 'No se pudo actualizar la categoría';

  @override
  String get categoryCannotDeleteSystem =>
      'Las categorías propias de la app no se pueden eliminar';

  @override
  String get categoryCannotDeleteWithTransactions =>
      'No se puede eliminar una categoría con movimientos; pásalos a otra o elimínalos primero';

  @override
  String get categoryDeleteFailed => 'No se pudo eliminar la categoría';

  @override
  String categorySaveFailed(String error) {
    return 'No se pudo guardar la categoría: $error';
  }

  @override
  String get categoryEditTitle => 'Editar categoría';

  @override
  String get categoryNewTitle => 'Nueva categoría';

  @override
  String get categoryPartOf => 'Parte de';

  @override
  String get categoryNamePlaceholder => 'Nombre de la categoría';

  @override
  String get categoryUpdate => 'Actualizar categoría';

  @override
  String get categoryCreate => 'Crear categoría';

  @override
  String reportLoadFailed(String error) {
    return 'No se pudieron cargar los informes: $error';
  }

  @override
  String get goalEdit => 'Editar meta';

  @override
  String get goalNeedName => 'Ponle un nombre a la meta';

  @override
  String get goalTargetMoreThanZero => 'El objetivo debe ser mayor que cero';

  @override
  String get goalNoDeadline => 'Sin fecha límite';

  @override
  String get goalTargetDateAfterStart =>
      'La fecha objetivo debe ser posterior a la de inicio.';

  @override
  String get goalSaveFailed => 'No se pudo guardar la meta.';

  @override
  String get goalArchivedTitle => 'Metas archivadas';

  @override
  String get goalHideFromHome => 'Quitar del inicio';

  @override
  String get goalShowOnHome => 'Mostrar en inicio';

  @override
  String get goalReached => 'Alcanzada';

  @override
  String goalToGo(String amount) {
    return 'Faltan $amount';
  }

  @override
  String get goalNoneYet => 'Aún no hay metas';

  @override
  String get goalArchivedEmptyHint => 'Las metas que archives se guardan aquí.';

  @override
  String get goalEmptyHint =>
      'Ponle nombre a algo para lo que ahorras y vincula los movimientos que le correspondan.';

  @override
  String goalSavedOfTarget(String saved, String target) {
    return '$saved de $target';
  }

  @override
  String goalOfTarget(String target) {
    return 'de $target';
  }

  @override
  String get goalReachedNicelyDone => 'Meta alcanzada. ¡Muy bien!';

  @override
  String goalStillToGo(String amount) {
    return 'Aún faltan $amount.';
  }

  @override
  String goalDailyToArrive(String amount) {
    return '$amount al día para llegar a tiempo.';
  }

  @override
  String get goalNothingLinked =>
      'Aún no hay nada vinculado. Elige esta meta en un movimiento y aparecerá aquí.';

  @override
  String get goalDeleteBody =>
      'La meta se elimina, tus movimientos se quedan. Simplemente dejan de contar para ella.';

  @override
  String goalPaymentsOf(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos de $amount',
      one: '1 pago de $amount',
    );
    return '$_temp0';
  }

  @override
  String goalFinishingAround(String date) {
    return 'Terminarás hacia el $date.';
  }

  @override
  String goalNotFound(String id) {
    return 'Meta no encontrada: $id';
  }

  @override
  String get goalPaidOff => '¡Pagado del todo!';

  @override
  String get goalCompleted => '¡Completada!';

  @override
  String goalPercentComplete(String percent) {
    return '$percent% completado';
  }

  @override
  String goalWeeksLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count semanas',
      one: 'Queda 1 semana',
    );
    return '$_temp0';
  }

  @override
  String goalMonthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count meses',
      one: 'Queda 1 mes',
    );
    return '$_temp0';
  }

  @override
  String goalYearsLeft(String years) {
    return 'Quedan $years años';
  }

  @override
  String get subRecurringBill => 'Factura recurrente';

  @override
  String subEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String subEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count semanas',
      one: 'Cada semana',
    );
    return '$_temp0';
  }

  @override
  String subEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses',
      one: 'Cada mes',
    );
    return '$_temp0';
  }

  @override
  String subEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count años',
      one: 'Cada año',
    );
    return '$_temp0';
  }

  @override
  String subEveryOther(int count, String unit) {
    return 'Cada $count $unit';
  }

  @override
  String subLoadFailed(String error) {
    return 'No se pudieron cargar las suscripciones: $error';
  }

  @override
  String subPauseFailed(String error) {
    return 'No se pudo pausar la suscripción: $error';
  }

  @override
  String subResumeFailed(String error) {
    return 'No se pudo reanudar la suscripción: $error';
  }

  @override
  String subUpdateFailed(String error) {
    return 'No se pudo actualizar la suscripción: $error';
  }

  @override
  String subCancelFailed(String error) {
    return 'No se pudo cancelar la suscripción: $error';
  }

  @override
  String subActiveCount(int count) {
    return 'Activas ($count)';
  }

  @override
  String subPausedCount(int count) {
    return 'En pausa ($count)';
  }

  @override
  String get subEmptyTitle => 'Sin suscripciones ni facturas';

  @override
  String get subEmptyBody =>
      'Añade suscripciones o facturas recurrentes para controlarlas aquí';

  @override
  String get subRecurringCost => 'Gasto recurrente';

  @override
  String subPerYear(String amount) {
    return '$amount / año';
  }

  @override
  String get subActive => 'Activas';

  @override
  String subNext(String date) {
    return 'Próximo: $date';
  }

  @override
  String get subResume => 'Reanudar';

  @override
  String get subPause => 'Pausar';

  @override
  String get subCancelBillTitle => 'Cancelar factura recurrente';

  @override
  String get subCancelSubTitle => 'Cancelar suscripción';

  @override
  String subCancelConfirm(String name) {
    return '¿Seguro que quieres cancelar “$name”? Se detendrán todos los pagos recurrentes futuros.';
  }

  @override
  String subCancelled(String name) {
    return '“$name” se canceló';
  }

  @override
  String subSaveError(String error) {
    return 'Error: $error';
  }

  @override
  String get subEditBill => 'Editar factura recurrente';

  @override
  String get subEditSub => 'Editar suscripción';

  @override
  String subUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String subUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'semanas',
      one: 'semana',
    );
    return '$_temp0';
  }

  @override
  String subUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meses',
      one: 'mes',
    );
    return '$_temp0';
  }

  @override
  String subUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'años',
      one: 'año',
    );
    return '$_temp0';
  }

  @override
  String subEndsOn(String date) {
    return 'Termina: $date';
  }

  @override
  String get subNoEndDate => 'Sin fecha de fin';

  @override
  String get themeAccentAlpine => 'Alpino';

  @override
  String get themeDisplayMode => 'Modo de pantalla';

  @override
  String get themeColorTheme => 'Tema de color';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDefaultLabel => 'Original';

  @override
  String get themeReset => 'Restablecer';

  @override
  String get themeAllIncluded => 'Todos los temas incluidos con Premium';

  @override
  String get themeNetWorthPreview => 'Vista previa del tema en Hoy';

  @override
  String get walkthroughTransactionsTitle => 'Tus movimientos';

  @override
  String get walkthroughTransactionsBody =>
      'Cada movimiento, mes a mes. Busca y filtra para encontrar lo que sea.';

  @override
  String get paywallHeadline => 'Mira en qué se va tu dinero cada mes.';

  @override
  String get paywallHeadlineMember => 'Premium es tuyo.';

  @override
  String get paywallRestorePurchases => 'Restaurar compras';

  @override
  String get paywallChoosePlan => 'Elige un plan';

  @override
  String paywallMonthlyEquivalent(Object price) {
    return '$price/mes, se cobra cada año';
  }

  @override
  String paywallSavePercent(Object percent) {
    return 'Ahorra $percent%';
  }

  @override
  String get paywallWhatElse => '¿Qué más incluye?';

  @override
  String get paywallYourBenefits => 'Tus ventajas';

  @override
  String get paywallFaqSaveQ => '¿Cuánto se ahorra con el plan anual?';

  @override
  String paywallFaqSaveA(Object monthlyTotal, Object saved, Object yearly) {
    return 'Doce pagos mensuales suman $monthlyTotal. El plan anual cuesta $yearly, así que te ahorras $saved al año.';
  }

  @override
  String get paywallFaqCancelQ => '¿Puedo cancelar cuando quiera?';

  @override
  String get paywallFaqCancelA =>
      'Sí. Desactiva la renovación en los ajustes de suscripciones de tu tienda de apps y conservas el acceso hasta que termine el período que pagaste. El acceso de por vida no se renueva nunca.';

  @override
  String get holdToConfirm => 'Mantén pulsado para confirmar';
}
