///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsDe = Translations; // ignore: unused_element

class Translations with BaseTranslations<AppLocale, Translations> {
  /// Returns the current translations of the given [context].
  ///
  /// Usage:
  /// final t = Translations.of(context);
  static Translations of(BuildContext context) =>
      InheritedLocaleData.of<AppLocale, Translations>(context).translations;

  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  Translations(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.de,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            );

  /// Metadata for the translations of <de>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final Translations _root = this; // ignore: unused_field

  Translations $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      Translations(meta: meta ?? this.$meta);

  // Translations
  late final TranslationsAppDe app = TranslationsAppDe.internal(_root);
  late final TranslationsOnboardingDe onboarding =
      TranslationsOnboardingDe.internal(_root);
  late final TranslationsFinancesDe finances =
      TranslationsFinancesDe.internal(_root);
  late final TranslationsAccountDe account =
      TranslationsAccountDe.internal(_root);
  late final TranslationsBackupDe backup = TranslationsBackupDe.internal(_root);
  late final TranslationsBreedingsDe breedings =
      TranslationsBreedingsDe.internal(_root);
  late final TranslationsColorsDe colors = TranslationsColorsDe.internal(_root);
  late final TranslationsCagesDe cages = TranslationsCagesDe.internal(_root);
  late final TranslationsSpeciesDe species =
      TranslationsSpeciesDe.internal(_root);
  late final TranslationsContactsDe contacts =
      TranslationsContactsDe.internal(_root);
  late final TranslationsBreedingPlannerDe breeding_planner =
      TranslationsBreedingPlannerDe.internal(_root);
  late final TranslationsBreedingPairsDe breeding_pairs =
      TranslationsBreedingPairsDe.internal(_root);
  late final TranslationsResourcesDe resources =
      TranslationsResourcesDe.internal(_root);
  late final TranslationsBirdsDe birds = TranslationsBirdsDe.internal(_root);
  late final TranslationsPedigreeDe pedigree =
      TranslationsPedigreeDe.internal(_root);
  late final TranslationsInbreedingDe inbreeding =
      TranslationsInbreedingDe.internal(_root);
  late final TranslationsBirdDe bird = TranslationsBirdDe.internal(_root);
  late final TranslationsPairDetailDe pair_detail =
      TranslationsPairDetailDe.internal(_root);
  late final TranslationsBroodDe brood = TranslationsBroodDe.internal(_root);
  late final TranslationsEggDe egg = TranslationsEggDe.internal(_root);
  late final TranslationsCommonDe common = TranslationsCommonDe.internal(_root);
  late final TranslationsAuthDe auth = TranslationsAuthDe.internal(_root);
  late final TranslationsCsvImportDe csv_import =
      TranslationsCsvImportDe.internal(_root);
  late final TranslationsMenuDe menu = TranslationsMenuDe.internal(_root);
  late final TranslationsErrorDe error = TranslationsErrorDe.internal(_root);
  late final TranslationsDialogDe dialog = TranslationsDialogDe.internal(_root);
  late final TranslationsPopUpMenuDe pop_up_menu =
      TranslationsPopUpMenuDe.internal(_root);
  late final TranslationsExportDe export = TranslationsExportDe.internal(_root);
  late final TranslationsDocumentsDe documents =
      TranslationsDocumentsDe.internal(_root);
  late final TranslationsSnackbarsDe snackbars =
      TranslationsSnackbarsDe.internal(_root);
  late final TranslationsHomeDe home = TranslationsHomeDe.internal(_root);
  late final TranslationsCalendarDe calendar =
      TranslationsCalendarDe.internal(_root);
  late final TranslationsRemindersDe reminders =
      TranslationsRemindersDe.internal(_root);
  late final TranslationsStatsDe stats = TranslationsStatsDe.internal(_root);
  late final TranslationsDashboardDe dashboard =
      TranslationsDashboardDe.internal(_root);
  late final TranslationsHealthDe health = TranslationsHealthDe.internal(_root);
  late final TranslationsPassportDe passport =
      TranslationsPassportDe.internal(_root);
  late final TranslationsTrashDe trash = TranslationsTrashDe.internal(_root);
  late final TranslationsTransferDe transfer =
      TranslationsTransferDe.internal(_root);
  late final TranslationsWebUpdateDe web_update =
      TranslationsWebUpdateDe.internal(_root);
  late final TranslationsWebTabsDe web_tabs =
      TranslationsWebTabsDe.internal(_root);
  late final TranslationsBestandsDe bestands =
      TranslationsBestandsDe.internal(_root);
  late final TranslationsGateDe gate = TranslationsGateDe.internal(_root);
  late final TranslationsForeignBirdsDe foreign_birds =
      TranslationsForeignBirdsDe.internal(_root);
  late final TranslationsDemoDataDe demo_data =
      TranslationsDemoDataDe.internal(_root);
}

// Path: app
class TranslationsAppDe {
  TranslationsAppDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Birdbreeder'
  String get title => 'Birdbreeder';
}

// Path: onboarding
class TranslationsOnboardingDe {
  TranslationsOnboardingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Profil einrichten'
  String get title => 'Profil einrichten';

  /// de: 'Lege dein eigenes Profil an. Es wird als App-Nutzer verwendet, z. B. um deine eigenen Vögel zu kennzeichnen.'
  String get subtitle =>
      'Lege dein eigenes Profil an. Es wird als App-Nutzer verwendet, z. B. um deine eigenen Vögel zu kennzeichnen.';

  /// de: 'Vorname'
  String get first_name => 'Vorname';

  /// de: 'Nachname'
  String get last_name => 'Nachname';

  /// de: 'Bitte gib einen Nachnamen ein.'
  String get last_name_required => 'Bitte gib einen Nachnamen ein.';

  /// de: 'Züchternummer'
  String get breeder_number => 'Züchternummer';

  /// de: 'Bitte gib eine Züchternummer ein.'
  String get breeder_number_required => 'Bitte gib eine Züchternummer ein.';

  /// de: 'Profil speichern'
  String get save => 'Profil speichern';

  /// de: 'oder'
  String get or => 'oder';

  /// de: 'Backup einspielen'
  String get restore_backup => 'Backup einspielen';
}

// Path: finances
class TranslationsFinancesDe {
  TranslationsFinancesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Finanzen'
  String get title => 'Finanzen';

  /// de: 'Übersicht'
  String get overview => 'Übersicht';

  late final TranslationsFinancesCategoriesDe categories =
      TranslationsFinancesCategoriesDe.internal(_root);

  /// de: 'Eintrag löschen?'
  String get delete => 'Eintrag löschen?';

  late final TranslationsFinancesAddDe add =
      TranslationsFinancesAddDe.internal(_root);
  late final TranslationsFinancesKindDe kind =
      TranslationsFinancesKindDe.internal(_root);
  late final TranslationsFinancesSummaryDe summary =
      TranslationsFinancesSummaryDe.internal(_root);
  late final TranslationsFinancesViewDe view =
      TranslationsFinancesViewDe.internal(_root);
  late final TranslationsFinancesScopeDe scope =
      TranslationsFinancesScopeDe.internal(_root);
  late final TranslationsFinancesFilterDe filter =
      TranslationsFinancesFilterDe.internal(_root);
  late final TranslationsFinancesSortingDe sorting =
      TranslationsFinancesSortingDe.internal(_root);
  late final TranslationsFinancesPriceBookingDe price_booking =
      TranslationsFinancesPriceBookingDe.internal(_root);
}

// Path: account
class TranslationsAccountDe {
  TranslationsAccountDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Konto'
  String get title => 'Konto';

  /// de: 'Logout'
  String get logout => 'Logout';

  /// de: 'Zu Lokal-Modus wechseln'
  String get switch_to_local => 'Zu Lokal-Modus wechseln';

  late final TranslationsAccountSwitchToLocalDialogDe switch_to_local_dialog =
      TranslationsAccountSwitchToLocalDialogDe.internal(_root);
  late final TranslationsAccountLocalModeDe local_mode =
      TranslationsAccountLocalModeDe.internal(_root);
  late final TranslationsAccountAppearanceDe appearance =
      TranslationsAccountAppearanceDe.internal(_root);
  late final TranslationsAccountLanguageDe language =
      TranslationsAccountLanguageDe.internal(_root);
  late final TranslationsAccountCurrencyDe currency =
      TranslationsAccountCurrencyDe.internal(_root);
  late final TranslationsAccountProfileDe profile =
      TranslationsAccountProfileDe.internal(_root);
  late final TranslationsAccountUserDe user =
      TranslationsAccountUserDe.internal(_root);
  late final TranslationsAccountEventsDe events =
      TranslationsAccountEventsDe.internal(_root);
  late final TranslationsAccountDemoDe demo =
      TranslationsAccountDemoDe.internal(_root);
  late final TranslationsAccountOnlineDe online =
      TranslationsAccountOnlineDe.internal(_root);
  late final TranslationsAccountBrowserDataDe browser_data =
      TranslationsAccountBrowserDataDe.internal(_root);
  late final TranslationsAccountPriceBookingDe price_booking =
      TranslationsAccountPriceBookingDe.internal(_root);
  late final TranslationsAccountInstallDe install =
      TranslationsAccountInstallDe.internal(_root);
}

// Path: backup
class TranslationsBackupDe {
  TranslationsBackupDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup'
  String get section_title => 'Backup';

  /// de: 'Backups'
  String get page_title => 'Backups';

  /// de: 'Noch keine Backups vorhanden.'
  String get empty => 'Noch keine Backups vorhanden.';

  /// de: 'Wird geladen…'
  String get loading => 'Wird geladen…';

  /// de: 'Noch kein Backup vorhanden'
  String get no_backup_yet => 'Noch kein Backup vorhanden';

  /// de: 'Letztes Backup: {{date}}'
  String last_backup({required Object Date}) => 'Letztes Backup: ${Date}';

  late final TranslationsBackupExternalDe external =
      TranslationsBackupExternalDe.internal(_root);
  late final TranslationsBackupActionsDe actions =
      TranslationsBackupActionsDe.internal(_root);

  /// de: 'Manuelles Backup'
  String get manual_section => 'Manuelles Backup';

  /// de: 'Letztes Backup'
  String get last_backup_label => 'Letztes Backup';

  /// de: 'Noch kein Backup'
  String get no_backup_size => 'Noch kein Backup';

  /// de: 'Öffnet den Teilen-Dialog – wähle Drive, Dateien, E-Mail o.ä. Fotos sind enthalten.'
  String get create_hint =>
      'Öffnet den Teilen-Dialog – wähle Drive, Dateien, E-Mail o.ä. Fotos sind enthalten.';

  /// de: 'Z.B. nach Gerätewechsel – spielt einen älteren Stand zurück.'
  String get restore_hint =>
      'Z.B. nach Gerätewechsel – spielt einen älteren Stand zurück.';

  late final TranslationsBackupRestoreSheetDe restore_sheet =
      TranslationsBackupRestoreSheetDe.internal(_root);
  late final TranslationsBackupMenuDe menu =
      TranslationsBackupMenuDe.internal(_root);
  late final TranslationsBackupDeleteDialogDe delete_dialog =
      TranslationsBackupDeleteDialogDe.internal(_root);
  late final TranslationsBackupRestoreDialogDe restore_dialog =
      TranslationsBackupRestoreDialogDe.internal(_root);
  late final TranslationsBackupReminderDe reminder =
      TranslationsBackupReminderDe.internal(_root);
  late final TranslationsBackupEventsDe events =
      TranslationsBackupEventsDe.internal(_root);
  late final TranslationsBackupCloudDe cloud =
      TranslationsBackupCloudDe.internal(_root);
  late final TranslationsBackupBrowserDe browser =
      TranslationsBackupBrowserDe.internal(_root);
}

// Path: breedings
class TranslationsBreedingsDe {
  TranslationsBreedingsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Züchtungen'
  String get title => 'Züchtungen';
}

// Path: colors
class TranslationsColorsDe {
  TranslationsColorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Farben'
  String get title => 'Farben';

  /// de: 'Farbe hinzufügen'
  String get add => 'Farbe hinzufügen';

  /// de: 'Farbe bearbeiten'
  String get edit => 'Farbe bearbeiten';

  /// de: 'Farbe auswählen'
  String get select => 'Farbe auswählen';

  /// de: 'Farbe auswählen'
  String get pick => 'Farbe auswählen';

  /// de: 'Farbe löschen?'
  String get delete => 'Farbe löschen?';

  /// de: 'Farbe'
  String get color => 'Farbe';

  /// de: 'Farbschläge'
  String get list_title => 'Farbschläge';

  /// de: 'Farbwert'
  String get value_label => 'Farbwert';

  /// de: 'Genetik (optional)'
  String get genetics_section => 'Genetik (optional)';

  /// de: 'Erbgang'
  String get inheritance_label => 'Erbgang';

  /// de: 'z.B. Autosomal dominant'
  String get inheritance_hint => 'z.B. Autosomal dominant';

  /// de: 'Vögel mit dieser Farbe'
  String get birds_with_color => 'Vögel mit dieser Farbe';

  /// de: 'Keine Vögel mit dieser Farbe'
  String get no_birds_with_color => 'Keine Vögel mit dieser Farbe';

  /// de: 'Keine Farben'
  String get empty => 'Keine Farben';

  /// de: 'Farbe'
  String get detail_title => 'Farbe';

  late final TranslationsColorsStatsDe stats =
      TranslationsColorsStatsDe.internal(_root);

  /// de: 'Neue Farbe'
  String get add_new => 'Neue Farbe';
}

// Path: cages
class TranslationsCagesDe {
  TranslationsCagesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Volieren'
  String get title => 'Volieren';

  /// de: 'Voliere hinzufügen'
  String get add => 'Voliere hinzufügen';

  /// de: 'Voliere bearbeiten'
  String get edit => 'Voliere bearbeiten';

  /// de: 'Voliere auswählen'
  String get select => 'Voliere auswählen';

  /// de: 'Voliere löschen?'
  String get delete => 'Voliere löschen?';

  /// de: 'Name des Volieres'
  String get name => 'Name des Volieres';

  /// de: 'Beschreibung'
  String get description => 'Beschreibung';

  /// de: 'Höhe'
  String get height => 'Höhe';

  /// de: 'Breite'
  String get width => 'Breite';

  /// de: 'Tiefe'
  String get depth => 'Tiefe';

  /// de: 'Käfige'
  String get list_title => 'Käfige';

  /// de: 'Voliere'
  String get detail_title => 'Voliere';

  late final TranslationsCagesSectionDe section =
      TranslationsCagesSectionDe.internal(_root);
  late final TranslationsCagesFieldDe field =
      TranslationsCagesFieldDe.internal(_root);
  late final TranslationsCagesUnitsDe units =
      TranslationsCagesUnitsDe.internal(_root);

  /// de: 'Belegung'
  String get occupancy => 'Belegung';

  /// de: 'Belegt'
  String get occupied_label => 'Belegt';

  /// de: 'Frei'
  String get free_label => 'Frei';

  /// de: 'Vögel'
  String get birds_count_label => 'Vögel';

  /// de: 'Aktuell belegt: {{occupied}}. Reduzierung unter {{occupied}} nicht möglich.'
  String capacity_hint({required Object Occupied}) =>
      'Aktuell belegt: ${Occupied}. Reduzierung unter ${Occupied} nicht möglich.';

  /// de: 'Kapazität nicht gesetzt — bitte Wert hinterlegen'
  String get capacity_missing_hint =>
      'Kapazität nicht gesetzt — bitte Wert hinterlegen';

  /// de: 'LEER'
  String get empty_badge => 'LEER';

  /// de: '{{occupied}}/{{capacity}} Plätze belegt'
  String places_occupied(
          {required Object Occupied, required Object Capacity}) =>
      '${Occupied}/${Capacity} Plätze belegt';

  /// de: 'Keine Käfige für diesen Filter'
  String get empty_filter => 'Keine Käfige für diesen Filter';

  late final TranslationsCagesFiltersDe filters =
      TranslationsCagesFiltersDe.internal(_root);
  late final TranslationsCagesTypesDe types =
      TranslationsCagesTypesDe.internal(_root);

  /// de: 'Brut · Tag {{day}}'
  String brood_day({required Object Day}) => 'Brut · Tag ${Day}';

  /// de: 'Neue Voliere'
  String get add_new => 'Neue Voliere';

  /// de: 'Ohne Standort'
  String get no_location => 'Ohne Standort';
}

// Path: species
class TranslationsSpeciesDe {
  TranslationsSpeciesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Arten'
  String get title => 'Arten';

  /// de: 'Art hinzufügen'
  String get add => 'Art hinzufügen';

  /// de: 'Art bearbeiten'
  String get edit => 'Art bearbeiten';

  /// de: 'Art auswählen'
  String get select => 'Art auswählen';

  /// de: 'Art löschen?'
  String get delete => 'Art löschen?';

  /// de: 'Name der Art'
  String get name => 'Name der Art';

  /// de: 'Lateinischer Name'
  String get latin_name => 'Lateinischer Name';

  /// de: 'Art'
  String get detail_title => 'Art';

  late final TranslationsSpeciesSectionDe section =
      TranslationsSpeciesSectionDe.internal(_root);

  /// de: 'Bebrütung'
  String get incubation => 'Bebrütung';

  /// de: 'Ausflug'
  String get fledge => 'Ausflug';

  /// de: 'Tg'
  String get days_short => 'Tg';

  /// de: '{{days}}T gesamt'
  String lifecycle_total({required Object Days}) => '${Days}T gesamt';

  /// de: 'Wird automatisch für Schlupf- und Ausflugs-Prognosen verwendet.'
  String get lifecycle_hint =>
      'Wird automatisch für Schlupf- und Ausflugs-Prognosen verwendet.';

  /// de: '{{total}} TAGE GESAMT'
  String lifecycle_label_total({required Object Total}) =>
      '${Total} TAGE GESAMT';

  /// de: 'Küken bis Ausflug'
  String get chick_until_fledge => 'Küken bis Ausflug';

  /// de: 'Schlupf · T{{day}}'
  String hatch_label({required Object Day}) => 'Schlupf · T${Day}';

  /// de: 'Ausflug · T{{day}}'
  String fledge_label({required Object Day}) => 'Ausflug · T${Day}';

  /// de: 'z.B. Melopsittacus undulatus'
  String get latin_hint_example => 'z.B. Melopsittacus undulatus';

  /// de: 'Lateinischer Artname für genaue Identifikation.'
  String get latin_hint => 'Lateinischer Artname für genaue Identifikation.';

  /// de: 'Gefährdete Art'
  String get endangered => 'Gefährdete Art';

  /// de: 'Kennzeichnet Arten, die unter Schutz stehen oder als gefährdet gelten.'
  String get endangered_hint =>
      'Kennzeichnet Arten, die unter Schutz stehen oder als gefährdet gelten.';

  /// de: 'Keine gefährdete Art'
  String get endangered_not => 'Keine gefährdete Art';

  /// de: 'Meldepflichtig'
  String get reportable => 'Meldepflichtig';

  /// de: 'Das Halten dieser Art muss bei der Behörde gemeldet werden.'
  String get reportable_hint =>
      'Das Halten dieser Art muss bei der Behörde gemeldet werden.';

  /// de: 'Nicht meldepflichtig'
  String get reportable_not => 'Nicht meldepflichtig';

  /// de: 'Vorschläge'
  String get suggestions => 'Vorschläge';

  /// de: 'Brutdauer übernommen'
  String get incubation_found => 'Brutdauer übernommen';

  /// de: 'Keine Brutdauer gefunden – bitte selbst eintragen.'
  String get incubation_missing =>
      'Keine Brutdauer gefunden – bitte selbst eintragen.';

  /// de: 'Wissenschaftlicher Name'
  String get scientific_name => 'Wissenschaftlicher Name';

  /// de: 'Keine Arten'
  String get empty => 'Keine Arten';

  /// de: 'Vögel im Bestand'
  String get birds_in_stock => 'Vögel im Bestand';

  /// de: 'Keine Vögel'
  String get no_birds => 'Keine Vögel';

  late final TranslationsSpeciesStatsDe stats =
      TranslationsSpeciesStatsDe.internal(_root);

  /// de: '(one) {{{count}} Vogel im Bestand} (other) {{{count}} Vögel im Bestand}'
  String stock_summary({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Vogel im Bestand',
        other: '${Count} Vögel im Bestand',
      );

  /// de: 'Bereits angelegt'
  String get already_added => 'Bereits angelegt';

  /// de: 'Eine Art mit diesem Namen existiert bereits.'
  String get duplicate_warning =>
      'Eine Art mit diesem Namen existiert bereits.';

  /// de: 'Bild entfernen'
  String get image_remove => 'Bild entfernen';

  /// de: 'Neue Art'
  String get add_new => 'Neue Art';
}

// Path: contacts
class TranslationsContactsDe {
  TranslationsContactsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kontakte ({{count}})'
  String title({required Object Count}) => 'Kontakte (${Count})';

  /// de: 'Kontakt bearbeiten'
  String get edit => 'Kontakt bearbeiten';

  /// de: 'Kontakt erstellen'
  String get create => 'Kontakt erstellen';

  /// de: 'Kontakt gelöscht'
  String get deleted => 'Kontakt gelöscht';

  /// de: 'Kontakt gespeichert'
  String get saved => 'Kontakt gespeichert';

  late final TranslationsContactsFieldsDe fields =
      TranslationsContactsFieldsDe.internal(_root);

  /// de: 'Es sind noch keine Kontakte vorhanden. Du kannst Kontakte hinzufügen oder aus einer CSV-Datei importieren.'
  String get empty_list_information =>
      'Es sind noch keine Kontakte vorhanden. Du kannst Kontakte hinzufügen oder aus einer CSV-Datei importieren.';

  /// de: 'Kontakte importieren'
  String get import_button_text => 'Kontakte importieren';

  /// de: 'Kontakt hinzufügen'
  String get add_contact_button_text => 'Kontakt hinzufügen';

  /// de: 'Kontakt löschen?'
  String get delete => 'Kontakt löschen?';

  /// de: 'Kontakt hinzufügen?'
  String get add => 'Kontakt hinzufügen?';

  /// de: 'Kontakt auswählen'
  String get select => 'Kontakt auswählen';

  late final TranslationsContactsSectionsDe sections =
      TranslationsContactsSectionsDe.internal(_root);
  late final TranslationsContactsActionButtonDe action_button =
      TranslationsContactsActionButtonDe.internal(_root);
  late final TranslationsContactsOverviewDe overview =
      TranslationsContactsOverviewDe.internal(_root);
  late final TranslationsContactsCardDe card =
      TranslationsContactsCardDe.internal(_root);
  late final TranslationsContactsDetailDe detail =
      TranslationsContactsDetailDe.internal(_root);
  late final TranslationsContactsAccountDe account =
      TranslationsContactsAccountDe.internal(_root);

  /// de: 'Neuer Kontakt'
  String get add_new => 'Neuer Kontakt';

  late final TranslationsContactsPhotoDe photo =
      TranslationsContactsPhotoDe.internal(_root);
}

// Path: breeding_planner
class TranslationsBreedingPlannerDe {
  TranslationsBreedingPlannerDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchtplanung'
  String get title => 'Zuchtplanung';

  /// de: 'Zuchtplanung'
  String get open => 'Zuchtplanung';

  /// de: 'Hähne'
  String get males => 'Hähne';

  /// de: 'Hennen'
  String get females => 'Hennen';

  /// de: 'Geplante Paare'
  String get planned_pairs => 'Geplante Paare';

  /// de: 'Zieh Hahn und Henne auf ein Paar oder tippe sie an. Der Inzuchtkoeffizient steht sofort dabei, auch an jedem Vogel für das gewählte Paar.'
  String get hint =>
      'Zieh Hahn und Henne auf ein Paar oder tippe sie an. Der Inzuchtkoeffizient steht sofort dabei, auch an jedem Vogel für das gewählte Paar.';

  /// de: 'Neues Paar'
  String get new_pair => 'Neues Paar';

  /// de: 'Paar {{number}}'
  String pair_number({required Object Number}) => 'Paar ${Number}';

  /// de: 'Hahn hierher ziehen oder antippen'
  String get drop_male => 'Hahn hierher ziehen oder antippen';

  /// de: 'Henne hierher ziehen oder antippen'
  String get drop_female => 'Henne hierher ziehen oder antippen';

  /// de: 'Entfernen'
  String get clear => 'Entfernen';

  /// de: 'Verwerfen'
  String get discard => 'Verwerfen';

  /// de: 'Paar anlegen'
  String get create => 'Paar anlegen';

  /// de: 'Paar angelegt'
  String get created => 'Paar angelegt';

  /// de: 'Hahn und Henne gehören zu verschiedenen Arten.'
  String get mixed_species => 'Hahn und Henne gehören zu verschiedenen Arten.';

  /// de: 'im Paar'
  String get in_pair => 'im Paar';

  /// de: 'geplant'
  String get planned => 'geplant';

  /// de: 'Alle Arten'
  String get all_species => 'Alle Arten';

  /// de: 'Keine passenden Vögel im Bestand'
  String get no_candidates => 'Keine passenden Vögel im Bestand';

  /// de: 'Inzucht {{value}}'
  String inbreeding({required Object Value}) => 'Inzucht ${Value}';
}

// Path: breeding_pairs
class TranslationsBreedingPairsDe {
  TranslationsBreedingPairsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchtpaar'
  String get title => 'Zuchtpaar';

  /// de: 'Zuchtpaar hinzufügen'
  String get add => 'Zuchtpaar hinzufügen';

  /// de: 'Zuchtpaar bearbeiten'
  String get edit => 'Zuchtpaar bearbeiten';

  /// de: 'Zuchtpaar löschen?'
  String get delete => 'Zuchtpaar löschen?';

  late final TranslationsBreedingPairsStatusDe status =
      TranslationsBreedingPairsStatusDe.internal(_root);

  /// de: 'Startdatum'
  String get start_date => 'Startdatum';

  /// de: 'Enddatum'
  String get end_date => 'Enddatum';

  /// de: 'Notizen'
  String get notes => 'Notizen';

  late final TranslationsBreedingPairsYearFilterDe year_filter =
      TranslationsBreedingPairsYearFilterDe.internal(_root);
  late final TranslationsBreedingPairsFilterDe filter =
      TranslationsBreedingPairsFilterDe.internal(_root);

  /// de: 'Paar'
  String get pair_one => 'Paar';

  /// de: 'Paare'
  String get pair_other => 'Paare';

  /// de: '{{count}} Käfige'
  String cages_count({required Object Count}) => '${Count} Käfige';

  /// de: '{{count}} aktive Brut'
  String active_broods_one({required Object Count}) => '${Count} aktive Brut';

  /// de: '{{count}} aktive Bruten'
  String active_broods_other({required Object Count}) =>
      '${Count} aktive Bruten';

  /// de: '{{count}} Brut'
  String broods_total_one({required Object Count}) => '${Count} Brut';

  /// de: '{{count}} Bruten'
  String broods_total_other({required Object Count}) => '${Count} Bruten';

  late final TranslationsBreedingPairsBroodStatusDe brood_status =
      TranslationsBreedingPairsBroodStatusDe.internal(_root);

  /// de: 'BEENDET'
  String get finished_tag => 'BEENDET';

  /// de: 'Ohne Käfig'
  String get no_cage => 'Ohne Käfig';

  /// de: 'seit {{date}}'
  String since({required Object Date}) => 'seit ${Date}';

  /// de: 'bis {{date}}'
  String until({required Object Date}) => 'bis ${Date}';

  /// de: 'Keine Zuchtpaare in {{year}}.'
  String empty_for_year({required Object Year}) =>
      'Keine Zuchtpaare in ${Year}.';

  /// de: 'Keine Zuchtpaare.'
  String get empty => 'Keine Zuchtpaare.';

  /// de: 'Suche Ring, Käfig …'
  String get search_hint => 'Suche Ring, Käfig …';

  late final TranslationsBreedingPairsSortByDe sort_by =
      TranslationsBreedingPairsSortByDe.internal(_root);
  late final TranslationsBreedingPairsStatsDe stats =
      TranslationsBreedingPairsStatsDe.internal(_root);

  /// de: 'Ein Zuchtpaar verbindet Hahn und Henne. Darunter legst du Bruten und Eier an.'
  String get empty_message =>
      'Ein Zuchtpaar verbindet Hahn und Henne. Darunter legst du Bruten und Eier an.';

  /// de: 'Kein Zuchtpaar passt zum Filter.'
  String get empty_filtered_message => 'Kein Zuchtpaar passt zum Filter.';
}

// Path: resources
class TranslationsResourcesDe {
  TranslationsResourcesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ressourcen'
  String get title => 'Ressourcen';

  /// de: '(zero) {In keinem Vogel verwendet} (one) {Verwendet in einem Vogel} (other) {Verwendet in {{n}} Vögel}'
  String usage_count({required num count, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        zero: 'In keinem Vogel verwendet',
        one: 'Verwendet in einem Vogel',
        other: 'Verwendet in ${N} Vögel',
      );

  late final TranslationsResourcesSectionDe section =
      TranslationsResourcesSectionDe.internal(_root);
  late final TranslationsResourcesActionsDe actions =
      TranslationsResourcesActionsDe.internal(_root);
  late final TranslationsResourcesColorPickerDe color_picker =
      TranslationsResourcesColorPickerDe.internal(_root);
  late final TranslationsResourcesFieldDe field =
      TranslationsResourcesFieldDe.internal(_root);
  late final TranslationsResourcesDeleteDe delete =
      TranslationsResourcesDeleteDe.internal(_root);
  late final TranslationsResourcesSortDe sort =
      TranslationsResourcesSortDe.internal(_root);
}

// Path: birds
class TranslationsBirdsDe {
  TranslationsBirdsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel'
  String get title => 'Vögel';

  late final TranslationsBirdsOverviewDe overview =
      TranslationsBirdsOverviewDe.internal(_root);
  late final TranslationsBirdsTableDe table =
      TranslationsBirdsTableDe.internal(_root);
  late final TranslationsBirdsFilterDe filter =
      TranslationsBirdsFilterDe.internal(_root);
  late final TranslationsBirdsAgeDe age =
      TranslationsBirdsAgeDe.internal(_root);
  late final TranslationsBirdsSelectionDe selection =
      TranslationsBirdsSelectionDe.internal(_root);
  late final TranslationsBirdsCompareDe compare =
      TranslationsBirdsCompareDe.internal(_root);
}

// Path: pedigree
class TranslationsPedigreeDe {
  TranslationsPedigreeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Stammbaum'
  String get title => 'Stammbaum';

  /// de: 'Ahnentafel'
  String get subtitle => 'Ahnentafel';

  /// de: 'Vogel'
  String get col_bird => 'Vogel';

  /// de: 'Eltern'
  String get col_parents => 'Eltern';

  /// de: 'Großeltern'
  String get col_grandparents => 'Großeltern';

  /// de: 'Urgroßeltern'
  String get col_greatgrandparents => 'Urgroßeltern';

  /// de: 'Ahnen'
  String get col_ancestors => 'Ahnen';

  /// de: 'Vorfahren'
  String get section_ancestors => 'Vorfahren';

  /// de: 'Nachkommen'
  String get section_descendants => 'Nachkommen';

  /// de: 'Keine Nachkommen erfasst'
  String get no_descendants => 'Keine Nachkommen erfasst';

  /// de: 'Unbekannt'
  String get unknown => 'Unbekannt';

  /// de: 'Elternteil zuweisen'
  String get assign_parent => 'Elternteil zuweisen';

  /// de: 'Vater hinzufügen'
  String get add_father => 'Vater hinzufügen';

  /// de: 'Mutter hinzufügen'
  String get add_mother => 'Mutter hinzufügen';

  /// de: 'Gemeinsamer Vorfahre (Inzucht)'
  String get common_ancestor => 'Gemeinsamer Vorfahre (Inzucht)';

  /// de: 'Verkauft'
  String get sold => 'Verkauft';

  /// de: 'Nicht im Besitz'
  String get not_own => 'Nicht im Besitz';

  /// de: 'Verstorben'
  String get deceased => 'Verstorben';

  /// de: 'Teilen'
  String get share => 'Teilen';

  /// de: 'stammbaum_{{ring}}'
  String share_filename({required Object Ring}) => 'stammbaum_${Ring}';

  /// de: 'Tiefe'
  String get depth => 'Tiefe';

  /// de: 'Alle'
  String get depth_all => 'Alle';

  /// de: 'Diese Vögel sind sowohl über die väterliche als auch die mütterliche Linie verwandt.'
  String get inbreeding_explainer =>
      'Diese Vögel sind sowohl über die väterliche als auch die mütterliche Linie verwandt.';

  /// de: 'über Vater'
  String get via_father => 'über Vater';

  /// de: 'über Mutter'
  String get via_mother => 'über Mutter';

  late final TranslationsPedigreeStatsDe stats =
      TranslationsPedigreeStatsDe.internal(_root);

  /// de: 'Wischen für mehr Übersicht'
  String get swipe_hint => 'Wischen für mehr Übersicht';

  /// de: 'Externer Ahne'
  String get external => 'Externer Ahne';

  /// de: 'Externer Ahne · Züchter {{breeder}}'
  String external_from({required Object Breeder}) =>
      'Externer Ahne · Züchter ${Breeder}';

  /// de: 'Vergrößern'
  String get zoom_in => 'Vergrößern';

  /// de: 'Verkleinern'
  String get zoom_out => 'Verkleinern';

  /// de: 'Einpassen'
  String get fit => 'Einpassen';

  /// de: 'Hier zentrieren'
  String get center_here => 'Hier zentrieren';

  /// de: 'Profil öffnen'
  String get open_profile => 'Profil öffnen';

  /// de: 'Details'
  String get details => 'Details';

  /// de: 'Bisher angesehene Vögel'
  String get trail => 'Bisher angesehene Vögel';
}

// Path: inbreeding
class TranslationsInbreedingDe {
  TranslationsInbreedingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Inzuchtkoeffizient'
  String get coefficient => 'Inzuchtkoeffizient';

  /// de: 'F'
  String get coefficient_short => 'F';

  /// de: 'Keine Inzucht'
  String get severity_none => 'Keine Inzucht';

  /// de: 'Gering'
  String get severity_low => 'Gering';

  /// de: 'Erhöht'
  String get severity_elevated => 'Erhöht';

  /// de: 'Hoch'
  String get severity_high => 'Hoch';

  /// de: '1 gemeinsamer Vorfahre'
  String get common_ancestors_one => '1 gemeinsamer Vorfahre';

  /// de: '{{count}} gemeinsame Vorfahren'
  String common_ancestors_other({required Object Count}) =>
      '${Count} gemeinsame Vorfahren';

  /// de: 'Beitrag'
  String get path_contribution => 'Beitrag';

  /// de: 'Inzuchtkoeffizient: {{percent}}'
  String banner_label({required Object Percent}) =>
      'Inzuchtkoeffizient: ${Percent}';

  /// de: 'Inzucht-Warnung'
  String get pair_warning_title => 'Inzucht-Warnung';

  /// de: 'Die Verpaarung dieser Vögel ergibt einen Inzuchtkoeffizienten von {{percent}} ({{severity}}). Trotzdem anlegen?'
  String pair_warning_body(
          {required Object Percent, required Object Severity}) =>
      'Die Verpaarung dieser Vögel ergibt einen Inzuchtkoeffizienten von ${Percent} (${Severity}). Trotzdem anlegen?';

  /// de: 'Trotzdem anlegen'
  String get proceed_anyway => 'Trotzdem anlegen';

  /// de: 'Farbig markiert: Inzucht der Nachzucht mit {{partner}}'
  String picker_hint({required Object Partner}) =>
      'Farbig markiert: Inzucht der Nachzucht mit ${Partner}';
}

// Path: bird
class TranslationsBirdDe {
  TranslationsBirdDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogel'
  String get title => 'Vogel';

  /// de: 'Vogel bearbeiten'
  String get edit => 'Vogel bearbeiten';

  /// de: 'Vogel gelöscht'
  String get deleted => 'Vogel gelöscht';

  /// de: 'Vogel gespeichert'
  String get saved => 'Vogel gespeichert';

  /// de: 'Vogel löschen?'
  String get delete => 'Vogel löschen?';

  /// de: 'Vogel duplizieren'
  String get duplicate => 'Vogel duplizieren';

  /// de: 'Vogel hinzufügen'
  String get add => 'Vogel hinzufügen';

  /// de: 'Farbe auswählen'
  String get select_color_label => 'Farbe auswählen';

  /// de: 'Art auswählen'
  String get select_species_label => 'Art auswählen';

  /// de: 'Voliere auswählen'
  String get select_cage_label => 'Voliere auswählen';

  /// de: 'Besitzer auswählen'
  String get select_owner_label => 'Besitzer auswählen';

  /// de: 'Verkauft an auswählen'
  String get select_sold_to_label => 'Verkauft an auswählen';

  /// de: 'Gekauft von auswählen'
  String get select_bought_from_label => 'Gekauft von auswählen';

  /// de: 'Erstellt am {{DateTime date}} um {{time}}'
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Erstellt am ${DateTimeDate} um ${Time}';

  late final TranslationsBirdTabsDe tabs =
      TranslationsBirdTabsDe.internal(_root);
  late final TranslationsBirdSummaryDe summary =
      TranslationsBirdSummaryDe.internal(_root);
  late final TranslationsBirdSectionsDe sections =
      TranslationsBirdSectionsDe.internal(_root);

  /// de: 'Fotos, Eltern, Zustand und Verkauf ergänzt du nach dem Anlegen.'
  String get more_after_save =>
      'Fotos, Eltern, Zustand und Verkauf ergänzt du nach dem Anlegen.';

  late final TranslationsBirdProfileDe profile =
      TranslationsBirdProfileDe.internal(_root);
  late final TranslationsBirdCreateDe create =
      TranslationsBirdCreateDe.internal(_root);
  late final TranslationsBirdOwnerDe owner =
      TranslationsBirdOwnerDe.internal(_root);
}

// Path: pair_detail
class TranslationsPairDetailDe {
  TranslationsPairDetailDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'VATER'
  String get father_label => 'VATER';

  /// de: 'MUTTER'
  String get mother_label => 'MUTTER';

  /// de: 'Aktuelle Brut'
  String get current_brood => 'Aktuelle Brut';

  /// de: 'Verlauf'
  String get history => 'Verlauf';

  /// de: '{{count}} Brut'
  String history_count_one({required Object Count}) => '${Count} Brut';

  /// de: '{{count}} Bruten'
  String history_count_other({required Object Count}) => '${Count} Bruten';

  /// de: 'BRUT'
  String get brood_short => 'BRUT';

  /// de: 'Tag {{day}}'
  String day({required Object Day}) => 'Tag ${Day}';

  /// de: 'Start: {{date}}'
  String start_label({required Object Date}) => 'Start: ${Date}';

  /// de: 'Keine aktive Brut'
  String get no_current_brood => 'Keine aktive Brut';

  late final TranslationsPairDetailKpiDe kpi =
      TranslationsPairDetailKpiDe.internal(_root);

  /// de: 'Neue Brut'
  String get new_brood => 'Neue Brut';

  /// de: 'seit {{date}}'
  String since({required Object Date}) => 'seit ${Date}';

  /// de: 'Lege die erste Brut an, sobald das Paar die ersten Eier legt.'
  String get empty_hint =>
      'Lege die erste Brut an, sobald das Paar die ersten Eier legt.';
}

// Path: brood
class TranslationsBroodDe {
  TranslationsBroodDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gelege'
  String get name => 'Gelege';

  /// de: 'Brutübersicht'
  String get overview => 'Brutübersicht';

  /// de: 'Letzte Brut'
  String get latest => 'Letzte Brut';

  /// de: 'Gelege hinzufügen'
  String get add => 'Gelege hinzufügen';

  /// de: 'Gelege löschen?'
  String get delete => 'Gelege löschen?';

  /// de: 'Gelege bearbeiten'
  String get edit => 'Gelege bearbeiten';

  /// de: 'Noch kein Gelege hinzugefügt'
  String get empty => 'Noch kein Gelege hinzugefügt';

  /// de: 'Seit {{date}}'
  String since({required Object Date}) => 'Seit ${Date}';

  /// de: '(zero) {Keine Eier} (one) {1 Ei} (other) {{{count}} Eier}'
  String eggs_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        zero: 'Keine Eier',
        one: '1 Ei',
        other: '${Count} Eier',
      );

  late final TranslationsBroodKpiDe kpi =
      TranslationsBroodKpiDe.internal(_root);

  /// de: '(zero) {Keine geschlüpft} (one) {1 geschlüpft} (other) {{{count}} geschlüpft}'
  String hatched_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        zero: 'Keine geschlüpft',
        one: '1 geschlüpft',
        other: '${Count} geschlüpft',
      );

  /// de: '(zero) {Keine ausgeflogen} (one) {1 ausgeflogen} (other) {{{count}} ausgeflogen}'
  String fledged_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        zero: 'Keine ausgeflogen',
        one: '1 ausgeflogen',
        other: '${Count} ausgeflogen',
      );

  /// de: 'Notizen (optional)'
  String get notes => 'Notizen (optional)';

  /// de: 'Erstellt am {{DateTime date}} um {{time}}'
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Erstellt am ${DateTimeDate} um ${Time}';
}

// Path: egg
class TranslationsEggDe {
  TranslationsEggDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ei'
  String get name => 'Ei';

  /// de: 'Ei hinzufügen'
  String get add => 'Ei hinzufügen';

  late final TranslationsEggStatusDe status =
      TranslationsEggStatusDe.internal(_root);
  late final TranslationsEggActionDe action =
      TranslationsEggActionDe.internal(_root);

  /// de: 'Lege-Datum auswählen'
  String get pick_laid_date => 'Lege-Datum auswählen';

  /// de: 'Ausgeflogen-Datum auswählen'
  String get pick_fledged_date => 'Ausgeflogen-Datum auswählen';

  /// de: 'Geschlüpft-Datum auswählen'
  String get pick_hatched_date => 'Geschlüpft-Datum auswählen';

  /// de: 'Befruchtet-Datum auswählen'
  String get pick_fertilized_date => 'Befruchtet-Datum auswählen';

  /// de: 'Unbefruchtet-Datum auswählen'
  String get pick_unfertilized_date => 'Unbefruchtet-Datum auswählen';

  /// de: 'Sterbedatum auswählen'
  String get pick_died_date => 'Sterbedatum auswählen';

  /// de: 'Im Bestand'
  String get in_stock => 'Im Bestand';

  late final TranslationsEggLifecycleDe lifecycle =
      TranslationsEggLifecycleDe.internal(_root);
}

// Path: common
class TranslationsCommonDe {
  TranslationsCommonDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsCommonSaleStatusDe sale_status =
      TranslationsCommonSaleStatusDe.internal(_root);

  /// de: 'Alle'
  String get all_label => 'Alle';

  /// de: 'Mehr'
  String get more_label => 'Mehr';

  /// de: 'Weniger'
  String get less_label => 'Weniger';

  /// de: 'Suchen'
  String get search => 'Suchen';

  /// de: 'Suchen ...'
  String get search_hint => 'Suchen ...';

  /// de: '(zero) {Keine Vögel} (one) {1 Vogel} (other) {{{count}} Vögel}'
  String countbird({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        zero: 'Keine Vögel',
        one: '1 Vogel',
        other: '${Count} Vögel',
      );

  /// de: 'Optional'
  String get optional => 'Optional';

  /// de: 'Übernehmen'
  String get apply => 'Übernehmen';

  /// de: 'Zurücksetzen'
  String get reset => 'Zurücksetzen';

  /// de: 'Hinzufügen'
  String get add => 'Hinzufügen';

  /// de: 'Schließen'
  String get close => 'Schließen';

  /// de: 'Abbrechen'
  String get cancel => 'Abbrechen';

  /// de: 'Ok'
  String get ok => 'Ok';

  late final TranslationsCommonSexDe sex =
      TranslationsCommonSexDe.internal(_root);
  late final TranslationsCommonSellDe sell =
      TranslationsCommonSellDe.internal(_root);
  late final TranslationsCommonBoughtDe bought =
      TranslationsCommonBoughtDe.internal(_root);

  /// de: '(one) {Ei} (other) {Eier}'
  String eggs_short({required num n}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: 'Ei',
        other: 'Eier',
      );

  /// de: 'gel.'
  String get laid_short => 'gel.';

  /// de: 'bef.'
  String get fertilzed_short => 'bef.';

  /// de: 'geschl.'
  String get hatched_short => 'geschl.';

  /// de: 'ausgef.'
  String get fledged_short => 'ausgef.';

  /// de: 'gest.'
  String get died_short => 'gest.';

  late final TranslationsCommonSortingDe sorting =
      TranslationsCommonSortingDe.internal(_root);

  /// de: 'Hoppla, etwas ist schiefgelaufen.'
  String get something_went_wrong => 'Hoppla, etwas ist schiefgelaufen.';

  /// de: 'Speichern'
  String get save => 'Speichern';

  /// de: 'Allgemein'
  String get general => 'Allgemein';

  /// de: 'Ringnummer'
  String get ringnumber => 'Ringnummer';

  /// de: 'Notizen'
  String get notes => 'Notizen';

  /// de: 'Gelege'
  String get clutches => 'Gelege';

  /// de: 'Gelegt'
  String get laid => 'Gelegt';

  /// de: 'Befruchtet'
  String get fertilzed => 'Befruchtet';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';

  /// de: 'Herkunft'
  String get origin => 'Herkunft';

  /// de: 'Art'
  String get species => 'Art';

  /// de: 'Farbe'
  String get color => 'Farbe';

  /// de: 'Voliere'
  String get cage => 'Voliere';

  /// de: 'Besitzer'
  String get owner => 'Besitzer';

  late final TranslationsCommonSoldDe sold =
      TranslationsCommonSoldDe.internal(_root);

  /// de: 'Geschlecht'
  String get gender => 'Geschlecht';

  /// de: 'Sterbedatum'
  String get died_at => 'Sterbedatum';

  /// de: 'Geburtsdatum'
  String get born_at => 'Geburtsdatum';

  /// de: 'Vater'
  String get father => 'Vater';

  /// de: 'Mutter'
  String get mother => 'Mutter';

  /// de: 'Partner'
  String get partner => 'Partner';

  /// de: 'Zum Verkauf'
  String get is_for_sale => 'Zum Verkauf';

  /// de: 'Ja'
  String get yes => 'Ja';

  /// de: 'Nein'
  String get no => 'Nein';

  late final TranslationsCommonUnitDe unit =
      TranslationsCommonUnitDe.internal(_root);

  /// de: 'E-Mail'
  String get email => 'E-Mail';

  /// de: 'Passwort'
  String get password => 'Passwort';

  late final TranslationsCommonHintDe hint =
      TranslationsCommonHintDe.internal(_root);

  /// de: 'Dieses Feld muss ausgefüllt werden'
  String get required => 'Dieses Feld muss ausgefüllt werden';

  late final TranslationsCommonSearchInDe search_in =
      TranslationsCommonSearchInDe.internal(_root);
  late final TranslationsCommonPickerDe picker =
      TranslationsCommonPickerDe.internal(_root);
  late final TranslationsCommonFilterDe filter =
      TranslationsCommonFilterDe.internal(_root);

  /// de: 'Gerät'
  String get device => 'Gerät';

  late final TranslationsCommonLegalDe legal =
      TranslationsCommonLegalDe.internal(_root);
}

// Path: auth
class TranslationsAuthDe {
  TranslationsAuthDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Anmelden'
  String get sign_in => 'Anmelden';

  /// de: 'Registrieren'
  String get sign_up => 'Registrieren';

  /// de: 'Passwort bestätigen'
  String get confirm_password => 'Passwort bestätigen';

  /// de: 'Passwörter stimmen nicht überein'
  String get passwords_do_not_match => 'Passwörter stimmen nicht überein';

  /// de: 'Konto erstellen'
  String get create_account => 'Konto erstellen';

  /// de: 'Vorname'
  String get first_name => 'Vorname';

  /// de: 'Nachname'
  String get last_name => 'Nachname';

  /// de: 'Melden Sie sich an, um fortzufahren. Wenn Sie noch kein Konto haben, können Sie eines erstellen. Wechseln Sie einfach zur Registerkarte "Konto erstellen".'
  String get sign_in_text =>
      'Melden Sie sich an, um fortzufahren. Wenn Sie noch kein Konto haben, können Sie eines erstellen. Wechseln Sie einfach zur Registerkarte "Konto erstellen".';

  /// de: 'Erstellen Sie ein Konto, um fortzufahren. Wenn Sie bereits ein Konto haben, können Sie sich einfach anmelden. Wechseln Sie einfach zur Registerkarte "Anmelden".'
  String get sign_up_text =>
      'Erstellen Sie ein Konto, um fortzufahren. Wenn Sie bereits ein Konto haben, können Sie sich einfach anmelden. Wechseln Sie einfach zur Registerkarte "Anmelden".';

  late final TranslationsAuthValidatorsDe validators =
      TranslationsAuthValidatorsDe.internal(_root);
}

// Path: csv_import
class TranslationsCsvImportDe {
  TranslationsCsvImportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'CSV Import'
  String get title => 'CSV Import';

  /// de: 'Wähle aus, was du importieren möchtest:'
  String get select_type => 'Wähle aus, was du importieren möchtest:';

  /// de: 'Zurück'
  String get back => 'Zurück';

  /// de: 'CSV-Datei auswählen'
  String get select_file => 'CSV-Datei auswählen';

  /// de: 'Abbrechen'
  String get cancel => 'Abbrechen';

  /// de: 'Neuer Import'
  String get new_import => 'Neuer Import';

  /// de: 'Erneut versuchen'
  String get retry => 'Erneut versuchen';

  /// de: 'Lese "{{fileName}}"...'
  String reading({required Object FileName}) => 'Lese "${FileName}"...';

  /// de: 'Importiere {{itemName}}...'
  String importing({required Object ItemName}) => 'Importiere ${ItemName}...';

  /// de: '{{current}} von {{total}}'
  String progress({required Object Current, required Object Total}) =>
      '${Current} von ${Total}';

  /// de: 'Import abgeschlossen'
  String get completed => 'Import abgeschlossen';

  late final TranslationsCsvImportBirdsDe birds =
      TranslationsCsvImportBirdsDe.internal(_root);
  late final TranslationsCsvImportContactsDe contacts =
      TranslationsCsvImportContactsDe.internal(_root);
  late final TranslationsCsvImportColumnsDe columns =
      TranslationsCsvImportColumnsDe.internal(_root);
  late final TranslationsCsvImportPreviewDe preview =
      TranslationsCsvImportPreviewDe.internal(_root);
  late final TranslationsCsvImportTableDe table =
      TranslationsCsvImportTableDe.internal(_root);
  late final TranslationsCsvImportStatusDe status =
      TranslationsCsvImportStatusDe.internal(_root);
  late final TranslationsCsvImportSummaryDe summary =
      TranslationsCsvImportSummaryDe.internal(_root);
  late final TranslationsCsvImportErrorsDe errors =
      TranslationsCsvImportErrorsDe.internal(_root);
}

// Path: menu
class TranslationsMenuDe {
  TranslationsMenuDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsMenuSectionsDe sections =
      TranslationsMenuSectionsDe.internal(_root);
  late final TranslationsMenuBirdsDe birds =
      TranslationsMenuBirdsDe.internal(_root);
  late final TranslationsMenuContactsDe contacts =
      TranslationsMenuContactsDe.internal(_root);
  late final TranslationsMenuBreedingsDe breedings =
      TranslationsMenuBreedingsDe.internal(_root);
  late final TranslationsMenuResourcesDe resources =
      TranslationsMenuResourcesDe.internal(_root);
  late final TranslationsMenuFinancesDe finances =
      TranslationsMenuFinancesDe.internal(_root);
  late final TranslationsMenuCsvImportDe csv_import =
      TranslationsMenuCsvImportDe.internal(_root);
  late final TranslationsMenuAccountDe account =
      TranslationsMenuAccountDe.internal(_root);
  late final TranslationsMenuSpeciesDe species =
      TranslationsMenuSpeciesDe.internal(_root);
  late final TranslationsMenuCagesDe cages =
      TranslationsMenuCagesDe.internal(_root);
  late final TranslationsMenuColorsDe colors =
      TranslationsMenuColorsDe.internal(_root);
  late final TranslationsMenuFinanceCategoriesDe finance_categories =
      TranslationsMenuFinanceCategoriesDe.internal(_root);

  /// de: 'Vogel hinzufügen'
  String get add_bird => 'Vogel hinzufügen';

  late final TranslationsMenuHomeDe home =
      TranslationsMenuHomeDe.internal(_root);
  late final TranslationsMenuDashboardDe dashboard =
      TranslationsMenuDashboardDe.internal(_root);
  late final TranslationsMenuMoreDe more =
      TranslationsMenuMoreDe.internal(_root);
  late final TranslationsMenuDetailPaneDe detail_pane =
      TranslationsMenuDetailPaneDe.internal(_root);
  late final TranslationsMenuPassportImportDe passport_import =
      TranslationsMenuPassportImportDe.internal(_root);
  late final TranslationsMenuTrashDe trash =
      TranslationsMenuTrashDe.internal(_root);
  late final TranslationsMenuRailDe rail =
      TranslationsMenuRailDe.internal(_root);
}

// Path: error
class TranslationsErrorDe {
  TranslationsErrorDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Entschuldigung, es ist ein Fehler aufgetreten'
  String get message => 'Entschuldigung, es ist ein Fehler aufgetreten';
}

// Path: dialog
class TranslationsDialogDe {
  TranslationsDialogDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsDialogDiscardChangesDe discard_changes =
      TranslationsDialogDiscardChangesDe.internal(_root);
  late final TranslationsDialogDeleteEntryDe delete_entry =
      TranslationsDialogDeleteEntryDe.internal(_root);
}

// Path: pop_up_menu
class TranslationsPopUpMenuDe {
  TranslationsPopUpMenuDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Öffnen'
  String get open => 'Öffnen';

  /// de: 'Bearbeiten'
  String get edit => 'Bearbeiten';

  /// de: 'Anzeigen'
  String get show => 'Anzeigen';

  /// de: 'Stammbaum'
  String get pedigree => 'Stammbaum';

  /// de: 'Dokumente'
  String get documents => 'Dokumente';

  /// de: 'Ringnummer setzen'
  String get set_ringnumber => 'Ringnummer setzen';

  /// de: 'Farbe setzen'
  String get set_color => 'Farbe setzen';

  /// de: 'In Bestand aufnehmen'
  String get add_to_stock => 'In Bestand aufnehmen';

  /// de: 'Duplizieren'
  String get duplicate => 'Duplizieren';

  /// de: 'Löschen'
  String get delete => 'Löschen';

  /// de: 'Übergeben'
  String get hand_over => 'Übergeben';
}

// Path: export
class TranslationsExportDe {
  TranslationsExportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Exportieren'
  String get title => 'Exportieren';

  /// de: 'Exportieren'
  String get action => 'Exportieren';

  /// de: 'Exportiert wird genau die aktuell angezeigte Liste.'
  String get scope_hint =>
      'Exportiert wird genau die aktuell angezeigte Liste.';

  /// de: 'Dateiname'
  String get file_name_label => 'Dateiname';

  /// de: 'Es gibt nichts zu exportieren.'
  String get empty => 'Es gibt nichts zu exportieren.';

  late final TranslationsExportEventsDe events =
      TranslationsExportEventsDe.internal(_root);

  /// de: '1 Eintrag'
  String get row_count_one => '1 Eintrag';

  /// de: '{{count}} Einträge'
  String row_count_other({required Object Count}) => '${Count} Einträge';

  late final TranslationsExportFormatDe format =
      TranslationsExportFormatDe.internal(_root);
  late final TranslationsExportPresetDe preset =
      TranslationsExportPresetDe.internal(_root);
  late final TranslationsExportPdfDe pdf =
      TranslationsExportPdfDe.internal(_root);
  late final TranslationsExportHeaderDe header =
      TranslationsExportHeaderDe.internal(_root);

  /// de: 'Briefkopf'
  String get profile_label => 'Briefkopf';

  late final TranslationsExportSummaryDe summary =
      TranslationsExportSummaryDe.internal(_root);
  late final TranslationsExportListsDe lists =
      TranslationsExportListsDe.internal(_root);
  late final TranslationsExportFileNamesDe file_names =
      TranslationsExportFileNamesDe.internal(_root);
  late final TranslationsExportPresetsDe presets =
      TranslationsExportPresetsDe.internal(_root);
  late final TranslationsExportColumnsDe columns =
      TranslationsExportColumnsDe.internal(_root);
}

// Path: documents
class TranslationsDocumentsDe {
  TranslationsDocumentsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Dokument erstellen'
  String get title => 'Dokument erstellen';

  /// de: 'Erstellen'
  String get action => 'Erstellen';

  late final TranslationsDocumentsCageCardsDe cage_cards =
      TranslationsDocumentsCageCardsDe.internal(_root);

  /// de: 'Dokument'
  String get type_label => 'Dokument';

  late final TranslationsDocumentsTypesDe types =
      TranslationsDocumentsTypesDe.internal(_root);
  late final TranslationsDocumentsProfileDe profile =
      TranslationsDocumentsProfileDe.internal(_root);
  late final TranslationsDocumentsPedigreeDe pedigree =
      TranslationsDocumentsPedigreeDe.internal(_root);
  late final TranslationsDocumentsReceiptDe receipt =
      TranslationsDocumentsReceiptDe.internal(_root);
}

// Path: snackbars
class TranslationsSnackbarsDe {
  TranslationsSnackbarsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Anmeldung fehlgeschlagen, bitte überprüfen Sie Ihre Anmeldedaten und Ihre Internetverbindung.'
  String get sign_in_failed =>
      'Anmeldung fehlgeschlagen, bitte überprüfen Sie Ihre Anmeldedaten und Ihre Internetverbindung.';

  /// de: 'Registrierung fehlgeschlagen, bitte überprüfen Sie Ihre Eingaben und Ihre Internetverbindung.'
  String get sign_up_failed =>
      'Registrierung fehlgeschlagen, bitte überprüfen Sie Ihre Eingaben und Ihre Internetverbindung.';

  /// de: 'Registrierung erfolgreich, Sie werden automatisch angemeldet.'
  String get sign_up_success =>
      'Registrierung erfolgreich, Sie werden automatisch angemeldet.';
}

// Path: home
class TranslationsHomeDe {
  TranslationsHomeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Hallo, {{name}}'
  String greeting({required Object Name}) => 'Hallo, ${Name}';

  /// de: 'Hallo'
  String get greeting_anonymous => 'Hallo';

  late final TranslationsHomeTasksDe tasks =
      TranslationsHomeTasksDe.internal(_root);
  late final TranslationsHomeStatsDe stats =
      TranslationsHomeStatsDe.internal(_root);
  late final TranslationsHomeActionsDe actions =
      TranslationsHomeActionsDe.internal(_root);
  late final TranslationsHomeHatchesDe hatches =
      TranslationsHomeHatchesDe.internal(_root);
  late final TranslationsHomeBroodsDe broods =
      TranslationsHomeBroodsDe.internal(_root);
  late final TranslationsHomeEmptyDe empty =
      TranslationsHomeEmptyDe.internal(_root);
  late final TranslationsHomeHeroDe hero =
      TranslationsHomeHeroDe.internal(_root);
}

// Path: calendar
class TranslationsCalendarDe {
  TranslationsCalendarDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchtkalender'
  String get title => 'Zuchtkalender';

  /// de: 'Schlupf erwartet'
  String get hatch => 'Schlupf erwartet';

  /// de: 'Ausfliegen erwartet'
  String get fledge => 'Ausfliegen erwartet';

  /// de: 'Heute'
  String get today => 'Heute';

  /// de: 'Morgen'
  String get tomorrow => 'Morgen';

  /// de: 'Überfällig'
  String get overdue => 'Überfällig';

  /// de: 'Status setzen'
  String get set_status => 'Status setzen';

  /// de: 'Alle Termine'
  String get show_all => 'Alle Termine';

  /// de: 'An diesem Tag steht nichts an.'
  String get day_empty => 'An diesem Tag steht nichts an.';

  late final TranslationsCalendarEmptyDe empty =
      TranslationsCalendarEmptyDe.internal(_root);
}

// Path: reminders
class TranslationsRemindersDe {
  TranslationsRemindersDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchterinnerungen'
  String get channel_name => 'Zuchterinnerungen';

  /// de: 'Tägliche Hinweise zu Schieren, Schlupf, Beringen und Ausfliegen'
  String get channel_description =>
      'Tägliche Hinweise zu Schieren, Schlupf, Beringen und Ausfliegen';

  /// de: '(one) {Heute steht {{count}} Aufgabe am Nest an} (other) {Heute stehen {{count}} Aufgaben am Nest an}'
  String title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'Heute steht ${Count} Aufgabe am Nest an',
        other: 'Heute stehen ${Count} Aufgaben am Nest an',
      );

  /// de: '{{task}}: {{pair}} · {{eggs}}'
  String line(
          {required Object Task, required Object Pair, required Object Eggs}) =>
      '${Task}: ${Pair} · ${Eggs}';

  /// de: '{{name}}:'
  String bestand_header({required Object Name}) => '${Name}:';

  /// de: '(one) {Ei {{numbers}}} (other) {Eier {{numbers}}}'
  String eggs({required num count, required Object Numbers}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'Ei ${Numbers}',
        other: 'Eier ${Numbers}',
      );

  late final TranslationsRemindersKindDe kind =
      TranslationsRemindersKindDe.internal(_root);
  late final TranslationsRemindersSettingsDe settings =
      TranslationsRemindersSettingsDe.internal(_root);
}

// Path: stats
class TranslationsStatsDe {
  TranslationsStatsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchtstatistik'
  String get title => 'Zuchtstatistik';

  /// de: 'Zuchtstatistik öffnen'
  String get open => 'Zuchtstatistik öffnen';

  late final TranslationsStatsKpiDe kpi =
      TranslationsStatsKpiDe.internal(_root);
  late final TranslationsStatsRateDe rate =
      TranslationsStatsRateDe.internal(_root);

  /// de: 'Paare'
  String get pairs => 'Paare';

  /// de: 'Saisons'
  String get seasons => 'Saisons';

  /// de: '{{value}} Junge pro Gelege'
  String per_clutch({required Object Value}) => '${Value} Junge pro Gelege';

  /// de: '(one) {{{count}} Gelege} (other) {{{count}} Gelege}'
  String clutches({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Gelege',
        other: '${Count} Gelege',
      );

  /// de: '(one) {{{count}} Ei} (other) {{{count}} Eier}'
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Ei',
        other: '${Count} Eier',
      );

  /// de: '(one) {{{count}} ausgeflogen} (other) {{{count}} ausgeflogen}'
  String fledged({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} ausgeflogen',
        other: '${Count} ausgeflogen',
      );

  /// de: 'Quoten zählen nur Eier, deren Ausgang feststeht. Eier, die noch bebrütet werden, und Küken im Nest zählen erst mit, wenn klar ist, wie es ausgeht. Ein geschlüpftes Ei gilt als befruchtet, ein in den Bestand übernommenes Küken als ausgeflogen, auch ohne eingetragenes Datum.'
  String get explainer =>
      'Quoten zählen nur Eier, deren Ausgang feststeht. Eier, die noch bebrütet werden, und Küken im Nest zählen erst mit, wenn klar ist, wie es ausgeht. Ein geschlüpftes Ei gilt als befruchtet, ein in den Bestand übernommenes Küken als ausgeflogen, auch ohne eingetragenes Datum.';

  late final TranslationsStatsEmptyDe empty =
      TranslationsStatsEmptyDe.internal(_root);
}

// Path: dashboard
class TranslationsDashboardDe {
  TranslationsDashboardDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Auswertung'
  String get title => 'Auswertung';

  /// de: 'Auswertung über die Jahre öffnen'
  String get open => 'Auswertung über die Jahre öffnen';

  /// de: 'Bruterfolg'
  String get breeding => 'Bruterfolg';

  /// de: 'Ausgeflogene Junge pro Jahr'
  String get breeding_chart => 'Ausgeflogene Junge pro Jahr';

  /// de: 'Bestandsentwicklung'
  String get stock => 'Bestandsentwicklung';

  /// de: 'Bestand am Jahresende'
  String get stock_chart => 'Bestand am Jahresende';

  /// de: 'Bestand am 31. Dezember; im laufenden Jahr der heutige Stand. Gekaufte Vögel zählen ab dem Kaufdatum, eigene ab dem Schlupf.'
  String get stock_note =>
      'Bestand am 31. Dezember; im laufenden Jahr der heutige Stand. Gekaufte Vögel zählen ab dem Kaufdatum, eigene ab dem Schlupf.';

  /// de: 'Finanzen'
  String get money => 'Finanzen';

  /// de: 'Saldo pro Jahr'
  String get money_chart => 'Saldo pro Jahr';

  /// de: 'Diagramm: die letzten {{count}} Jahre'
  String chart_years({required Object Count}) =>
      'Diagramm: die letzten ${Count} Jahre';

  /// de: 'In diesen Jahren nichts erfasst.'
  String get no_rows => 'In diesen Jahren nichts erfasst.';

  late final TranslationsDashboardColumnDe column =
      TranslationsDashboardColumnDe.internal(_root);
  late final TranslationsDashboardEmptyDe empty =
      TranslationsDashboardEmptyDe.internal(_root);
}

// Path: health
class TranslationsHealthDe {
  TranslationsHealthDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gesundheit'
  String get title => 'Gesundheit';

  /// de: 'Eintrag hinzufügen'
  String get add => 'Eintrag hinzufügen';

  /// de: 'Neuer Eintrag'
  String get new_entry => 'Neuer Eintrag';

  /// de: 'Eintrag bearbeiten'
  String get edit_entry => 'Eintrag bearbeiten';

  /// de: 'Eintrag löschen'
  String get delete_title => 'Eintrag löschen';

  /// de: 'Alle'
  String get all => 'Alle';

  /// de: 'Behandlung läuft'
  String get active_course => 'Behandlung läuft';

  /// de: 'Gewichtsverlauf'
  String get chart_title => 'Gewichtsverlauf';

  /// de: 'Gewichtsverlauf aus {{count}} Wägungen, von {{from}} auf {{to}}'
  String chart_semantics(
          {required Object Count, required Object From, required Object To}) =>
      'Gewichtsverlauf aus ${Count} Wägungen, von ${From} auf ${To}';

  /// de: '{{value}} g'
  String grams({required Object Value}) => '${Value} g';

  /// de: '{{value}} g seit der letzten Wägung'
  String change({required Object Value}) =>
      '${Value} g seit der letzten Wägung';

  /// de: 'bis {{date}}'
  String until({required Object Date}) => 'bis ${Date}';

  /// de: 'g'
  String get unit_grams => 'g';

  /// de: '(one) {{{count}} Eintrag} (other) {{{count}} Einträge}'
  String entries({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Eintrag',
        other: '${Count} Einträge',
      );

  late final TranslationsHealthKindDe kind =
      TranslationsHealthKindDe.internal(_root);
  late final TranslationsHealthFieldDe field =
      TranslationsHealthFieldDe.internal(_root);
  late final TranslationsHealthCardDe card =
      TranslationsHealthCardDe.internal(_root);
  late final TranslationsHealthEmptyDe empty =
      TranslationsHealthEmptyDe.internal(_root);

  /// de: 'Todesursache'
  String get death_cause => 'Todesursache';

  /// de: 'z. B. Legenot, Infektion, unbekannt'
  String get death_cause_hint => 'z. B. Legenot, Infektion, unbekannt';
}

// Path: passport
class TranslationsPassportDe {
  TranslationsPassportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsPassportSheetDe sheet =
      TranslationsPassportSheetDe.internal(_root);
  late final TranslationsPassportExportDe export =
      TranslationsPassportExportDe.internal(_root);
  late final TranslationsPassportImportDe import =
      TranslationsPassportImportDe.internal(_root);
}

// Path: trash
class TranslationsTrashDe {
  TranslationsTrashDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Papierkorb'
  String get title => 'Papierkorb';

  /// de: 'Gelöschte Vögel, Paare, Bruten und Kontakte bleiben 30 Tage hier. Wiederherstellen holt auch zurück, was mit ihnen gelöscht wurde.'
  String get hint =>
      'Gelöschte Vögel, Paare, Bruten und Kontakte bleiben 30 Tage hier. Wiederherstellen holt auch zurück, was mit ihnen gelöscht wurde.';

  /// de: 'Der Papierkorb ist leer'
  String get empty_title => 'Der Papierkorb ist leer';

  /// de: 'Was du löschst, landet zuerst hier und lässt sich 30 Tage lang wiederherstellen.'
  String get empty_message =>
      'Was du löschst, landet zuerst hier und lässt sich 30 Tage lang wiederherstellen.';

  /// de: 'Ohne Namen'
  String get unnamed => 'Ohne Namen';

  /// de: 'Wiederherstellen'
  String get restore => 'Wiederherstellen';

  /// de: 'Wiederhergestellt'
  String get restored => 'Wiederhergestellt';

  /// de: 'Endgültig löschen'
  String get purge => 'Endgültig löschen';

  /// de: 'Endgültig löschen?'
  String get purge_title => 'Endgültig löschen?';

  /// de: 'Der Eintrag und alles, was mit ihm gelöscht wurde, wird endgültig entfernt. Das lässt sich nicht rückgängig machen.'
  String get purge_message =>
      'Der Eintrag und alles, was mit ihm gelöscht wurde, wird endgültig entfernt. Das lässt sich nicht rückgängig machen.';

  /// de: '(one) {1 zugehöriger Eintrag} (other) {{{count}} zugehörige Einträge}'
  String dependents({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '1 zugehöriger Eintrag',
        other: '${Count} zugehörige Einträge',
      );

  /// de: '(one) {noch 1 Tag} (other) {noch {{count}} Tage}'
  String days_left({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'noch 1 Tag',
        other: 'noch ${Count} Tage',
      );

  late final TranslationsTrashKindsDe kinds =
      TranslationsTrashKindsDe.internal(_root);

  /// de: 'Der Eintrag kommt in den Papierkorb und lässt sich 30 Tage lang wiederherstellen.'
  String get delete_hint =>
      'Der Eintrag kommt in den Papierkorb und lässt sich 30 Tage lang wiederherstellen.';
}

// Path: transfer
class TranslationsTransferDe {
  TranslationsTransferDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsTransferShareDe share =
      TranslationsTransferShareDe.internal(_root);
  late final TranslationsTransferListDe list =
      TranslationsTransferListDe.internal(_root);
  late final TranslationsTransferAcceptDe accept =
      TranslationsTransferAcceptDe.internal(_root);
  late final TranslationsTransferEventsDe events =
      TranslationsTransferEventsDe.internal(_root);
  late final TranslationsTransferErrorsDe errors =
      TranslationsTransferErrorsDe.internal(_root);
  late final TranslationsTransferScanDe scan =
      TranslationsTransferScanDe.internal(_root);
  late final TranslationsTransferLinkDe link =
      TranslationsTransferLinkDe.internal(_root);
}

// Path: web_update
class TranslationsWebUpdateDe {
  TranslationsWebUpdateDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Eine neue Version ist verfügbar.'
  String get available => 'Eine neue Version ist verfügbar.';

  /// de: 'Neu laden'
  String get reload => 'Neu laden';
}

// Path: web_tabs
class TranslationsWebTabsDe {
  TranslationsWebTabsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'BirdBreeder ist schon geöffnet'
  String get in_use_title => 'BirdBreeder ist schon geöffnet';

  /// de: 'Die App läuft bereits in einem anderen Tab oder Fenster. Damit sich Änderungen nicht überschneiden, ist sie immer nur in einem Tab aktiv.'
  String get in_use_body =>
      'Die App läuft bereits in einem anderen Tab oder Fenster. Damit sich Änderungen nicht überschneiden, ist sie immer nur in einem Tab aktiv.';

  /// de: 'In einem anderen Tab geöffnet'
  String get yielded_title => 'In einem anderen Tab geöffnet';

  /// de: 'BirdBreeder wird jetzt in einem anderen Tab verwendet. Hier ist die App pausiert.'
  String get yielded_body =>
      'BirdBreeder wird jetzt in einem anderen Tab verwendet. Hier ist die App pausiert.';

  /// de: 'Hier verwenden'
  String get use_here => 'Hier verwenden';
}

// Path: bestands
class TranslationsBestandsDe {
  TranslationsBestandsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gemeinsame Bestände'
  String get title => 'Gemeinsame Bestände';

  /// de: 'Teile deinen Bestand mit Familie oder Zuchtfreunden. Jeder Bestand hat seine eigenen Daten; du wechselst zwischen ihnen, dein eigener bleibt unverändert.'
  String get intro =>
      'Teile deinen Bestand mit Familie oder Zuchtfreunden. Jeder Bestand hat seine eigenen Daten; du wechselst zwischen ihnen, dein eigener bleibt unverändert.';

  /// de: 'Mein Bestand'
  String get own => 'Mein Bestand';

  /// de: 'Bestand von {{name}}'
  String of_owner({required Object Name}) => 'Bestand von ${Name}';

  /// de: 'Unbekannt'
  String get someone => 'Unbekannt';

  /// de: 'angezeigt'
  String get shown => 'angezeigt';

  /// de: 'Öffnen'
  String get open => 'Öffnen';

  /// de: 'Mit Code beitreten'
  String get join => 'Mit Code beitreten';

  /// de: 'Gib den Einladungscode ein, den du vom Inhaber bekommen hast.'
  String get join_body =>
      'Gib den Einladungscode ein, den du vom Inhaber bekommen hast.';

  /// de: 'Beitreten'
  String get join_action => 'Beitreten';

  /// de: 'Einladungscode'
  String get code_label => 'Einladungscode';

  /// de: 'Verlassen'
  String get leave => 'Verlassen';

  /// de: 'Bestand verlassen?'
  String get leave_title => 'Bestand verlassen?';

  /// de: 'Die Daten dieses Bestands werden von diesem Gerät entfernt. Der Inhaber behält sie und kann dich wieder einladen.'
  String get leave_body =>
      'Die Daten dieses Bestands werden von diesem Gerät entfernt. Der Inhaber behält sie und kann dich wieder einladen.';

  /// de: 'Du hast den Bestand verlassen.'
  String get left => 'Du hast den Bestand verlassen.';

  /// de: 'Mitglieder meines Bestands'
  String get members_title => 'Mitglieder meines Bestands';

  /// de: 'Schalte zuerst die Synchronisierung ein, damit dein Bestand auf dem Server liegt. Dann kannst du andere einladen.'
  String get sync_first =>
      'Schalte zuerst die Synchronisierung ein, damit dein Bestand auf dem Server liegt. Dann kannst du andere einladen.';

  /// de: 'Wechsle zu deinem eigenen Bestand und schalte dort die Synchronisierung ein. Dann kannst du andere einladen.'
  String get sync_first_shared =>
      'Wechsle zu deinem eigenen Bestand und schalte dort die Synchronisierung ein. Dann kannst du andere einladen.';

  /// de: 'Inhaber'
  String get role_owner => 'Inhaber';

  /// de: 'Mitglied'
  String get role_member => 'Mitglied';

  /// de: 'du'
  String get you => 'du';

  /// de: 'Entfernen'
  String get remove => 'Entfernen';

  /// de: '{{name}} entfernen?'
  String remove_title({required Object Name}) => '${Name} entfernen?';

  /// de: 'Das Mitglied sieht deinen Bestand danach nicht mehr. Du kannst es später wieder einladen.'
  String get remove_body =>
      'Das Mitglied sieht deinen Bestand danach nicht mehr. Du kannst es später wieder einladen.';

  /// de: 'Mitglied entfernt.'
  String get removed => 'Mitglied entfernt.';

  /// de: 'Einladungscode erstellen'
  String get invite => 'Einladungscode erstellen';

  /// de: 'Gib diesen Code an die Person weiter, die mitarbeiten soll. Er gilt bis {{date}} und nur einmal.'
  String invite_hint({required Object Date}) =>
      'Gib diesen Code an die Person weiter, die mitarbeiten soll. Er gilt bis ${Date} und nur einmal.';

  /// de: 'Kopieren'
  String get copy => 'Kopieren';

  /// de: 'Code kopiert.'
  String get copied => 'Code kopiert.';

  /// de: 'Zurückziehen'
  String get revoke => 'Zurückziehen';

  late final TranslationsBestandsErrorsDe errors =
      TranslationsBestandsErrorsDe.internal(_root);

  /// de: '(one) {1 Mitglied} (other) {{{count}} Mitglieder}'
  String members_count({required num n, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 Mitglied',
        other: '${Count} Mitglieder',
      );
}

// Path: gate
class TranslationsGateDe {
  TranslationsGateDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Deine Zucht, auf allen Geräten'
  String get title => 'Deine Zucht, auf allen Geräten';

  /// de: 'Mit einem kostenlosen Konto sind deine Daten gesichert und auf Handy, Tablet und im Browser gleich. Nach der Anmeldung arbeitest du auch ohne Internet weiter.'
  String get subtitle =>
      'Mit einem kostenlosen Konto sind deine Daten gesichert und auf Handy, Tablet und im Browser gleich. Nach der Anmeldung arbeitest du auch ohne Internet weiter.';

  /// de: 'Kostenloses Konto erstellen'
  String get register => 'Kostenloses Konto erstellen';

  /// de: 'Ich habe schon ein Konto'
  String get sign_in => 'Ich habe schon ein Konto';

  /// de: 'Erst mal umsehen (Demo)'
  String get demo => 'Erst mal umsehen (Demo)';

  /// de: 'Demo-Züchter'
  String get demo_breeder => 'Demo-Züchter';

  /// de: 'Demo mit Beispieldaten. Deine Eingaben bleiben nicht erhalten.'
  String get demo_banner =>
      'Demo mit Beispieldaten. Deine Eingaben bleiben nicht erhalten.';

  /// de: 'Demo beenden'
  String get demo_leave => 'Demo beenden';

  /// de: 'Du hast ein Backup? Melde dich an und spiele es danach ein.'
  String get backup_hint =>
      'Du hast ein Backup? Melde dich an und spiele es danach ein.';

  /// de: 'Bestand verbinden'
  String get linking_title => 'Bestand verbinden';

  /// de: 'Später'
  String get later => 'Später';

  /// de: 'Daten eines anderen Kontos'
  String get foreign_title => 'Daten eines anderen Kontos';

  /// de: 'Auf diesem Gerät liegt der Bestand eines anderen Kontos. Melde dich mit dem anderen Konto an, um damit weiterzuarbeiten. Oder entferne die Daten von diesem Gerät und fahre mit dem jetzigen Konto fort. Noch nicht synchronisierte Änderungen gehen dabei verloren.'
  String get foreign_body =>
      'Auf diesem Gerät liegt der Bestand eines anderen Kontos. Melde dich mit dem anderen Konto an, um damit weiterzuarbeiten. Oder entferne die Daten von diesem Gerät und fahre mit dem jetzigen Konto fort. Noch nicht synchronisierte Änderungen gehen dabei verloren.';

  /// de: 'Mit anderem Konto anmelden'
  String get foreign_sign_out => 'Mit anderem Konto anmelden';

  /// de: 'Daten entfernen und fortfahren'
  String get foreign_remove => 'Daten entfernen und fortfahren';

  /// de: '(one) {Birdbreeder braucht jetzt ein kostenloses Konto. Ohne Konto kannst du noch 1 Tag weiterarbeiten.} (other) {Birdbreeder braucht jetzt ein kostenloses Konto. Ohne Konto kannst du noch {{count}} Tage weiterarbeiten.}'
  String grace_banner({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one:
            'Birdbreeder braucht jetzt ein kostenloses Konto. Ohne Konto kannst du noch 1 Tag weiterarbeiten.',
        other:
            'Birdbreeder braucht jetzt ein kostenloses Konto. Ohne Konto kannst du noch ${Count} Tage weiterarbeiten.',
      );

  /// de: 'Konto erstellen'
  String get grace_register => 'Konto erstellen';

  /// de: 'Ohne Konto kannst du deine Daten nur noch ansehen und exportieren.'
  String get locked_banner =>
      'Ohne Konto kannst du deine Daten nur noch ansehen und exportieren.';

  /// de: 'Nicht gespeichert. Erstelle ein kostenloses Konto, um weiterzuarbeiten.'
  String get locked_refused =>
      'Nicht gespeichert. Erstelle ein kostenloses Konto, um weiterzuarbeiten.';
}

// Path: foreign_birds
class TranslationsForeignBirdsDe {
  TranslationsForeignBirdsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Als verkauft übernehmen'
  String get title => 'Als verkauft übernehmen';

  /// de: 'Diese Vögel gehören einem anderen Kontakt. Hast du sie verkauft, trägt die App den bisherigen Besitzer als Käufer ein. Sie zählen dann nicht mehr zu deinem Bestand und stehen in keiner Voliere mehr. Stammbäume ändern sich nicht.'
  String get intro =>
      'Diese Vögel gehören einem anderen Kontakt. Hast du sie verkauft, trägt die App den bisherigen Besitzer als Käufer ein. Sie zählen dann nicht mehr zu deinem Bestand und stehen in keiner Voliere mehr. Stammbäume ändern sich nicht.';

  /// de: 'Von dir gezüchtet'
  String get bred_title => 'Von dir gezüchtet';

  /// de: 'Vermutlich verkauft, deshalb schon ausgewählt'
  String get bred_hint => 'Vermutlich verkauft, deshalb schon ausgewählt';

  /// de: 'Anderer oder unbekannter Züchter'
  String get others_title => 'Anderer oder unbekannter Züchter';

  /// de: 'Das können auch fremde Ahnen oder Leihvögel sein. Wähle nur, was du verkauft hast.'
  String get others_hint =>
      'Das können auch fremde Ahnen oder Leihvögel sein. Wähle nur, was du verkauft hast.';

  /// de: 'Käufer: {{name}}'
  String buyer({required Object Name}) => 'Käufer: ${Name}';

  /// de: 'Vögel auswählen'
  String get choose => 'Vögel auswählen';

  /// de: '(one) {{{count}} Vogel übernehmen} (other) {{{count}} Vögel übernehmen}'
  String action({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Vogel übernehmen',
        other: '${Count} Vögel übernehmen',
      );

  /// de: '(one) {{{count}} Vogel als verkauft übernehmen?} (other) {{{count}} Vögel als verkauft übernehmen?}'
  String confirm_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Vogel als verkauft übernehmen?',
        other: '${Count} Vögel als verkauft übernehmen?',
      );

  /// de: 'Der bisherige Besitzer wird zum Käufer. Das Verkaufsdatum bleibt leer, du kannst es beim Vogel nachtragen.'
  String get confirm_body =>
      'Der bisherige Besitzer wird zum Käufer. Das Verkaufsdatum bleibt leer, du kannst es beim Vogel nachtragen.';

  /// de: 'Vorher legt die App ein Backup an.'
  String get backup_note => 'Vorher legt die App ein Backup an.';

  /// de: 'Übernehmen'
  String get confirm => 'Übernehmen';

  /// de: 'Das Backup ist fehlgeschlagen. Es wurde nichts geändert.'
  String get backup_failed =>
      'Das Backup ist fehlgeschlagen. Es wurde nichts geändert.';

  /// de: 'Kein Vogel gehört einem anderen Kontakt.'
  String get none => 'Kein Vogel gehört einem anderen Kontakt.';

  /// de: '(one) {{{count}} Vogel ist als verkauft eingetragen} (other) {{{count}} Vögel sind als verkauft eingetragen}'
  String done({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Vogel ist als verkauft eingetragen',
        other: '${Count} Vögel sind als verkauft eingetragen',
      );

  /// de: 'Den Verkauf siehst du beim Käufer unter „Kontakte“.'
  String get done_hint => 'Den Verkauf siehst du beim Käufer unter „Kontakte“.';

  /// de: 'Rückgängig machen'
  String get undo => 'Rückgängig machen';

  /// de: 'Fertig'
  String get finish => 'Fertig';

  /// de: '(one) {{{count}} Vogel gehört einem anderen Kontakt} (other) {{{count}} Vögel gehören einem anderen Kontakt}'
  String offer_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Vogel gehört einem anderen Kontakt',
        other: '${Count} Vögel gehören einem anderen Kontakt',
      );

  /// de: 'Verkauft? Dann trage den Verkauf nach.'
  String get offer_body => 'Verkauft? Dann trage den Verkauf nach.';

  /// de: 'Unter „Konto“ findest du das später wieder.'
  String get offer_hide_hint => 'Unter „Konto“ findest du das später wieder.';

  /// de: 'Ansehen'
  String get offer_action => 'Ansehen';

  /// de: 'Ausblenden'
  String get offer_hide => 'Ausblenden';
}

// Path: demo_data
class TranslationsDemoDataDe {
  TranslationsDemoDataDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Deutschland'
  String get country => 'Deutschland';

  /// de: 'Zoohandlung'
  String get pet_shop => 'Zoohandlung';

  late final TranslationsDemoDataSpeciesDe species =
      TranslationsDemoDataSpeciesDe.internal(_root);
  late final TranslationsDemoDataColorsDe colors =
      TranslationsDemoDataColorsDe.internal(_root);
  late final TranslationsDemoDataCagesDe cages =
      TranslationsDemoDataCagesDe.internal(_root);
  late final TranslationsDemoDataRoomsDe rooms =
      TranslationsDemoDataRoomsDe.internal(_root);
  late final TranslationsDemoDataDeathDe death =
      TranslationsDemoDataDeathDe.internal(_root);
  late final TranslationsDemoDataCategoriesDe categories =
      TranslationsDemoDataCategoriesDe.internal(_root);
  late final TranslationsDemoDataBookingsDe bookings =
      TranslationsDemoDataBookingsDe.internal(_root);
  late final TranslationsDemoDataHealthDe health =
      TranslationsDemoDataHealthDe.internal(_root);
}

// Path: finances.categories
class TranslationsFinancesCategoriesDe {
  TranslationsFinancesCategoriesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kategorien'
  String get title => 'Kategorien';

  /// de: 'Kategorie'
  String get category => 'Kategorie';

  /// de: 'Kategorie hinzufügen'
  String get add => 'Kategorie hinzufügen';

  /// de: 'Kategorie bearbeiten'
  String get edit => 'Kategorie bearbeiten';

  /// de: 'Kategorie auswählen'
  String get select => 'Kategorie auswählen';

  /// de: 'Kategorie löschen?'
  String get delete => 'Kategorie löschen?';

  /// de: 'Name der Kategorie'
  String get name => 'Name der Kategorie';

  /// de: 'Farbe der Kategorie'
  String get color => 'Farbe der Kategorie';

  /// de: 'Beschreibung'
  String get description => 'Beschreibung';

  /// de: 'Kategorien'
  String get list_title => 'Kategorien';

  /// de: 'Bezeichnung'
  String get designation => 'Bezeichnung';

  /// de: 'Buchungen'
  String get bookings => 'Buchungen';

  late final TranslationsFinancesCategoriesFiltersDe filters =
      TranslationsFinancesCategoriesFiltersDe.internal(_root);
  late final TranslationsFinancesCategoriesGroupsDe groups =
      TranslationsFinancesCategoriesGroupsDe.internal(_root);
  late final TranslationsFinancesCategoriesKindSingularDe kind_singular =
      TranslationsFinancesCategoriesKindSingularDe.internal(_root);
  late final TranslationsFinancesCategoriesPillDe pill =
      TranslationsFinancesCategoriesPillDe.internal(_root);

  /// de: 'Keine Kategorien'
  String get empty => 'Keine Kategorien';

  /// de: 'Typ kann nach Anlegen nicht mehr geändert werden — {{usage}} Buchungen verknüpft.'
  String type_lock_hint({required Object Usage}) =>
      'Typ kann nach Anlegen nicht mehr geändert werden — ${Usage} Buchungen verknüpft.';

  /// de: 'Wählt Berechnungs-Vorzeichen für Buchungen.'
  String get type_lock_default => 'Wählt Berechnungs-Vorzeichen für Buchungen.';

  /// de: 'Finanzkategorie'
  String get detail_title => 'Finanzkategorie';

  late final TranslationsFinancesCategoriesDetailDe detail =
      TranslationsFinancesCategoriesDetailDe.internal(_root);
  late final TranslationsFinancesCategoriesMonthsShortDe months_short =
      TranslationsFinancesCategoriesMonthsShortDe.internal(_root);

  /// de: 'Neue Kategorie'
  String get add_new => 'Neue Kategorie';
}

// Path: finances.add
class TranslationsFinancesAddDe {
  TranslationsFinancesAddDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Eintrag hinzufügen'
  String get name => 'Eintrag hinzufügen';

  /// de: 'Betreff'
  String get title => 'Betreff';

  /// de: 'Datum'
  String get date => 'Datum';

  /// de: 'Kategorie auswählen'
  String get category => 'Kategorie auswählen';

  /// de: 'Betrag eingeben'
  String get amount => 'Betrag eingeben';

  /// de: 'Bitte einen gültigen Betrag eingeben'
  String get amount_invalid => 'Bitte einen gültigen Betrag eingeben';

  /// de: 'Ist „{{name}}“ eine Einnahme oder eine Ausgabe?'
  String new_category_kind({required Object Name}) =>
      'Ist „${Name}“ eine Einnahme oder eine Ausgabe?';

  /// de: 'Beschreibung'
  String get notes => 'Beschreibung';

  /// de: 'Relevanter Vogel'
  String get bird => 'Relevanter Vogel';
}

// Path: finances.kind
class TranslationsFinancesKindDe {
  TranslationsFinancesKindDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Art'
  String get name => 'Art';

  /// de: 'Einnahmen'
  String get income => 'Einnahmen';

  /// de: 'Ausgaben'
  String get expense => 'Ausgaben';
}

// Path: finances.summary
class TranslationsFinancesSummaryDe {
  TranslationsFinancesSummaryDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Saldo'
  String get net => 'Saldo';

  /// de: 'NETTO'
  String get net_label => 'NETTO';

  /// de: 'HEUTE'
  String get today => 'HEUTE';

  /// de: 'EINNAHMEN'
  String get income_label => 'EINNAHMEN';

  /// de: 'AUSGABEN'
  String get expense_label => 'AUSGABEN';
}

// Path: finances.view
class TranslationsFinancesViewDe {
  TranslationsFinancesViewDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Alle'
  String get all => 'Alle';

  /// de: 'Heute'
  String get today => 'Heute';

  /// de: 'Gestern'
  String get yesterday => 'Gestern';

  /// de: 'Suche Buchung …'
  String get search_hint => 'Suche Buchung …';

  /// de: 'Keine Buchungen im Zeitraum'
  String get empty => 'Keine Buchungen im Zeitraum';

  /// de: 'Nach Kategorie filtern'
  String get categories_filter_title => 'Nach Kategorie filtern';

  /// de: 'Alle Kategorien'
  String get all_categories => 'Alle Kategorien';

  /// de: 'Erfasse Einnahmen und Ausgaben – etwa Futter, Tierarzt oder Verkäufe.'
  String get empty_message =>
      'Erfasse Einnahmen und Ausgaben – etwa Futter, Tierarzt oder Verkäufe.';

  /// de: '{{count}} Buchungen anzeigen'
  String show_results({required Object Count}) => '${Count} Buchungen anzeigen';

  /// de: 'von {{total}} Buchungen'
  String filtered_of({required Object Total}) => 'von ${Total} Buchungen';

  /// de: 'Keine Buchung passt zum Filter.'
  String get empty_filtered => 'Keine Buchung passt zum Filter.';
}

// Path: finances.scope
class TranslationsFinancesScopeDe {
  TranslationsFinancesScopeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Monat'
  String get month => 'Monat';

  /// de: 'Jahr'
  String get year => 'Jahr';

  /// de: 'Alle'
  String get all => 'Alle';

  /// de: 'Zeitraum'
  String get custom => 'Zeitraum';

  /// de: 'DIESES JAHR'
  String get current_year => 'DIESES JAHR';

  /// de: 'Von'
  String get from_short => 'Von';

  /// de: 'Bis'
  String get to_short => 'Bis';

  /// de: 'Datum wählen'
  String get pick_date => 'Datum wählen';

  /// de: 'Vorheriger Zeitraum'
  String get previous => 'Vorheriger Zeitraum';

  /// de: 'Nächster Zeitraum'
  String get next => 'Nächster Zeitraum';
}

// Path: finances.filter
class TranslationsFinancesFilterDe {
  TranslationsFinancesFilterDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogel'
  String get bird => 'Vogel';

  /// de: 'Zeitraum'
  String get date_range => 'Zeitraum';

  /// de: 'Von'
  String get from => 'Von';

  /// de: 'Bis'
  String get to => 'Bis';

  /// de: 'Alle'
  String get all_years => 'Alle';
}

// Path: finances.sorting
class TranslationsFinancesSortingDe {
  TranslationsFinancesSortingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Datum (neu → alt)'
  String get date_desc => 'Datum (neu → alt)';

  /// de: 'Datum (alt → neu)'
  String get date_asc => 'Datum (alt → neu)';

  /// de: 'Betrag (hoch → niedrig)'
  String get amount_desc => 'Betrag (hoch → niedrig)';

  /// de: 'Betrag (niedrig → hoch)'
  String get amount_asc => 'Betrag (niedrig → hoch)';
}

// Path: finances.price_booking
class TranslationsFinancesPriceBookingDe {
  TranslationsFinancesPriceBookingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kauf als Ausgabe buchen?'
  String get book_expense => 'Kauf als Ausgabe buchen?';

  /// de: 'Verkauf als Einnahme buchen?'
  String get book_income => 'Verkauf als Einnahme buchen?';

  /// de: 'Für diesen Vogel schon gebucht:'
  String get already_booked => 'Für diesen Vogel schon gebucht:';

  /// de: 'Nicht mehr fragen'
  String get stop_asking => 'Nicht mehr fragen';

  /// de: 'Unter „Konto“ wieder einschaltbar.'
  String get stop_asking_hint => 'Unter „Konto“ wieder einschaltbar.';

  /// de: 'Nicht buchen'
  String get skip => 'Nicht buchen';

  /// de: 'Buchen'
  String get book => 'Buchen';

  /// de: 'Buchung anpassen?'
  String get adjust_title => 'Buchung anpassen?';

  /// de: '„{{title}}“ ist mit {{old}} gebucht. Der neue Preis ist {{new}}.'
  String adjust_body(
          {required Object Title, required Object Old, required Object New}) =>
      '„${Title}“ ist mit ${Old} gebucht. Der neue Preis ist ${New}.';

  /// de: 'So lassen'
  String get adjust_keep => 'So lassen';

  /// de: 'Anpassen'
  String get adjust => 'Anpassen';

  /// de: 'Buchung löschen?'
  String get delete_title => 'Buchung löschen?';

  /// de: 'Der Verkauf ist zurückgenommen. „{{title}}“ über {{amount}} steht noch in den Finanzen.'
  String delete_body({required Object Title, required Object Amount}) =>
      'Der Verkauf ist zurückgenommen. „${Title}“ über ${Amount} steht noch in den Finanzen.';

  /// de: 'Behalten'
  String get delete_keep => 'Behalten';

  /// de: 'Löschen'
  String get delete => 'Löschen';
}

// Path: account.switch_to_local_dialog
class TranslationsAccountSwitchToLocalDialogDe {
  TranslationsAccountSwitchToLocalDialogDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zu Lokal-Modus wechseln'
  String get title => 'Zu Lokal-Modus wechseln';

  /// de: 'Alle deine Daten werden vom Server in die lokale Datenbank kopiert. Danach wird die App im Lokal-Modus neu gestartet. Möchtest du fortfahren?'
  String get content =>
      'Alle deine Daten werden vom Server in die lokale Datenbank kopiert. Danach wird die App im Lokal-Modus neu gestartet.\n\nMöchtest du fortfahren?';

  /// de: 'Wechseln'
  String get confirm => 'Wechseln';
}

// Path: account.local_mode
class TranslationsAccountLocalModeDe {
  TranslationsAccountLocalModeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Lokal-Modus'
  String get title => 'Lokal-Modus';

  /// de: 'Alle Daten werden lokal auf diesem Gerät gespeichert.'
  String get description =>
      'Alle Daten werden lokal auf diesem Gerät gespeichert.';
}

// Path: account.appearance
class TranslationsAccountAppearanceDe {
  TranslationsAccountAppearanceDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Erscheinungsbild'
  String get title => 'Erscheinungsbild';

  /// de: 'System'
  String get system => 'System';

  /// de: 'Hell'
  String get light => 'Hell';

  /// de: 'Dunkel'
  String get dark => 'Dunkel';
}

// Path: account.language
class TranslationsAccountLanguageDe {
  TranslationsAccountLanguageDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Sprache'
  String get title => 'Sprache';

  /// de: 'Systemsprache'
  String get system => 'Systemsprache';

  /// de: 'Sprache wählen'
  String get sheet_title => 'Sprache wählen';
}

// Path: account.currency
class TranslationsAccountCurrencyDe {
  TranslationsAccountCurrencyDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Währung'
  String get title => 'Währung';

  /// de: 'Währung wählen'
  String get sheet_title => 'Währung wählen';

  /// de: 'Beträge werden nur neu beschriftet, nicht umgerechnet.'
  String get hint => 'Beträge werden nur neu beschriftet, nicht umgerechnet.';
}

// Path: account.profile
class TranslationsAccountProfileDe {
  TranslationsAccountProfileDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Züchternummer {{value}}'
  String breeder_number({required Object Value}) => 'Züchternummer ${Value}';

  /// de: 'Kein Profil-Kontakt hinterlegt'
  String get no_contact => 'Kein Profil-Kontakt hinterlegt';

  /// de: 'Profil bearbeiten'
  String get edit => 'Profil bearbeiten';
}

// Path: account.user
class TranslationsAccountUserDe {
  TranslationsAccountUserDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Email: {{value}}'
  String email({required Object Value}) => 'Email: ${Value}';

  /// de: 'Vorname: {{value}}'
  String first_name({required Object Value}) => 'Vorname: ${Value}';

  /// de: 'Nachname: {{value}}'
  String last_name({required Object Value}) => 'Nachname: ${Value}';
}

// Path: account.events
class TranslationsAccountEventsDe {
  TranslationsAccountEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Wechsel fehlgeschlagen: {{error}}'
  String switch_failed({required Object Error}) =>
      'Wechsel fehlgeschlagen: ${Error}';

  /// de: '(one) {1 Eintrag übertragen. Lokal-Modus aktiv.} (other) {{{count}} Einträge übertragen. Lokal-Modus aktiv.}'
  String switched_to_local({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '1 Eintrag übertragen. Lokal-Modus aktiv.',
        other: '${Count} Einträge übertragen. Lokal-Modus aktiv.',
      );
}

// Path: account.demo
class TranslationsAccountDemoDe {
  TranslationsAccountDemoDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Entwicklung'
  String get section => 'Entwicklung';

  /// de: 'Demodaten laden'
  String get title => 'Demodaten laden';

  /// de: 'Legt einen kompletten Beispielbestand an: Vögel über drei Generationen, Paare, laufende Bruten, Käfige, Kontakte und Buchungen.'
  String get subtitle =>
      'Legt einen kompletten Beispielbestand an: Vögel über drei Generationen, Paare, laufende Bruten, Käfige, Kontakte und Buchungen.';

  /// de: 'Demodaten laden?'
  String get confirm_title => 'Demodaten laden?';

  /// de: 'Rund 20 Vögel mit Bruten, Käfigen, Kontakten und Buchungen werden zu deinem Bestand hinzugefügt. Vorhandene Daten bleiben unverändert.'
  String get confirm_body =>
      'Rund 20 Vögel mit Bruten, Käfigen, Kontakten und Buchungen werden zu deinem Bestand hinzugefügt. Vorhandene Daten bleiben unverändert.';

  /// de: 'Laden'
  String get confirm_action => 'Laden';

  /// de: 'Demodaten geladen'
  String get done => 'Demodaten geladen';

  /// de: 'Die Demodaten konnten nicht vollständig geladen werden.'
  String get failed =>
      'Die Demodaten konnten nicht vollständig geladen werden.';
}

// Path: account.online
class TranslationsAccountOnlineDe {
  TranslationsAccountOnlineDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Online-Konto'
  String get section => 'Online-Konto';

  /// de: 'Anmelden oder registrieren'
  String get sign_in_title => 'Anmelden oder registrieren';

  /// de: 'Damit deine Daten gesichert und auf allen Geräten gleich sind.'
  String get sign_in_subtitle =>
      'Damit deine Daten gesichert und auf allen Geräten gleich sind.';

  /// de: 'Angemeldet als {{email}}'
  String signed_in_as({required Object Email}) => 'Angemeldet als ${Email}';

  /// de: 'E-Mail-Adresse noch nicht bestätigt'
  String get email_unconfirmed => 'E-Mail-Adresse noch nicht bestätigt';

  /// de: 'Bestätigungsmail erneut senden'
  String get resend_confirmation => 'Bestätigungsmail erneut senden';

  /// de: 'Abmelden'
  String get sign_out => 'Abmelden';

  /// de: 'Abmelden?'
  String get sign_out_title => 'Abmelden?';

  /// de: 'Du wirst auf diesem Gerät abgemeldet. Deine Daten auf dem Gerät bleiben unverändert.'
  String get sign_out_body =>
      'Du wirst auf diesem Gerät abgemeldet. Deine Daten auf dem Gerät bleiben unverändert.';

  /// de: 'Konto löschen'
  String get delete => 'Konto löschen';

  /// de: 'Konto endgültig löschen?'
  String get delete_title => 'Konto endgültig löschen?';

  /// de: 'Dein Konto und alle Daten werden gelöscht, auf dem Server und auf diesem Gerät, auch offene Übergaben. Das lässt sich nicht rückgängig machen. Exportiere deine Daten vorher, wenn du sie behalten willst. Ein Abo im App Store oder bei Google Play kündigst du dort.'
  String get delete_body =>
      'Dein Konto und alle Daten werden gelöscht, auf dem Server und auf diesem Gerät, auch offene Übergaben. Das lässt sich nicht rückgängig machen. Exportiere deine Daten vorher, wenn du sie behalten willst. Ein Abo im App Store oder bei Google Play kündigst du dort.';

  /// de: 'Endgültig löschen'
  String get delete_confirm => 'Endgültig löschen';

  /// de: 'Daten exportieren'
  String get export => 'Daten exportieren';

  /// de: 'Alle Daten mit Fotos als Backup-Datei'
  String get export_subtitle => 'Alle Daten mit Fotos als Backup-Datei';

  /// de: 'Online-Konto'
  String get page_title => 'Online-Konto';

  /// de: 'Anmelden'
  String get tab_sign_in => 'Anmelden';

  /// de: 'Registrieren'
  String get tab_register => 'Registrieren';

  /// de: 'E-Mail-Adresse'
  String get email => 'E-Mail-Adresse';

  /// de: 'Passwort'
  String get password => 'Passwort';

  /// de: 'Passwort wiederholen'
  String get password_repeat => 'Passwort wiederholen';

  /// de: 'Mindestens 8 Zeichen'
  String get password_too_short => 'Mindestens 8 Zeichen';

  /// de: 'Die Passwörter stimmen nicht überein'
  String get passwords_differ => 'Die Passwörter stimmen nicht überein';

  /// de: 'Bitte eine gültige E-Mail-Adresse eingeben'
  String get email_invalid => 'Bitte eine gültige E-Mail-Adresse eingeben';

  /// de: 'Passwort vergessen?'
  String get forgot_password => 'Passwort vergessen?';

  /// de: 'Weiter mit Google'
  String get continue_with_google => 'Weiter mit Google';

  /// de: 'oder mit E-Mail'
  String get or_with_email => 'oder mit E-Mail';

  /// de: 'Anmelden'
  String get submit_sign_in => 'Anmelden';

  /// de: 'Konto erstellen'
  String get submit_register => 'Konto erstellen';

  /// de: 'Das Konto ist kostenlos. Dein Bestand wird automatisch synchronisiert.'
  String get register_hint =>
      'Das Konto ist kostenlos. Dein Bestand wird automatisch synchronisiert.';

  late final TranslationsAccountOnlineEventsDe events =
      TranslationsAccountOnlineEventsDe.internal(_root);
  late final TranslationsAccountOnlineErrorsDe errors =
      TranslationsAccountOnlineErrorsDe.internal(_root);

  /// de: 'Meine Übergaben'
  String get my_transfers => 'Meine Übergaben';

  /// de: 'Übergabe annehmen'
  String get accept_transfer => 'Übergabe annehmen';

  late final TranslationsAccountOnlineSyncDe sync =
      TranslationsAccountOnlineSyncDe.internal(_root);
  late final TranslationsAccountOnlineLinkDe link =
      TranslationsAccountOnlineLinkDe.internal(_root);
  late final TranslationsAccountOnlinePlanDe plan =
      TranslationsAccountOnlinePlanDe.internal(_root);
  late final TranslationsAccountOnlineDuplicatesDe duplicates =
      TranslationsAccountOnlineDuplicatesDe.internal(_root);

  /// de: 'Mein Kontakt-Code'
  String get contact_code => 'Mein Kontakt-Code';

  /// de: 'Damit dir andere Züchter Vögel direkt übergeben können'
  String get contact_code_subtitle =>
      'Damit dir andere Züchter Vögel direkt übergeben können';

  /// de: 'Gemeinsame Bestände'
  String get bestands => 'Gemeinsame Bestände';

  /// de: 'Angezeigt: dein eigener Bestand'
  String get bestands_own => 'Angezeigt: dein eigener Bestand';

  /// de: 'Angezeigt: ein gemeinsamer Bestand'
  String get bestands_shared => 'Angezeigt: ein gemeinsamer Bestand';

  /// de: 'Zuerst zum eigenen Bestand wechseln'
  String get switch_first_title => 'Zuerst zum eigenen Bestand wechseln';

  /// de: 'Du siehst gerade einen gemeinsamen Bestand. Wechsle zu deinem eigenen Bestand, bevor du dich abmeldest.'
  String get switch_first_body =>
      'Du siehst gerade einen gemeinsamen Bestand. Wechsle zu deinem eigenen Bestand, bevor du dich abmeldest.';

  /// de: 'Du siehst gerade einen gemeinsamen Bestand. Wechsle zu deinem eigenen Bestand, bevor du dein Konto löschst.'
  String get switch_first_delete_body =>
      'Du siehst gerade einen gemeinsamen Bestand. Wechsle zu deinem eigenen Bestand, bevor du dein Konto löschst.';

  /// de: 'Zum eigenen Bestand'
  String get switch_first_action => 'Zum eigenen Bestand';

  /// de: 'Die App synchronisiert ein letztes Mal und entfernt die Daten dann von diesem Gerät. In deinem Konto bleibt alles erhalten.'
  String get sign_out_linked_body =>
      'Die App synchronisiert ein letztes Mal und entfernt die Daten dann von diesem Gerät. In deinem Konto bleibt alles erhalten.';

  /// de: 'Nicht alles ist gesichert'
  String get sign_out_loss_title => 'Nicht alles ist gesichert';

  /// de: 'Nicht im Konto angekommen: {{changes}} Änderungen, {{photos}} Fotos. Sie gehen verloren, wenn du dich jetzt abmeldest. Prüfe deine Internetverbindung oder exportiere deine Daten vorher.'
  String sign_out_loss_body(
          {required Object Changes, required Object Photos}) =>
      'Nicht im Konto angekommen: ${Changes} Änderungen, ${Photos} Fotos. Sie gehen verloren, wenn du dich jetzt abmeldest. Prüfe deine Internetverbindung oder exportiere deine Daten vorher.';

  /// de: 'Trotzdem abmelden'
  String get sign_out_anyway => 'Trotzdem abmelden';

  late final TranslationsAccountOnlineResetDe reset =
      TranslationsAccountOnlineResetDe.internal(_root);

  /// de: 'Öffne den Link in der Mail an {{email}}, danach kannst du dich anmelden.'
  String confirm_first({required Object Email}) =>
      'Öffne den Link in der Mail an ${Email}, danach kannst du dich anmelden.';

  /// de: 'Passwort ändern'
  String get change_password => 'Passwort ändern';
}

// Path: account.browser_data
class TranslationsAccountBrowserDataDe {
  TranslationsAccountBrowserDataDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Dieser Browser'
  String get section => 'Dieser Browser';

  /// de: 'Lokale Daten zurücksetzen'
  String get title => 'Lokale Daten zurücksetzen';

  /// de: 'Löscht Daten, Fotos und Einstellungen aus diesem Browser'
  String get subtitle =>
      'Löscht Daten, Fotos und Einstellungen aus diesem Browser';

  /// de: 'Lokale Daten zurücksetzen?'
  String get confirm_title => 'Lokale Daten zurücksetzen?';

  /// de: 'Alle Daten, Fotos und Einstellungen in diesem Browser werden gelöscht, und du wirst abgemeldet. Was mit deinem Konto synchronisiert ist, bleibt auf dem Server und kommt nach der Anmeldung zurück. Nicht synchronisierte Änderungen gehen verloren: Lade vorher ein Backup herunter.'
  String get confirm_body =>
      'Alle Daten, Fotos und Einstellungen in diesem Browser werden gelöscht, und du wirst abgemeldet. Was mit deinem Konto synchronisiert ist, bleibt auf dem Server und kommt nach der Anmeldung zurück. Nicht synchronisierte Änderungen gehen verloren: Lade vorher ein Backup herunter.';

  /// de: 'Zurücksetzen'
  String get confirm_action => 'Zurücksetzen';
}

// Path: account.price_booking
class TranslationsAccountPriceBookingDe {
  TranslationsAccountPriceBookingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Preise buchen'
  String get title => 'Preise buchen';

  /// de: 'Nach dem Speichern eines Kauf- oder Verkaufspreises fragen'
  String get subtitle =>
      'Nach dem Speichern eines Kauf- oder Verkaufspreises fragen';
}

// Path: account.install
class TranslationsAccountInstallDe {
  TranslationsAccountInstallDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'App installieren'
  String get title => 'App installieren';

  /// de: 'Birdbreeder mit eigenem Symbol starten, ohne Adressleiste'
  String get subtitle =>
      'Birdbreeder mit eigenem Symbol starten, ohne Adressleiste';

  List<String> get steps_ios => [
        'Tippe auf „Teilen“. Siehst du das Symbol nicht, öffne zuerst das Menü „…“.',
        'Wähle „Zum Home-Bildschirm“.',
        'Bestätige mit „Hinzufügen“.',
      ];
  List<String> get steps_mac => [
        'Öffne in Safari das Menü „Ablage“.',
        'Wähle „Zum Dock hinzufügen“.',
        'Bestätige mit „Hinzufügen“.',
      ];
  List<String> get steps_android => [
        'Öffne das Menü des Browsers.',
        'Wähle „App installieren“ oder „Zum Startbildschirm hinzufügen“.',
        'Bestätige die Installation.',
      ];
  List<String> get steps_desktop => [
        'Klicke in der Adressleiste rechts auf das Symbol zum Installieren.',
        'Fehlt es, suche im Menü des Browsers nach „installieren“.',
      ];

  /// de: 'Dieser Browser kann Birdbreeder nicht installieren. Öffne die Seite in Chrome oder Edge und versuche es dort noch einmal.'
  String get other_browser =>
      'Dieser Browser kann Birdbreeder nicht installieren. Öffne die Seite in Chrome oder Edge und versuche es dort noch einmal.';

  /// de: 'Die installierte App startet ohne deine Daten. Melde dich darin einmal an, dann kommen sie aus deinem Konto.'
  String get note_sign_in =>
      'Die installierte App startet ohne deine Daten. Melde dich darin einmal an, dann kommen sie aus deinem Konto.';

  /// de: 'Schon installiert? Dann findest du Birdbreeder bei deinen Apps.'
  String get note_installed =>
      'Schon installiert? Dann findest du Birdbreeder bei deinen Apps.';
}

// Path: backup.external
class TranslationsBackupExternalDe {
  TranslationsBackupExternalDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Noch nie extern gesichert'
  String get never => 'Noch nie extern gesichert';

  /// de: 'Zuletzt extern gesichert: heute'
  String get today => 'Zuletzt extern gesichert: heute';

  /// de: '(one) {Zuletzt extern gesichert: vor 1 Tag} (other) {Zuletzt extern gesichert: vor {{count}} Tagen}'
  String days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'Zuletzt extern gesichert: vor 1 Tag',
        other: 'Zuletzt extern gesichert: vor ${Count} Tagen',
      );
}

// Path: backup.actions
class TranslationsBackupActionsDe {
  TranslationsBackupActionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Letztes Backup teilen'
  String get share_latest => 'Letztes Backup teilen';

  /// de: 'Backup jetzt erstellen'
  String get create_now => 'Backup jetzt erstellen';

  /// de: 'Backup erstellen & speichern'
  String get create_and_save => 'Backup erstellen & speichern';

  /// de: 'Backup wiederherstellen'
  String get restore => 'Backup wiederherstellen';

  /// de: 'Alle Backups verwalten…'
  String get manage => 'Alle Backups verwalten…';

  /// de: 'Neu'
  String get kNew => 'Neu';
}

// Path: backup.restore_sheet
class TranslationsBackupRestoreSheetDe {
  TranslationsBackupRestoreSheetDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup auswählen'
  String get title => 'Backup auswählen';

  /// de: 'Verfügbare Sicherungen'
  String get available => 'Verfügbare Sicherungen';

  /// de: 'CLOUD'
  String get kind_cloud => 'CLOUD';

  /// de: 'GERÄT'
  String get kind_local => 'GERÄT';

  /// de: 'Datei vom Gerät wählen'
  String get pick_file_title => 'Datei vom Gerät wählen';

  /// de: '.zip-Backup manuell auswählen'
  String get pick_file_sub => '.zip-Backup manuell auswählen';

  /// de: 'Keine Backups gefunden'
  String get empty => 'Keine Backups gefunden';

  /// de: 'Erst Cloud-Ordner wählen'
  String get choose_folder_first => 'Erst Cloud-Ordner wählen';

  /// de: 'Backup wiederherstellen?'
  String get confirm_title => 'Backup wiederherstellen?';

  /// de: 'Deine aktuellen Daten auf diesem Gerät werden durch diesen Stand ersetzt. Neuere Änderungen als „{{name}}“ gehen verloren.'
  String warning({required Object Name}) =>
      'Deine aktuellen Daten auf diesem Gerät werden durch diesen Stand ersetzt. Neuere Änderungen als „${Name}“ gehen verloren.';

  /// de: 'Ja, ersetzen und wiederherstellen'
  String get confirm_button => 'Ja, ersetzen und wiederherstellen';

  /// de: 'Wird wiederhergestellt …'
  String get restoring => 'Wird wiederhergestellt …';

  /// de: 'Zurück'
  String get back => 'Zurück';
}

// Path: backup.menu
class TranslationsBackupMenuDe {
  TranslationsBackupMenuDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Teilen'
  String get share => 'Teilen';

  /// de: 'Wiederherstellen'
  String get restore => 'Wiederherstellen';

  /// de: 'Löschen'
  String get delete => 'Löschen';
}

// Path: backup.delete_dialog
class TranslationsBackupDeleteDialogDe {
  TranslationsBackupDeleteDialogDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup löschen?'
  String get title => 'Backup löschen?';

  /// de: 'Löschen'
  String get confirm => 'Löschen';
}

// Path: backup.restore_dialog
class TranslationsBackupRestoreDialogDe {
  TranslationsBackupRestoreDialogDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup wiederherstellen'
  String get title => 'Backup wiederherstellen';

  /// de: 'Aktuelle lokale Daten werden mit dem ausgewählten Backup überschrieben. Fortfahren?'
  String get content_picked =>
      'Aktuelle lokale Daten werden mit dem ausgewählten Backup überschrieben. Fortfahren?';

  /// de: 'Aktuelle lokale Daten werden mit dem Backup "{{name}}" überschrieben. Fortfahren?'
  String content_named({required Object Name}) =>
      'Aktuelle lokale Daten werden mit dem Backup\n"${Name}" überschrieben.\n\nFortfahren?';

  /// de: 'Wiederherstellen'
  String get confirm => 'Wiederherstellen';
}

// Path: backup.reminder
class TranslationsBackupReminderDe {
  TranslationsBackupReminderDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup sichern'
  String get title => 'Backup sichern';

  /// de: 'Du hast bisher noch kein externes Backup gesichert.'
  String get never => 'Du hast bisher noch kein externes Backup gesichert.';

  /// de: '(one) {Dein letztes externes Backup ist 1 Tag her.} (other) {Dein letztes externes Backup ist {{count}} Tage her.}'
  String age({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'Dein letztes externes Backup ist 1 Tag her.',
        other: 'Dein letztes externes Backup ist ${Count} Tage her.',
      );

  /// de: 'Sichere es jetzt an einem sicheren Ort (iCloud, Drive, Mail), damit deine Daten bei Geräteverlust nicht verloren gehen.'
  String get body =>
      'Sichere es jetzt an einem sicheren Ort (iCloud, Drive, Mail), damit deine Daten bei Geräteverlust nicht verloren gehen.';

  /// de: 'Später erinnern'
  String get snooze => 'Später erinnern';

  /// de: 'Schon gesichert'
  String get already_saved => 'Schon gesichert';

  /// de: 'Jetzt teilen'
  String get share_now => 'Jetzt teilen';

  /// de: 'Alternativ kannst du das automatische Cloud-Backup aktivieren – dann wird jede Sicherung ohne dein Zutun in deine Cloud geladen.'
  String get cloud_hint =>
      'Alternativ kannst du das automatische Cloud-Backup aktivieren – dann wird jede Sicherung ohne dein Zutun in deine Cloud geladen.';

  /// de: 'Cloud einrichten'
  String get setup_cloud => 'Cloud einrichten';
}

// Path: backup.events
class TranslationsBackupEventsDe {
  TranslationsBackupEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup erstellt'
  String get created => 'Backup erstellt';

  /// de: 'Backup fehlgeschlagen: {{error}}'
  String create_failed({required Object Error}) =>
      'Backup fehlgeschlagen: ${Error}';

  /// de: 'Teilen fehlgeschlagen: {{error}}'
  String share_failed({required Object Error}) =>
      'Teilen fehlgeschlagen: ${Error}';

  /// de: 'Löschen fehlgeschlagen: {{error}}'
  String delete_failed({required Object Error}) =>
      'Löschen fehlgeschlagen: ${Error}';

  /// de: 'Wiederherstellen fehlgeschlagen: {{error}}'
  String restore_failed({required Object Error}) =>
      'Wiederherstellen fehlgeschlagen: ${Error}';

  /// de: 'Backup erstellt, aber ohne Fotos: Sie sind zusammen größer als 100 MB. Lade sie mit „Fotos herunterladen“.'
  String get created_without_photos =>
      'Backup erstellt, aber ohne Fotos: Sie sind zusammen größer als 100 MB. Lade sie mit „Fotos herunterladen“.';

  /// de: '(one) {Fotos als 1 Datei heruntergeladen} (other) {Fotos als {{n}} Dateien heruntergeladen}'
  String photos_downloaded({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: 'Fotos als 1 Datei heruntergeladen',
        other: 'Fotos als ${N} Dateien heruntergeladen',
      );

  /// de: 'Es gibt noch keine Fotos.'
  String get no_photos => 'Es gibt noch keine Fotos.';

  /// de: '(one) {1 Foto eingespielt} (other) {{{n}} Fotos eingespielt}'
  String photos_imported({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 Foto eingespielt',
        other: '${N} Fotos eingespielt',
      );
}

// Path: backup.cloud
class TranslationsBackupCloudDe {
  TranslationsBackupCloudDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Cloud-Backup'
  String get section_title => 'Cloud-Backup';

  /// de: 'Automatisch in Cloud sichern'
  String get enable => 'Automatisch in Cloud sichern';

  /// de: 'Cloud-Ordner wählen…'
  String get choose_location => 'Cloud-Ordner wählen…';

  /// de: 'Kein Cloud-Ordner gewählt'
  String get location_none => 'Kein Cloud-Ordner gewählt';

  /// de: 'Ziel: {{name}}'
  String location_set({required Object Name}) => 'Ziel: ${Name}';

  /// de: 'Jetzt synchronisieren'
  String get sync_now => 'Jetzt synchronisieren';

  /// de: 'Automatisches Cloud-Backup'
  String get auto_title => 'Automatisches Cloud-Backup';

  /// de: 'Aktiv · sichert deine Daten automatisch'
  String get auto_on => 'Aktiv · sichert deine Daten automatisch';

  /// de: 'Deaktiviert'
  String get auto_off => 'Deaktiviert';

  /// de: 'Cloud-Ordner'
  String get folder_label => 'Cloud-Ordner';

  /// de: 'Ändern'
  String get change => 'Ändern';

  late final TranslationsBackupCloudChooseFolderDialogDe choose_folder_dialog =
      TranslationsBackupCloudChooseFolderDialogDe.internal(_root);
  late final TranslationsBackupCloudSyncAfterChangeDialogDe
      sync_after_change_dialog =
      TranslationsBackupCloudSyncAfterChangeDialogDe.internal(_root);

  /// de: 'Letzte Synchronisierung'
  String get last_sync_label => 'Letzte Synchronisierung';

  /// de: 'Wird synchronisiert …'
  String get syncing => 'Wird synchronisiert …';

  /// de: 'Deine Fotos und Daten werden in die Cloud geladen.'
  String get syncing_hint =>
      'Deine Fotos und Daten werden in die Cloud geladen.';

  /// de: 'Sync-Einstellungen'
  String get settings => 'Sync-Einstellungen';

  late final TranslationsBackupCloudIntervalDe interval =
      TranslationsBackupCloudIntervalDe.internal(_root);
  late final TranslationsBackupCloudStatusDe status =
      TranslationsBackupCloudStatusDe.internal(_root);
  late final TranslationsBackupCloudEventsDe events =
      TranslationsBackupCloudEventsDe.internal(_root);
}

// Path: backup.browser
class TranslationsBackupBrowserDe {
  TranslationsBackupBrowserDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Backup herunterladen'
  String get download => 'Backup herunterladen';

  /// de: 'Speichert deine Daten samt Fotos in deinen Downloads. Sind die Fotos zusammen größer als 100 MB, lädst du sie separat herunter.'
  String get download_hint =>
      'Speichert deine Daten samt Fotos in deinen Downloads. Sind die Fotos zusammen größer als 100 MB, lädst du sie separat herunter.';

  /// de: 'Fotos herunterladen'
  String get photos_download => 'Fotos herunterladen';

  /// de: 'Alle Fotos als Bilddateien, benannt nach Ringnummer. Ab 100 MB auf mehrere Zip-Dateien verteilt.'
  String get photos_download_hint =>
      'Alle Fotos als Bilddateien, benannt nach Ringnummer. Ab 100 MB auf mehrere Zip-Dateien verteilt.';

  /// de: 'Fotos einspielen'
  String get photos_import => 'Fotos einspielen';

  /// de: 'Wähle eine oder mehrere Foto-Dateien aus. Jedes Foto findet seinen Vogel von selbst.'
  String get photos_import_hint =>
      'Wähle eine oder mehrere Foto-Dateien aus. Jedes Foto findet seinen Vogel von selbst.';
}

// Path: colors.stats
class TranslationsColorsStatsDe {
  TranslationsColorsStatsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel'
  String get birds => 'Vögel';

  /// de: 'Hähne'
  String get male_roosters => 'Hähne';

  /// de: 'Hennen'
  String get female_hens => 'Hennen';
}

// Path: cages.section
class TranslationsCagesSectionDe {
  TranslationsCagesSectionDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Grunddaten'
  String get basics => 'Grunddaten';

  /// de: 'Kapazität & Belegung'
  String get capacity => 'Kapazität & Belegung';
}

// Path: cages.field
class TranslationsCagesFieldDe {
  TranslationsCagesFieldDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Typ'
  String get type => 'Typ';

  /// de: 'Standort'
  String get location => 'Standort';

  /// de: 'Maximale Plätze'
  String get max_capacity => 'Maximale Plätze';
}

// Path: cages.units
class TranslationsCagesUnitsDe {
  TranslationsCagesUnitsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel'
  String get birds => 'Vögel';
}

// Path: cages.filters
class TranslationsCagesFiltersDe {
  TranslationsCagesFiltersDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Leer'
  String get empty => 'Leer';

  /// de: 'Brut läuft'
  String get breeding => 'Brut läuft';

  /// de: '{{count}} Käfige anzeigen'
  String show_results({required Object Count}) => '${Count} Käfige anzeigen';

  /// de: 'von {{total}} Käfigen'
  String filtered_of({required Object Total}) => 'von ${Total} Käfigen';

  /// de: 'Belegt'
  String get occupied => 'Belegt';
}

// Path: cages.types
class TranslationsCagesTypesDe {
  TranslationsCagesTypesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Voliere'
  String get aviary => 'Voliere';

  /// de: 'Zuchtbox'
  String get breeding_box => 'Zuchtbox';

  /// de: 'Quarantäne'
  String get quarantine => 'Quarantäne';
}

// Path: species.section
class TranslationsSpeciesSectionDe {
  TranslationsSpeciesSectionDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Identität'
  String get identity => 'Identität';

  /// de: 'Lebenszyklus'
  String get lifecycle => 'Lebenszyklus';

  /// de: 'Icon'
  String get icon => 'Icon';

  /// de: 'Notizen'
  String get notes => 'Notizen';
}

// Path: species.stats
class TranslationsSpeciesStatsDe {
  TranslationsSpeciesStatsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Im Bestand'
  String get stock => 'Im Bestand';

  /// de: 'Hähne'
  String get male_roosters => 'Hähne';

  /// de: 'Hennen'
  String get female_hens => 'Hennen';
}

// Path: contacts.fields
class TranslationsContactsFieldsDe {
  TranslationsContactsFieldsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vorname'
  String get first_name => 'Vorname';

  /// de: 'Nachname'
  String get last_name => 'Nachname';

  late final TranslationsContactsFieldsTitleDe title =
      TranslationsContactsFieldsTitleDe.internal(_root);
  late final TranslationsContactsFieldsAppUserDe app_user =
      TranslationsContactsFieldsAppUserDe.internal(_root);

  /// de: 'E-Mail'
  String get email => 'E-Mail';

  /// de: 'Züchternummer'
  String get number => 'Züchternummer';

  /// de: 'Telefonnummer'
  String get phone => 'Telefonnummer';

  /// de: 'Mobilnummer'
  String get cell_phone_number => 'Mobilnummer';

  /// de: 'Adresse'
  String get address => 'Adresse';

  /// de: 'Stadt'
  String get city => 'Stadt';

  /// de: 'Land'
  String get country => 'Land';

  /// de: 'Postleitzahl'
  String get postal => 'Postleitzahl';

  /// de: 'Webseite'
  String get website => 'Webseite';
}

// Path: contacts.sections
class TranslationsContactsSectionsDe {
  TranslationsContactsSectionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Persönliche Informationen'
  String get personal => 'Persönliche Informationen';

  /// de: 'App-Benutzer'
  String get app_user => 'App-Benutzer';

  /// de: 'Züchterinformationen'
  String get breeder => 'Züchterinformationen';

  /// de: 'Kontaktinformationen'
  String get contact => 'Kontaktinformationen';

  /// de: 'Adresse'
  String get address => 'Adresse';

  /// de: 'Metadaten'
  String get meta => 'Metadaten';
}

// Path: contacts.action_button
class TranslationsContactsActionButtonDe {
  TranslationsContactsActionButtonDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Webseite öffnen'
  String get open_website_tooltipp => 'Webseite öffnen';

  /// de: 'E-Mail schreiben'
  String get send_email_tooltipp => 'E-Mail schreiben';

  /// de: 'Anrufen'
  String get call_tooltipp => 'Anrufen';
}

// Path: contacts.overview
class TranslationsContactsOverviewDe {
  TranslationsContactsOverviewDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kontakte'
  String get total_label => 'Kontakte';

  /// de: '{{count}} gekauft'
  String bought_chip({required Object Count}) => '${Count} gekauft';

  /// de: '{{count}} verkauft'
  String sold_chip({required Object Count}) => '${Count} verkauft';

  /// de: 'Alle Kontakte'
  String get all_contacts => 'Alle Kontakte';

  /// de: 'Name, Ort suchen …'
  String get search_hint => 'Name, Ort suchen …';

  /// de: 'Verkauft {{ring}}'
  String activity_sold({required Object Ring}) => 'Verkauft ${Ring}';

  /// de: 'Gekauft {{ring}}'
  String activity_bought({required Object Ring}) => 'Gekauft ${Ring}';
}

// Path: contacts.card
class TranslationsContactsCardDe {
  TranslationsContactsCardDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Anrufen'
  String get call => 'Anrufen';

  /// de: 'E-Mail'
  String get email => 'E-Mail';

  /// de: 'Details'
  String get details => 'Details';
}

// Path: contacts.detail
class TranslationsContactsDetailDe {
  TranslationsContactsDetailDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kontakt'
  String get title => 'Kontakt';

  /// de: 'Gekauft'
  String get bought => 'Gekauft';

  /// de: 'Verkauft'
  String get sold => 'Verkauft';

  /// de: 'Saldo'
  String get balance => 'Saldo';

  /// de: 'Kontaktdaten'
  String get contact_data => 'Kontaktdaten';

  /// de: 'Keine Kontaktdaten hinterlegt'
  String get no_contact_data => 'Keine Kontaktdaten hinterlegt';

  /// de: 'Verknüpfte Vögel'
  String get linked_birds => 'Verknüpfte Vögel';

  /// de: 'VERKAUFT'
  String get role_sold => 'VERKAUFT';

  /// de: 'GEKAUFT'
  String get role_bought => 'GEKAUFT';

  /// de: 'Standort'
  String get location => 'Standort';

  /// de: 'Bearbeiten'
  String get edit => 'Bearbeiten';
}

// Path: contacts.account
class TranslationsContactsAccountDe {
  TranslationsContactsAccountDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'App-Konto'
  String get title => 'App-Konto';

  /// de: 'Mit einem App-Konto verknüpft'
  String get linked => 'Mit einem App-Konto verknüpft';

  /// de: 'Übergaben an diesen Kontakt kommen direkt in seiner App an.'
  String get linked_hint =>
      'Übergaben an diesen Kontakt kommen direkt in seiner App an.';

  /// de: 'Nicht verknüpft'
  String get not_linked => 'Nicht verknüpft';

  /// de: 'Mit dem Kontakt-Code des Züchters verknüpfen, um Vögel direkt in seine App zu übergeben.'
  String get not_linked_hint =>
      'Mit dem Kontakt-Code des Züchters verknüpfen, um Vögel direkt in seine App zu übergeben.';

  /// de: 'Verknüpfen'
  String get link => 'Verknüpfen';

  /// de: 'Verknüpfung lösen'
  String get unlink => 'Verknüpfung lösen';

  /// de: 'Mit App-Konto verknüpfen'
  String get link_title => 'Mit App-Konto verknüpfen';

  /// de: 'Frag den Züchter nach seinem Kontakt-Code. Er findet ihn unter Konto → Mein Kontakt-Code.'
  String get link_body =>
      'Frag den Züchter nach seinem Kontakt-Code. Er findet ihn unter Konto → Mein Kontakt-Code.';

  /// de: 'Kontakt-Code'
  String get code_label => 'Kontakt-Code';

  /// de: 'Kontakt verknüpft'
  String get linked_done => 'Kontakt verknüpft';

  /// de: 'Verknüpfung gelöst'
  String get unlinked_done => 'Verknüpfung gelöst';

  /// de: 'Verknüpfung lösen?'
  String get unlink_title => 'Verknüpfung lösen?';

  /// de: 'Übergaben an diesen Kontakt laufen dann wieder über Code oder QR-Code.'
  String get unlink_body =>
      'Übergaben an diesen Kontakt laufen dann wieder über Code oder QR-Code.';

  /// de: 'Mein Kontakt-Code'
  String get my_code => 'Mein Kontakt-Code';

  /// de: 'Gib diesen Code an Züchter weiter, von denen du Vögel bekommst. Sie sehen dann deinen Namen und deine Züchternummer und können dir Vögel direkt in die App übergeben.'
  String get my_code_hint =>
      'Gib diesen Code an Züchter weiter, von denen du Vögel bekommst. Sie sehen dann deinen Namen und deine Züchternummer und können dir Vögel direkt in die App übergeben.';

  /// de: 'Code kopieren'
  String get copy => 'Code kopieren';

  /// de: 'Code kopiert'
  String get copied => 'Code kopiert';
}

// Path: contacts.photo
class TranslationsContactsPhotoDe {
  TranslationsContactsPhotoDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Foto hinzufügen'
  String get add => 'Foto hinzufügen';

  /// de: 'Foto ändern'
  String get change => 'Foto ändern';

  /// de: 'Foto entfernen'
  String get remove => 'Foto entfernen';

  /// de: 'Foto groß anzeigen'
  String get view => 'Foto groß anzeigen';

  /// de: 'Das Foto konnte nicht übernommen werden'
  String get failed => 'Das Foto konnte nicht übernommen werden';
}

// Path: breeding_pairs.status
class TranslationsBreedingPairsStatusDe {
  TranslationsBreedingPairsStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Status'
  String get name => 'Status';

  /// de: 'Aktiv'
  String get active => 'Aktiv';

  /// de: 'Pausiert'
  String get paused => 'Pausiert';

  /// de: 'Beendet'
  String get finished => 'Beendet';
}

// Path: breeding_pairs.year_filter
class TranslationsBreedingPairsYearFilterDe {
  TranslationsBreedingPairsYearFilterDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'JAHR'
  String get label => 'JAHR';

  /// de: 'Alle'
  String get all => 'Alle';
}

// Path: breeding_pairs.filter
class TranslationsBreedingPairsFilterDe {
  TranslationsBreedingPairsFilterDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '{{count}} Zuchtpaare anzeigen'
  String show_results({required Object Count}) =>
      '${Count} Zuchtpaare anzeigen';

  /// de: 'von {{total}} Zuchtpaaren'
  String filtered_of({required Object Total}) => 'von ${Total} Zuchtpaaren';
}

// Path: breeding_pairs.brood_status
class TranslationsBreedingPairsBroodStatusDe {
  TranslationsBreedingPairsBroodStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'aktiv'
  String get active => 'aktiv';

  /// de: 'pausiert'
  String get inactive => 'pausiert';

  /// de: 'beendet'
  String get completed => 'beendet';
}

// Path: breeding_pairs.sort_by
class TranslationsBreedingPairsSortByDe {
  TranslationsBreedingPairsSortByDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Voliere'
  String get cage => 'Voliere';

  /// de: 'Zuletzt geändert'
  String get updated => 'Zuletzt geändert';

  /// de: 'Erstellt'
  String get created => 'Erstellt';
}

// Path: breeding_pairs.stats
class TranslationsBreedingPairsStatsDe {
  TranslationsBreedingPairsStatsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsBreedingPairsStatsAbbrDe abbr =
      TranslationsBreedingPairsStatsAbbrDe.internal(_root);
  late final TranslationsBreedingPairsStatsLabelDe label =
      TranslationsBreedingPairsStatsLabelDe.internal(_root);
  late final TranslationsBreedingPairsStatsLegendDe legend =
      TranslationsBreedingPairsStatsLegendDe.internal(_root);
}

// Path: resources.section
class TranslationsResourcesSectionDe {
  TranslationsResourcesSectionDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Identität'
  String get identity => 'Identität';

  /// de: 'Grunddaten'
  String get basics => 'Grunddaten';

  /// de: 'Lebenszyklus'
  String get lifecycle => 'Lebenszyklus';

  /// de: 'Icon'
  String get icon => 'Icon';

  /// de: 'Notizen'
  String get notes => 'Notizen';

  /// de: 'Farbe'
  String get color => 'Farbe';
}

// Path: resources.actions
class TranslationsResourcesActionsDe {
  TranslationsResourcesActionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Bearbeiten'
  String get edit => 'Bearbeiten';
}

// Path: resources.color_picker
class TranslationsResourcesColorPickerDe {
  TranslationsResourcesColorPickerDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Farbe wählen'
  String get title => 'Farbe wählen';
}

// Path: resources.field
class TranslationsResourcesFieldDe {
  TranslationsResourcesFieldDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Name'
  String get name => 'Name';

  /// de: 'Pflichtfeld'
  String get required => 'Pflichtfeld';
}

// Path: resources.delete
class TranslationsResourcesDeleteDe {
  TranslationsResourcesDeleteDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '{{usage}} Verknüpfungen werden gelöst. Sicher fortfahren?'
  String with_usage({required Object Usage}) =>
      '${Usage} Verknüpfungen werden gelöst. Sicher fortfahren?';
}

// Path: resources.sort
class TranslationsResourcesSortDe {
  TranslationsResourcesSortDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Sortieren'
  String get label => 'Sortieren';

  late final TranslationsResourcesSortByDe by =
      TranslationsResourcesSortByDe.internal(_root);

  /// de: 'Aufsteigend'
  String get asc => 'Aufsteigend';

  /// de: 'Absteigend'
  String get desc => 'Absteigend';
}

// Path: birds.overview
class TranslationsBirdsOverviewDe {
  TranslationsBirdsOverviewDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '{{birds}} Vögel · {{cages}} Käfige'
  String subtitle({required Object Birds, required Object Cages}) =>
      '${Birds} Vögel · ${Cages} Käfige';

  /// de: '{{count}} Verkauf'
  String for_sale({required Object Count}) => '${Count} Verkauf';

  /// de: 'Gruppieren: Käfig'
  String get group_by_cage => 'Gruppieren: Käfig';

  /// de: 'Ohne Käfig'
  String get no_cage => 'Ohne Käfig';

  /// de: 'Vögel'
  String get birds_label => 'Vögel';

  /// de: 'Verkauf'
  String get sale_badge => 'Verkauf';

  /// de: 'Keine Vögel gefunden'
  String get empty => 'Keine Vögel gefunden';

  /// de: 'Nach Voliere gruppieren'
  String get view_grouped => 'Nach Voliere gruppieren';

  /// de: 'Als Liste anzeigen'
  String get view_list => 'Als Liste anzeigen';

  /// de: 'Als Tabelle anzeigen'
  String get view_table => 'Als Tabelle anzeigen';

  /// de: 'Noch keine Vögel'
  String get empty_none_title => 'Noch keine Vögel';

  /// de: 'Lege deinen ersten Vogel an. Fotos, Eltern und Verkauf kannst du jederzeit ergänzen.'
  String get empty_none_message =>
      'Lege deinen ersten Vogel an. Fotos, Eltern und Verkauf kannst du jederzeit ergänzen.';

  /// de: 'Kein Vogel passt zu Filter oder Suche.'
  String get empty_filtered_message => 'Kein Vogel passt zu Filter oder Suche.';

  /// de: 'Filter zurücksetzen'
  String get reset_filter => 'Filter zurücksetzen';

  /// de: 'von {{total}} Vögeln'
  String filtered_of({required Object Total}) => 'von ${Total} Vögeln';
}

// Path: birds.table
class TranslationsBirdsTableDe {
  TranslationsBirdsTableDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Status'
  String get status => 'Status';

  /// de: 'Alle auswählen'
  String get select_all => 'Alle auswählen';

  /// de: '{{ring}} auswählen'
  String select_bird({required Object Ring}) => '${Ring} auswählen';
}

// Path: birds.filter
class TranslationsBirdsFilterDe {
  TranslationsBirdsFilterDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '{{count}} Vögel anzeigen'
  String show_results({required Object Count}) => '${Count} Vögel anzeigen';

  /// de: 'Sortieren'
  String get sort_title => 'Sortieren';

  /// de: 'Weitere'
  String get more_title => 'Weitere';

  /// de: 'Verstorbene anzeigen'
  String get show_deceased => 'Verstorbene anzeigen';

  /// de: 'Nur gefährdete Arten'
  String get endangered_only => 'Nur gefährdete Arten';

  /// de: 'Nur meldepflichtige Arten'
  String get reportable_only => 'Nur meldepflichtige Arten';

  /// de: 'Externe Ahnen zeigen'
  String get show_external => 'Externe Ahnen zeigen';

  /// de: 'Meine Vögel'
  String get my_birds => 'Meine Vögel';
}

// Path: birds.age
class TranslationsBirdsAgeDe {
  TranslationsBirdsAgeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '(one) {{{count}} Tag} (other) {{{count}} Tage}'
  String days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Tag',
        other: '${Count} Tage',
      );

  /// de: '{{count}} Mon.'
  String months({required Object Count}) => '${Count} Mon.';

  /// de: '{{count}} J.'
  String years({required Object Count}) => '${Count} J.';

  /// de: '{{years}} J. {{months}} Mon.'
  String years_months({required Object Years, required Object Months}) =>
      '${Years} J. ${Months} Mon.';
}

// Path: birds.selection
class TranslationsBirdsSelectionDe {
  TranslationsBirdsSelectionDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '(one) {1 ausgewählt} (other) {{{n}} ausgewählt}'
  String count({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 ausgewählt',
        other: '${N} ausgewählt',
      );

  /// de: 'In Käfig'
  String get move_to_cage => 'In Käfig';

  /// de: 'Käfig wählen'
  String get pick_cage => 'Käfig wählen';

  /// de: 'Exportieren'
  String get export => 'Exportieren';

  /// de: 'Löschen'
  String get delete => 'Löschen';

  /// de: 'Auswahl aufheben'
  String get clear => 'Auswahl aufheben';

  /// de: '(one) {1 Vogel löschen?} (other) {{{n}} Vögel löschen?}'
  String delete_title({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 Vogel löschen?',
        other: '${N} Vögel löschen?',
      );

  /// de: 'Die Vögel kommen mit ihren Fotos und Gesundheitseinträgen in den Papierkorb und lassen sich dort 30 Tage lang wiederherstellen.'
  String get delete_body =>
      'Die Vögel kommen mit ihren Fotos und Gesundheitseinträgen in den Papierkorb und lassen sich dort 30 Tage lang wiederherstellen.';

  /// de: '(one) {1 Vogel umgesetzt} (other) {{{n}} Vögel umgesetzt}'
  String moved({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 Vogel umgesetzt',
        other: '${N} Vögel umgesetzt',
      );

  /// de: '(one) {1 Vogel gelöscht} (other) {{{n}} Vögel gelöscht}'
  String deleted({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 Vogel gelöscht',
        other: '${N} Vögel gelöscht',
      );

  /// de: 'Vergleichen'
  String get compare => 'Vergleichen';
}

// Path: birds.compare
class TranslationsBirdsCompareDe {
  TranslationsBirdsCompareDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vergleich ({{n}})'
  String title({required Object N}) => 'Vergleich (${N})';
}

// Path: pedigree.stats
class TranslationsPedigreeStatsDe {
  TranslationsPedigreeStatsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Generationen'
  String get generations => 'Generationen';

  /// de: 'Vorfahren'
  String get ancestors => 'Vorfahren';

  /// de: 'Nachkommen'
  String get descendants => 'Nachkommen';

  /// de: 'Inzucht'
  String get inbreeding => 'Inzucht';

  /// de: 'Keine Inzucht'
  String get no_inbreeding => 'Keine Inzucht';
}

// Path: bird.tabs
class TranslationsBirdTabsDe {
  TranslationsBirdTabsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Allgemein'
  String get general => 'Allgemein';

  /// de: 'Zustand'
  String get state_and_life => 'Zustand';

  /// de: 'Zucht'
  String get breeding => 'Zucht';

  /// de: 'Finanzen'
  String get purchase_and_sale => 'Finanzen';
}

// Path: bird.summary
class TranslationsBirdSummaryDe {
  TranslationsBirdSummaryDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Geschlecht'
  String get sex => 'Geschlecht';

  /// de: 'Alter'
  String get age => 'Alter';

  /// de: 'Käfig'
  String get cage => 'Käfig';

  /// de: 'Nachkommen'
  String get offspring => 'Nachkommen';

  /// de: '—'
  String get unknown => '—';
}

// Path: bird.sections
class TranslationsBirdSectionsDe {
  TranslationsBirdSectionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsBirdSectionsIdentificationDe identification =
      TranslationsBirdSectionsIdentificationDe.internal(_root);
  late final TranslationsBirdSectionsKeepingDe keeping =
      TranslationsBirdSectionsKeepingDe.internal(_root);
  late final TranslationsBirdSectionsStatusDe status =
      TranslationsBirdSectionsStatusDe.internal(_root);
  late final TranslationsBirdSectionsSaleDe sale =
      TranslationsBirdSectionsSaleDe.internal(_root);
  late final TranslationsBirdSectionsPurchaseDe purchase =
      TranslationsBirdSectionsPurchaseDe.internal(_root);
  late final TranslationsBirdSectionsHealthDe health =
      TranslationsBirdSectionsHealthDe.internal(_root);
  late final TranslationsBirdSectionsLifeDe life =
      TranslationsBirdSectionsLifeDe.internal(_root);
  late final TranslationsBirdSectionsNotesDe notes =
      TranslationsBirdSectionsNotesDe.internal(_root);
  late final TranslationsBirdSectionsPhotosDe photos =
      TranslationsBirdSectionsPhotosDe.internal(_root);
  late final TranslationsBirdSectionsParentDe parent =
      TranslationsBirdSectionsParentDe.internal(_root);
  late final TranslationsBirdSectionsBreederDe breeder =
      TranslationsBirdSectionsBreederDe.internal(_root);
  late final TranslationsBirdSectionsChildrenDe children =
      TranslationsBirdSectionsChildrenDe.internal(_root);
}

// Path: bird.profile
class TranslationsBirdProfileDe {
  TranslationsBirdProfileDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Bruten'
  String get broods => 'Bruten';

  /// de: 'In Brut · Tag {{day}}'
  String in_brood({required Object Day}) => 'In Brut · Tag ${Day}';

  /// de: 'Verstorben'
  String get deceased => 'Verstorben';

  /// de: 'Bearbeiten'
  String get edit => 'Bearbeiten';

  late final TranslationsBirdProfileActionsDe actions =
      TranslationsBirdProfileActionsDe.internal(_root);
  late final TranslationsBirdProfileCardsDe cards =
      TranslationsBirdProfileCardsDe.internal(_root);
  late final TranslationsBirdProfileRowsDe rows =
      TranslationsBirdProfileRowsDe.internal(_root);

  /// de: 'Noch keine Notizen.'
  String get no_notes => 'Noch keine Notizen.';

  /// de: 'Noch keine Nachkommen.'
  String get no_offspring => 'Noch keine Nachkommen.';

  /// de: 'Alle {{count}} anzeigen'
  String offspring_show_all({required Object Count}) =>
      'Alle ${Count} anzeigen';

  /// de: 'Weniger anzeigen'
  String get offspring_show_less => 'Weniger anzeigen';

  /// de: 'Keine Buchungen zu diesem Vogel.'
  String get no_bookings => 'Keine Buchungen zu diesem Vogel.';

  /// de: 'Noch keine Daten für den Lebenslauf.'
  String get timeline_empty => 'Noch keine Daten für den Lebenslauf.';

  late final TranslationsBirdProfileEventsDe events =
      TranslationsBirdProfileEventsDe.internal(_root);

  /// de: 'Ahne aus Vogelpass'
  String get external => 'Ahne aus Vogelpass';

  /// de: 'Ahne aus Vogelpass · Züchter {{breeder}}'
  String external_from({required Object Breeder}) =>
      'Ahne aus Vogelpass · Züchter ${Breeder}';
}

// Path: bird.create
class TranslationsBirdCreateDe {
  TranslationsBirdCreateDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Woher kommt der Vogel?'
  String get origin_question => 'Woher kommt der Vogel?';

  late final TranslationsBirdCreateOriginDe origin =
      TranslationsBirdCreateOriginDe.internal(_root);

  /// de: 'Aus welchem Ei?'
  String get egg_question => 'Aus welchem Ei?';

  /// de: '(one) {{{count}} ohne Vogel} (other) {{{count}} ohne Vogel}'
  String eggs_open({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} ohne Vogel',
        other: '${Count} ohne Vogel',
      );

  /// de: 'Ring der Eltern oder Käfig'
  String get egg_search => 'Ring der Eltern oder Käfig';

  /// de: 'Eltern, Art, Schlupfdatum und Züchter werden aus der Brut übernommen.'
  String get egg_taken =>
      'Eltern, Art, Schlupfdatum und Züchter werden aus der Brut übernommen.';

  /// de: 'Nicht dabei? Eltern selbst wählen'
  String get pick_parents => 'Nicht dabei? Eltern selbst wählen';

  /// de: 'Doch aus einem Ei wählen'
  String get pick_egg => 'Doch aus einem Ei wählen';

  /// de: 'Kein geschlüpftes Ei ohne Vogel gefunden. Wähle die Eltern selbst.'
  String get no_eggs =>
      'Kein geschlüpftes Ei ohne Vogel gefunden. Wähle die Eltern selbst.';

  /// de: 'Keine Brut passt zur Suche.'
  String get no_match => 'Keine Brut passt zur Suche.';

  /// de: 'geschlüpft {{date}}'
  String hatched_on({required Object Date}) => 'geschlüpft ${Date}';

  /// de: 'ausgeflogen {{date}}'
  String fledged_on({required Object Date}) => 'ausgeflogen ${Date}';

  /// de: 'Angaben zum Vogel'
  String get details => 'Angaben zum Vogel';
}

// Path: bird.owner
class TranslationsBirdOwnerDe {
  TranslationsBirdOwnerDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gehört jemand anderem'
  String get belongs_to_other => 'Gehört jemand anderem';

  /// de: 'Dieser Vogel gehört jemand anderem. In der Vogelliste ist er ausgeblendet, bis du dort den Filter „Besitzer“ änderst.'
  String get hidden_hint =>
      'Dieser Vogel gehört jemand anderem. In der Vogelliste ist er ausgeblendet, bis du dort den Filter „Besitzer“ änderst.';
}

// Path: pair_detail.kpi
class TranslationsPairDetailKpiDe {
  TranslationsPairDetailKpiDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Bruten'
  String get broods => 'Bruten';

  /// de: 'Eier'
  String get eggs => 'Eier';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgefl.'
  String get fledged => 'Ausgefl.';
}

// Path: brood.kpi
class TranslationsBroodKpiDe {
  TranslationsBroodKpiDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Eier'
  String get eggs => 'Eier';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';
}

// Path: egg.status
class TranslationsEggStatusDe {
  TranslationsEggStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gelegt'
  String get laid => 'Gelegt';

  /// de: 'Befruchtet'
  String get fertilized => 'Befruchtet';

  /// de: 'Unbefruchtet'
  String get unfertilized => 'Unbefruchtet';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Gestorben'
  String get dead => 'Gestorben';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';

  /// de: 'Im Bestand'
  String get in_stock => 'Im Bestand';

  /// de: 'Unbekannt'
  String get unknown => 'Unbekannt';
}

// Path: egg.action
class TranslationsEggActionDe {
  TranslationsEggActionDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Neue Ringnummer eintragen'
  String get set_ringnumber => 'Neue Ringnummer eintragen';
}

// Path: egg.lifecycle
class TranslationsEggLifecycleDe {
  TranslationsEggLifecycleDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ei {{number}}'
  String title({required Object Number}) => 'Ei ${Number}';

  /// de: 'Lebenszyklus'
  String get section_cycle => 'Lebenszyklus';

  /// de: 'Details'
  String get section_details => 'Details';

  /// de: 'Datum setzen'
  String get set_date => 'Datum setzen';

  /// de: 'Ei löschen?'
  String get confirm_delete => 'Ei löschen?';
}

// Path: common.sale_status
class TranslationsCommonSaleStatusDe {
  TranslationsCommonSaleStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kauf/Verkaufsstatus'
  String get name => 'Kauf/Verkaufsstatus';

  /// de: 'Nicht zum Verkauf'
  String get not_for_sale => 'Nicht zum Verkauf';

  /// de: 'Zum Verkauf angeboten'
  String get listed => 'Zum Verkauf angeboten';

  /// de: 'Reserviert'
  String get reserved => 'Reserviert';

  /// de: 'Verkauft'
  String get sold => 'Verkauft';

  /// de: 'Dieser Vogel steht aktuell nicht zum Verkauf.'
  String get not_for_sale_info =>
      'Dieser Vogel steht aktuell nicht zum Verkauf.';

  /// de: 'Dieser Vogel ist zum Verkauf angeboten.'
  String get listed_info => 'Dieser Vogel ist zum Verkauf angeboten.';

  /// de: 'Dieser Vogel ist reserviert.'
  String get reserved_info => 'Dieser Vogel ist reserviert.';

  /// de: 'Dieser Vogel wurde verkauft.'
  String get sold_info => 'Dieser Vogel wurde verkauft.';
}

// Path: common.sex
class TranslationsCommonSexDe {
  TranslationsCommonSexDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Geschlecht'
  String get name => 'Geschlecht';

  /// de: 'Hahn'
  String get male => 'Hahn';

  /// de: 'Henne'
  String get female => 'Henne';

  /// de: 'Unbekannt'
  String get unknown => 'Unbekannt';
}

// Path: common.sell
class TranslationsCommonSellDe {
  TranslationsCommonSellDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Verkaufsjahr'
  String get year => 'Verkaufsjahr';

  /// de: 'Vogel verkaufen'
  String get bird => 'Vogel verkaufen';

  late final TranslationsCommonSellPriceDe price =
      TranslationsCommonSellPriceDe.internal(_root);
}

// Path: common.bought
class TranslationsCommonBoughtDe {
  TranslationsCommonBoughtDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kaufjahr'
  String get year => 'Kaufjahr';

  /// de: 'Gekauft von'
  String get from => 'Gekauft von';

  /// de: 'Gekauft am'
  String get at => 'Gekauft am';

  /// de: 'Kaufpreis'
  String get price => 'Kaufpreis';
}

// Path: common.sorting
class TranslationsCommonSortingDe {
  TranslationsCommonSortingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Sortierung'
  String get name => 'Sortierung';

  /// de: 'Zuletzt aktualisiert'
  String get updated => 'Zuletzt aktualisiert';

  /// de: 'Alter'
  String get age => 'Alter';

  /// de: 'Ringnummer'
  String get ringnumber => 'Ringnummer';
}

// Path: common.sold
class TranslationsCommonSoldDe {
  TranslationsCommonSoldDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Verkauft an'
  String get to => 'Verkauft an';

  /// de: 'Verkauft am'
  String get at => 'Verkauft am';
}

// Path: common.unit
class TranslationsCommonUnitDe {
  TranslationsCommonUnitDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'm'
  String get m => 'm';

  /// de: 'cm'
  String get cm => 'cm';
}

// Path: common.hint
class TranslationsCommonHintDe {
  TranslationsCommonHintDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Auswählen'
  String get select => 'Auswählen';

  /// de: 'Eingabe'
  String get text => 'Eingabe';
}

// Path: common.search_in
class TranslationsCommonSearchInDe {
  TranslationsCommonSearchInDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel suchen'
  String get birds => 'Vögel suchen';

  /// de: 'Paare suchen'
  String get pairs => 'Paare suchen';

  /// de: 'Kontakte suchen'
  String get contacts => 'Kontakte suchen';

  /// de: 'Buchungen suchen'
  String get bookings => 'Buchungen suchen';

  /// de: 'Käfige suchen'
  String get cages => 'Käfige suchen';

  /// de: 'Arten suchen'
  String get species => 'Arten suchen';

  /// de: 'Farben suchen'
  String get colors => 'Farben suchen';

  /// de: 'Kategorien suchen'
  String get categories => 'Kategorien suchen';
}

// Path: common.picker
class TranslationsCommonPickerDe {
  TranslationsCommonPickerDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Noch keine Einträge'
  String get empty => 'Noch keine Einträge';

  /// de: 'Nichts gefunden'
  String get no_match => 'Nichts gefunden';

  /// de: '„{{name}}“ anlegen'
  String create({required Object Name}) => '„${Name}“ anlegen';

  /// de: 'Name'
  String get name => 'Name';

  /// de: 'Anlegen'
  String get save => 'Anlegen';
}

// Path: common.filter
class TranslationsCommonFilterDe {
  TranslationsCommonFilterDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Filter'
  String get title => 'Filter';

  /// de: 'Filter, {{count}} aktiv'
  String active({required Object Count}) => 'Filter, ${Count} aktiv';

  /// de: 'Filter „{{name}}“ entfernen'
  String remove({required Object Name}) => 'Filter „${Name}“ entfernen';

  /// de: 'Alle'
  String get all => 'Alle';

  /// de: 'Keine'
  String get none => 'Keine';

  /// de: 'Kein Eintrag gefunden.'
  String get no_options => 'Kein Eintrag gefunden.';

  /// de: 'Nach {{name}} filtern: {{value}}'
  String column({required Object Name, required Object Value}) =>
      'Nach ${Name} filtern: ${Value}';
}

// Path: common.legal
class TranslationsCommonLegalDe {
  TranslationsCommonLegalDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Impressum'
  String get imprint => 'Impressum';

  /// de: 'Datenschutz'
  String get privacy => 'Datenschutz';
}

// Path: auth.validators
class TranslationsAuthValidatorsDe {
  TranslationsAuthValidatorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Bitte geben Sie eine gültige E-Mail-Adresse ein'
  String get email => 'Bitte geben Sie eine gültige E-Mail-Adresse ein';

  /// de: 'Bitte geben Sie eine gültige E-Mail-Adresse ein'
  String get email_format => 'Bitte geben Sie eine gültige E-Mail-Adresse ein';

  /// de: 'Bitte geben Sie ein Passwort ein'
  String get password => 'Bitte geben Sie ein Passwort ein';

  /// de: 'Das Passwort muss mindestens 6 Zeichen lang sein'
  String get password_length =>
      'Das Passwort muss mindestens 6 Zeichen lang sein';

  /// de: 'Bitte geben Sie Ihren Vornamen ein'
  String get first_name => 'Bitte geben Sie Ihren Vornamen ein';

  /// de: 'Der Vorname muss mindestens 3 Zeichen lang sein'
  String get first_name_length =>
      'Der Vorname muss mindestens 3 Zeichen lang sein';

  /// de: 'Bitte geben Sie Ihren Nachnamen ein'
  String get last_name => 'Bitte geben Sie Ihren Nachnamen ein';
}

// Path: csv_import.birds
class TranslationsCsvImportBirdsDe {
  TranslationsCsvImportBirdsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel'
  String get title => 'Vögel';

  /// de: 'Importiere Vögel mit Art, Farbe und Voliere'
  String get description => 'Importiere Vögel mit Art,\nFarbe und Voliere';

  /// de: 'Vögel aus CSV importieren'
  String get import_title => 'Vögel aus CSV importieren';

  /// de: 'Wähle eine CSV-Datei mit deinen Vogeldaten aus. Arten, Farben und Volieren werden automatisch erstellt, wenn sie noch nicht existieren. Als Trennzeichen in der CSV-Datei werden Semikolon (;) erwartet. Das Datumsformat sollte entweder yyyy-MM-dd, dd.MM.yyyy oder dd/MM/yyyy sein.'
  String get import_description =>
      'Wähle eine CSV-Datei mit deinen Vogeldaten aus.\nArten, Farben und Volieren werden automatisch erstellt, wenn sie noch nicht existieren. Als Trennzeichen in der CSV-Datei werden Semikolon (;) erwartet. Das Datumsformat sollte entweder yyyy-MM-dd, dd.MM.yyyy oder dd/MM/yyyy sein.';

  /// de: '{{count}} Vögel importieren'
  String import_button({required Object Count}) => '${Count} Vögel importieren';

  /// de: 'Vögel'
  String get item_name => 'Vögel';
}

// Path: csv_import.contacts
class TranslationsCsvImportContactsDe {
  TranslationsCsvImportContactsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kontakte'
  String get title => 'Kontakte';

  /// de: 'Importiere Kontaktdaten wie Züchter oder Käufer'
  String get description => 'Importiere Kontaktdaten\nwie Züchter oder Käufer';

  /// de: 'Kontakte aus CSV importieren'
  String get import_title => 'Kontakte aus CSV importieren';

  /// de: 'Wähle eine CSV-Datei mit deinen Kontaktdaten aus. Als Trennzeichen in der CSV-Datei werden Semikolon (;) erwartet.'
  String get import_description =>
      'Wähle eine CSV-Datei mit deinen Kontaktdaten aus. Als Trennzeichen in der CSV-Datei werden Semikolon (;) erwartet.';

  /// de: '{{count}} Kontakte importieren'
  String import_button({required Object Count}) =>
      '${Count} Kontakte importieren';

  /// de: 'Kontakte'
  String get item_name => 'Kontakte';
}

// Path: csv_import.columns
class TranslationsCsvImportColumnsDe {
  TranslationsCsvImportColumnsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Unterstützte Spalten:'
  String get title => 'Unterstützte Spalten:';

  /// de: 'Datumsformate: yyyy-MM-dd, dd.MM.yyyy, dd/MM/yyyy'
  String get date_formats =>
      'Datumsformate: yyyy-MM-dd, dd.MM.yyyy, dd/MM/yyyy';

  /// de: '• ringnumber / ring / ringnummer - Ringnummer (Pflicht) • species / art / vogelart - Vogelart • color / farbe / colour - Farbe • cage / voliere / käfig - Voliere • sex / geschlecht - Geschlecht (male/female/männlich/weiblich) • born_at / geboren / geburtsdatum - Geburtsdatum • father / vater - Vater Ringnummer • mother / mutter - Mutter Ringnummer • notes / notizen / bemerkungen - Notizen'
  String get bird_columns =>
      '• ringnumber / ring / ringnummer - Ringnummer (Pflicht)\n• species / art / vogelart - Vogelart\n• color / farbe / colour - Farbe\n• cage / voliere / käfig - Voliere\n• sex / geschlecht - Geschlecht (male/female/männlich/weiblich)\n• born_at / geboren / geburtsdatum - Geburtsdatum\n• father / vater - Vater Ringnummer\n• mother / mutter - Mutter Ringnummer\n• notes / notizen / bemerkungen - Notizen';

  /// de: '• firstname / vorname - Vorname • name / nachname / lastname - Nachname (mindestens Vor- oder Nachname erforderlich) • number / nummer / kundennummer - Kontaktnummer • phone / telefon / mobil - Telefonnummer • email / e-mail / mail - E-Mail Adresse • address / adresse / strasse - Straße • city / stadt / ort - Stadt • postalcode / plz / zip - Postleitzahl • country / land - Land • website / homepage / url - Webseite'
  String get contact_columns =>
      '• firstname / vorname - Vorname\n• name / nachname / lastname - Nachname (mindestens Vor- oder Nachname erforderlich)\n• number / nummer / kundennummer - Kontaktnummer\n• phone / telefon / mobil - Telefonnummer\n• email / e-mail / mail - E-Mail Adresse\n• address / adresse / strasse - Straße\n• city / stadt / ort - Stadt\n• postalcode / plz / zip - Postleitzahl\n• country / land - Land\n• website / homepage / url - Webseite';
}

// Path: csv_import.preview
class TranslationsCsvImportPreviewDe {
  TranslationsCsvImportPreviewDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '{{count}} gültig'
  String valid({required Object Count}) => '${Count} gültig';

  /// de: '{{count}} ungültig'
  String invalid({required Object Count}) => '${Count} ungültig';
}

// Path: csv_import.table
class TranslationsCsvImportTableDe {
  TranslationsCsvImportTableDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '#'
  String get row => '#';

  /// de: 'Ringnummer'
  String get ring_number => 'Ringnummer';

  /// de: 'Art'
  String get species => 'Art';

  /// de: 'Farbe'
  String get color => 'Farbe';

  /// de: 'Voliere'
  String get cage => 'Voliere';

  /// de: 'Geschlecht'
  String get sex => 'Geschlecht';

  /// de: 'Geb.datum'
  String get birth_date => 'Geb.datum';

  /// de: 'Verstorben'
  String get death_date => 'Verstorben';

  /// de: 'Vater'
  String get father => 'Vater';

  /// de: 'Mutter'
  String get mother => 'Mutter';

  /// de: 'Züchter'
  String get breeder => 'Züchter';

  /// de: 'Besitzer'
  String get owner => 'Besitzer';

  /// de: 'Status'
  String get status => 'Status';

  /// de: 'Nummer'
  String get number => 'Nummer';

  /// de: 'Vorname'
  String get first_name => 'Vorname';

  /// de: 'Nachname'
  String get last_name => 'Nachname';

  /// de: 'Telefon'
  String get phone => 'Telefon';

  /// de: 'Mobil'
  String get cell_phone => 'Mobil';

  /// de: 'E-Mail'
  String get email => 'E-Mail';

  /// de: 'Stadt'
  String get city => 'Stadt';
}

// Path: csv_import.status
class TranslationsCsvImportStatusDe {
  TranslationsCsvImportStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Fehler'
  String get error => 'Fehler';

  /// de: 'Ringnummer fehlt'
  String get missing_ring_number => 'Ringnummer fehlt';

  /// de: 'Name fehlt'
  String get missing_name => 'Name fehlt';

  /// de: 'Keine Ringnummer'
  String get no_ring_number => 'Keine Ringnummer';
}

// Path: csv_import.summary
class TranslationsCsvImportSummaryDe {
  TranslationsCsvImportSummaryDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Erfolgreich importiert'
  String get successful => 'Erfolgreich importiert';

  /// de: 'Fehlgeschlagen'
  String get failed => 'Fehlgeschlagen';

  /// de: 'Übersprungen (Duplikate)'
  String get skipped_duplicates => 'Übersprungen (Duplikate)';

  /// de: 'Übersprungen (ungültig)'
  String get skipped_invalid => 'Übersprungen (ungültig)';

  /// de: 'Neue Arten erstellt'
  String get species_created => 'Neue Arten erstellt';

  /// de: 'Neue Farben erstellt'
  String get colors_created => 'Neue Farben erstellt';

  /// de: 'Neue Volieren erstellt'
  String get cages_created => 'Neue Volieren erstellt';

  /// de: 'Fehlgeschlagene Importe'
  String get failed_imports => 'Fehlgeschlagene Importe';

  /// de: 'Übersprungene Einträge (Duplikate)'
  String get skipped_entries => 'Übersprungene Einträge (Duplikate)';
}

// Path: csv_import.errors
class TranslationsCsvImportErrorsDe {
  TranslationsCsvImportErrorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Bitte wähle eine CSV-Datei aus'
  String get select_csv_file => 'Bitte wähle eine CSV-Datei aus';

  /// de: 'Die ausgewählte Datei ist keine CSV-Datei.'
  String get not_csv_file => 'Die ausgewählte Datei ist keine CSV-Datei.';

  /// de: 'Datei konnte nicht gelesen werden'
  String get could_not_read_file => 'Datei konnte nicht gelesen werden';

  /// de: 'Fehler beim Lesen der Datei'
  String get error_reading_file => 'Fehler beim Lesen der Datei';

  /// de: 'Ringnummer bereits vorhanden'
  String get ring_number_exists => 'Ringnummer bereits vorhanden';

  /// de: 'Vogel konnte nicht erstellt werden'
  String get could_not_create_bird => 'Vogel konnte nicht erstellt werden';

  /// de: 'Kontaktnummer "{{number}}" existiert bereits'
  String contact_number_exists({required Object Number}) =>
      'Kontaktnummer "${Number}" existiert bereits';

  /// de: 'Kontakt konnte nicht erstellt werden'
  String get could_not_create_contact => 'Kontakt konnte nicht erstellt werden';
}

// Path: menu.sections
class TranslationsMenuSectionsDe {
  TranslationsMenuSectionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Hauptbereiche'
  String get main => 'Hauptbereiche';

  /// de: 'Auswertung'
  String get insights => 'Auswertung';

  /// de: 'Stammdaten'
  String get data => 'Stammdaten';

  /// de: 'Einstellungen'
  String get settings => 'Einstellungen';
}

// Path: menu.birds
class TranslationsMenuBirdsDe {
  TranslationsMenuBirdsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel'
  String get title => 'Vögel';

  /// de: 'Verwalte deine Vögel'
  String get description => 'Verwalte deine Vögel';
}

// Path: menu.contacts
class TranslationsMenuContactsDe {
  TranslationsMenuContactsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kontakte'
  String get title => 'Kontakte';

  /// de: 'Verwalte deine Kontakte'
  String get description => 'Verwalte deine Kontakte';
}

// Path: menu.breedings
class TranslationsMenuBreedingsDe {
  TranslationsMenuBreedingsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Züchtungen'
  String get title => 'Züchtungen';

  /// de: 'Aktive & vergangene Zuchtpaare'
  String get description => 'Aktive & vergangene Zuchtpaare';

  /// de: 'Zucht'
  String get short => 'Zucht';
}

// Path: menu.resources
class TranslationsMenuResourcesDe {
  TranslationsMenuResourcesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ressourcen'
  String get title => 'Ressourcen';

  /// de: 'Farben, Arten, Volieren'
  String get description => 'Farben, Arten, Volieren';
}

// Path: menu.finances
class TranslationsMenuFinancesDe {
  TranslationsMenuFinancesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Finanzen'
  String get title => 'Finanzen';

  /// de: 'Kassenbuch'
  String get description => 'Kassenbuch';
}

// Path: menu.csv_import
class TranslationsMenuCsvImportDe {
  TranslationsMenuCsvImportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'CSV Import'
  String get title => 'CSV Import';

  /// de: 'Importiere Daten aus CSV'
  String get description => 'Importiere Daten aus CSV';
}

// Path: menu.account
class TranslationsMenuAccountDe {
  TranslationsMenuAccountDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Konto'
  String get title => 'Konto';

  /// de: 'Dein Konto'
  String get description => 'Dein Konto';
}

// Path: menu.species
class TranslationsMenuSpeciesDe {
  TranslationsMenuSpeciesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Arten'
  String get title => 'Arten';

  /// de: 'Vogelarten verwalten'
  String get description => 'Vogelarten verwalten';
}

// Path: menu.cages
class TranslationsMenuCagesDe {
  TranslationsMenuCagesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Volieren'
  String get title => 'Volieren';

  /// de: 'Volieren & Käfige'
  String get description => 'Volieren & Käfige';
}

// Path: menu.colors
class TranslationsMenuColorsDe {
  TranslationsMenuColorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Farben'
  String get title => 'Farben';

  /// de: 'Farbschläge'
  String get description => 'Farbschläge';
}

// Path: menu.finance_categories
class TranslationsMenuFinanceCategoriesDe {
  TranslationsMenuFinanceCategoriesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Finanzkategorien'
  String get title => 'Finanzkategorien';

  /// de: 'Einnahme- und Ausgabe-Kategorien'
  String get description => 'Einnahme- und Ausgabe-Kategorien';
}

// Path: menu.home
class TranslationsMenuHomeDe {
  TranslationsMenuHomeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Heute'
  String get title => 'Heute';

  /// de: 'Überblick über Bestand und Bruten'
  String get description => 'Überblick über Bestand und Bruten';
}

// Path: menu.dashboard
class TranslationsMenuDashboardDe {
  TranslationsMenuDashboardDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Auswertung'
  String get title => 'Auswertung';

  /// de: 'Brut, Bestand und Finanzen über die Jahre'
  String get description => 'Brut, Bestand und Finanzen über die Jahre';
}

// Path: menu.more
class TranslationsMenuMoreDe {
  TranslationsMenuMoreDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Mehr'
  String get title => 'Mehr';

  /// de: 'Kontakte, Stammdaten und Einstellungen'
  String get description => 'Kontakte, Stammdaten und Einstellungen';
}

// Path: menu.detail_pane
class TranslationsMenuDetailPaneDe {
  TranslationsMenuDetailPaneDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Nichts ausgewählt'
  String get title => 'Nichts ausgewählt';

  /// de: 'Wähle links einen Eintrag aus, um die Details zu sehen.'
  String get message =>
      'Wähle links einen Eintrag aus, um die Details zu sehen.';
}

// Path: menu.passport_import
class TranslationsMenuPassportImportDe {
  TranslationsMenuPassportImportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogelpass importieren'
  String get title => 'Vogelpass importieren';

  /// de: 'Einen Vogel von einem anderen Züchter übernehmen'
  String get description => 'Einen Vogel von einem anderen Züchter übernehmen';

  /// de: 'Vogelpass'
  String get short => 'Vogelpass';
}

// Path: menu.trash
class TranslationsMenuTrashDe {
  TranslationsMenuTrashDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Papierkorb'
  String get title => 'Papierkorb';

  /// de: 'Gelöschtes 30 Tage lang wiederherstellen'
  String get description => 'Gelöschtes 30 Tage lang wiederherstellen';
}

// Path: menu.rail
class TranslationsMenuRailDe {
  TranslationsMenuRailDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Navigation erweitern'
  String get extend => 'Navigation erweitern';

  /// de: 'Navigation einklappen'
  String get collapse => 'Navigation einklappen';
}

// Path: dialog.discard_changes
class TranslationsDialogDiscardChangesDe {
  TranslationsDialogDiscardChangesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Änderungen verwerfen?'
  String get title => 'Änderungen verwerfen?';

  /// de: 'Deine Änderungen werden verworfen, bist du sicher?'
  String get content => 'Deine Änderungen werden verworfen, bist du sicher?';
}

// Path: dialog.delete_entry
class TranslationsDialogDeleteEntryDe {
  TranslationsDialogDeleteEntryDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Möchten Sie diesen Eintrag wirklich löschen?'
  String get content => 'Möchten Sie diesen Eintrag wirklich löschen?';
}

// Path: export.events
class TranslationsExportEventsDe {
  TranslationsExportEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '"{{fileName}}" erstellt.'
  String succeeded({required Object FileName}) => '"${FileName}" erstellt.';

  /// de: 'Export fehlgeschlagen: {{error}}'
  String failed({required Object Error}) => 'Export fehlgeschlagen: ${Error}';
}

// Path: export.format
class TranslationsExportFormatDe {
  TranslationsExportFormatDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Format'
  String get title => 'Format';

  late final TranslationsExportFormatCsvDe csv =
      TranslationsExportFormatCsvDe.internal(_root);
  late final TranslationsExportFormatPdfDe pdf =
      TranslationsExportFormatPdfDe.internal(_root);
}

// Path: export.preset
class TranslationsExportPresetDe {
  TranslationsExportPresetDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Umfang'
  String get title => 'Umfang';
}

// Path: export.pdf
class TranslationsExportPdfDe {
  TranslationsExportPdfDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Seite {{page}} von {{total}}'
  String page({required Object Page, required Object Total}) =>
      'Seite ${Page} von ${Total}';
}

// Path: export.header
class TranslationsExportHeaderDe {
  TranslationsExportHeaderDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'PDF-Briefkopf'
  String get title => 'PDF-Briefkopf';

  /// de: 'Kopfzeile für exportierte PDFs'
  String get subtitle => 'Kopfzeile für exportierte PDFs';

  /// de: 'Noch kein Briefkopf angelegt. Ohne Profil nutzt der Export den Namen der Liste und deine Profildaten.'
  String get list_empty =>
      'Noch kein Briefkopf angelegt. Ohne Profil nutzt der Export den Namen der Liste und deine Profildaten.';

  /// de: 'Briefkopf anlegen'
  String get add => 'Briefkopf anlegen';

  /// de: 'Neuer Briefkopf'
  String get new_name => 'Neuer Briefkopf';

  /// de: 'Ohne Briefkopf'
  String get none => 'Ohne Briefkopf';

  /// de: 'Standard'
  String get default_badge => 'Standard';

  /// de: 'Als Standard verwenden'
  String get set_default => 'Als Standard verwenden';

  /// de: 'Briefkopf löschen?'
  String get delete_title => 'Briefkopf löschen?';

  /// de: '"{{name}}" wird dauerhaft gelöscht.'
  String delete_content({required Object Name}) =>
      '"${Name}" wird dauerhaft gelöscht.';

  /// de: 'Briefkopf gelöscht.'
  String get deleted => 'Briefkopf gelöscht.';

  /// de: 'Briefkopf gespeichert.'
  String get saved => 'Briefkopf gespeichert.';

  /// de: 'Name des Profils'
  String get name_label => 'Name des Profils';

  /// de: 'z. B. Verein oder Verkauf'
  String get name_hint => 'z. B. Verein oder Verkauf';

  /// de: 'Anordnung'
  String get section_layout => 'Anordnung';

  /// de: 'Logo'
  String get section_logo => 'Logo';

  /// de: 'Texte'
  String get section_text => 'Texte';

  /// de: 'Angaben'
  String get section_meta => 'Angaben';

  /// de: 'Fußzeile'
  String get section_footer => 'Fußzeile';

  late final TranslationsExportHeaderLayoutDe layout =
      TranslationsExportHeaderLayoutDe.internal(_root);
  late final TranslationsExportHeaderLogoSizeDe logo_size =
      TranslationsExportHeaderLogoSizeDe.internal(_root);

  /// de: 'Logo wählen'
  String get logo_pick => 'Logo wählen';

  /// de: 'Logo ersetzen'
  String get logo_replace => 'Logo ersetzen';

  /// de: 'Logo entfernen'
  String get logo_remove => 'Logo entfernen';

  /// de: 'Titelzeile'
  String get title_label => 'Titelzeile';

  /// de: 'Unterzeile'
  String get subtitle_label => 'Unterzeile';

  /// de: 'Fußzeilentext'
  String get footer_label => 'Fußzeilentext';

  /// de: 'Adressblock anzeigen'
  String get address_show => 'Adressblock anzeigen';

  /// de: 'Eigener Adressblock'
  String get address_override_label => 'Eigener Adressblock';

  /// de: 'Leer lassen, um die Adresse aus deinem Profil zu nutzen'
  String get address_override_hint =>
      'Leer lassen, um die Adresse aus deinem Profil zu nutzen';

  /// de: 'Aus Profil übernehmen'
  String get address_from_profile => 'Aus Profil übernehmen';

  /// de: 'Datum anzeigen'
  String get show_date => 'Datum anzeigen';

  /// de: 'Anzahl anzeigen'
  String get show_count => 'Anzahl anzeigen';

  /// de: 'Aktive Filter anzeigen'
  String get show_filter => 'Aktive Filter anzeigen';

  /// de: 'Züchternummer anzeigen'
  String get show_breeder_number => 'Züchternummer anzeigen';

  /// de: 'Trennlinie anzeigen'
  String get show_divider => 'Trennlinie anzeigen';

  /// de: 'Seitenzahlen anzeigen'
  String get show_page_numbers => 'Seitenzahlen anzeigen';

  /// de: 'Platzhalter antippen zum Einfügen'
  String get placeholders_hint => 'Platzhalter antippen zum Einfügen';

  /// de: 'Vorschau'
  String get preview_title => 'Vorschau';

  /// de: 'Bestandsliste'
  String get preview_list => 'Bestandsliste';

  /// de: 'Art: Wellensittich'
  String get preview_filter => 'Art: Wellensittich';

  /// de: 'Die Vorschau öffnet sich als PDF in einem neuen Tab.'
  String get preview_browser_hint =>
      'Die Vorschau öffnet sich als PDF in einem neuen Tab.';

  /// de: 'Vorschau öffnen'
  String get preview_open => 'Vorschau öffnen';

  /// de: 'Vorschau konnte nicht erstellt werden.'
  String get preview_failed => 'Vorschau konnte nicht erstellt werden.';
}

// Path: export.summary
class TranslationsExportSummaryDe {
  TranslationsExportSummaryDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel'
  String get birds => 'Vögel';

  /// de: 'Paare'
  String get pairs => 'Paare';

  /// de: 'Schlupfquote'
  String get hatch_rate => 'Schlupfquote';

  /// de: 'Einnahmen'
  String get income => 'Einnahmen';

  /// de: 'Ausgaben'
  String get expense => 'Ausgaben';

  /// de: 'Saldo'
  String get net => 'Saldo';
}

// Path: export.lists
class TranslationsExportListsDe {
  TranslationsExportListsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Bestandsliste'
  String get birds => 'Bestandsliste';

  /// de: 'Zuchtpaare'
  String get breeding_pairs => 'Zuchtpaare';

  /// de: 'Finanzbuch'
  String get finances => 'Finanzbuch';
}

// Path: export.file_names
class TranslationsExportFileNamesDe {
  TranslationsExportFileNamesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'bestand'
  String get birds => 'bestand';

  /// de: 'zuchtpaare'
  String get breeding_pairs => 'zuchtpaare';

  /// de: 'finanzbuch'
  String get finances => 'finanzbuch';
}

// Path: export.presets
class TranslationsExportPresetsDe {
  TranslationsExportPresetsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsExportPresetsBirdsDe birds =
      TranslationsExportPresetsBirdsDe.internal(_root);
  late final TranslationsExportPresetsBreedingPairsDe breeding_pairs =
      TranslationsExportPresetsBreedingPairsDe.internal(_root);
  late final TranslationsExportPresetsFinancesDe finances =
      TranslationsExportPresetsFinancesDe.internal(_root);
}

// Path: export.columns
class TranslationsExportColumnsDe {
  TranslationsExportColumnsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsExportColumnsBirdDe bird =
      TranslationsExportColumnsBirdDe.internal(_root);
  late final TranslationsExportColumnsBreedingPairDe breeding_pair =
      TranslationsExportColumnsBreedingPairDe.internal(_root);
  late final TranslationsExportColumnsFinanceDe finance =
      TranslationsExportColumnsFinanceDe.internal(_root);
}

// Path: documents.cage_cards
class TranslationsDocumentsCageCardsDe {
  TranslationsDocumentsCageCardsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Käfigkarten'
  String get title => 'Käfigkarten';

  /// de: 'kaefigkarten'
  String get file_name => 'kaefigkarten';

  /// de: 'Käfigkarten drucken'
  String get print => 'Käfigkarten drucken';

  /// de: 'Käfigkarte drucken'
  String get print_one => 'Käfigkarte drucken';

  /// de: 'Zuchtpaar'
  String get pair => 'Zuchtpaar';

  /// de: 'Brut seit {{date}}'
  String brood_since({required Object Date}) => 'Brut seit ${Date}';

  /// de: '(one) {{{count}} Ei} (other) {{{count}} Eier}'
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Ei',
        other: '${Count} Eier',
      );

  /// de: '{{occupied}} von {{capacity}} Plätzen'
  String places({required Object Occupied, required Object Capacity}) =>
      '${Occupied} von ${Capacity} Plätzen';

  /// de: 'Vögel'
  String get birds => 'Vögel';

  /// de: 'Zurzeit leer'
  String get empty => 'Zurzeit leer';

  /// de: '+ {{count}} weitere'
  String more({required Object Count}) => '+ ${Count} weitere';

  /// de: 'Notizen'
  String get notes => 'Notizen';
}

// Path: documents.types
class TranslationsDocumentsTypesDe {
  TranslationsDocumentsTypesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final TranslationsDocumentsTypesProfileDe profile =
      TranslationsDocumentsTypesProfileDe.internal(_root);
  late final TranslationsDocumentsTypesPedigreeDe pedigree =
      TranslationsDocumentsTypesPedigreeDe.internal(_root);
  late final TranslationsDocumentsTypesSaleReceiptDe sale_receipt =
      TranslationsDocumentsTypesSaleReceiptDe.internal(_root);
}

// Path: documents.profile
class TranslationsDocumentsProfileDe {
  TranslationsDocumentsProfileDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Allgemein'
  String get section_general => 'Allgemein';

  /// de: 'Lebensdaten'
  String get section_lifecycle => 'Lebensdaten';

  /// de: 'Herkunft & Zucht'
  String get section_origin => 'Herkunft & Zucht';

  /// de: 'Kauf & Verkauf'
  String get section_commerce => 'Kauf & Verkauf';

  /// de: 'Notizen'
  String get section_notes => 'Notizen';
}

// Path: documents.pedigree
class TranslationsDocumentsPedigreeDe {
  TranslationsDocumentsPedigreeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Hiermit wird bestätigt, dass die Abstammung des oben genannten Vogels nach bestem Wissen korrekt wiedergegeben ist.'
  String get statement =>
      'Hiermit wird bestätigt, dass die Abstammung des oben genannten Vogels nach bestem Wissen korrekt wiedergegeben ist.';

  /// de: 'Züchter'
  String get breeder => 'Züchter';

  /// de: 'Züchternummer'
  String get breeder_number => 'Züchternummer';

  /// de: 'Ort, Datum, Unterschrift des Züchters'
  String get signature => 'Ort, Datum, Unterschrift des Züchters';
}

// Path: documents.receipt
class TranslationsDocumentsReceiptDe {
  TranslationsDocumentsReceiptDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Abgebende Person'
  String get seller => 'Abgebende Person';

  /// de: 'Übernehmende Person'
  String get buyer => 'Übernehmende Person';

  /// de: 'Angaben zum Vogel'
  String get bird_data => 'Angaben zum Vogel';

  /// de: 'Preis'
  String get price => 'Preis';

  /// de: 'Datum der Abgabe'
  String get date => 'Datum der Abgabe';

  /// de: 'Der oben beschriebene Vogel wird zum genannten Preis an die übernehmende Person abgegeben. Der Vogel befindet sich zum Zeitpunkt der Abgabe in einem gesunden Zustand.'
  String get statement =>
      'Der oben beschriebene Vogel wird zum genannten Preis an die übernehmende Person abgegeben. Der Vogel befindet sich zum Zeitpunkt der Abgabe in einem gesunden Zustand.';

  /// de: 'Ort, Datum, Unterschrift abgebende Person'
  String get signature_seller => 'Ort, Datum, Unterschrift abgebende Person';

  /// de: 'Ort, Datum, Unterschrift übernehmende Person'
  String get signature_buyer => 'Ort, Datum, Unterschrift übernehmende Person';
}

// Path: home.tasks
class TranslationsHomeTasksDe {
  TranslationsHomeTasksDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Heute zu tun'
  String get title => 'Heute zu tun';
}

// Path: home.stats
class TranslationsHomeStatsDe {
  TranslationsHomeStatsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vögel im Bestand'
  String get birds => 'Vögel im Bestand';

  /// de: 'Aktive Paare'
  String get pairs => 'Aktive Paare';

  /// de: 'Eier in Brut'
  String get eggs => 'Eier in Brut';

  /// de: 'Saldo diesen Monat'
  String get month_net => 'Saldo diesen Monat';

  /// de: '{{count}} im Verkauf'
  String for_sale({required Object Count}) => '${Count} im Verkauf';
}

// Path: home.actions
class TranslationsHomeActionsDe {
  TranslationsHomeActionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogel anlegen'
  String get add_bird => 'Vogel anlegen';

  /// de: 'Buchung erfassen'
  String get add_booking => 'Buchung erfassen';
}

// Path: home.hatches
class TranslationsHomeHatchesDe {
  TranslationsHomeHatchesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Erwarteter Schlupf'
  String get title => 'Erwarteter Schlupf';

  /// de: 'Ei {{number}}'
  String egg({required Object Number}) => 'Ei ${Number}';

  /// de: 'von {{count}}'
  String of_clutch({required Object Count}) => 'von ${Count}';

  /// de: 'heute'
  String get today => 'heute';

  /// de: '(one) {in {{count}} Tag} (other) {in {{count}} Tagen}'
  String in_days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'in ${Count} Tag',
        other: 'in ${Count} Tagen',
      );

  /// de: '(one) {{{count}} Tag überfällig} (other) {{{count}} Tage überfällig}'
  String overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Tag überfällig',
        other: '${Count} Tage überfällig',
      );

  /// de: 'Kalender'
  String get calendar => 'Kalender';

  /// de: 'morgen'
  String get tomorrow => 'morgen';
}

// Path: home.broods
class TranslationsHomeBroodsDe {
  TranslationsHomeBroodsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Laufende Bruten'
  String get title => 'Laufende Bruten';

  /// de: 'Tag {{day}}'
  String day({required Object Day}) => 'Tag ${Day}';

  /// de: '(one) {{{count}} Ei} (other) {{{count}} Eier}'
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Ei',
        other: '${Count} Eier',
      );

  /// de: 'Tag {{day}} von {{total}}'
  String progress({required Object Day, required Object Total}) =>
      'Tag ${Day} von ${Total}';

  /// de: '(one) {Schlupf {{count}} Tag überfällig} (other) {Schlupf {{count}} Tage überfällig}'
  String hatch_overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'Schlupf ${Count} Tag überfällig',
        other: 'Schlupf ${Count} Tage überfällig',
      );

  /// de: 'Nestlinge · Tag {{day}} von {{total}}'
  String rearing({required Object Day, required Object Total}) =>
      'Nestlinge · Tag ${Day} von ${Total}';

  /// de: 'Nestlinge · Tag {{day}}'
  String rearing_day({required Object Day}) => 'Nestlinge · Tag ${Day}';

  /// de: 'Alle Eier erledigt – Brut beenden?'
  String get finished => 'Alle Eier erledigt – Brut beenden?';

  /// de: '(one) {{{count}} Küken} (other) {{{count}} Küken}'
  String chicks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Küken',
        other: '${Count} Küken',
      );
}

// Path: home.empty
class TranslationsHomeEmptyDe {
  TranslationsHomeEmptyDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gerade läuft keine Brut'
  String get title => 'Gerade läuft keine Brut';

  /// de: 'Starte eine Brut bei einem Zuchtpaar – dann siehst du hier, wann die Küken schlüpfen.'
  String get body =>
      'Starte eine Brut bei einem Zuchtpaar – dann siehst du hier, wann die Küken schlüpfen.';

  /// de: 'Zu den Züchtungen'
  String get action => 'Zu den Züchtungen';
}

// Path: home.hero
class TranslationsHomeHeroDe {
  TranslationsHomeHeroDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '(one) {{{count}} Küken diese Woche} (other) {{{count}} Küken diese Woche}'
  String hatches_week({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Küken diese Woche',
        other: '${Count} Küken diese Woche',
      );

  /// de: '(one) {{{count}} Aufgabe am Nest} (other) {{{count}} Aufgaben am Nest}'
  String tasks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: '${Count} Aufgabe am Nest',
        other: '${Count} Aufgaben am Nest',
      );
}

// Path: calendar.empty
class TranslationsCalendarEmptyDe {
  TranslationsCalendarEmptyDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Keine Termine'
  String get title => 'Keine Termine';

  /// de: 'Sobald Eier erfasst sind und bei der Art Brut- und Nestlingsdauer hinterlegt sind, erscheinen hier Schlupf- und Ausfliegetermine.'
  String get body =>
      'Sobald Eier erfasst sind und bei der Art Brut- und Nestlingsdauer hinterlegt sind, erscheinen hier Schlupf- und Ausfliegetermine.';
}

// Path: reminders.kind
class TranslationsRemindersKindDe {
  TranslationsRemindersKindDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Schieren'
  String get candling => 'Schieren';

  /// de: 'Schlupf erwartet'
  String get hatch => 'Schlupf erwartet';

  /// de: 'Beringen'
  String get ringing => 'Beringen';

  /// de: 'Ausfliegen erwartet'
  String get fledge => 'Ausfliegen erwartet';
}

// Path: reminders.settings
class TranslationsRemindersSettingsDe {
  TranslationsRemindersSettingsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Erinnerungen'
  String get section => 'Erinnerungen';

  /// de: 'Zuchterinnerungen'
  String get enabled_title => 'Zuchterinnerungen';

  /// de: 'Morgens eine Benachrichtigung, wenn am Nest etwas ansteht'
  String get enabled_subtitle =>
      'Morgens eine Benachrichtigung, wenn am Nest etwas ansteht';

  /// de: 'Uhrzeit'
  String get time => 'Uhrzeit';

  /// de: 'Am {{day}}. Tag nach dem Legen'
  String candling_day({required Object Day}) => 'Am ${Day}. Tag nach dem Legen';

  /// de: 'Am {{day}}. Tag nach dem Schlupf'
  String ringing_day({required Object Day}) =>
      'Am ${Day}. Tag nach dem Schlupf';

  /// de: 'Nach der Brutdauer der Art'
  String get hatch_hint => 'Nach der Brutdauer der Art';

  /// de: 'Nach der Nestlingsdauer der Art'
  String get fledge_hint => 'Nach der Nestlingsdauer der Art';

  /// de: 'Einen Tag früher'
  String get earlier => 'Einen Tag früher';

  /// de: 'Einen Tag später'
  String get later => 'Einen Tag später';

  /// de: 'Benachrichtigungen sind für die App blockiert. Erlaube sie in den Systemeinstellungen.'
  String get permission_denied =>
      'Benachrichtigungen sind für die App blockiert. Erlaube sie in den Systemeinstellungen.';
}

// Path: stats.kpi
class TranslationsStatsKpiDe {
  TranslationsStatsKpiDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gelege'
  String get clutches => 'Gelege';

  /// de: 'Eier'
  String get laid => 'Eier';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';
}

// Path: stats.rate
class TranslationsStatsRateDe {
  TranslationsStatsRateDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Befruchtung'
  String get fertility => 'Befruchtung';

  /// de: 'Schlupf'
  String get hatch => 'Schlupf';

  /// de: 'Aufzucht'
  String get rearing => 'Aufzucht';
}

// Path: stats.empty
class TranslationsStatsEmptyDe {
  TranslationsStatsEmptyDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Noch keine Gelege'
  String get title => 'Noch keine Gelege';

  /// de: 'Sobald Bruten mit Eiern erfasst sind, siehst du hier, wie erfolgreich deine Paare sind.'
  String get body =>
      'Sobald Bruten mit Eiern erfasst sind, siehst du hier, wie erfolgreich deine Paare sind.';
}

// Path: dashboard.column
class TranslationsDashboardColumnDe {
  TranslationsDashboardColumnDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Jahr'
  String get year => 'Jahr';

  /// de: 'Nachzucht'
  String get bred => 'Nachzucht';

  /// de: 'Zukauf'
  String get bought => 'Zukauf';

  /// de: 'Verkauft'
  String get sold => 'Verkauft';

  /// de: 'Gestorben'
  String get died => 'Gestorben';

  /// de: 'Bestand'
  String get stock => 'Bestand';

  /// de: 'Einnahmen'
  String get income => 'Einnahmen';

  /// de: 'Ausgaben'
  String get expense => 'Ausgaben';

  /// de: 'Saldo'
  String get balance => 'Saldo';
}

// Path: dashboard.empty
class TranslationsDashboardEmptyDe {
  TranslationsDashboardEmptyDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Noch nichts auszuwerten'
  String get title => 'Noch nichts auszuwerten';

  /// de: 'Sobald Vögel, Bruten oder Buchungen erfasst sind, siehst du hier, wie sich deine Zucht über die Jahre entwickelt.'
  String get body =>
      'Sobald Vögel, Bruten oder Buchungen erfasst sind, siehst du hier, wie sich deine Zucht über die Jahre entwickelt.';
}

// Path: health.kind
class TranslationsHealthKindDe {
  TranslationsHealthKindDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gewicht'
  String get weight => 'Gewicht';

  /// de: 'Medikament'
  String get medication => 'Medikament';

  /// de: 'Impfung'
  String get vaccination => 'Impfung';

  /// de: 'Krankheit'
  String get illness => 'Krankheit';

  /// de: 'Pflege'
  String get care => 'Pflege';
}

// Path: health.field
class TranslationsHealthFieldDe {
  TranslationsHealthFieldDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Datum'
  String get date => 'Datum';

  /// de: 'Gewicht'
  String get weight => 'Gewicht';

  /// de: 'Bitte ein Gewicht eingeben.'
  String get weight_missing => 'Bitte ein Gewicht eingeben.';

  /// de: 'Medikament'
  String get name_medication => 'Medikament';

  /// de: 'Impfstoff'
  String get name_vaccination => 'Impfstoff';

  /// de: 'Befund'
  String get name_illness => 'Befund';

  /// de: 'Maßnahme'
  String get name_care => 'Maßnahme';

  /// de: 'Bitte ausfüllen.'
  String get name_missing => 'Bitte ausfüllen.';

  /// de: 'Dosis'
  String get dose => 'Dosis';

  /// de: 'z. B. 2 Tropfen ins Trinkwasser'
  String get dose_hint => 'z. B. 2 Tropfen ins Trinkwasser';

  /// de: 'Behandlung bis'
  String get ends_at => 'Behandlung bis';

  /// de: 'Einmalige Gabe'
  String get single_dose => 'Einmalige Gabe';
}

// Path: health.card
class TranslationsHealthCardDe {
  TranslationsHealthCardDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Noch nichts erfasst. Tippe auf +, um Gewicht, Medikamente, Impfungen, Krankheiten oder Pflege festzuhalten.'
  String get none =>
      'Noch nichts erfasst. Tippe auf +, um Gewicht, Medikamente, Impfungen, Krankheiten oder Pflege festzuhalten.';

  /// de: 'Gewicht'
  String get weight => 'Gewicht';

  /// de: 'Letzte Impfung'
  String get vaccination => 'Letzte Impfung';

  /// de: 'Verlauf'
  String get history => 'Verlauf';
}

// Path: health.empty
class TranslationsHealthEmptyDe {
  TranslationsHealthEmptyDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Noch keine Einträge'
  String get title => 'Noch keine Einträge';

  /// de: 'Halte Gewicht, Medikamente, Impfungen, Krankheiten und Pflege fest, damit du den Verlauf im Blick hast.'
  String get body =>
      'Halte Gewicht, Medikamente, Impfungen, Krankheiten und Pflege fest, damit du den Verlauf im Blick hast.';
}

// Path: passport.sheet
class TranslationsPassportSheetDe {
  TranslationsPassportSheetDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogel übergeben'
  String get title => 'Vogel übergeben';

  /// de: 'Erstellt einen Vogelpass als Datei, den du per Messenger, Mail oder AirDrop weitergibst.'
  String get subtitle =>
      'Erstellt einen Vogelpass als Datei, den du per Messenger, Mail oder AirDrop weitergibst.';

  /// de: 'Inhalt'
  String get contents => 'Inhalt';

  /// de: 'Lebenslauf (Schlupf, Ausfliegen, Tod)'
  String get lifecycle => 'Lebenslauf (Schlupf, Ausfliegen, Tod)';

  /// de: 'Legedatum'
  String get brood => 'Legedatum';

  /// de: 'Gesundheitsdaten'
  String get health => 'Gesundheitsdaten';

  /// de: 'Bilder'
  String get images => 'Bilder';

  /// de: 'Notizen'
  String get notes => 'Notizen';

  /// de: 'Oft privat, deshalb standardmäßig aus.'
  String get notes_hint => 'Oft privat, deshalb standardmäßig aus.';

  /// de: 'Ahnen'
  String get ancestors => 'Ahnen';

  /// de: 'Generationen'
  String get generations => 'Generationen';

  /// de: 'Basisdaten'
  String get detail_basic => 'Basisdaten';

  /// de: 'Vollständig'
  String get detail_full => 'Vollständig';

  /// de: 'Basisdaten: Ringnummer, Art, Farbe, Geschlecht, Schlupfjahr, Züchter.'
  String get detail_hint =>
      'Basisdaten: Ringnummer, Art, Farbe, Geschlecht, Schlupfjahr, Züchter.';

  /// de: 'Verkauf'
  String get sale => 'Verkauf';

  /// de: 'Preis (optional)'
  String get price => 'Preis (optional)';

  /// de: 'Als verkauft markieren'
  String get mark_sold => 'Als verkauft markieren';

  /// de: 'Als Einnahme buchen'
  String get book_income => 'Als Einnahme buchen';

  /// de: 'Kategorie'
  String get category => 'Kategorie';

  /// de: 'Vogelpass erstellen'
  String get action => 'Vogelpass erstellen';

  /// de: 'Als Datei'
  String get delivery_file => 'Als Datei';

  /// de: 'Per Link & QR-Code'
  String get delivery_link => 'Per Link & QR-Code';

  /// de: 'Der Käufer braucht ein kostenloses Konto. Als verkauft markiert und gebucht wird erst, wenn er die Übergabe annimmt.'
  String get link_hint =>
      'Der Käufer braucht ein kostenloses Konto. Als verkauft markiert und gebucht wird erst, wenn er die Übergabe annimmt.';

  /// de: 'Link erstellen'
  String get action_link => 'Link erstellen';

  /// de: 'Empfänger'
  String get recipient => 'Empfänger';

  /// de: 'Jeder mit Code oder QR-Code'
  String get recipient_anyone => 'Jeder mit Code oder QR-Code';

  /// de: 'Die Übergabe erscheint direkt in der App des Empfängers. Als verkauft markiert und gebucht wird erst, wenn er sie annimmt.'
  String get direct_hint =>
      'Die Übergabe erscheint direkt in der App des Empfängers. Als verkauft markiert und gebucht wird erst, wenn er sie annimmt.';

  /// de: 'Übergabe senden'
  String get action_direct => 'Übergabe senden';
}

// Path: passport.export
class TranslationsPassportExportDe {
  TranslationsPassportExportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogelpass geteilt'
  String get shared => 'Vogelpass geteilt';

  /// de: 'Der Vogelpass konnte nicht erstellt werden.'
  String get failed => 'Der Vogelpass konnte nicht erstellt werden.';

  /// de: 'Verkauf {{ring}}'
  String income_title({required Object Ring}) => 'Verkauf ${Ring}';
}

// Path: passport.import
class TranslationsPassportImportDe {
  TranslationsPassportImportDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogelpass importieren'
  String get title => 'Vogelpass importieren';

  /// de: 'Wähle eine Vogelpass-Datei (.bbpass.zip), die du von einem anderen Züchter bekommen hast. Vor dem Import siehst du, was übernommen wird.'
  String get intro =>
      'Wähle eine Vogelpass-Datei (.bbpass.zip), die du von einem anderen Züchter bekommen hast. Vor dem Import siehst du, was übernommen wird.';

  /// de: 'Datei auswählen'
  String get pick => 'Datei auswählen';

  /// de: 'Diese Datei ist kein Vogelpass.'
  String get not_a_passport => 'Diese Datei ist kein Vogelpass.';

  /// de: 'Dieser Vogelpass stammt aus einer neueren App-Version. Bitte aktualisiere die App.'
  String get newer_format =>
      'Dieser Vogelpass stammt aus einer neueren App-Version. Bitte aktualisiere die App.';

  /// de: 'Der Vogelpass ist beschädigt.'
  String get damaged => 'Der Vogelpass ist beschädigt.';

  /// de: 'Der Import ist fehlgeschlagen. Es wurde nichts übernommen.'
  String get failed =>
      'Der Import ist fehlgeschlagen. Es wurde nichts übernommen.';

  /// de: 'Dieser Vogel ist schon in deinem Bestand.'
  String get already_imported => 'Dieser Vogel ist schon in deinem Bestand.';

  /// de: 'Der Vogel ist bisher als Ahne bei dir gespeichert und wird jetzt in deinen Bestand übernommen.'
  String get takes_over =>
      'Der Vogel ist bisher als Ahne bei dir gespeichert und wird jetzt in deinen Bestand übernommen.';

  /// de: 'Von {{name}}'
  String from({required Object Name}) => 'Von ${Name}';

  /// de: 'Inhalt'
  String get contents => 'Inhalt';

  /// de: 'Ahnen: {{count}}'
  String ancestors({required Object Count}) => 'Ahnen: ${Count}';

  /// de: 'Bilder: {{count}}'
  String images({required Object Count}) => 'Bilder: ${Count}';

  /// de: 'Gesundheitseinträge: {{count}}'
  String health({required Object Count}) => 'Gesundheitseinträge: ${Count}';

  /// de: 'Schon vorhanden und wiederverwendet: {{count}} Ahnen'
  String known({required Object Count}) =>
      'Schon vorhanden und wiederverwendet: ${Count} Ahnen';

  /// de: 'Mögliche Übereinstimmungen'
  String get matches => 'Mögliche Übereinstimmungen';

  /// de: '{{ring}} gibt es schon in deinem Bestand. Verknüpfen?'
  String match({required Object Ring}) =>
      '${Ring} gibt es schon in deinem Bestand. Verknüpfen?';

  /// de: 'Neue Art: {{name}}'
  String new_species({required Object Name}) => 'Neue Art: ${Name}';

  /// de: 'Neue Farbe: {{name}}'
  String new_color({required Object Name}) => 'Neue Farbe: ${Name}';

  /// de: 'Verkäufer'
  String get seller => 'Verkäufer';

  /// de: 'Als neuen Kontakt anlegen'
  String get seller_new => 'Als neuen Kontakt anlegen';

  /// de: 'Nicht speichern'
  String get seller_none => 'Nicht speichern';

  /// de: 'Preis'
  String get price => 'Preis';

  /// de: 'Als Ausgabe buchen'
  String get book_expense => 'Als Ausgabe buchen';

  /// de: 'Kauf {{ring}}'
  String expense_title({required Object Ring}) => 'Kauf ${Ring}';

  /// de: 'Lege zuerst eine Ausgaben-Kategorie an, um den Kauf zu buchen.'
  String get no_category =>
      'Lege zuerst eine Ausgaben-Kategorie an, um den Kauf zu buchen.';

  /// de: 'Importieren'
  String get confirm => 'Importieren';

  /// de: '{{ring}} wurde übernommen.'
  String done({required Object Ring}) => '${Ring} wurde übernommen.';
}

// Path: trash.kinds
class TranslationsTrashKindsDe {
  TranslationsTrashKindsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogel'
  String get bird => 'Vogel';

  /// de: 'Zuchtpaar'
  String get breeding_pair => 'Zuchtpaar';

  /// de: 'Brut'
  String get brood => 'Brut';

  /// de: 'Kontakt'
  String get contact => 'Kontakt';
}

// Path: transfer.share
class TranslationsTransferShareDe {
  TranslationsTransferShareDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Übergabe bereit'
  String get title => 'Übergabe bereit';

  /// de: 'Übergabe-Code'
  String get code_label => 'Übergabe-Code';

  /// de: 'Gültig bis {{date}}'
  String valid_until({required Object Date}) => 'Gültig bis ${Date}';

  /// de: 'Der Käufer öffnet in Birdbreeder „Übergabe annehmen“ und gibt den Code ein.'
  String get instructions =>
      'Der Käufer öffnet in Birdbreeder „Übergabe annehmen“ und gibt den Code ein.';

  /// de: 'Code kopieren'
  String get copy => 'Code kopieren';

  /// de: 'Kopiert'
  String get copied => 'Kopiert';

  /// de: 'Teilen'
  String get share => 'Teilen';

  /// de: 'Ich übergebe dir einen Vogel in Birdbreeder. Öffne „Übergabe annehmen“ und gib diesen Code ein: {{code}}'
  String share_text({required Object Code}) =>
      'Ich übergebe dir einen Vogel in Birdbreeder. Öffne „Übergabe annehmen“ und gib diesen Code ein: ${Code}';

  /// de: 'Ich übergebe dir einen Vogel in Birdbreeder: {{link}} (Code {{code}})'
  String share_text_link({required Object Link, required Object Code}) =>
      'Ich übergebe dir einen Vogel in Birdbreeder: ${Link} (Code ${Code})';

  /// de: 'Fertig'
  String get done => 'Fertig';
}

// Path: transfer.list
class TranslationsTransferListDe {
  TranslationsTransferListDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Meine Übergaben'
  String get title => 'Meine Übergaben';

  /// de: 'Übergeben'
  String get tab_outgoing => 'Übergeben';

  /// de: 'Erhalten'
  String get tab_received => 'Erhalten';

  /// de: 'Keine offenen Übergaben'
  String get empty_outgoing => 'Keine offenen Übergaben';

  /// de: 'Noch keine angenommenen Übergaben'
  String get empty_received => 'Noch keine angenommenen Übergaben';

  /// de: 'Offen bis {{date}}'
  String status_open({required Object Date}) => 'Offen bis ${Date}';

  /// de: 'Angenommen am {{date}}'
  String status_accepted({required Object Date}) => 'Angenommen am ${Date}';

  /// de: 'Code zeigen'
  String get show_code => 'Code zeigen';

  /// de: 'Zurückziehen'
  String get revoke => 'Zurückziehen';

  /// de: 'Übergabe zurückziehen?'
  String get revoke_title => 'Übergabe zurückziehen?';

  /// de: 'Der Code funktioniert danach nicht mehr.'
  String get revoke_body => 'Der Code funktioniert danach nicht mehr.';

  /// de: 'Übergabe zurückgezogen'
  String get revoked => 'Übergabe zurückgezogen';

  /// de: 'Importieren'
  String get import_again => 'Importieren';

  /// de: 'Angenommene Übergaben übernommen: {{count}}'
  String reconciled({required Object Count}) =>
      'Angenommene Übergaben übernommen: ${Count}';

  /// de: 'Vogel'
  String get unknown_bird => 'Vogel';

  /// de: 'Erhalten ({{count}} neu)'
  String tab_received_new({required Object Count}) => 'Erhalten (${Count} neu)';

  /// de: 'an {{name}}'
  String to({required Object Name}) => 'an ${Name}';

  /// de: 'von {{name}}'
  String from({required Object Name}) => 'von ${Name}';

  /// de: 'Annehmen'
  String get accept => 'Annehmen';
}

// Path: transfer.accept
class TranslationsTransferAcceptDe {
  TranslationsTransferAcceptDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Übergabe annehmen'
  String get title => 'Übergabe annehmen';

  /// de: 'Übergabe-Code'
  String get code => 'Übergabe-Code';

  /// de: 'z. B. ABCDE-FGHJK'
  String get code_hint => 'z. B. ABCDE-FGHJK';

  /// de: 'Der Code hat 10 Zeichen'
  String get code_invalid => 'Der Code hat 10 Zeichen';

  /// de: 'Meinen Namen und meine Züchternummer an den Verkäufer senden'
  String get share_profile =>
      'Meinen Namen und meine Züchternummer an den Verkäufer senden';

  /// de: 'Annehmen und importieren'
  String get action => 'Annehmen und importieren';

  /// de: 'QR-Code scannen'
  String get scan => 'QR-Code scannen';

  /// de: 'Melde dich mit deinem Konto an, um die Übergabe anzunehmen. Ohne Konto kannst du den Vogel auf der Übergabe-Seite als Datei herunterladen.'
  String get sign_in_hint =>
      'Melde dich mit deinem Konto an, um die Übergabe anzunehmen. Ohne Konto kannst du den Vogel auf der Übergabe-Seite als Datei herunterladen.';

  /// de: 'Anmelden'
  String get sign_in => 'Anmelden';
}

// Path: transfer.events
class TranslationsTransferEventsDe {
  TranslationsTransferEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Übergabe erstellt'
  String get created => 'Übergabe erstellt';

  /// de: 'Die Übergabe konnte nicht erstellt werden'
  String get failed => 'Die Übergabe konnte nicht erstellt werden';

  /// de: 'Übergabe gesendet. Sie erscheint direkt in der App des Empfängers.'
  String get created_direct =>
      'Übergabe gesendet. Sie erscheint direkt in der App des Empfängers.';
}

// Path: transfer.errors
class TranslationsTransferErrorsDe {
  TranslationsTransferErrorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zu viele Versuche. Bitte versuche es später noch einmal'
  String get rate_limited =>
      'Zu viele Versuche. Bitte versuche es später noch einmal';

  /// de: 'Du hast schon 50 offene Übergaben. Ziehe zuerst eine zurück'
  String get too_many_open =>
      'Du hast schon 50 offene Übergaben. Ziehe zuerst eine zurück';

  /// de: 'Diesen Code gibt es nicht'
  String get unknown_code => 'Diesen Code gibt es nicht';

  /// de: 'Das ist deine eigene Übergabe'
  String get own_transfer => 'Das ist deine eigene Übergabe';

  /// de: 'Diese Übergabe ist abgelaufen, zurückgezogen oder schon angenommen'
  String get not_open =>
      'Diese Übergabe ist abgelaufen, zurückgezogen oder schon angenommen';

  /// de: 'Bitte melde dich erneut an'
  String get not_signed_in => 'Bitte melde dich erneut an';

  /// de: 'Der Server ist nicht erreichbar. Bitte prüfe deine Internetverbindung'
  String get network =>
      'Der Server ist nicht erreichbar. Bitte prüfe deine Internetverbindung';

  /// de: 'Das hat nicht geklappt. Bitte versuche es noch einmal'
  String get unknown => 'Das hat nicht geklappt. Bitte versuche es noch einmal';

  /// de: 'Dieser Kontakt ist mit keinem App-Konto verknüpft'
  String get not_linked => 'Dieser Kontakt ist mit keinem App-Konto verknüpft';
}

// Path: transfer.scan
class TranslationsTransferScanDe {
  TranslationsTransferScanDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'QR-Code scannen'
  String get title => 'QR-Code scannen';

  /// de: 'Halte die Kamera auf den QR-Code der Übergabe.'
  String get hint => 'Halte die Kamera auf den QR-Code der Übergabe.';

  /// de: 'Das ist kein Übergabe-Code.'
  String get not_a_transfer => 'Das ist kein Übergabe-Code.';

  /// de: 'Kein Zugriff auf die Kamera. Erlaube ihn in den Einstellungen oder gib den Code ein.'
  String get no_camera =>
      'Kein Zugriff auf die Kamera. Erlaube ihn in den Einstellungen oder gib den Code ein.';
}

// Path: transfer.link
class TranslationsTransferLinkDe {
  TranslationsTransferLinkDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Übergaben per Code brauchen ein Online-Konto. Lade den Vogel auf der Übergabe-Seite als Datei herunter.'
  String get no_account =>
      'Übergaben per Code brauchen ein Online-Konto. Lade den Vogel auf der Übergabe-Seite als Datei herunter.';
}

// Path: bestands.errors
class TranslationsBestandsErrorsDe {
  TranslationsBestandsErrorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Diesen Code gibt es nicht.'
  String get unknown_code => 'Diesen Code gibt es nicht.';

  /// de: 'Der Code wurde schon benutzt oder ist abgelaufen.'
  String get not_open => 'Der Code wurde schon benutzt oder ist abgelaufen.';

  /// de: 'Das ist ein Code für deinen eigenen Bestand.'
  String get own => 'Das ist ein Code für deinen eigenen Bestand.';

  /// de: 'Das darf nur der Inhaber.'
  String get not_owner => 'Das darf nur der Inhaber.';

  /// de: 'Zu viele Versuche. Bitte warte etwas.'
  String get rate_limited => 'Zu viele Versuche. Bitte warte etwas.';

  /// de: 'Keine Verbindung zum Server.'
  String get network => 'Keine Verbindung zum Server.';

  /// de: 'Das hat nicht geklappt. Bitte versuche es noch einmal.'
  String get unknown =>
      'Das hat nicht geklappt. Bitte versuche es noch einmal.';
}

// Path: demo_data.species
class TranslationsDemoDataSpeciesDe {
  TranslationsDemoDataSpeciesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kanarienvogel'
  String get canary => 'Kanarienvogel';

  /// de: 'Zebrafink'
  String get zebra_finch => 'Zebrafink';

  /// de: 'Wellensittich'
  String get budgerigar => 'Wellensittich';
}

// Path: demo_data.colors
class TranslationsDemoDataColorsDe {
  TranslationsDemoDataColorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gelb'
  String get yellow => 'Gelb';

  /// de: 'Rot intensiv'
  String get intense_red => 'Rot intensiv';

  /// de: 'Grün'
  String get green => 'Grün';

  /// de: 'Grau'
  String get grey => 'Grau';

  /// de: 'Weiß'
  String get white => 'Weiß';

  /// de: 'Himmelblau'
  String get sky_blue => 'Himmelblau';
}

// Path: demo_data.cages
class TranslationsDemoDataCagesDe {
  TranslationsDemoDataCagesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchtbox {{name}}'
  String breeding_box({required Object Name}) => 'Zuchtbox ${Name}';

  /// de: 'Flugvoliere'
  String get flight_aviary => 'Flugvoliere';

  /// de: 'Jungtiervoliere'
  String get young_aviary => 'Jungtiervoliere';

  /// de: 'Quarantäne'
  String get quarantine => 'Quarantäne';
}

// Path: demo_data.rooms
class TranslationsDemoDataRoomsDe {
  TranslationsDemoDataRoomsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuchtraum'
  String get breeding_room => 'Zuchtraum';

  /// de: 'Vogelzimmer'
  String get bird_room => 'Vogelzimmer';

  /// de: 'Keller'
  String get basement => 'Keller';
}

// Path: demo_data.death
class TranslationsDemoDataDeathDe {
  TranslationsDemoDataDeathDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Atemwegsinfektion'
  String get cause => 'Atemwegsinfektion';

  /// de: 'Nach kurzer Krankheit verstorben.'
  String get note => 'Nach kurzer Krankheit verstorben.';
}

// Path: demo_data.categories
class TranslationsDemoDataCategoriesDe {
  TranslationsDemoDataCategoriesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Futter & Zubehör'
  String get feed => 'Futter & Zubehör';

  /// de: 'Tierarzt'
  String get vet => 'Tierarzt';

  /// de: 'Vogelkauf'
  String get purchases => 'Vogelkauf';

  /// de: 'Vogelverkauf'
  String get sales => 'Vogelverkauf';
}

// Path: demo_data.bookings
class TranslationsDemoDataBookingsDe {
  TranslationsDemoDataBookingsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kanarienfutter 5 kg'
  String get canary_feed => 'Kanarienfutter 5 kg';

  /// de: 'Eifutter und Keimfutter'
  String get egg_feed => 'Eifutter und Keimfutter';

  /// de: 'Nistmaterial und Nestschalen'
  String get nest_material => 'Nistmaterial und Nestschalen';

  /// de: 'Bestandsuntersuchung'
  String get checkup => 'Bestandsuntersuchung';

  /// de: 'Wellensittich-Henne'
  String get budgerigar_hen => 'Wellensittich-Henne';

  /// de: 'Verkauf Kanarienhenne'
  String get canary_hen_sale => 'Verkauf Kanarienhenne';

  /// de: 'Zebrafinken-Paar'
  String get zebra_finch_pair => 'Zebrafinken-Paar';

  /// de: 'Wellensittich-Hahn'
  String get budgerigar_cock => 'Wellensittich-Hahn';
}

// Path: demo_data.health
class TranslationsDemoDataHealthDe {
  TranslationsDemoDataHealthDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Entwurmung'
  String get deworming => 'Entwurmung';

  /// de: '1 Tropfen in den Nacken'
  String get deworming_dose => '1 Tropfen in den Nacken';

  /// de: 'Pockenimpfung'
  String get pox_vaccination => 'Pockenimpfung';

  /// de: 'Leichte Erkältung'
  String get cold => 'Leichte Erkältung';

  /// de: 'Nach drei Tagen Rotlicht wieder fit.'
  String get cold_note => 'Nach drei Tagen Rotlicht wieder fit.';

  /// de: 'Krallen gekürzt'
  String get claws => 'Krallen gekürzt';
}

// Path: finances.categories.filters
class TranslationsFinancesCategoriesFiltersDe {
  TranslationsFinancesCategoriesFiltersDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Alle'
  String get all => 'Alle';

  /// de: 'Einnahmen'
  String get income => 'Einnahmen';

  /// de: 'Ausgaben'
  String get expense => 'Ausgaben';
}

// Path: finances.categories.groups
class TranslationsFinancesCategoriesGroupsDe {
  TranslationsFinancesCategoriesGroupsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Einnahmen'
  String get income => 'Einnahmen';

  /// de: 'Ausgaben'
  String get expense => 'Ausgaben';
}

// Path: finances.categories.kind_singular
class TranslationsFinancesCategoriesKindSingularDe {
  TranslationsFinancesCategoriesKindSingularDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Einnahme'
  String get income => 'Einnahme';

  /// de: 'Ausgabe'
  String get expense => 'Ausgabe';
}

// Path: finances.categories.pill
class TranslationsFinancesCategoriesPillDe {
  TranslationsFinancesCategoriesPillDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: '↑ EINNAHME'
  String get income => '↑ EINNAHME';

  /// de: '↓ AUSGABE'
  String get expense => '↓ AUSGABE';
}

// Path: finances.categories.detail
class TranslationsFinancesCategoriesDetailDe {
  TranslationsFinancesCategoriesDetailDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Buchungen'
  String get bookings_label => 'Buchungen';

  /// de: '6 Monate'
  String get six_months => '6 Monate';

  /// de: 'Ø pro Monat'
  String get avg_per_month => 'Ø pro Monat';

  /// de: 'Letzte Buchungen'
  String get recent_bookings => 'Letzte Buchungen';

  /// de: 'Keine Buchungen'
  String get no_bookings => 'Keine Buchungen';

  /// de: 'letzte 6 Monate'
  String get last_six_months_label => 'letzte 6 Monate';

  /// de: 'Verlauf · 6 Monate'
  String get course_six_months => 'Verlauf · 6 Monate';
}

// Path: finances.categories.months_short
class TranslationsFinancesCategoriesMonthsShortDe {
  TranslationsFinancesCategoriesMonthsShortDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Dez'
  String get dec => 'Dez';

  /// de: 'Jan'
  String get jan => 'Jan';

  /// de: 'Feb'
  String get feb => 'Feb';

  /// de: 'Mär'
  String get mar => 'Mär';

  /// de: 'Apr'
  String get apr => 'Apr';

  /// de: 'Mai'
  String get may => 'Mai';
}

// Path: account.online.events
class TranslationsAccountOnlineEventsDe {
  TranslationsAccountOnlineEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Angemeldet'
  String get signed_in => 'Angemeldet';

  /// de: 'Abgemeldet'
  String get signed_out => 'Abgemeldet';

  /// de: 'Dein Konto wurde gelöscht'
  String get deleted => 'Dein Konto wurde gelöscht';

  /// de: 'Wir haben dir eine Bestätigungsmail an {{email}} geschickt'
  String confirmation_sent({required Object Email}) =>
      'Wir haben dir eine Bestätigungsmail an ${Email} geschickt';

  /// de: 'Wir haben den Code verschickt'
  String get password_reset_sent => 'Wir haben den Code verschickt';

  /// de: 'Dein neues Passwort ist gespeichert'
  String get password_changed => 'Dein neues Passwort ist gespeichert';
}

// Path: account.online.errors
class TranslationsAccountOnlineErrorsDe {
  TranslationsAccountOnlineErrorsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'E-Mail-Adresse oder Passwort ist falsch'
  String get invalid_credentials => 'E-Mail-Adresse oder Passwort ist falsch';

  /// de: 'Bitte bestätige zuerst deine E-Mail-Adresse'
  String get email_not_confirmed =>
      'Bitte bestätige zuerst deine E-Mail-Adresse';

  /// de: 'Für diese E-Mail-Adresse gibt es schon ein Konto'
  String get email_taken => 'Für diese E-Mail-Adresse gibt es schon ein Konto';

  /// de: 'Das Passwort ist zu schwach'
  String get weak_password => 'Das Passwort ist zu schwach';

  /// de: 'Die E-Mail-Adresse ist ungültig'
  String get invalid_email => 'Die E-Mail-Adresse ist ungültig';

  /// de: 'Zu viele Versuche. Bitte versuche es später noch einmal'
  String get rate_limited =>
      'Zu viele Versuche. Bitte versuche es später noch einmal';

  /// de: 'Der Server ist nicht erreichbar. Bitte prüfe deine Internetverbindung'
  String get network =>
      'Der Server ist nicht erreichbar. Bitte prüfe deine Internetverbindung';

  /// de: 'Bitte melde dich erneut an'
  String get not_signed_in => 'Bitte melde dich erneut an';

  /// de: 'Das hat nicht geklappt. Bitte versuche es noch einmal'
  String get unknown => 'Das hat nicht geklappt. Bitte versuche es noch einmal';

  /// de: 'Der Code ist falsch oder abgelaufen'
  String get invalid_code => 'Der Code ist falsch oder abgelaufen';
}

// Path: account.online.sync
class TranslationsAccountOnlineSyncDe {
  TranslationsAccountOnlineSyncDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Sync'
  String get title => 'Sync';

  /// de: 'Für dieses Gerät noch nicht eingeschaltet'
  String get not_linked => 'Für dieses Gerät noch nicht eingeschaltet';

  /// de: 'Wird synchronisiert …'
  String get syncing => 'Wird synchronisiert …';

  /// de: 'Auf dem neuesten Stand'
  String get up_to_date => 'Auf dem neuesten Stand';

  /// de: 'Auf dem neuesten Stand · {{time}} Uhr'
  String synced_at({required Object Time}) =>
      'Auf dem neuesten Stand · ${Time} Uhr';

  /// de: 'Server nicht erreichbar, neuer Versuch um {{time}} Uhr'
  String failed({required Object Time}) =>
      'Server nicht erreichbar, neuer Versuch um ${Time} Uhr';

  /// de: 'Bitte melde dich erneut an'
  String get sign_in_required => 'Bitte melde dich erneut an';

  /// de: 'Jetzt synchronisieren'
  String get sync_now => 'Jetzt synchronisieren';

  /// de: 'Einschalten'
  String get turn_on => 'Einschalten';

  /// de: 'Diese App-Version wird nicht mehr unterstützt. Bitte aktualisiere die App, deine Änderungen bleiben gespeichert.'
  String get outdated =>
      'Diese App-Version wird nicht mehr unterstützt. Bitte aktualisiere die App, deine Änderungen bleiben gespeichert.';

  /// de: 'Neue Version nötig: Bitte lade die Seite neu. Deine Änderungen bleiben gespeichert.'
  String get outdated_web =>
      'Neue Version nötig: Bitte lade die Seite neu. Deine Änderungen bleiben gespeichert.';

  /// de: 'Aktualisieren'
  String get update => 'Aktualisieren';

  /// de: 'Dein Bestand ist auf dem Server nicht mehr vorhanden. Deine Daten sind auf diesem Gerät geblieben; schalte den Sync ein, um sie erneut hochzuladen.'
  String get gone =>
      'Dein Bestand ist auf dem Server nicht mehr vorhanden. Deine Daten sind auf diesem Gerät geblieben; schalte den Sync ein, um sie erneut hochzuladen.';

  /// de: 'Dieses Gerät war zu lange offline. Lade den Bestand neu vom Server, damit es wieder synchronisiert. Vorher wird ein Backup gespeichert.'
  String get resync_required =>
      'Dieses Gerät war zu lange offline. Lade den Bestand neu vom Server, damit es wieder synchronisiert. Vorher wird ein Backup gespeichert.';

  /// de: 'Neu laden'
  String get reload => 'Neu laden';
}

// Path: account.online.link
class TranslationsAccountOnlineLinkDe {
  TranslationsAccountOnlineLinkDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Sync einschalten'
  String get title => 'Sync einschalten';

  /// de: 'Dein Bestand mit {{birds}} aktiven Vögeln und {{records}} Einträgen wird mit deinem Konto verbunden und hochgeladen. Danach siehst du ihn auf allen deinen Geräten.'
  String upload_body({required Object Birds, required Object Records}) =>
      'Dein Bestand mit ${Birds} aktiven Vögeln und ${Records} Einträgen wird mit deinem Konto verbunden und hochgeladen. Danach siehst du ihn auf allen deinen Geräten.';

  /// de: 'Auf diesem Gerät liegen {{records}} Einträge, zum Beispiel aus einem Backup, und in deinem Konto gibt es schon einen Bestand. Beim Zusammenführen kommen die Einträge von hier zum Bestand deines Kontos dazu. Du siehst vorher, was sich ändert.'
  String adopt_body({required Object Records}) =>
      'Auf diesem Gerät liegen ${Records} Einträge, zum Beispiel aus einem Backup, und in deinem Konto gibt es schon einen Bestand. Beim Zusammenführen kommen die Einträge von hier zum Bestand deines Kontos dazu. Du siehst vorher, was sich ändert.';

  /// de: 'Daten hier verwerfen'
  String get discard_local => 'Daten hier verwerfen';

  /// de: 'Daten auf diesem Gerät verwerfen?'
  String get discard_title => 'Daten auf diesem Gerät verwerfen?';

  /// de: 'Die {{records}} Einträge auf diesem Gerät werden durch den Bestand aus deinem Konto ersetzt.'
  String discard_body({required Object Records}) =>
      'Die ${Records} Einträge auf diesem Gerät werden durch den Bestand aus deinem Konto ersetzt.';

  /// de: 'Zu deinem Konto gibt es schon einen Bestand. Er wird auf dieses Gerät geladen.'
  String get adopt_body_empty =>
      'Zu deinem Konto gibt es schon einen Bestand. Er wird auf dieses Gerät geladen.';

  /// de: 'Vorher wird automatisch ein Backup der Daten auf diesem Gerät angelegt.'
  String get backup_note =>
      'Vorher wird automatisch ein Backup der Daten auf diesem Gerät angelegt.';

  /// de: 'Im Browser gibt es kein Backup. Die Daten in diesem Browser gehen dabei verloren.'
  String get no_backup_warning =>
      'Im Browser gibt es kein Backup. Die Daten in diesem Browser gehen dabei verloren.';

  /// de: 'Hochladen und einschalten'
  String get confirm_upload => 'Hochladen und einschalten';

  /// de: 'Bestand übernehmen'
  String get confirm_adopt => 'Bestand übernehmen';

  /// de: 'Dein Bestand hat {{birds}} aktive Vögel, dein Tarif enthält {{limit}}. Alles wird synchronisiert und bleibt bearbeitbar; neue aktive Vögel kannst du erst mit einem größeren Tarif anlegen.'
  String over_limit({required Object Birds, required Object Limit}) =>
      'Dein Bestand hat ${Birds} aktive Vögel, dein Tarif enthält ${Limit}. Alles wird synchronisiert und bleibt bearbeitbar; neue aktive Vögel kannst du erst mit einem größeren Tarif anlegen.';

  /// de: 'Wird hochgeladen … {{sent}} von {{total}}'
  String uploading({required Object Sent, required Object Total}) =>
      'Wird hochgeladen … ${Sent} von ${Total}';

  /// de: 'Bestand wird geladen …'
  String get adopting => 'Bestand wird geladen …';

  /// de: 'Der Sync ist eingeschaltet.'
  String get done => 'Der Sync ist eingeschaltet.';

  /// de: 'Der Sync ist eingeschaltet. Der Rest wird im Hintergrund hochgeladen, sobald die Verbindung steht.'
  String get done_pending =>
      'Der Sync ist eingeschaltet. Der Rest wird im Hintergrund hochgeladen, sobald die Verbindung steht.';

  /// de: 'Das hat nicht geklappt. Bitte prüfe deine Internetverbindung und versuche es noch einmal.'
  String get failed =>
      'Das hat nicht geklappt. Bitte prüfe deine Internetverbindung und versuche es noch einmal.';

  /// de: 'Erneut versuchen'
  String get retry => 'Erneut versuchen';

  /// de: 'Fertig'
  String get close => 'Fertig';

  /// de: 'Zusammenführen …'
  String get merge_offer => 'Zusammenführen …';

  /// de: '(one) {Bei 1 davon weichen Angaben ab. Dort gilt der Stand in deinem Konto.} (other) {Bei {{n}} davon weichen Angaben ab. Dort gilt der Stand in deinem Konto.}'
  String merge_differing({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one:
            'Bei 1 davon weichen Angaben ab. Dort gilt der Stand in deinem Konto.',
        other:
            'Bei ${N} davon weichen Angaben ab. Dort gilt der Stand in deinem Konto.',
      );

  /// de: 'Zusammenführen'
  String get confirm_merge => 'Zusammenführen';

  /// de: 'Wird zusammengeführt …'
  String get merging => 'Wird zusammengeführt …';

  /// de: 'Zurück'
  String get back => 'Zurück';

  /// de: '(one) {1 Eintrag von diesem Gerät kommt zum Bestand deines Kontos dazu.} (other) {{{n}} Einträge von diesem Gerät kommen zum Bestand deines Kontos dazu.}'
  String merge_added({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one: '1 Eintrag von diesem Gerät kommt zum Bestand deines Kontos dazu.',
        other:
            '${N} Einträge von diesem Gerät kommen zum Bestand deines Kontos dazu.',
      );

  /// de: '(one) {1 Eintrag gibt es dort schon, zum Beispiel ein Vogel mit derselben Ringnummer oder eine Art mit demselben Namen.} (other) {{{n}} Einträge gibt es dort schon, zum Beispiel Vögel mit derselben Ringnummer oder Arten mit demselben Namen.}'
  String merge_matched({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        n,
        one:
            '1 Eintrag gibt es dort schon, zum Beispiel ein Vogel mit derselben Ringnummer oder eine Art mit demselben Namen.',
        other:
            '${N} Einträge gibt es dort schon, zum Beispiel Vögel mit derselben Ringnummer oder Arten mit demselben Namen.',
      );

  /// de: 'Im Browser gibt es kein Backup. Abweichende Angaben auf diesem Gerät gehen dabei verloren.'
  String get merge_no_backup =>
      'Im Browser gibt es kein Backup. Abweichende Angaben auf diesem Gerät gehen dabei verloren.';

  /// de: 'Die Daten auf diesem Gerät sind ein anderer Stand deines Bestands, zum Beispiel aus einem Backup. Welcher Stand soll gelten? Einträge, die es nur im Konto gibt, bleiben in beiden Fällen erhalten.'
  String get overwrite_body =>
      'Die Daten auf diesem Gerät sind ein anderer Stand deines Bestands, zum Beispiel aus einem Backup. Welcher Stand soll gelten? Einträge, die es nur im Konto gibt, bleiben in beiden Fällen erhalten.';

  /// de: 'Stand von diesem Gerät'
  String get confirm_overwrite => 'Stand von diesem Gerät';

  /// de: 'Stand aus dem Konto'
  String get keep_account => 'Stand aus dem Konto';
}

// Path: account.online.plan
class TranslationsAccountOnlinePlanDe {
  TranslationsAccountOnlinePlanDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Tarif: {{plan}}'
  String title({required Object Plan}) => 'Tarif: ${Plan}';

  /// de: '{{count}} von {{max}} aktiven Vögeln'
  String active_of({required Object Count, required Object Max}) =>
      '${Count} von ${Max} aktiven Vögeln';

  /// de: '{{count}} aktive Vögel'
  String active_unlimited({required Object Count}) => '${Count} aktive Vögel';

  /// de: 'Limit erreicht: Neue aktive Vögel kannst du erst wieder mit einem größeren Tarif anlegen, oder wenn du Vögel verkaufst oder entfernst. Alles andere bleibt wie gewohnt.'
  String get limit_reached =>
      'Limit erreicht: Neue aktive Vögel kannst du erst wieder mit einem größeren Tarif anlegen, oder wenn du Vögel verkaufst oder entfernst. Alles andere bleibt wie gewohnt.';

  late final TranslationsAccountOnlinePlanNamesDe names =
      TranslationsAccountOnlinePlanNamesDe.internal(_root);

  /// de: 'Dein Tarif erlaubt {{limit}} aktive Vögel. Verkaufe oder entferne Vögel oder wechsle den Tarif, um neue anzulegen.'
  String bird_blocked({required Object Limit}) =>
      'Dein Tarif erlaubt ${Limit} aktive Vögel. Verkaufe oder entferne Vögel oder wechsle den Tarif, um neue anzulegen.';
}

// Path: account.online.duplicates
class TranslationsAccountOnlineDuplicatesDe {
  TranslationsAccountOnlineDuplicatesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Mögliche Dubletten'
  String get title => 'Mögliche Dubletten';

  /// de: 'Keine Dubletten gefunden.'
  String get none => 'Keine Dubletten gefunden.';

  /// de: 'Diese Einträge wurden auf zwei Geräten getrennt angelegt und sehen gleich aus. Wähle den Eintrag, den du behalten willst. Alle Verweise wandern zu ihm, die anderen kommen in den Papierkorb.'
  String get intro =>
      'Diese Einträge wurden auf zwei Geräten getrennt angelegt und sehen gleich aus. Wähle den Eintrag, den du behalten willst. Alle Verweise wandern zu ihm, die anderen kommen in den Papierkorb.';

  /// de: 'Angelegt am {{date}}'
  String created({required Object Date}) => 'Angelegt am ${Date}';

  /// de: 'Behalten'
  String get keep => 'Behalten';

  /// de: 'Zusammenführen?'
  String get confirm_title => 'Zusammenführen?';

  /// de: '{{count}} weitere Einträge werden in diesen übernommen und in den Papierkorb verschoben.'
  String confirm_body({required Object Count}) =>
      '${Count} weitere Einträge werden in diesen übernommen und in den Papierkorb verschoben.';

  /// de: 'Zusammenführen'
  String get merge => 'Zusammenführen';

  /// de: 'Mögliche Dubletten: {{count}}'
  String row_title({required Object Count}) => 'Mögliche Dubletten: ${Count}';

  /// de: 'Nach dem Sync doppelt angelegte Einträge prüfen'
  String get row_subtitle => 'Nach dem Sync doppelt angelegte Einträge prüfen';

  late final TranslationsAccountOnlineDuplicatesKindsDe kinds =
      TranslationsAccountOnlineDuplicatesKindsDe.internal(_root);
}

// Path: account.online.reset
class TranslationsAccountOnlineResetDe {
  TranslationsAccountOnlineResetDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Neues Passwort setzen'
  String get title => 'Neues Passwort setzen';

  /// de: 'Gib die E-Mail-Adresse deines Kontos ein. Wir schicken dir einen Code, mit dem du ein neues Passwort setzt.'
  String get intro =>
      'Gib die E-Mail-Adresse deines Kontos ein. Wir schicken dir einen Code, mit dem du ein neues Passwort setzt.';

  /// de: 'Code anfordern'
  String get request => 'Code anfordern';

  /// de: 'Falls es zu {{email}} ein Konto gibt, ist eine Mail mit einem Code unterwegs. Schau auch im Spam-Ordner nach.'
  String sent({required Object Email}) =>
      'Falls es zu ${Email} ein Konto gibt, ist eine Mail mit einem Code unterwegs. Schau auch im Spam-Ordner nach.';

  /// de: 'Code aus der Mail'
  String get code => 'Code aus der Mail';

  /// de: 'Bitte den Code aus der Mail eingeben'
  String get code_missing => 'Bitte den Code aus der Mail eingeben';

  /// de: 'Neues Passwort'
  String get new_password => 'Neues Passwort';

  /// de: 'Passwort speichern'
  String get submit => 'Passwort speichern';

  /// de: 'Neuen Code anfordern'
  String get resend => 'Neuen Code anfordern';
}

// Path: backup.cloud.choose_folder_dialog
class TranslationsBackupCloudChooseFolderDialogDe {
  TranslationsBackupCloudChooseFolderDialogDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Cloud-Ordner wählen?'
  String get title => 'Cloud-Ordner wählen?';

  /// de: 'Damit automatische Backups gesichert werden können, wähle jetzt einen Ordner in deiner Cloud (z.B. Google Drive).'
  String get content =>
      'Damit automatische Backups gesichert werden können, wähle jetzt einen Ordner in deiner Cloud (z.B. Google Drive).';

  /// de: 'Ordner wählen'
  String get confirm => 'Ordner wählen';
}

// Path: backup.cloud.sync_after_change_dialog
class TranslationsBackupCloudSyncAfterChangeDialogDe {
  TranslationsBackupCloudSyncAfterChangeDialogDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Jetzt synchronisieren?'
  String get title => 'Jetzt synchronisieren?';

  /// de: 'Der Cloud-Ordner wurde geändert. Sollen deine aktuellen Daten jetzt dorthin gesichert werden?'
  String get content =>
      'Der Cloud-Ordner wurde geändert. Sollen deine aktuellen Daten jetzt dorthin gesichert werden?';

  /// de: 'Synchronisieren'
  String get confirm => 'Synchronisieren';
}

// Path: backup.cloud.interval
class TranslationsBackupCloudIntervalDe {
  TranslationsBackupCloudIntervalDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Auto-Backup-Intervall'
  String get label => 'Auto-Backup-Intervall';

  /// de: 'Wie oft beim App-Start automatisch gesichert wird'
  String get sub => 'Wie oft beim App-Start automatisch gesichert wird';

  /// de: 'Intervall wählen'
  String get sheet_title => 'Intervall wählen';

  /// de: 'Bei jedem Start'
  String get every_launch => 'Bei jedem Start';

  /// de: 'Täglich'
  String get daily => 'Täglich';

  /// de: 'Wöchentlich'
  String get weekly => 'Wöchentlich';

  /// de: 'Manuell'
  String get off => 'Manuell';
}

// Path: backup.cloud.status
class TranslationsBackupCloudStatusDe {
  TranslationsBackupCloudStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Zuletzt synchronisiert: heute'
  String get synced_today => 'Zuletzt synchronisiert: heute';

  /// de: '(one) {Zuletzt synchronisiert: vor 1 Tag} (other) {Zuletzt synchronisiert: vor {{count}} Tagen}'
  String synced_days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(
        count,
        one: 'Zuletzt synchronisiert: vor 1 Tag',
        other: 'Zuletzt synchronisiert: vor ${Count} Tagen',
      );

  /// de: 'Noch nicht synchronisiert'
  String get never => 'Noch nicht synchronisiert';

  /// de: 'Nicht bei iCloud angemeldet'
  String get unavailable_icloud => 'Nicht bei iCloud angemeldet';

  /// de: 'Kein Zugriff auf den Ordner – bitte neu wählen'
  String get unavailable_folder =>
      'Kein Zugriff auf den Ordner – bitte neu wählen';
}

// Path: backup.cloud.events
class TranslationsBackupCloudEventsDe {
  TranslationsBackupCloudEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Cloud-Ordner gesetzt: {{name}}'
  String location_chosen({required Object Name}) =>
      'Cloud-Ordner gesetzt: ${Name}';

  /// de: 'Kein Ordner gewählt'
  String get location_failed => 'Kein Ordner gewählt';

  /// de: 'In Cloud gesichert'
  String get sync_succeeded => 'In Cloud gesichert';

  /// de: 'Cloud-Sync fehlgeschlagen: {{error}}'
  String sync_failed({required Object Error}) =>
      'Cloud-Sync fehlgeschlagen: ${Error}';

  /// de: 'Nicht bei iCloud angemeldet'
  String get unavailable_icloud => 'Nicht bei iCloud angemeldet';

  /// de: 'Kein Zugriff auf den Cloud-Ordner. Bitte neu wählen.'
  String get unavailable_folder =>
      'Kein Zugriff auf den Cloud-Ordner. Bitte neu wählen.';
}

// Path: contacts.fields.title
class TranslationsContactsFieldsTitleDe {
  TranslationsContactsFieldsTitleDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Anrede'
  String get name => 'Anrede';

  /// de: 'Keine'
  String get none => 'Keine';

  /// de: 'Herr'
  String get mr => 'Herr';

  /// de: 'Frau'
  String get ms => 'Frau';
}

// Path: contacts.fields.app_user
class TranslationsContactsFieldsAppUserDe {
  TranslationsContactsFieldsAppUserDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Dieser Kontakt bin ich'
  String get title => 'Dieser Kontakt bin ich';

  /// de: 'Markiert den Kontakt als App-Nutzer.'
  String get sub_title => 'Markiert den Kontakt als App-Nutzer.';
}

// Path: breeding_pairs.stats.abbr
class TranslationsBreedingPairsStatsAbbrDe {
  TranslationsBreedingPairsStatsAbbrDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'LG'
  String get laid => 'LG';

  /// de: 'BF'
  String get fertilized => 'BF';

  /// de: 'GS'
  String get hatched => 'GS';

  /// de: 'AF'
  String get fledged => 'AF';
}

// Path: breeding_pairs.stats.label
class TranslationsBreedingPairsStatsLabelDe {
  TranslationsBreedingPairsStatsLabelDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Eier gelegt'
  String get laid => 'Eier gelegt';

  /// de: 'Befruchtet'
  String get fertilized => 'Befruchtet';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';
}

// Path: breeding_pairs.stats.legend
class TranslationsBreedingPairsStatsLegendDe {
  TranslationsBreedingPairsStatsLegendDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Legende'
  String get title => 'Legende';
}

// Path: resources.sort.by
class TranslationsResourcesSortByDe {
  TranslationsResourcesSortByDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Name'
  String get name => 'Name';

  /// de: 'Erstellt'
  String get created => 'Erstellt';

  /// de: 'Kapazität'
  String get capacity => 'Kapazität';

  /// de: 'Typ'
  String get kind => 'Typ';

  /// de: 'Lat. Name'
  String get lat_name => 'Lat. Name';

  /// de: 'Farbcode'
  String get hex => 'Farbcode';

  /// de: 'Bestand'
  String get stock => 'Bestand';
}

// Path: bird.sections.identification
class TranslationsBirdSectionsIdentificationDe {
  TranslationsBirdSectionsIdentificationDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Identifikation'
  String get title => 'Identifikation';

  /// de: 'Informationen zur Identifikation des Vogels'
  String get sub_title => 'Informationen zur Identifikation des Vogels';
}

// Path: bird.sections.keeping
class TranslationsBirdSectionsKeepingDe {
  TranslationsBirdSectionsKeepingDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Haltung'
  String get title => 'Haltung';

  /// de: 'Informationen zur Haltung des Vogels'
  String get sub_title => 'Informationen zur Haltung des Vogels';
}

// Path: bird.sections.status
class TranslationsBirdSectionsStatusDe {
  TranslationsBirdSectionsStatusDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Status'
  String get title => 'Status';

  /// de: 'Informationen zum Status des Vogels'
  String get sub_title => 'Informationen zum Status des Vogels';
}

// Path: bird.sections.sale
class TranslationsBirdSectionsSaleDe {
  TranslationsBirdSectionsSaleDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Verkauf'
  String get title => 'Verkauf';

  /// de: 'Informationen zum Verkauf des Vogels'
  String get sub_title => 'Informationen zum Verkauf des Vogels';
}

// Path: bird.sections.purchase
class TranslationsBirdSectionsPurchaseDe {
  TranslationsBirdSectionsPurchaseDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Kauf'
  String get title => 'Kauf';

  /// de: 'Informationen zum Kauf des Vogels'
  String get sub_title => 'Informationen zum Kauf des Vogels';
}

// Path: bird.sections.health
class TranslationsBirdSectionsHealthDe {
  TranslationsBirdSectionsHealthDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gesundheit'
  String get title => 'Gesundheit';

  /// de: 'Informationen zur Gesundheit des Vogels'
  String get sub_title => 'Informationen zur Gesundheit des Vogels';
}

// Path: bird.sections.life
class TranslationsBirdSectionsLifeDe {
  TranslationsBirdSectionsLifeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Lebensphase'
  String get title => 'Lebensphase';

  /// de: 'Informationen zur Lebensphase des Vogels'
  String get sub_title => 'Informationen zur Lebensphase des Vogels';

  /// de: 'Unbekannte Lebenszyklusdaten?'
  String get unknown_lifecycle_title => 'Unbekannte Lebenszyklusdaten?';

  /// de: 'Wenn die Lebenszyklusdaten nicht bekannt sind, aktivieren Sie diese Option.'
  String get unknown_lifecycle_sub_title =>
      'Wenn die Lebenszyklusdaten nicht bekannt sind, aktivieren Sie diese Option.';

  /// de: 'Wenn ein Geburtsdatum vorhanden ist, wird der Vogel als Erwachsen betrachtet. Wenn ein Sterbedatum vorhanden ist, wird der Vogel als Verstorben betrachtet.'
  String get unknown_lifecycle_description =>
      'Wenn ein Geburtsdatum vorhanden ist, wird der Vogel als Erwachsen betrachtet. Wenn ein Sterbedatum vorhanden ist, wird der Vogel als Verstorben betrachtet.';
}

// Path: bird.sections.notes
class TranslationsBirdSectionsNotesDe {
  TranslationsBirdSectionsNotesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Notizen'
  String get title => 'Notizen';

  /// de: 'Informationen zu den Notizen des Vogels'
  String get sub_title => 'Informationen zu den Notizen des Vogels';
}

// Path: bird.sections.photos
class TranslationsBirdSectionsPhotosDe {
  TranslationsBirdSectionsPhotosDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Fotos'
  String get title => 'Fotos';

  /// de: 'Fotos dieses Vogels verwalten'
  String get sub_title => 'Fotos dieses Vogels verwalten';

  /// de: 'Kamera'
  String get add_camera => 'Kamera';

  /// de: 'Galerie'
  String get add_gallery => 'Galerie';

  /// de: 'Speichere den Vogel zuerst, um Fotos hinzuzufügen.'
  String get save_first => 'Speichere den Vogel zuerst, um Fotos hinzuzufügen.';

  /// de: 'Noch keine Fotos'
  String get empty => 'Noch keine Fotos';

  /// de: 'Foto löschen?'
  String get delete_title => 'Foto löschen?';

  /// de: 'Löschen'
  String get delete_confirm => 'Löschen';

  /// de: 'Fotos verwalten'
  String get manage => 'Fotos verwalten';

  /// de: 'Foto aufnehmen'
  String get capture => 'Foto aufnehmen';

  /// de: 'oder aus Galerie wählen · mehrere möglich'
  String get capture_sub => 'oder aus Galerie wählen · mehrere möglich';

  /// de: 'Fotos dieses Vogels'
  String get section_label => 'Fotos dieses Vogels';

  /// de: 'Hinzufügen'
  String get add_tile => 'Hinzufügen';

  /// de: 'Titel'
  String get cover_badge => 'Titel';

  /// de: 'Als Titelbild festlegen'
  String get set_cover => 'Als Titelbild festlegen';

  /// de: 'Entfernen'
  String get remove => 'Entfernen';

  /// de: 'Kamera'
  String get source_camera => 'Kamera';

  /// de: 'Galerie'
  String get source_gallery => 'Galerie';

  /// de: 'Tippe auf ein Foto, um es groß anzuzeigen. Halte ein Foto gedrückt und ziehe es an eine andere Position – das erste Foto ist das Titelbild und erscheint in Listen und auf der Vogel-Detailseite.'
  String get hint =>
      'Tippe auf ein Foto, um es groß anzuzeigen. Halte ein Foto gedrückt und ziehe es an eine andere Position – das erste Foto ist das Titelbild und erscheint in Listen und auf der Vogel-Detailseite.';

  /// de: 'Fertig'
  String get done => 'Fertig';

  /// de: '{{count}} Foto'
  String count_preview_one({required Object Count}) => '${Count} Foto';

  /// de: '{{count}} Fotos'
  String count_preview_other({required Object Count}) => '${Count} Fotos';

  /// de: 'Foto wird geladen'
  String get loading => 'Foto wird geladen';

  /// de: 'Nur auf diesem Gerät – dein Tarif synchronisiert weniger Fotos pro Vogel'
  String get local_only =>
      'Nur auf diesem Gerät – dein Tarif synchronisiert weniger Fotos pro Vogel';
}

// Path: bird.sections.parent
class TranslationsBirdSectionsParentDe {
  TranslationsBirdSectionsParentDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Eltern'
  String get title => 'Eltern';

  /// de: 'Informationen zu den Eltern des Vogels'
  String get sub_title => 'Informationen zu den Eltern des Vogels';

  /// de: 'Ganzen Stammbaum ansehen'
  String get full_pedigree => 'Ganzen Stammbaum ansehen';
}

// Path: bird.sections.breeder
class TranslationsBirdSectionsBreederDe {
  TranslationsBirdSectionsBreederDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Züchter'
  String get title => 'Züchter';

  /// de: 'Informationen zum Züchter des Vogels'
  String get sub_title => 'Informationen zum Züchter des Vogels';
}

// Path: bird.sections.children
class TranslationsBirdSectionsChildrenDe {
  TranslationsBirdSectionsChildrenDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Nachkommen'
  String get title => 'Nachkommen';

  /// de: 'Informationen zu den Nachkommen des Vogels'
  String get sub_title => 'Informationen zu den Nachkommen des Vogels';
}

// Path: bird.profile.actions
class TranslationsBirdProfileActionsDe {
  TranslationsBirdProfileActionsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Umsetzen'
  String get move => 'Umsetzen';

  /// de: 'Fotos'
  String get photos => 'Fotos';

  /// de: 'Stammbaum'
  String get pedigree => 'Stammbaum';

  /// de: 'Verkaufen'
  String get sell => 'Verkaufen';

  /// de: 'Dokumente'
  String get documents => 'Dokumente';
}

// Path: bird.profile.cards
class TranslationsBirdProfileCardsDe {
  TranslationsBirdProfileCardsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Steckbrief'
  String get profile => 'Steckbrief';

  /// de: 'Abstammung'
  String get lineage => 'Abstammung';

  /// de: 'Zucht'
  String get breeding => 'Zucht';

  /// de: 'Lebensdaten'
  String get life => 'Lebensdaten';

  /// de: 'Handel'
  String get trade => 'Handel';

  /// de: 'Notizen'
  String get notes => 'Notizen';

  /// de: 'Lebenslauf'
  String get timeline => 'Lebenslauf';
}

// Path: bird.profile.rows
class TranslationsBirdProfileRowsDe {
  TranslationsBirdProfileRowsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ringnummer'
  String get ring => 'Ringnummer';

  /// de: 'Art'
  String get species => 'Art';

  /// de: 'Farbe'
  String get color => 'Farbe';

  /// de: 'Geschlecht'
  String get sex => 'Geschlecht';

  /// de: 'Besitzer'
  String get owner => 'Besitzer';

  /// de: 'Käfig'
  String get cage => 'Käfig';

  /// de: 'Vater'
  String get father => 'Vater';

  /// de: 'Mutter'
  String get mother => 'Mutter';

  /// de: 'Großeltern'
  String get grandparents => 'Großeltern';

  /// de: '{{known}} von 4 bekannt'
  String grandparents_known({required Object Known}) =>
      '${Known} von 4 bekannt';

  /// de: 'Züchter'
  String get breeder => 'Züchter';

  /// de: 'Aktueller Partner'
  String get partner => 'Aktueller Partner';

  /// de: 'Nachkommen'
  String get offspring => 'Nachkommen';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';

  /// de: 'Verstorben'
  String get died => 'Verstorben';

  /// de: 'Status'
  String get status => 'Status';

  /// de: 'Preis'
  String get price => 'Preis';

  /// de: 'Gekauft'
  String get bought => 'Gekauft';

  /// de: 'Verkauft'
  String get sold => 'Verkauft';

  /// de: 'Buchungen'
  String get bookings => 'Buchungen';
}

// Path: bird.profile.events
class TranslationsBirdProfileEventsDe {
  TranslationsBirdProfileEventsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ei gelegt'
  String get laid => 'Ei gelegt';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';

  /// de: 'Zugekauft'
  String get bought => 'Zugekauft';

  /// de: 'Gekauft von {{name}}'
  String bought_from({required Object Name}) => 'Gekauft von ${Name}';

  /// de: 'Zum Verkauf angeboten'
  String get listed => 'Zum Verkauf angeboten';

  /// de: 'Verkauft'
  String get sold => 'Verkauft';

  /// de: 'Verkauft an {{name}}'
  String sold_to({required Object Name}) => 'Verkauft an ${Name}';

  /// de: 'Brut gestartet'
  String get brood => 'Brut gestartet';

  /// de: 'Brut mit {{partner}} gestartet'
  String brood_with({required Object Partner}) =>
      'Brut mit ${Partner} gestartet';

  /// de: 'Verstorben'
  String get died => 'Verstorben';
}

// Path: bird.create.origin
class TranslationsBirdCreateOriginDe {
  TranslationsBirdCreateOriginDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Nachzucht'
  String get own => 'Nachzucht';

  /// de: 'Zugekauft'
  String get bought => 'Zugekauft';

  /// de: 'Sonstiges'
  String get other => 'Sonstiges';
}

// Path: common.sell.price
class TranslationsCommonSellPriceDe {
  TranslationsCommonSellPriceDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Tatsächlicher Verkaufspreis'
  String get kFinal => 'Tatsächlicher Verkaufspreis';

  /// de: 'Gewünschter Verkaufspreis'
  String get asking => 'Gewünschter Verkaufspreis';
}

// Path: export.format.csv
class TranslationsExportFormatCsvDe {
  TranslationsExportFormatCsvDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'CSV'
  String get label => 'CSV';

  /// de: 'Für Excel und Tabellen'
  String get description => 'Für Excel und Tabellen';
}

// Path: export.format.pdf
class TranslationsExportFormatPdfDe {
  TranslationsExportFormatPdfDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'PDF'
  String get label => 'PDF';

  /// de: 'Zum Drucken und Weitergeben'
  String get description => 'Zum Drucken und Weitergeben';
}

// Path: export.header.layout
class TranslationsExportHeaderLayoutDe {
  TranslationsExportHeaderLayoutDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Logo links'
  String get logo_left => 'Logo links';

  /// de: 'Zentriert'
  String get centered => 'Zentriert';

  /// de: 'Adresse links, Logo rechts'
  String get address_left_logo_right => 'Adresse links, Logo rechts';
}

// Path: export.header.logo_size
class TranslationsExportHeaderLogoSizeDe {
  TranslationsExportHeaderLogoSizeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Größe'
  String get label => 'Größe';

  /// de: 'Klein'
  String get small => 'Klein';

  /// de: 'Mittel'
  String get medium => 'Mittel';

  /// de: 'Groß'
  String get large => 'Groß';
}

// Path: export.presets.birds
class TranslationsExportPresetsBirdsDe {
  TranslationsExportPresetsBirdsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Übersicht'
  String get overview => 'Übersicht';

  /// de: 'Verkaufsliste'
  String get sale => 'Verkaufsliste';

  /// de: 'Vollständig'
  String get full => 'Vollständig';
}

// Path: export.presets.breeding_pairs
class TranslationsExportPresetsBreedingPairsDe {
  TranslationsExportPresetsBreedingPairsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Übersicht'
  String get overview => 'Übersicht';

  /// de: 'Vollständig'
  String get full => 'Vollständig';
}

// Path: export.presets.finances
class TranslationsExportPresetsFinancesDe {
  TranslationsExportPresetsFinancesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Buchungen'
  String get bookings => 'Buchungen';

  /// de: 'Vollständig'
  String get full => 'Vollständig';
}

// Path: export.columns.bird
class TranslationsExportColumnsBirdDe {
  TranslationsExportColumnsBirdDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Ringnummer'
  String get ring_number => 'Ringnummer';

  /// de: 'Art'
  String get species => 'Art';

  /// de: 'Farbe'
  String get color => 'Farbe';

  /// de: 'Voliere'
  String get cage => 'Voliere';

  /// de: 'Geschlecht'
  String get sex => 'Geschlecht';

  /// de: 'Gelegt am'
  String get laid_at => 'Gelegt am';

  /// de: 'Geschlüpft am'
  String get hatched_at => 'Geschlüpft am';

  /// de: 'Ausgeflogen am'
  String get fledged_at => 'Ausgeflogen am';

  /// de: 'Geboren am'
  String get born_at => 'Geboren am';

  /// de: 'Gestorben am'
  String get died_at => 'Gestorben am';

  /// de: 'Vater'
  String get father => 'Vater';

  /// de: 'Mutter'
  String get mother => 'Mutter';

  /// de: 'Züchter'
  String get breeder => 'Züchter';

  /// de: 'Züchternummer'
  String get breeder_number => 'Züchternummer';

  /// de: 'Besitzer'
  String get owner => 'Besitzer';

  /// de: 'Besitzernummer'
  String get owner_number => 'Besitzernummer';

  /// de: 'Gekauft am'
  String get bought_at => 'Gekauft am';

  /// de: 'Kaufpreis'
  String get bought_price => 'Kaufpreis';

  /// de: 'Gekauft von'
  String get bought_from => 'Gekauft von';

  /// de: 'Verkaufsstatus'
  String get sale_status => 'Verkaufsstatus';

  /// de: 'Angebotspreis'
  String get asking_price => 'Angebotspreis';

  /// de: 'Endpreis'
  String get final_price => 'Endpreis';

  /// de: 'Verkauft am'
  String get sold_at => 'Verkauft am';

  /// de: 'Verkauft an'
  String get sold_to => 'Verkauft an';

  /// de: 'Notizen'
  String get notes => 'Notizen';
}

// Path: export.columns.breeding_pair
class TranslationsExportColumnsBreedingPairDe {
  TranslationsExportColumnsBreedingPairDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vater (Ring)'
  String get father_ring => 'Vater (Ring)';

  /// de: 'Vater (Art)'
  String get father_species => 'Vater (Art)';

  /// de: 'Mutter (Ring)'
  String get mother_ring => 'Mutter (Ring)';

  /// de: 'Mutter (Art)'
  String get mother_species => 'Mutter (Art)';

  /// de: 'Voliere'
  String get cage => 'Voliere';

  /// de: 'Status'
  String get status => 'Status';

  /// de: 'Beginn'
  String get start => 'Beginn';

  /// de: 'Ende'
  String get end => 'Ende';

  /// de: 'Bruten'
  String get broods => 'Bruten';

  /// de: 'Gelegt'
  String get laid => 'Gelegt';

  /// de: 'Befruchtet'
  String get fertilized => 'Befruchtet';

  /// de: 'Geschlüpft'
  String get hatched => 'Geschlüpft';

  /// de: 'Ausgeflogen'
  String get fledged => 'Ausgeflogen';

  /// de: 'Notizen'
  String get notes => 'Notizen';
}

// Path: export.columns.finance
class TranslationsExportColumnsFinanceDe {
  TranslationsExportColumnsFinanceDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Datum'
  String get date => 'Datum';

  /// de: 'Titel'
  String get title => 'Titel';

  /// de: 'Kategorie'
  String get category => 'Kategorie';

  /// de: 'Art'
  String get kind => 'Art';

  /// de: 'Betrag'
  String get amount => 'Betrag';

  /// de: 'Vogel'
  String get bird => 'Vogel';

  /// de: 'Notizen'
  String get notes => 'Notizen';
}

// Path: documents.types.profile
class TranslationsDocumentsTypesProfileDe {
  TranslationsDocumentsTypesProfileDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Steckbrief'
  String get label => 'Steckbrief';

  /// de: 'Alle Stammdaten auf einer Seite'
  String get description => 'Alle Stammdaten auf einer Seite';

  /// de: 'steckbrief'
  String get file_name => 'steckbrief';
}

// Path: documents.types.pedigree
class TranslationsDocumentsTypesPedigreeDe {
  TranslationsDocumentsTypesPedigreeDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Abstammungsnachweis'
  String get label => 'Abstammungsnachweis';

  /// de: 'Ahnentafel über drei Generationen'
  String get description => 'Ahnentafel über drei Generationen';

  /// de: 'abstammungsnachweis'
  String get file_name => 'abstammungsnachweis';
}

// Path: documents.types.sale_receipt
class TranslationsDocumentsTypesSaleReceiptDe {
  TranslationsDocumentsTypesSaleReceiptDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Abgabebeleg'
  String get label => 'Abgabebeleg';

  /// de: 'Beleg für Verkauf oder Abgabe'
  String get description => 'Beleg für Verkauf oder Abgabe';

  /// de: 'abgabebeleg'
  String get file_name => 'abgabebeleg';
}

// Path: account.online.plan.names
class TranslationsAccountOnlinePlanNamesDe {
  TranslationsAccountOnlinePlanNamesDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Gratis'
  String get free => 'Gratis';

  /// de: 'Abo S'
  String get s => 'Abo S';

  /// de: 'Abo M'
  String get m => 'Abo M';

  /// de: 'Abo L'
  String get l => 'Abo L';

  /// de: 'Intern'
  String get internal => 'Intern';
}

// Path: account.online.duplicates.kinds
class TranslationsAccountOnlineDuplicatesKindsDe {
  TranslationsAccountOnlineDuplicatesKindsDe.internal(this._root);

  final Translations _root; // ignore: unused_field

  // Translations

  /// de: 'Vogel'
  String get bird => 'Vogel';

  /// de: 'Kontakt'
  String get contact => 'Kontakt';

  /// de: 'Art'
  String get species => 'Art';

  /// de: 'Farbe'
  String get color => 'Farbe';
}
