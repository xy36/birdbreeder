///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsIt extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsIt(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.it,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <it>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsIt _root = this; // ignore: unused_field

  @override
  TranslationsIt $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsIt(meta: meta ?? this.$meta);

  // Translations
  @override
  late final _TranslationsAppIt app = _TranslationsAppIt._(_root);
  @override
  late final _TranslationsOnboardingIt onboarding =
      _TranslationsOnboardingIt._(_root);
  @override
  late final _TranslationsFinancesIt finances =
      _TranslationsFinancesIt._(_root);
  @override
  late final _TranslationsAccountIt account = _TranslationsAccountIt._(_root);
  @override
  late final _TranslationsBackupIt backup = _TranslationsBackupIt._(_root);
  @override
  late final _TranslationsBreedingsIt breedings =
      _TranslationsBreedingsIt._(_root);
  @override
  late final _TranslationsColorsIt colors = _TranslationsColorsIt._(_root);
  @override
  late final _TranslationsCagesIt cages = _TranslationsCagesIt._(_root);
  @override
  late final _TranslationsSpeciesIt species = _TranslationsSpeciesIt._(_root);
  @override
  late final _TranslationsContactsIt contacts =
      _TranslationsContactsIt._(_root);
  @override
  late final _TranslationsBreedingPlannerIt breeding_planner =
      _TranslationsBreedingPlannerIt._(_root);
  @override
  late final _TranslationsBreedingPairsIt breeding_pairs =
      _TranslationsBreedingPairsIt._(_root);
  @override
  late final _TranslationsResourcesIt resources =
      _TranslationsResourcesIt._(_root);
  @override
  late final _TranslationsBirdsIt birds = _TranslationsBirdsIt._(_root);
  @override
  late final _TranslationsPedigreeIt pedigree =
      _TranslationsPedigreeIt._(_root);
  @override
  late final _TranslationsInbreedingIt inbreeding =
      _TranslationsInbreedingIt._(_root);
  @override
  late final _TranslationsBirdIt bird = _TranslationsBirdIt._(_root);
  @override
  late final _TranslationsPairDetailIt pair_detail =
      _TranslationsPairDetailIt._(_root);
  @override
  late final _TranslationsBroodIt brood = _TranslationsBroodIt._(_root);
  @override
  late final _TranslationsEggIt egg = _TranslationsEggIt._(_root);
  @override
  late final _TranslationsCommonIt common = _TranslationsCommonIt._(_root);
  @override
  late final _TranslationsAuthIt auth = _TranslationsAuthIt._(_root);
  @override
  late final _TranslationsCsvImportIt csv_import =
      _TranslationsCsvImportIt._(_root);
  @override
  late final _TranslationsMenuIt menu = _TranslationsMenuIt._(_root);
  @override
  late final _TranslationsErrorIt error = _TranslationsErrorIt._(_root);
  @override
  late final _TranslationsDialogIt dialog = _TranslationsDialogIt._(_root);
  @override
  late final _TranslationsPopUpMenuIt pop_up_menu =
      _TranslationsPopUpMenuIt._(_root);
  @override
  late final _TranslationsExportIt export = _TranslationsExportIt._(_root);
  @override
  late final _TranslationsDocumentsIt documents =
      _TranslationsDocumentsIt._(_root);
  @override
  late final _TranslationsSnackbarsIt snackbars =
      _TranslationsSnackbarsIt._(_root);
  @override
  late final _TranslationsHomeIt home = _TranslationsHomeIt._(_root);
  @override
  late final _TranslationsCalendarIt calendar =
      _TranslationsCalendarIt._(_root);
  @override
  late final _TranslationsRemindersIt reminders =
      _TranslationsRemindersIt._(_root);
  @override
  late final _TranslationsStatsIt stats = _TranslationsStatsIt._(_root);
  @override
  late final _TranslationsDashboardIt dashboard =
      _TranslationsDashboardIt._(_root);
  @override
  late final _TranslationsHealthIt health = _TranslationsHealthIt._(_root);
  @override
  late final _TranslationsPassportIt passport =
      _TranslationsPassportIt._(_root);
  @override
  late final _TranslationsTrashIt trash = _TranslationsTrashIt._(_root);
  @override
  late final _TranslationsTransferIt transfer =
      _TranslationsTransferIt._(_root);
  @override
  late final _TranslationsWebUpdateIt web_update =
      _TranslationsWebUpdateIt._(_root);
  @override
  late final _TranslationsWebTabsIt web_tabs = _TranslationsWebTabsIt._(_root);
  @override
  late final _TranslationsBestandsIt bestands =
      _TranslationsBestandsIt._(_root);
  @override
  late final _TranslationsGateIt gate = _TranslationsGateIt._(_root);
  @override
  late final _TranslationsForeignBirdsIt foreign_birds =
      _TranslationsForeignBirdsIt._(_root);
  @override
  late final _TranslationsDemoDataIt demo_data =
      _TranslationsDemoDataIt._(_root);
}

// Path: app
class _TranslationsAppIt extends TranslationsAppDe {
  _TranslationsAppIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Birdbreeder';
}

// Path: onboarding
class _TranslationsOnboardingIt extends TranslationsOnboardingDe {
  _TranslationsOnboardingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Configura il profilo';
  @override
  String get subtitle =>
      'Crea il tuo profilo. Viene usato come utente dell\'app, ad esempio per contrassegnare i tuoi uccelli.';
  @override
  String get first_name => 'Nome';
  @override
  String get last_name => 'Cognome';
  @override
  String get last_name_required => 'Inserisci un cognome.';
  @override
  String get breeder_number => 'Numero allevatore';
  @override
  String get breeder_number_required => 'Inserisci un numero allevatore.';
  @override
  String get save => 'Salva profilo';
  @override
  String get or => 'oppure';
  @override
  String get restore_backup => 'Ripristina backup';
}

// Path: finances
class _TranslationsFinancesIt extends TranslationsFinancesDe {
  _TranslationsFinancesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Finanze';
  @override
  String get overview => 'Panoramica';
  @override
  late final _TranslationsFinancesCategoriesIt categories =
      _TranslationsFinancesCategoriesIt._(_root);
  @override
  String get delete => 'Eliminare la voce?';
  @override
  late final _TranslationsFinancesAddIt add =
      _TranslationsFinancesAddIt._(_root);
  @override
  late final _TranslationsFinancesKindIt kind =
      _TranslationsFinancesKindIt._(_root);
  @override
  late final _TranslationsFinancesSummaryIt summary =
      _TranslationsFinancesSummaryIt._(_root);
  @override
  late final _TranslationsFinancesViewIt view =
      _TranslationsFinancesViewIt._(_root);
  @override
  late final _TranslationsFinancesScopeIt scope =
      _TranslationsFinancesScopeIt._(_root);
  @override
  late final _TranslationsFinancesFilterIt filter =
      _TranslationsFinancesFilterIt._(_root);
  @override
  late final _TranslationsFinancesSortingIt sorting =
      _TranslationsFinancesSortingIt._(_root);
  @override
  late final _TranslationsFinancesPriceBookingIt price_booking =
      _TranslationsFinancesPriceBookingIt._(_root);
}

// Path: account
class _TranslationsAccountIt extends TranslationsAccountDe {
  _TranslationsAccountIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Account';
  @override
  String get logout => 'Esci';
  @override
  String get switch_to_local => 'Passa alla modalità locale';
  @override
  late final _TranslationsAccountSwitchToLocalDialogIt switch_to_local_dialog =
      _TranslationsAccountSwitchToLocalDialogIt._(_root);
  @override
  late final _TranslationsAccountLocalModeIt local_mode =
      _TranslationsAccountLocalModeIt._(_root);
  @override
  late final _TranslationsAccountAppearanceIt appearance =
      _TranslationsAccountAppearanceIt._(_root);
  @override
  late final _TranslationsAccountLanguageIt language =
      _TranslationsAccountLanguageIt._(_root);
  @override
  late final _TranslationsAccountCurrencyIt currency =
      _TranslationsAccountCurrencyIt._(_root);
  @override
  late final _TranslationsAccountProfileIt profile =
      _TranslationsAccountProfileIt._(_root);
  @override
  late final _TranslationsAccountUserIt user =
      _TranslationsAccountUserIt._(_root);
  @override
  late final _TranslationsAccountEventsIt events =
      _TranslationsAccountEventsIt._(_root);
  @override
  late final _TranslationsAccountDemoIt demo =
      _TranslationsAccountDemoIt._(_root);
  @override
  late final _TranslationsAccountOnlineIt online =
      _TranslationsAccountOnlineIt._(_root);
  @override
  late final _TranslationsAccountBrowserDataIt browser_data =
      _TranslationsAccountBrowserDataIt._(_root);
  @override
  late final _TranslationsAccountPriceBookingIt price_booking =
      _TranslationsAccountPriceBookingIt._(_root);
  @override
  late final _TranslationsAccountInstallIt install =
      _TranslationsAccountInstallIt._(_root);
}

// Path: backup
class _TranslationsBackupIt extends TranslationsBackupDe {
  _TranslationsBackupIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Backup';
  @override
  String get page_title => 'Backup';
  @override
  String get empty => 'Nessun backup presente.';
  @override
  String get loading => 'Caricamento…';
  @override
  String get no_backup_yet => 'Nessun backup';
  @override
  String last_backup({required Object Date}) => 'Ultimo backup: ${Date}';
  @override
  late final _TranslationsBackupExternalIt external =
      _TranslationsBackupExternalIt._(_root);
  @override
  late final _TranslationsBackupActionsIt actions =
      _TranslationsBackupActionsIt._(_root);
  @override
  String get manual_section => 'Backup manuale';
  @override
  String get last_backup_label => 'Ultimo backup';
  @override
  String get no_backup_size => 'Nessun backup';
  @override
  String get create_hint =>
      'Apre la finestra di condivisione – scegli Drive, File, e-mail o simili. Le foto sono incluse.';
  @override
  String get restore_hint =>
      'Ad es. dopo il cambio di dispositivo – ripristina uno stato precedente.';
  @override
  late final _TranslationsBackupRestoreSheetIt restore_sheet =
      _TranslationsBackupRestoreSheetIt._(_root);
  @override
  late final _TranslationsBackupMenuIt menu =
      _TranslationsBackupMenuIt._(_root);
  @override
  late final _TranslationsBackupDeleteDialogIt delete_dialog =
      _TranslationsBackupDeleteDialogIt._(_root);
  @override
  late final _TranslationsBackupRestoreDialogIt restore_dialog =
      _TranslationsBackupRestoreDialogIt._(_root);
  @override
  late final _TranslationsBackupReminderIt reminder =
      _TranslationsBackupReminderIt._(_root);
  @override
  late final _TranslationsBackupEventsIt events =
      _TranslationsBackupEventsIt._(_root);
  @override
  late final _TranslationsBackupCloudIt cloud =
      _TranslationsBackupCloudIt._(_root);
  @override
  late final _TranslationsBackupBrowserIt browser =
      _TranslationsBackupBrowserIt._(_root);
}

// Path: breedings
class _TranslationsBreedingsIt extends TranslationsBreedingsDe {
  _TranslationsBreedingsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Allevamenti';
}

// Path: colors
class _TranslationsColorsIt extends TranslationsColorsDe {
  _TranslationsColorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Colori';
  @override
  String get add => 'Aggiungi colore';
  @override
  String get edit => 'Modifica colore';
  @override
  String get select => 'Seleziona colore';
  @override
  String get pick => 'Seleziona colore';
  @override
  String get delete => 'Eliminare il colore?';
  @override
  String get color => 'Colore';
  @override
  String get list_title => 'Varietà di colore';
  @override
  String get value_label => 'Valore colore';
  @override
  String get genetics_section => 'Genetica (facoltativo)';
  @override
  String get inheritance_label => 'Ereditarietà';
  @override
  String get inheritance_hint => 'ad es. autosomica dominante';
  @override
  String get birds_with_color => 'Uccelli con questo colore';
  @override
  String get no_birds_with_color => 'Nessun uccello con questo colore';
  @override
  String get empty => 'Nessun colore';
  @override
  String get detail_title => 'Colore';
  @override
  late final _TranslationsColorsStatsIt stats =
      _TranslationsColorsStatsIt._(_root);
  @override
  String get add_new => 'Nuovo colore';
}

// Path: cages
class _TranslationsCagesIt extends TranslationsCagesDe {
  _TranslationsCagesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Voliere';
  @override
  String get add => 'Aggiungi voliera';
  @override
  String get edit => 'Modifica voliera';
  @override
  String get select => 'Seleziona voliera';
  @override
  String get delete => 'Eliminare la voliera?';
  @override
  String get name => 'Nome della voliera';
  @override
  String get description => 'Descrizione';
  @override
  String get height => 'Altezza';
  @override
  String get width => 'Larghezza';
  @override
  String get depth => 'Profondità';
  @override
  String get list_title => 'Gabbie';
  @override
  String get detail_title => 'Voliera';
  @override
  late final _TranslationsCagesSectionIt section =
      _TranslationsCagesSectionIt._(_root);
  @override
  late final _TranslationsCagesFieldIt field =
      _TranslationsCagesFieldIt._(_root);
  @override
  late final _TranslationsCagesUnitsIt units =
      _TranslationsCagesUnitsIt._(_root);
  @override
  String get occupancy => 'Occupazione';
  @override
  String get occupied_label => 'Occupati';
  @override
  String get free_label => 'Liberi';
  @override
  String get birds_count_label => 'Uccelli';
  @override
  String capacity_hint({required Object Occupied}) =>
      'Attualmente occupati: ${Occupied}. Non è possibile scendere sotto ${Occupied}.';
  @override
  String get capacity_missing_hint =>
      'Capienza non impostata — inserisci un valore';
  @override
  String get empty_badge => 'VUOTA';
  @override
  String places_occupied(
          {required Object Occupied, required Object Capacity}) =>
      '${Occupied}/${Capacity} posti occupati';
  @override
  String get empty_filter => 'Nessuna gabbia per questo filtro';
  @override
  late final _TranslationsCagesFiltersIt filters =
      _TranslationsCagesFiltersIt._(_root);
  @override
  late final _TranslationsCagesTypesIt types =
      _TranslationsCagesTypesIt._(_root);
  @override
  String brood_day({required Object Day}) => 'Covata · giorno ${Day}';
  @override
  String get add_new => 'Nuova voliera';
  @override
  String get no_location => 'Senza posizione';
}

// Path: species
class _TranslationsSpeciesIt extends TranslationsSpeciesDe {
  _TranslationsSpeciesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Specie';
  @override
  String get add => 'Aggiungi specie';
  @override
  String get edit => 'Modifica specie';
  @override
  String get select => 'Seleziona specie';
  @override
  String get delete => 'Eliminare la specie?';
  @override
  String get name => 'Nome della specie';
  @override
  String get latin_name => 'Nome latino';
  @override
  String get detail_title => 'Specie';
  @override
  late final _TranslationsSpeciesSectionIt section =
      _TranslationsSpeciesSectionIt._(_root);
  @override
  String get incubation => 'Incubazione';
  @override
  String get fledge => 'Involo';
  @override
  String get days_short => 'g';
  @override
  String lifecycle_total({required Object Days}) => '${Days}g in totale';
  @override
  String get lifecycle_hint =>
      'Usato automaticamente per le previsioni di schiusa e involo.';
  @override
  String lifecycle_label_total({required Object Total}) =>
      '${Total} GIORNI IN TOTALE';
  @override
  String get chick_until_fledge => 'Pullo fino all\'involo';
  @override
  String hatch_label({required Object Day}) => 'Schiusa · G${Day}';
  @override
  String fledge_label({required Object Day}) => 'Involo · G${Day}';
  @override
  String get latin_hint_example => 'ad es. Melopsittacus undulatus';
  @override
  String get latin_hint =>
      'Nome latino della specie per un\'identificazione precisa.';
  @override
  String get endangered => 'Specie minacciata';
  @override
  String get endangered_hint =>
      'Contrassegna le specie protette o considerate minacciate.';
  @override
  String get endangered_not => 'Specie non minacciata';
  @override
  String get reportable => 'Soggetta a denuncia';
  @override
  String get reportable_hint =>
      'La detenzione di questa specie va denunciata alle autorità.';
  @override
  String get reportable_not => 'Nessun obbligo di denuncia';
  @override
  String get suggestions => 'Suggerimenti';
  @override
  String get incubation_found => 'Durata di incubazione applicata';
  @override
  String get incubation_missing =>
      'Nessuna durata di incubazione trovata: inseriscila manualmente.';
  @override
  String get scientific_name => 'Nome scientifico';
  @override
  String get empty => 'Nessuna specie';
  @override
  String get birds_in_stock => 'Uccelli in allevamento';
  @override
  String get no_birds => 'Nessun uccello';
  @override
  late final _TranslationsSpeciesStatsIt stats =
      _TranslationsSpeciesStatsIt._(_root);
  @override
  String stock_summary({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} uccello in allevamento',
        other: '${Count} uccelli in allevamento',
      );
  @override
  String get already_added => 'Già presente';
  @override
  String get duplicate_warning => 'Esiste già una specie con questo nome.';
  @override
  String get image_remove => 'Rimuovi immagine';
  @override
  String get add_new => 'Nuova specie';
}

// Path: contacts
class _TranslationsContactsIt extends TranslationsContactsDe {
  _TranslationsContactsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Count}) => 'Contatti (${Count})';
  @override
  String get edit => 'Modifica contatto';
  @override
  String get create => 'Crea contatto';
  @override
  String get deleted => 'Contatto eliminato';
  @override
  String get saved => 'Contatto salvato';
  @override
  late final _TranslationsContactsFieldsIt fields =
      _TranslationsContactsFieldsIt._(_root);
  @override
  String get empty_list_information =>
      'Non ci sono ancora contatti. Puoi aggiungere contatti o importarli da un file CSV.';
  @override
  String get import_button_text => 'Importa contatti';
  @override
  String get add_contact_button_text => 'Aggiungi contatto';
  @override
  String get delete => 'Eliminare il contatto?';
  @override
  String get add => 'Aggiungere il contatto?';
  @override
  String get select => 'Seleziona contatto';
  @override
  late final _TranslationsContactsSectionsIt sections =
      _TranslationsContactsSectionsIt._(_root);
  @override
  late final _TranslationsContactsActionButtonIt action_button =
      _TranslationsContactsActionButtonIt._(_root);
  @override
  late final _TranslationsContactsOverviewIt overview =
      _TranslationsContactsOverviewIt._(_root);
  @override
  late final _TranslationsContactsCardIt card =
      _TranslationsContactsCardIt._(_root);
  @override
  late final _TranslationsContactsDetailIt detail =
      _TranslationsContactsDetailIt._(_root);
  @override
  late final _TranslationsContactsAccountIt account =
      _TranslationsContactsAccountIt._(_root);
  @override
  String get add_new => 'Nuovo contatto';
  @override
  late final _TranslationsContactsPhotoIt photo =
      _TranslationsContactsPhotoIt._(_root);
}

// Path: breeding_planner
class _TranslationsBreedingPlannerIt extends TranslationsBreedingPlannerDe {
  _TranslationsBreedingPlannerIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Piano di allevamento';
  @override
  String get open => 'Piano di allevamento';
  @override
  String get males => 'Maschi';
  @override
  String get females => 'Femmine';
  @override
  String get planned_pairs => 'Coppie pianificate';
  @override
  String get hint =>
      'Trascina un maschio e una femmina su una coppia o toccali. Il coefficiente di consanguineità appare subito, anche su ogni uccello per la coppia scelta.';
  @override
  String get new_pair => 'Nuova coppia';
  @override
  String pair_number({required Object Number}) => 'Coppia ${Number}';
  @override
  String get drop_male => 'Trascina o tocca un maschio';
  @override
  String get drop_female => 'Trascina o tocca una femmina';
  @override
  String get clear => 'Rimuovi';
  @override
  String get discard => 'Scarta';
  @override
  String get create => 'Crea coppia';
  @override
  String get created => 'Coppia creata';
  @override
  String get mixed_species => 'Maschio e femmina sono di specie diverse.';
  @override
  String get in_pair => 'in coppia';
  @override
  String get planned => 'pianificato';
  @override
  String get all_species => 'Tutte le specie';
  @override
  String get no_candidates => 'Nessun uccello adatto nell\'allevamento';
  @override
  String inbreeding({required Object Value}) => 'Consanguineità ${Value}';
}

// Path: breeding_pairs
class _TranslationsBreedingPairsIt extends TranslationsBreedingPairsDe {
  _TranslationsBreedingPairsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Coppia riproduttiva';
  @override
  String get add => 'Aggiungi coppia';
  @override
  String get edit => 'Modifica coppia';
  @override
  String get delete => 'Eliminare la coppia?';
  @override
  late final _TranslationsBreedingPairsStatusIt status =
      _TranslationsBreedingPairsStatusIt._(_root);
  @override
  String get start_date => 'Data di inizio';
  @override
  String get end_date => 'Data di fine';
  @override
  String get notes => 'Note';
  @override
  late final _TranslationsBreedingPairsYearFilterIt year_filter =
      _TranslationsBreedingPairsYearFilterIt._(_root);
  @override
  late final _TranslationsBreedingPairsFilterIt filter =
      _TranslationsBreedingPairsFilterIt._(_root);
  @override
  String get pair_one => 'Coppia';
  @override
  String get pair_other => 'Coppie';
  @override
  String cages_count({required Object Count}) => '${Count} gabbie';
  @override
  String active_broods_one({required Object Count}) => '${Count} covata attiva';
  @override
  String active_broods_other({required Object Count}) =>
      '${Count} covate attive';
  @override
  String broods_total_one({required Object Count}) => '${Count} covata';
  @override
  String broods_total_other({required Object Count}) => '${Count} covate';
  @override
  late final _TranslationsBreedingPairsBroodStatusIt brood_status =
      _TranslationsBreedingPairsBroodStatusIt._(_root);
  @override
  String get finished_tag => 'CONCLUSA';
  @override
  String get no_cage => 'Senza gabbia';
  @override
  String since({required Object Date}) => 'dal ${Date}';
  @override
  String until({required Object Date}) => 'fino al ${Date}';
  @override
  String empty_for_year({required Object Year}) =>
      'Nessuna coppia nel ${Year}.';
  @override
  String get empty => 'Nessuna coppia riproduttiva.';
  @override
  String get search_hint => 'Cerca anello, gabbia …';
  @override
  late final _TranslationsBreedingPairsSortByIt sort_by =
      _TranslationsBreedingPairsSortByIt._(_root);
  @override
  late final _TranslationsBreedingPairsStatsIt stats =
      _TranslationsBreedingPairsStatsIt._(_root);
  @override
  String get empty_message =>
      'Una coppia unisce maschio e femmina. Sotto registri covate e uova.';
  @override
  String get empty_filtered_message => 'Nessuna coppia corrisponde al filtro.';
}

// Path: resources
class _TranslationsResourcesIt extends TranslationsResourcesDe {
  _TranslationsResourcesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Risorse';
  @override
  String usage_count({required num count, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        zero: 'Non usato da nessun uccello',
        one: 'Usato da un uccello',
        other: 'Usato da ${N} uccelli',
      );
  @override
  late final _TranslationsResourcesSectionIt section =
      _TranslationsResourcesSectionIt._(_root);
  @override
  late final _TranslationsResourcesActionsIt actions =
      _TranslationsResourcesActionsIt._(_root);
  @override
  late final _TranslationsResourcesColorPickerIt color_picker =
      _TranslationsResourcesColorPickerIt._(_root);
  @override
  late final _TranslationsResourcesFieldIt field =
      _TranslationsResourcesFieldIt._(_root);
  @override
  late final _TranslationsResourcesDeleteIt delete =
      _TranslationsResourcesDeleteIt._(_root);
  @override
  late final _TranslationsResourcesSortIt sort =
      _TranslationsResourcesSortIt._(_root);
}

// Path: birds
class _TranslationsBirdsIt extends TranslationsBirdsDe {
  _TranslationsBirdsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uccelli';
  @override
  late final _TranslationsBirdsOverviewIt overview =
      _TranslationsBirdsOverviewIt._(_root);
  @override
  late final _TranslationsBirdsTableIt table =
      _TranslationsBirdsTableIt._(_root);
  @override
  late final _TranslationsBirdsFilterIt filter =
      _TranslationsBirdsFilterIt._(_root);
  @override
  late final _TranslationsBirdsAgeIt age = _TranslationsBirdsAgeIt._(_root);
  @override
  late final _TranslationsBirdsSelectionIt selection =
      _TranslationsBirdsSelectionIt._(_root);
  @override
  late final _TranslationsBirdsCompareIt compare =
      _TranslationsBirdsCompareIt._(_root);
}

// Path: pedigree
class _TranslationsPedigreeIt extends TranslationsPedigreeDe {
  _TranslationsPedigreeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pedigree';
  @override
  String get subtitle => 'Albero genealogico';
  @override
  String get col_bird => 'Uccello';
  @override
  String get col_parents => 'Genitori';
  @override
  String get col_grandparents => 'Nonni';
  @override
  String get col_greatgrandparents => 'Bisnonni';
  @override
  String get col_ancestors => 'Antenati';
  @override
  String get section_ancestors => 'Ascendenti';
  @override
  String get section_descendants => 'Discendenti';
  @override
  String get no_descendants => 'Nessun discendente registrato';
  @override
  String get unknown => 'Sconosciuto';
  @override
  String get assign_parent => 'Assegna genitore';
  @override
  String get add_father => 'Aggiungi padre';
  @override
  String get add_mother => 'Aggiungi madre';
  @override
  String get common_ancestor => 'Antenato comune (consanguineità)';
  @override
  String get sold => 'Venduto';
  @override
  String get not_own => 'Non in possesso';
  @override
  String get deceased => 'Deceduto';
  @override
  String get share => 'Condividi';
  @override
  String share_filename({required Object Ring}) => 'pedigree_${Ring}';
  @override
  String get depth => 'Profondità';
  @override
  String get depth_all => 'Tutte';
  @override
  String get inbreeding_explainer =>
      'Questi uccelli sono imparentati sia per linea paterna sia per linea materna.';
  @override
  String get via_father => 'via padre';
  @override
  String get via_mother => 'via madre';
  @override
  late final _TranslationsPedigreeStatsIt stats =
      _TranslationsPedigreeStatsIt._(_root);
  @override
  String get swipe_hint => 'Scorri per una visione d\'insieme';
  @override
  String get external => 'Antenato esterno';
  @override
  String external_from({required Object Breeder}) =>
      'Antenato esterno · allevatore ${Breeder}';
  @override
  String get zoom_in => 'Ingrandisci';
  @override
  String get zoom_out => 'Riduci';
  @override
  String get fit => 'Adatta allo schermo';
  @override
  String get center_here => 'Centra qui';
  @override
  String get open_profile => 'Apri profilo';
  @override
  String get details => 'Dettagli';
  @override
  String get trail => 'Uccelli visti finora';
}

// Path: inbreeding
class _TranslationsInbreedingIt extends TranslationsInbreedingDe {
  _TranslationsInbreedingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get coefficient => 'Coefficiente di consanguineità';
  @override
  String get coefficient_short => 'F';
  @override
  String get severity_none => 'Nessuna consanguineità';
  @override
  String get severity_low => 'Bassa';
  @override
  String get severity_elevated => 'Elevata';
  @override
  String get severity_high => 'Alta';
  @override
  String get common_ancestors_one => '1 antenato comune';
  @override
  String common_ancestors_other({required Object Count}) =>
      '${Count} antenati comuni';
  @override
  String get path_contribution => 'Contributo';
  @override
  String banner_label({required Object Percent}) =>
      'Coefficiente di consanguineità: ${Percent}';
  @override
  String get pair_warning_title => 'Avviso di consanguineità';
  @override
  String pair_warning_body(
          {required Object Percent, required Object Severity}) =>
      'L\'accoppiamento di questi uccelli produce un coefficiente di consanguineità di ${Percent} (${Severity}). Creare comunque?';
  @override
  String get proceed_anyway => 'Crea comunque';
  @override
  String picker_hint({required Object Partner}) =>
      'Evidenziato: consanguineità della prole con ${Partner}';
}

// Path: bird
class _TranslationsBirdIt extends TranslationsBirdDe {
  _TranslationsBirdIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uccello';
  @override
  String get edit => 'Modifica uccello';
  @override
  String get deleted => 'Uccello eliminato';
  @override
  String get saved => 'Uccello salvato';
  @override
  String get delete => 'Eliminare l\'uccello?';
  @override
  String get duplicate => 'Duplica uccello';
  @override
  String get add => 'Aggiungi uccello';
  @override
  String get select_color_label => 'Seleziona colore';
  @override
  String get select_species_label => 'Seleziona specie';
  @override
  String get select_cage_label => 'Seleziona voliera';
  @override
  String get select_owner_label => 'Seleziona proprietario';
  @override
  String get select_sold_to_label => 'Seleziona acquirente';
  @override
  String get select_bought_from_label => 'Seleziona venditore';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Creato il ${DateTimeDate} alle ${Time}';
  @override
  late final _TranslationsBirdTabsIt tabs = _TranslationsBirdTabsIt._(_root);
  @override
  late final _TranslationsBirdSummaryIt summary =
      _TranslationsBirdSummaryIt._(_root);
  @override
  late final _TranslationsBirdSectionsIt sections =
      _TranslationsBirdSectionsIt._(_root);
  @override
  String get more_after_save =>
      'Foto, genitori, stato e vendita si aggiungono dopo la creazione.';
  @override
  late final _TranslationsBirdProfileIt profile =
      _TranslationsBirdProfileIt._(_root);
  @override
  late final _TranslationsBirdCreateIt create =
      _TranslationsBirdCreateIt._(_root);
  @override
  late final _TranslationsBirdOwnerIt owner = _TranslationsBirdOwnerIt._(_root);
}

// Path: pair_detail
class _TranslationsPairDetailIt extends TranslationsPairDetailDe {
  _TranslationsPairDetailIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get father_label => 'PADRE';
  @override
  String get mother_label => 'MADRE';
  @override
  String get current_brood => 'Covata attuale';
  @override
  String get history => 'Cronologia';
  @override
  String history_count_one({required Object Count}) => '${Count} covata';
  @override
  String history_count_other({required Object Count}) => '${Count} covate';
  @override
  String get brood_short => 'COVATA';
  @override
  String day({required Object Day}) => 'Giorno ${Day}';
  @override
  String start_label({required Object Date}) => 'Inizio: ${Date}';
  @override
  String get no_current_brood => 'Nessuna covata attiva';
  @override
  late final _TranslationsPairDetailKpiIt kpi =
      _TranslationsPairDetailKpiIt._(_root);
  @override
  String get new_brood => 'Nuova covata';
  @override
  String since({required Object Date}) => 'dal ${Date}';
  @override
  String get empty_hint =>
      'Aggiungi la prima covata quando la coppia depone le prime uova.';
}

// Path: brood
class _TranslationsBroodIt extends TranslationsBroodDe {
  _TranslationsBroodIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Deposizione';
  @override
  String get overview => 'Panoramica covate';
  @override
  String get latest => 'Ultima covata';
  @override
  String get add => 'Aggiungi deposizione';
  @override
  String get delete => 'Eliminare la deposizione?';
  @override
  String get edit => 'Modifica deposizione';
  @override
  String get empty => 'Nessuna deposizione aggiunta';
  @override
  String since({required Object Date}) => 'Dal ${Date}';
  @override
  String eggs_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        zero: 'Nessun uovo',
        one: '1 uovo',
        other: '${Count} uova',
      );
  @override
  late final _TranslationsBroodKpiIt kpi = _TranslationsBroodKpiIt._(_root);
  @override
  String hatched_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        zero: 'Nessuna schiusa',
        one: '1 schiusa',
        other: '${Count} schiuse',
      );
  @override
  String fledged_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        zero: 'Nessun involo',
        one: '1 involata',
        other: '${Count} involate',
      );
  @override
  String get notes => 'Note (facoltativo)';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Creato il ${DateTimeDate} alle ${Time}';
}

// Path: egg
class _TranslationsEggIt extends TranslationsEggDe {
  _TranslationsEggIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Uovo';
  @override
  String get add => 'Aggiungi uovo';
  @override
  late final _TranslationsEggStatusIt status =
      _TranslationsEggStatusIt._(_root);
  @override
  late final _TranslationsEggActionIt action =
      _TranslationsEggActionIt._(_root);
  @override
  String get pick_laid_date => 'Scegli la data di deposizione';
  @override
  String get pick_fledged_date => 'Scegli la data di involo';
  @override
  String get pick_hatched_date => 'Scegli la data di schiusa';
  @override
  String get pick_fertilized_date => 'Scegli la data di fecondazione';
  @override
  String get pick_unfertilized_date => 'Scegli la data di non fecondazione';
  @override
  String get pick_died_date => 'Scegli la data di morte';
  @override
  String get in_stock => 'In allevamento';
  @override
  late final _TranslationsEggLifecycleIt lifecycle =
      _TranslationsEggLifecycleIt._(_root);
}

// Path: common
class _TranslationsCommonIt extends TranslationsCommonDe {
  _TranslationsCommonIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsCommonSaleStatusIt sale_status =
      _TranslationsCommonSaleStatusIt._(_root);
  @override
  String get all_label => 'Tutti';
  @override
  String get more_label => 'Altro';
  @override
  String get less_label => 'Meno';
  @override
  String get search => 'Cerca';
  @override
  String get search_hint => 'Cerca ...';
  @override
  String countbird({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        zero: 'Nessun uccello',
        one: '1 uccello',
        other: '${Count} uccelli',
      );
  @override
  String get optional => 'Facoltativo';
  @override
  String get apply => 'Applica';
  @override
  String get reset => 'Reimposta';
  @override
  String get add => 'Aggiungi';
  @override
  String get close => 'Chiudi';
  @override
  String get cancel => 'Annulla';
  @override
  String get ok => 'Ok';
  @override
  late final _TranslationsCommonSexIt sex = _TranslationsCommonSexIt._(_root);
  @override
  late final _TranslationsCommonSellIt sell =
      _TranslationsCommonSellIt._(_root);
  @override
  late final _TranslationsCommonBoughtIt bought =
      _TranslationsCommonBoughtIt._(_root);
  @override
  String eggs_short({required num n}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: 'Uovo',
        other: 'Uova',
      );
  @override
  String get laid_short => 'dep.';
  @override
  String get fertilzed_short => 'fec.';
  @override
  String get hatched_short => 'schi.';
  @override
  String get fledged_short => 'inv.';
  @override
  String get died_short => 'mor.';
  @override
  late final _TranslationsCommonSortingIt sorting =
      _TranslationsCommonSortingIt._(_root);
  @override
  String get something_went_wrong => 'Ops, qualcosa è andato storto.';
  @override
  String get save => 'Salva';
  @override
  String get general => 'Generale';
  @override
  String get ringnumber => 'Numero anello';
  @override
  String get notes => 'Note';
  @override
  String get clutches => 'Deposizioni';
  @override
  String get laid => 'Deposto';
  @override
  String get fertilzed => 'Fecondo';
  @override
  String get hatched => 'Schiuso';
  @override
  String get fledged => 'Involato';
  @override
  String get origin => 'Provenienza';
  @override
  String get species => 'Specie';
  @override
  String get color => 'Colore';
  @override
  String get cage => 'Voliera';
  @override
  String get owner => 'Proprietario';
  @override
  late final _TranslationsCommonSoldIt sold =
      _TranslationsCommonSoldIt._(_root);
  @override
  String get gender => 'Sesso';
  @override
  String get died_at => 'Data di morte';
  @override
  String get born_at => 'Data di nascita';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get partner => 'Partner';
  @override
  String get is_for_sale => 'In vendita';
  @override
  String get yes => 'Sì';
  @override
  String get no => 'No';
  @override
  late final _TranslationsCommonUnitIt unit =
      _TranslationsCommonUnitIt._(_root);
  @override
  String get email => 'E-mail';
  @override
  String get password => 'Password';
  @override
  late final _TranslationsCommonHintIt hint =
      _TranslationsCommonHintIt._(_root);
  @override
  String get required => 'Questo campo deve essere compilato';
  @override
  late final _TranslationsCommonSearchInIt search_in =
      _TranslationsCommonSearchInIt._(_root);
  @override
  late final _TranslationsCommonPickerIt picker =
      _TranslationsCommonPickerIt._(_root);
  @override
  late final _TranslationsCommonFilterIt filter =
      _TranslationsCommonFilterIt._(_root);
  @override
  String get device => 'Dispositivo';
  @override
  late final _TranslationsCommonLegalIt legal =
      _TranslationsCommonLegalIt._(_root);
}

// Path: auth
class _TranslationsAuthIt extends TranslationsAuthDe {
  _TranslationsAuthIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in => 'Accedi';
  @override
  String get sign_up => 'Registrati';
  @override
  String get confirm_password => 'Conferma password';
  @override
  String get passwords_do_not_match => 'Le password non coincidono';
  @override
  String get create_account => 'Crea account';
  @override
  String get first_name => 'Nome';
  @override
  String get last_name => 'Cognome';
  @override
  String get sign_in_text =>
      'Accedi per continuare. Se non hai ancora un account, puoi crearne uno. Passa semplicemente alla scheda «Crea account».';
  @override
  String get sign_up_text =>
      'Crea un account per continuare. Se hai già un account, puoi semplicemente accedere. Passa semplicemente alla scheda «Accedi».';
  @override
  late final _TranslationsAuthValidatorsIt validators =
      _TranslationsAuthValidatorsIt._(_root);
}

// Path: csv_import
class _TranslationsCsvImportIt extends TranslationsCsvImportDe {
  _TranslationsCsvImportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importazione CSV';
  @override
  String get select_type => 'Scegli cosa vuoi importare:';
  @override
  String get back => 'Indietro';
  @override
  String get select_file => 'Seleziona file CSV';
  @override
  String get cancel => 'Annulla';
  @override
  String get new_import => 'Nuova importazione';
  @override
  String get retry => 'Riprova';
  @override
  String reading({required Object FileName}) => 'Lettura di «${FileName}»...';
  @override
  String importing({required Object ItemName}) =>
      'Importazione di ${ItemName}...';
  @override
  String progress({required Object Current, required Object Total}) =>
      '${Current} di ${Total}';
  @override
  String get completed => 'Importazione completata';
  @override
  late final _TranslationsCsvImportBirdsIt birds =
      _TranslationsCsvImportBirdsIt._(_root);
  @override
  late final _TranslationsCsvImportContactsIt contacts =
      _TranslationsCsvImportContactsIt._(_root);
  @override
  late final _TranslationsCsvImportColumnsIt columns =
      _TranslationsCsvImportColumnsIt._(_root);
  @override
  late final _TranslationsCsvImportPreviewIt preview =
      _TranslationsCsvImportPreviewIt._(_root);
  @override
  late final _TranslationsCsvImportTableIt table =
      _TranslationsCsvImportTableIt._(_root);
  @override
  late final _TranslationsCsvImportStatusIt status =
      _TranslationsCsvImportStatusIt._(_root);
  @override
  late final _TranslationsCsvImportSummaryIt summary =
      _TranslationsCsvImportSummaryIt._(_root);
  @override
  late final _TranslationsCsvImportErrorsIt errors =
      _TranslationsCsvImportErrorsIt._(_root);
}

// Path: menu
class _TranslationsMenuIt extends TranslationsMenuDe {
  _TranslationsMenuIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsMenuSectionsIt sections =
      _TranslationsMenuSectionsIt._(_root);
  @override
  late final _TranslationsMenuBirdsIt birds = _TranslationsMenuBirdsIt._(_root);
  @override
  late final _TranslationsMenuContactsIt contacts =
      _TranslationsMenuContactsIt._(_root);
  @override
  late final _TranslationsMenuBreedingsIt breedings =
      _TranslationsMenuBreedingsIt._(_root);
  @override
  late final _TranslationsMenuResourcesIt resources =
      _TranslationsMenuResourcesIt._(_root);
  @override
  late final _TranslationsMenuFinancesIt finances =
      _TranslationsMenuFinancesIt._(_root);
  @override
  late final _TranslationsMenuCsvImportIt csv_import =
      _TranslationsMenuCsvImportIt._(_root);
  @override
  late final _TranslationsMenuAccountIt account =
      _TranslationsMenuAccountIt._(_root);
  @override
  late final _TranslationsMenuSpeciesIt species =
      _TranslationsMenuSpeciesIt._(_root);
  @override
  late final _TranslationsMenuCagesIt cages = _TranslationsMenuCagesIt._(_root);
  @override
  late final _TranslationsMenuColorsIt colors =
      _TranslationsMenuColorsIt._(_root);
  @override
  late final _TranslationsMenuFinanceCategoriesIt finance_categories =
      _TranslationsMenuFinanceCategoriesIt._(_root);
  @override
  String get add_bird => 'Aggiungi uccello';
  @override
  late final _TranslationsMenuHomeIt home = _TranslationsMenuHomeIt._(_root);
  @override
  late final _TranslationsMenuDashboardIt dashboard =
      _TranslationsMenuDashboardIt._(_root);
  @override
  late final _TranslationsMenuMoreIt more = _TranslationsMenuMoreIt._(_root);
  @override
  late final _TranslationsMenuDetailPaneIt detail_pane =
      _TranslationsMenuDetailPaneIt._(_root);
  @override
  late final _TranslationsMenuPassportImportIt passport_import =
      _TranslationsMenuPassportImportIt._(_root);
  @override
  late final _TranslationsMenuTrashIt trash = _TranslationsMenuTrashIt._(_root);
  @override
  late final _TranslationsMenuRailIt rail = _TranslationsMenuRailIt._(_root);
}

// Path: error
class _TranslationsErrorIt extends TranslationsErrorDe {
  _TranslationsErrorIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get message => 'Spiacenti, si è verificato un errore';
}

// Path: dialog
class _TranslationsDialogIt extends TranslationsDialogDe {
  _TranslationsDialogIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDialogDiscardChangesIt discard_changes =
      _TranslationsDialogDiscardChangesIt._(_root);
  @override
  late final _TranslationsDialogDeleteEntryIt delete_entry =
      _TranslationsDialogDeleteEntryIt._(_root);
}

// Path: pop_up_menu
class _TranslationsPopUpMenuIt extends TranslationsPopUpMenuDe {
  _TranslationsPopUpMenuIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Apri';
  @override
  String get edit => 'Modifica';
  @override
  String get show => 'Mostra';
  @override
  String get pedigree => 'Pedigree';
  @override
  String get documents => 'Documenti';
  @override
  String get set_ringnumber => 'Imposta numero anello';
  @override
  String get set_color => 'Imposta colore';
  @override
  String get add_to_stock => 'Aggiungi all\'allevamento';
  @override
  String get duplicate => 'Duplica';
  @override
  String get delete => 'Elimina';
  @override
  String get hand_over => 'Cedi';
}

// Path: export
class _TranslationsExportIt extends TranslationsExportDe {
  _TranslationsExportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Esporta';
  @override
  String get action => 'Esporta';
  @override
  String get scope_hint =>
      'Viene esportato esattamente l\'elenco attualmente visualizzato.';
  @override
  String get file_name_label => 'Nome del file';
  @override
  String get empty => 'Non c\'è nulla da esportare.';
  @override
  late final _TranslationsExportEventsIt events =
      _TranslationsExportEventsIt._(_root);
  @override
  String get row_count_one => '1 voce';
  @override
  String row_count_other({required Object Count}) => '${Count} voci';
  @override
  late final _TranslationsExportFormatIt format =
      _TranslationsExportFormatIt._(_root);
  @override
  late final _TranslationsExportPresetIt preset =
      _TranslationsExportPresetIt._(_root);
  @override
  late final _TranslationsExportPdfIt pdf = _TranslationsExportPdfIt._(_root);
  @override
  late final _TranslationsExportHeaderIt header =
      _TranslationsExportHeaderIt._(_root);
  @override
  String get profile_label => 'Intestazione';
  @override
  late final _TranslationsExportSummaryIt summary =
      _TranslationsExportSummaryIt._(_root);
  @override
  late final _TranslationsExportListsIt lists =
      _TranslationsExportListsIt._(_root);
  @override
  late final _TranslationsExportFileNamesIt file_names =
      _TranslationsExportFileNamesIt._(_root);
  @override
  late final _TranslationsExportPresetsIt presets =
      _TranslationsExportPresetsIt._(_root);
  @override
  late final _TranslationsExportColumnsIt columns =
      _TranslationsExportColumnsIt._(_root);
}

// Path: documents
class _TranslationsDocumentsIt extends TranslationsDocumentsDe {
  _TranslationsDocumentsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Crea documento';
  @override
  String get action => 'Crea';
  @override
  late final _TranslationsDocumentsCageCardsIt cage_cards =
      _TranslationsDocumentsCageCardsIt._(_root);
  @override
  String get type_label => 'Documento';
  @override
  late final _TranslationsDocumentsTypesIt types =
      _TranslationsDocumentsTypesIt._(_root);
  @override
  late final _TranslationsDocumentsProfileIt profile =
      _TranslationsDocumentsProfileIt._(_root);
  @override
  late final _TranslationsDocumentsPedigreeIt pedigree =
      _TranslationsDocumentsPedigreeIt._(_root);
  @override
  late final _TranslationsDocumentsReceiptIt receipt =
      _TranslationsDocumentsReceiptIt._(_root);
}

// Path: snackbars
class _TranslationsSnackbarsIt extends TranslationsSnackbarsDe {
  _TranslationsSnackbarsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in_failed =>
      'Accesso non riuscito, controlla le tue credenziali e la connessione a Internet.';
  @override
  String get sign_up_failed =>
      'Registrazione non riuscita, controlla i dati inseriti e la connessione a Internet.';
  @override
  String get sign_up_success =>
      'Registrazione riuscita, verrai connesso automaticamente.';
}

// Path: home
class _TranslationsHomeIt extends TranslationsHomeDe {
  _TranslationsHomeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String greeting({required Object Name}) => 'Ciao, ${Name}';
  @override
  String get greeting_anonymous => 'Ciao';
  @override
  late final _TranslationsHomeTasksIt tasks = _TranslationsHomeTasksIt._(_root);
  @override
  late final _TranslationsHomeStatsIt stats = _TranslationsHomeStatsIt._(_root);
  @override
  late final _TranslationsHomeActionsIt actions =
      _TranslationsHomeActionsIt._(_root);
  @override
  late final _TranslationsHomeHatchesIt hatches =
      _TranslationsHomeHatchesIt._(_root);
  @override
  late final _TranslationsHomeBroodsIt broods =
      _TranslationsHomeBroodsIt._(_root);
  @override
  late final _TranslationsHomeEmptyIt empty = _TranslationsHomeEmptyIt._(_root);
  @override
  late final _TranslationsHomeHeroIt hero = _TranslationsHomeHeroIt._(_root);
}

// Path: calendar
class _TranslationsCalendarIt extends TranslationsCalendarDe {
  _TranslationsCalendarIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Calendario di allevamento';
  @override
  String get hatch => 'Schiusa prevista';
  @override
  String get fledge => 'Involo previsto';
  @override
  String get today => 'Oggi';
  @override
  String get tomorrow => 'Domani';
  @override
  String get overdue => 'In ritardo';
  @override
  String get set_status => 'Cambia stato';
  @override
  String get show_all => 'Tutte le date';
  @override
  String get day_empty => 'Niente in programma in questo giorno.';
  @override
  late final _TranslationsCalendarEmptyIt empty =
      _TranslationsCalendarEmptyIt._(_root);
}

// Path: reminders
class _TranslationsRemindersIt extends TranslationsRemindersDe {
  _TranslationsRemindersIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get channel_name => 'Promemoria di allevamento';
  @override
  String get channel_description =>
      'Avvisi giornalieri per speratura, schiusa, inanellamento e involo';
  @override
  String title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Oggi c\'è ${Count} compito al nido',
        other: 'Oggi ci sono ${Count} compiti al nido',
      );
  @override
  String line(
          {required Object Task, required Object Pair, required Object Eggs}) =>
      '${Task}: ${Pair} · ${Eggs}';
  @override
  String bestand_header({required Object Name}) => '${Name}:';
  @override
  String eggs({required num count, required Object Numbers}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'uovo ${Numbers}',
        other: 'uova ${Numbers}',
      );
  @override
  late final _TranslationsRemindersKindIt kind =
      _TranslationsRemindersKindIt._(_root);
  @override
  late final _TranslationsRemindersSettingsIt settings =
      _TranslationsRemindersSettingsIt._(_root);
}

// Path: stats
class _TranslationsStatsIt extends TranslationsStatsDe {
  _TranslationsStatsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Statistiche di allevamento';
  @override
  String get open => 'Apri statistiche di allevamento';
  @override
  late final _TranslationsStatsKpiIt kpi = _TranslationsStatsKpiIt._(_root);
  @override
  late final _TranslationsStatsRateIt rate = _TranslationsStatsRateIt._(_root);
  @override
  String get pairs => 'Coppie';
  @override
  String get seasons => 'Stagioni';
  @override
  String per_clutch({required Object Value}) => '${Value} piccoli per covata';
  @override
  String clutches({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} covata',
        other: '${Count} covate',
      );
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} uovo',
        other: '${Count} uova',
      );
  @override
  String fledged({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} involato',
        other: '${Count} involati',
      );
  @override
  String get explainer =>
      'Le percentuali contano solo le uova con esito noto. Le uova ancora in cova e i pulli ancora nel nido contano quando l\'esito è chiaro. Un uovo schiuso conta come fertile e un pullo passato in allevamento come involato, anche senza data inserita.';
  @override
  late final _TranslationsStatsEmptyIt empty =
      _TranslationsStatsEmptyIt._(_root);
}

// Path: dashboard
class _TranslationsDashboardIt extends TranslationsDashboardDe {
  _TranslationsDashboardIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Analisi';
  @override
  String get open => 'Apri l\'analisi per anno';
  @override
  String get breeding => 'Successo riproduttivo';
  @override
  String get breeding_chart => 'Giovani involati per anno';
  @override
  String get stock => 'Andamento dell\'effettivo';
  @override
  String get stock_chart => 'Effettivo a fine anno';
  @override
  String get stock_note =>
      'Effettivo al 31 dicembre; per l\'anno in corso, quello di oggi. Gli uccelli acquistati contano dalla data d\'acquisto, quelli allevati dalla schiusa.';
  @override
  String get money => 'Finanze';
  @override
  String get money_chart => 'Saldo per anno';
  @override
  String chart_years({required Object Count}) =>
      'Grafico: gli ultimi ${Count} anni';
  @override
  String get no_rows => 'Nulla registrato in questi anni.';
  @override
  late final _TranslationsDashboardColumnIt column =
      _TranslationsDashboardColumnIt._(_root);
  @override
  late final _TranslationsDashboardEmptyIt empty =
      _TranslationsDashboardEmptyIt._(_root);
}

// Path: health
class _TranslationsHealthIt extends TranslationsHealthDe {
  _TranslationsHealthIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Salute';
  @override
  String get add => 'Aggiungi voce';
  @override
  String get new_entry => 'Nuova voce';
  @override
  String get edit_entry => 'Modifica voce';
  @override
  String get delete_title => 'Elimina voce';
  @override
  String get all => 'Tutte';
  @override
  String get active_course => 'Trattamento in corso';
  @override
  String get chart_title => 'Andamento del peso';
  @override
  String chart_semantics(
          {required Object Count, required Object From, required Object To}) =>
      'Andamento del peso da ${Count} pesate, da ${From} a ${To}';
  @override
  String grams({required Object Value}) => '${Value} g';
  @override
  String change({required Object Value}) => '${Value} g dall\'ultima pesata';
  @override
  String until({required Object Date}) => 'fino al ${Date}';
  @override
  String get unit_grams => 'g';
  @override
  String entries({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} voce',
        other: '${Count} voci',
      );
  @override
  late final _TranslationsHealthKindIt kind =
      _TranslationsHealthKindIt._(_root);
  @override
  late final _TranslationsHealthFieldIt field =
      _TranslationsHealthFieldIt._(_root);
  @override
  late final _TranslationsHealthCardIt card =
      _TranslationsHealthCardIt._(_root);
  @override
  late final _TranslationsHealthEmptyIt empty =
      _TranslationsHealthEmptyIt._(_root);
  @override
  String get death_cause => 'Causa del decesso';
  @override
  String get death_cause_hint =>
      'es. ritenzione d’uovo, infezione, sconosciuta';
}

// Path: passport
class _TranslationsPassportIt extends TranslationsPassportDe {
  _TranslationsPassportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsPassportSheetIt sheet =
      _TranslationsPassportSheetIt._(_root);
  @override
  late final _TranslationsPassportExportIt export =
      _TranslationsPassportExportIt._(_root);
  @override
  late final _TranslationsPassportImportIt import =
      _TranslationsPassportImportIt._(_root);
}

// Path: trash
class _TranslationsTrashIt extends TranslationsTrashDe {
  _TranslationsTrashIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cestino';
  @override
  String get hint =>
      'Uccelli, coppie, covate e contatti eliminati restano qui per 30 giorni. Il ripristino riporta anche ciò che è stato eliminato con loro.';
  @override
  String get empty_title => 'Il cestino è vuoto';
  @override
  String get empty_message =>
      'Ciò che elimini finisce prima qui e può essere ripristinato per 30 giorni.';
  @override
  String get unnamed => 'Senza nome';
  @override
  String get restore => 'Ripristina';
  @override
  String get restored => 'Ripristinato';
  @override
  String get purge => 'Elimina definitivamente';
  @override
  String get purge_title => 'Eliminare definitivamente?';
  @override
  String get purge_message =>
      'La voce e tutto ciò che è stato eliminato con essa verranno rimossi per sempre. L\'operazione non può essere annullata.';
  @override
  String dependents({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 voce collegata',
        other: '${Count} voci collegate',
      );
  @override
  String days_left({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'ancora 1 giorno',
        other: 'ancora ${Count} giorni',
      );
  @override
  late final _TranslationsTrashKindsIt kinds =
      _TranslationsTrashKindsIt._(_root);
  @override
  String get delete_hint =>
      'La voce finisce nel cestino e può essere ripristinata per 30 giorni.';
}

// Path: transfer
class _TranslationsTransferIt extends TranslationsTransferDe {
  _TranslationsTransferIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsTransferShareIt share =
      _TranslationsTransferShareIt._(_root);
  @override
  late final _TranslationsTransferListIt list =
      _TranslationsTransferListIt._(_root);
  @override
  late final _TranslationsTransferAcceptIt accept =
      _TranslationsTransferAcceptIt._(_root);
  @override
  late final _TranslationsTransferEventsIt events =
      _TranslationsTransferEventsIt._(_root);
  @override
  late final _TranslationsTransferErrorsIt errors =
      _TranslationsTransferErrorsIt._(_root);
  @override
  late final _TranslationsTransferScanIt scan =
      _TranslationsTransferScanIt._(_root);
  @override
  late final _TranslationsTransferLinkIt link =
      _TranslationsTransferLinkIt._(_root);
}

// Path: web_update
class _TranslationsWebUpdateIt extends TranslationsWebUpdateDe {
  _TranslationsWebUpdateIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get available => 'È disponibile una nuova versione.';
  @override
  String get reload => 'Ricarica';
}

// Path: web_tabs
class _TranslationsWebTabsIt extends TranslationsWebTabsDe {
  _TranslationsWebTabsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get in_use_title => 'BirdBreeder è già aperto';
  @override
  String get in_use_body =>
      'L\'app è già in esecuzione in un\'altra scheda o finestra. Per evitare che le modifiche si sovrappongano, è attiva in una sola scheda alla volta.';
  @override
  String get yielded_title => 'Aperto in un\'altra scheda';
  @override
  String get yielded_body =>
      'BirdBreeder ora viene usato in un\'altra scheda. Qui l\'app è in pausa.';
  @override
  String get use_here => 'Usa qui';
}

// Path: bestands
class _TranslationsBestandsIt extends TranslationsBestandsDe {
  _TranslationsBestandsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Allevamenti condivisi';
  @override
  String get intro =>
      'Condividi il tuo allevamento con familiari o amici allevatori. Ogni allevamento ha i propri dati; passi dall\'uno all\'altro e il tuo resta invariato.';
  @override
  String get own => 'Il mio allevamento';
  @override
  String of_owner({required Object Name}) => 'Allevamento di ${Name}';
  @override
  String get someone => 'Sconosciuto';
  @override
  String get shown => 'mostrato';
  @override
  String get open => 'Apri';
  @override
  String get join => 'Unisciti con un codice';
  @override
  String get join_body =>
      'Inserisci il codice di invito ricevuto dal proprietario.';
  @override
  String get join_action => 'Unisciti';
  @override
  String get code_label => 'Codice di invito';
  @override
  String get leave => 'Esci';
  @override
  String get leave_title => 'Uscire da questo allevamento?';
  @override
  String get leave_body =>
      'I dati di questo allevamento vengono rimossi da questo dispositivo. Il proprietario li conserva e può invitarti di nuovo.';
  @override
  String get left => 'Sei uscito dall\'allevamento.';
  @override
  String get members_title => 'Membri del mio allevamento';
  @override
  String get sync_first =>
      'Attiva prima la sincronizzazione, così il tuo allevamento sarà sul server. Poi potrai invitare altri.';
  @override
  String get sync_first_shared =>
      'Passa al tuo allevamento e attiva lì la sincronizzazione. Poi potrai invitare altri.';
  @override
  String get role_owner => 'Proprietario';
  @override
  String get role_member => 'Membro';
  @override
  String get you => 'tu';
  @override
  String get remove => 'Rimuovi';
  @override
  String remove_title({required Object Name}) => 'Rimuovere ${Name}?';
  @override
  String get remove_body =>
      'Il membro non vedrà più il tuo allevamento. Potrai invitarlo di nuovo più tardi.';
  @override
  String get removed => 'Membro rimosso.';
  @override
  String get invite => 'Crea codice di invito';
  @override
  String invite_hint({required Object Date}) =>
      'Dai questo codice alla persona che deve unirsi. Vale fino al ${Date} e una sola volta.';
  @override
  String get copy => 'Copia';
  @override
  String get copied => 'Codice copiato.';
  @override
  String get revoke => 'Ritira';
  @override
  late final _TranslationsBestandsErrorsIt errors =
      _TranslationsBestandsErrorsIt._(_root);
  @override
  String members_count({required num n, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: '1 membro',
        other: '${Count} membri',
      );
}

// Path: gate
class _TranslationsGateIt extends TranslationsGateDe {
  _TranslationsGateIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Il tuo allevamento, su tutti i dispositivi';
  @override
  String get subtitle =>
      'Con un account gratuito i tuoi dati sono salvati e uguali su telefono, tablet e browser. Dopo l\'accesso puoi continuare a lavorare anche senza internet.';
  @override
  String get register => 'Crea un account gratuito';
  @override
  String get sign_in => 'Ho già un account';
  @override
  String get demo => 'Prima dai un\'occhiata (demo)';
  @override
  String get demo_breeder => 'Allevatore demo';
  @override
  String get demo_banner =>
      'Demo con dati di esempio. Ciò che inserisci non viene conservato.';
  @override
  String get demo_leave => 'Esci dalla demo';
  @override
  String get backup_hint => 'Hai un backup? Accedi e poi ripristinalo.';
  @override
  String get linking_title => 'Collegamento dell\'allevamento';
  @override
  String get later => 'Più tardi';
  @override
  String get foreign_title => 'Dati di un altro account';
  @override
  String get foreign_body =>
      'Questo dispositivo contiene i dati di un altro account. Accedi con quell\'account per continuare a usarli. Oppure rimuovi i dati dal dispositivo e continua con l\'account attuale. Le modifiche non ancora sincronizzate andranno perse.';
  @override
  String get foreign_sign_out => 'Accedi con l\'altro account';
  @override
  String get foreign_remove => 'Rimuovi i dati e continua';
  @override
  String grace_banner({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one:
            'Birdbreeder ora richiede un account gratuito. Puoi continuare a lavorare senza ancora per 1 giorno.',
        other:
            'Birdbreeder ora richiede un account gratuito. Puoi continuare a lavorare senza ancora per ${Count} giorni.',
      );
  @override
  String get grace_register => 'Crea account';
  @override
  String get locked_banner =>
      'Senza un account puoi solo vedere ed esportare i tuoi dati.';
  @override
  String get locked_refused =>
      'Non salvato. Crea un account gratuito per continuare a lavorare.';
}

// Path: foreign_birds
class _TranslationsForeignBirdsIt extends TranslationsForeignBirdsDe {
  _TranslationsForeignBirdsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Segna come venduti';
  @override
  String get intro =>
      'Questi uccelli appartengono a un altro contatto. Se li hai venduti, l\'app registra il proprietario attuale come acquirente. Non contano più nel tuo allevamento e lasciano la loro voliera. I pedigree non cambiano.';
  @override
  String get bred_title => 'Allevati da te';
  @override
  String get bred_hint => 'Probabilmente venduti, quindi già selezionati';
  @override
  String get others_title => 'Altro allevatore o sconosciuto';
  @override
  String get others_hint =>
      'Possono essere anche antenati altrui o uccelli in prestito. Seleziona solo quelli che hai venduto.';
  @override
  String buyer({required Object Name}) => 'Acquirente: ${Name}';
  @override
  String get choose => 'Seleziona uccelli';
  @override
  String action({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Segna ${Count} uccello come venduto',
        other: 'Segna ${Count} uccelli come venduti',
      );
  @override
  String confirm_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Segnare ${Count} uccello come venduto?',
        other: 'Segnare ${Count} uccelli come venduti?',
      );
  @override
  String get confirm_body =>
      'Il proprietario attuale diventa l\'acquirente. La data di vendita resta vuota; puoi aggiungerla nella scheda dell\'uccello.';
  @override
  String get backup_note => 'Prima l\'app crea un backup.';
  @override
  String get confirm => 'Segna come venduti';
  @override
  String get backup_failed =>
      'Il backup non è riuscito. Non è stato modificato nulla.';
  @override
  String get none => 'Nessun uccello appartiene a un altro contatto.';
  @override
  String done({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} uccello è registrato come venduto',
        other: '${Count} uccelli sono registrati come venduti',
      );
  @override
  String get done_hint => 'Vedi la vendita presso l\'acquirente in «Contatti».';
  @override
  String get undo => 'Annulla operazione';
  @override
  String get finish => 'Fatto';
  @override
  String offer_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} uccello appartiene a un altro contatto',
        other: '${Count} uccelli appartengono a un altro contatto',
      );
  @override
  String get offer_body => 'Venduto? Allora registra la vendita.';
  @override
  String get offer_hide_hint => 'Lo ritrovi in «Account».';
  @override
  String get offer_action => 'Mostra';
  @override
  String get offer_hide => 'Nascondi';
}

// Path: demo_data
class _TranslationsDemoDataIt extends TranslationsDemoDataDe {
  _TranslationsDemoDataIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get country => 'Germania';
  @override
  String get pet_shop => 'Negozio di animali';
  @override
  late final _TranslationsDemoDataSpeciesIt species =
      _TranslationsDemoDataSpeciesIt._(_root);
  @override
  late final _TranslationsDemoDataColorsIt colors =
      _TranslationsDemoDataColorsIt._(_root);
  @override
  late final _TranslationsDemoDataCagesIt cages =
      _TranslationsDemoDataCagesIt._(_root);
  @override
  late final _TranslationsDemoDataRoomsIt rooms =
      _TranslationsDemoDataRoomsIt._(_root);
  @override
  late final _TranslationsDemoDataDeathIt death =
      _TranslationsDemoDataDeathIt._(_root);
  @override
  late final _TranslationsDemoDataCategoriesIt categories =
      _TranslationsDemoDataCategoriesIt._(_root);
  @override
  late final _TranslationsDemoDataBookingsIt bookings =
      _TranslationsDemoDataBookingsIt._(_root);
  @override
  late final _TranslationsDemoDataHealthIt health =
      _TranslationsDemoDataHealthIt._(_root);
}

// Path: finances.categories
class _TranslationsFinancesCategoriesIt
    extends TranslationsFinancesCategoriesDe {
  _TranslationsFinancesCategoriesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Categorie';
  @override
  String get category => 'Categoria';
  @override
  String get add => 'Aggiungi categoria';
  @override
  String get edit => 'Modifica categoria';
  @override
  String get select => 'Seleziona categoria';
  @override
  String get delete => 'Eliminare la categoria?';
  @override
  String get name => 'Nome della categoria';
  @override
  String get color => 'Colore della categoria';
  @override
  String get description => 'Descrizione';
  @override
  String get list_title => 'Categorie';
  @override
  String get designation => 'Denominazione';
  @override
  String get bookings => 'Movimenti';
  @override
  late final _TranslationsFinancesCategoriesFiltersIt filters =
      _TranslationsFinancesCategoriesFiltersIt._(_root);
  @override
  late final _TranslationsFinancesCategoriesGroupsIt groups =
      _TranslationsFinancesCategoriesGroupsIt._(_root);
  @override
  late final _TranslationsFinancesCategoriesKindSingularIt kind_singular =
      _TranslationsFinancesCategoriesKindSingularIt._(_root);
  @override
  late final _TranslationsFinancesCategoriesPillIt pill =
      _TranslationsFinancesCategoriesPillIt._(_root);
  @override
  String get empty => 'Nessuna categoria';
  @override
  String type_lock_hint({required Object Usage}) =>
      'Il tipo non può più essere modificato dopo la creazione — ${Usage} movimenti collegati.';
  @override
  String get type_lock_default =>
      'Determina il segno di calcolo dei movimenti.';
  @override
  String get detail_title => 'Categoria finanziaria';
  @override
  late final _TranslationsFinancesCategoriesDetailIt detail =
      _TranslationsFinancesCategoriesDetailIt._(_root);
  @override
  late final _TranslationsFinancesCategoriesMonthsShortIt months_short =
      _TranslationsFinancesCategoriesMonthsShortIt._(_root);
  @override
  String get add_new => 'Nuova categoria';
}

// Path: finances.add
class _TranslationsFinancesAddIt extends TranslationsFinancesAddDe {
  _TranslationsFinancesAddIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Aggiungi voce';
  @override
  String get title => 'Oggetto';
  @override
  String get date => 'Data';
  @override
  String get category => 'Seleziona categoria';
  @override
  String get amount => 'Inserisci importo';
  @override
  String get amount_invalid => 'Inserisci un importo valido';
  @override
  String new_category_kind({required Object Name}) =>
      '«${Name}» è un’entrata o un’uscita?';
  @override
  String get notes => 'Descrizione';
  @override
  String get bird => 'Uccello interessato';
}

// Path: finances.kind
class _TranslationsFinancesKindIt extends TranslationsFinancesKindDe {
  _TranslationsFinancesKindIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tipo';
  @override
  String get income => 'Entrate';
  @override
  String get expense => 'Uscite';
}

// Path: finances.summary
class _TranslationsFinancesSummaryIt extends TranslationsFinancesSummaryDe {
  _TranslationsFinancesSummaryIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get net => 'Saldo';
  @override
  String get net_label => 'NETTO';
  @override
  String get today => 'OGGI';
  @override
  String get income_label => 'ENTRATE';
  @override
  String get expense_label => 'USCITE';
}

// Path: finances.view
class _TranslationsFinancesViewIt extends TranslationsFinancesViewDe {
  _TranslationsFinancesViewIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Tutti';
  @override
  String get today => 'Oggi';
  @override
  String get yesterday => 'Ieri';
  @override
  String get search_hint => 'Cerca movimento …';
  @override
  String get empty => 'Nessun movimento nel periodo';
  @override
  String get categories_filter_title => 'Filtra per categoria';
  @override
  String get all_categories => 'Tutte le categorie';
  @override
  String get empty_message =>
      'Registra entrate e uscite, ad esempio mangime, veterinario o vendite.';
  @override
  String show_results({required Object Count}) => 'Mostra ${Count} movimenti';
  @override
  String filtered_of({required Object Total}) => 'su ${Total} movimenti';
  @override
  String get empty_filtered => 'Nessun movimento corrisponde al filtro.';
}

// Path: finances.scope
class _TranslationsFinancesScopeIt extends TranslationsFinancesScopeDe {
  _TranslationsFinancesScopeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get month => 'Mese';
  @override
  String get year => 'Anno';
  @override
  String get all => 'Tutti';
  @override
  String get custom => 'Periodo';
  @override
  String get current_year => 'QUEST\'ANNO';
  @override
  String get from_short => 'Dal';
  @override
  String get to_short => 'Al';
  @override
  String get pick_date => 'Scegli data';
  @override
  String get previous => 'Periodo precedente';
  @override
  String get next => 'Periodo successivo';
}

// Path: finances.filter
class _TranslationsFinancesFilterIt extends TranslationsFinancesFilterDe {
  _TranslationsFinancesFilterIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Uccello';
  @override
  String get date_range => 'Periodo';
  @override
  String get from => 'Dal';
  @override
  String get to => 'Al';
  @override
  String get all_years => 'Tutti';
}

// Path: finances.sorting
class _TranslationsFinancesSortingIt extends TranslationsFinancesSortingDe {
  _TranslationsFinancesSortingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get date_desc => 'Data (nuovo → vecchio)';
  @override
  String get date_asc => 'Data (vecchio → nuovo)';
  @override
  String get amount_desc => 'Importo (alto → basso)';
  @override
  String get amount_asc => 'Importo (basso → alto)';
}

// Path: finances.price_booking
class _TranslationsFinancesPriceBookingIt
    extends TranslationsFinancesPriceBookingDe {
  _TranslationsFinancesPriceBookingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get book_expense => 'Registrare l\'acquisto come uscita?';
  @override
  String get book_income => 'Registrare la vendita come entrata?';
  @override
  String get already_booked => 'Già registrato per questo uccello:';
  @override
  String get stop_asking => 'Non chiedere più';
  @override
  String get stop_asking_hint => 'Riattivabile in Account.';
  @override
  String get skip => 'Non registrare';
  @override
  String get book => 'Registra';
  @override
  String get adjust_title => 'Adeguare la registrazione?';
  @override
  String adjust_body(
          {required Object Title, required Object Old, required Object New}) =>
      '“${Title}” è registrato a ${Old}. Il nuovo prezzo è ${New}.';
  @override
  String get adjust_keep => 'Lascia così';
  @override
  String get adjust => 'Adegua';
  @override
  String get delete_title => 'Eliminare la registrazione?';
  @override
  String delete_body({required Object Title, required Object Amount}) =>
      'La vendita è stata annullata. “${Title}” di ${Amount} è ancora nelle finanze.';
  @override
  String get delete_keep => 'Mantieni';
  @override
  String get delete => 'Elimina';
}

// Path: account.switch_to_local_dialog
class _TranslationsAccountSwitchToLocalDialogIt
    extends TranslationsAccountSwitchToLocalDialogDe {
  _TranslationsAccountSwitchToLocalDialogIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Passa alla modalità locale';
  @override
  String get content =>
      'Tutti i tuoi dati verranno copiati dal server nel database locale. L\'app verrà quindi riavviata in modalità locale.\n\nVuoi continuare?';
  @override
  String get confirm => 'Passa';
}

// Path: account.local_mode
class _TranslationsAccountLocalModeIt extends TranslationsAccountLocalModeDe {
  _TranslationsAccountLocalModeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modalità locale';
  @override
  String get description =>
      'Tutti i dati vengono salvati localmente su questo dispositivo.';
}

// Path: account.appearance
class _TranslationsAccountAppearanceIt extends TranslationsAccountAppearanceDe {
  _TranslationsAccountAppearanceIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aspetto';
  @override
  String get system => 'Sistema';
  @override
  String get light => 'Chiaro';
  @override
  String get dark => 'Scuro';
}

// Path: account.language
class _TranslationsAccountLanguageIt extends TranslationsAccountLanguageDe {
  _TranslationsAccountLanguageIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lingua';
  @override
  String get system => 'Lingua di sistema';
  @override
  String get sheet_title => 'Scegli la lingua';
}

// Path: account.currency
class _TranslationsAccountCurrencyIt extends TranslationsAccountCurrencyDe {
  _TranslationsAccountCurrencyIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Valuta';
  @override
  String get sheet_title => 'Scegli la valuta';
  @override
  String get hint => 'Gli importi vengono solo rietichettati, non convertiti.';
}

// Path: account.profile
class _TranslationsAccountProfileIt extends TranslationsAccountProfileDe {
  _TranslationsAccountProfileIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String breeder_number({required Object Value}) =>
      'Numero allevatore ${Value}';
  @override
  String get no_contact => 'Nessun contatto di profilo impostato';
  @override
  String get edit => 'Modifica profilo';
}

// Path: account.user
class _TranslationsAccountUserIt extends TranslationsAccountUserDe {
  _TranslationsAccountUserIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String email({required Object Value}) => 'E-mail: ${Value}';
  @override
  String first_name({required Object Value}) => 'Nome: ${Value}';
  @override
  String last_name({required Object Value}) => 'Cognome: ${Value}';
}

// Path: account.events
class _TranslationsAccountEventsIt extends TranslationsAccountEventsDe {
  _TranslationsAccountEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String switch_failed({required Object Error}) =>
      'Passaggio non riuscito: ${Error}';
  @override
  String switched_to_local({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '1 voce trasferita. Modalità locale attiva.',
        other: '${Count} voci trasferite. Modalità locale attiva.',
      );
}

// Path: account.demo
class _TranslationsAccountDemoIt extends TranslationsAccountDemoDe {
  _TranslationsAccountDemoIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Sviluppo';
  @override
  String get title => 'Carica dati demo';
  @override
  String get subtitle =>
      'Crea un allevamento di esempio completo: uccelli su tre generazioni, coppie, covate in corso, gabbie, contatti e registrazioni.';
  @override
  String get confirm_title => 'Caricare i dati demo?';
  @override
  String get confirm_body =>
      'Vengono aggiunti circa 20 uccelli con covate, gabbie, contatti e registrazioni. I dati esistenti restano invariati.';
  @override
  String get confirm_action => 'Carica';
  @override
  String get done => 'Dati demo caricati';
  @override
  String get failed => 'Non è stato possibile caricare tutti i dati demo.';
}

// Path: account.online
class _TranslationsAccountOnlineIt extends TranslationsAccountOnlineDe {
  _TranslationsAccountOnlineIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Account online';
  @override
  String get sign_in_title => 'Accedi o registrati';
  @override
  String get sign_in_subtitle =>
      'Così i tuoi dati sono salvati e uguali su tutti i dispositivi.';
  @override
  String signed_in_as({required Object Email}) => 'Accesso come ${Email}';
  @override
  String get email_unconfirmed => 'Indirizzo e-mail non ancora confermato';
  @override
  String get resend_confirmation => 'Invia di nuovo l’e-mail di conferma';
  @override
  String get sign_out => 'Esci';
  @override
  String get sign_out_title => 'Uscire?';
  @override
  String get sign_out_body =>
      'Verrai disconnesso su questo dispositivo. I dati sul dispositivo restano invariati.';
  @override
  String get delete => 'Elimina account';
  @override
  String get delete_title => 'Eliminare definitivamente l’account?';
  @override
  String get delete_body =>
      'Il tuo account e tutti i dati verranno eliminati, sul server e su questo dispositivo, compresi i passaggi aperti. L\'operazione non si può annullare. Esporta prima i dati se vuoi conservarli. Un abbonamento nell\'App Store o su Google Play si disdice lì.';
  @override
  String get delete_confirm => 'Elimina definitivamente';
  @override
  String get export => 'Esporta dati';
  @override
  String get export_subtitle => 'Tutti i dati con foto come file di backup';
  @override
  String get page_title => 'Account online';
  @override
  String get tab_sign_in => 'Accedi';
  @override
  String get tab_register => 'Registrati';
  @override
  String get email => 'Indirizzo e-mail';
  @override
  String get password => 'Password';
  @override
  String get password_repeat => 'Ripeti la password';
  @override
  String get password_too_short => 'Almeno 8 caratteri';
  @override
  String get passwords_differ => 'Le password non coincidono';
  @override
  String get email_invalid => 'Inserisci un indirizzo e-mail valido';
  @override
  String get forgot_password => 'Password dimenticata?';
  @override
  String get continue_with_google => 'Continua con Google';
  @override
  String get or_with_email => 'o con l\'e-mail';
  @override
  String get submit_sign_in => 'Accedi';
  @override
  String get submit_register => 'Crea account';
  @override
  String get register_hint =>
      'L\'account è gratuito. I tuoi dati si sincronizzano automaticamente.';
  @override
  late final _TranslationsAccountOnlineEventsIt events =
      _TranslationsAccountOnlineEventsIt._(_root);
  @override
  late final _TranslationsAccountOnlineErrorsIt errors =
      _TranslationsAccountOnlineErrorsIt._(_root);
  @override
  String get my_transfers => 'I miei trasferimenti';
  @override
  String get accept_transfer => 'Accetta un trasferimento';
  @override
  late final _TranslationsAccountOnlineSyncIt sync =
      _TranslationsAccountOnlineSyncIt._(_root);
  @override
  late final _TranslationsAccountOnlineLinkIt link =
      _TranslationsAccountOnlineLinkIt._(_root);
  @override
  late final _TranslationsAccountOnlinePlanIt plan =
      _TranslationsAccountOnlinePlanIt._(_root);
  @override
  late final _TranslationsAccountOnlineDuplicatesIt duplicates =
      _TranslationsAccountOnlineDuplicatesIt._(_root);
  @override
  String get contact_code => 'Il mio codice contatto';
  @override
  String get contact_code_subtitle =>
      'Così altri allevatori possono consegnarti uccelli direttamente';
  @override
  String get bestands => 'Allevamenti condivisi';
  @override
  String get bestands_own => 'Mostrato: il tuo allevamento';
  @override
  String get bestands_shared => 'Mostrato: un allevamento condiviso';
  @override
  String get switch_first_title => 'Passa prima al tuo allevamento';
  @override
  String get switch_first_body =>
      'Stai guardando un allevamento condiviso. Passa al tuo allevamento prima di uscire.';
  @override
  String get switch_first_delete_body =>
      'Stai guardando un allevamento condiviso. Passa al tuo allevamento prima di eliminare il tuo account.';
  @override
  String get switch_first_action => 'Al mio allevamento';
  @override
  String get sign_out_linked_body =>
      'L\'app sincronizza un\'ultima volta e poi rimuove i dati da questo dispositivo. Nel tuo account resta tutto.';
  @override
  String get sign_out_loss_title => 'Non tutto è salvato';
  @override
  String sign_out_loss_body(
          {required Object Changes, required Object Photos}) =>
      'Non ancora nel tuo account: ${Changes} modifiche, ${Photos} foto. Andranno perse se esci ora. Controlla la connessione a internet o esporta prima i tuoi dati.';
  @override
  String get sign_out_anyway => 'Esci comunque';
  @override
  late final _TranslationsAccountOnlineResetIt reset =
      _TranslationsAccountOnlineResetIt._(_root);
  @override
  String confirm_first({required Object Email}) =>
      'Apri il link nell’e-mail inviata a ${Email}, poi potrai accedere.';
  @override
  String get change_password => 'Cambia password';
}

// Path: account.browser_data
class _TranslationsAccountBrowserDataIt
    extends TranslationsAccountBrowserDataDe {
  _TranslationsAccountBrowserDataIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Questo browser';
  @override
  String get title => 'Reimposta dati locali';
  @override
  String get subtitle => 'Elimina dati, foto e impostazioni da questo browser';
  @override
  String get confirm_title => 'Reimpostare i dati locali?';
  @override
  String get confirm_body =>
      'Tutti i dati, le foto e le impostazioni di questo browser verranno eliminati e verrai disconnesso. Ciò che è sincronizzato con il tuo account resta sul server e torna dopo l\'accesso. Le modifiche non sincronizzate andranno perse: scarica prima un backup.';
  @override
  String get confirm_action => 'Reimposta';
}

// Path: account.price_booking
class _TranslationsAccountPriceBookingIt
    extends TranslationsAccountPriceBookingDe {
  _TranslationsAccountPriceBookingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Registra i prezzi';
  @override
  String get subtitle =>
      'Chiedi dopo aver salvato un prezzo di acquisto o vendita';
}

// Path: account.install
class _TranslationsAccountInstallIt extends TranslationsAccountInstallDe {
  _TranslationsAccountInstallIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Installa l\'app';
  @override
  String get subtitle =>
      'Apri Birdbreeder dalla sua icona, senza barra degli indirizzi';
  @override
  List<String> get steps_ios => [
        'Tocca «Condividi». Se non vedi l\'icona, apri prima il menu «…».',
        'Scegli «Aggiungi alla schermata Home».',
        'Conferma con «Aggiungi».',
      ];
  @override
  List<String> get steps_mac => [
        'Apri il menu «File» in Safari.',
        'Scegli «Aggiungi al Dock».',
        'Conferma con «Aggiungi».',
      ];
  @override
  List<String> get steps_android => [
        'Apri il menu del browser.',
        'Scegli «Installa app» o «Aggiungi a schermata Home».',
        'Conferma l\'installazione.',
      ];
  @override
  List<String> get steps_desktop => [
        'Fai clic sull\'icona di installazione a destra nella barra degli indirizzi.',
        'Se manca, cerca «installa» nel menu del browser.',
      ];
  @override
  String get other_browser =>
      'Questo browser non può installare Birdbreeder. Apri la pagina in Chrome o Edge e riprova lì.';
  @override
  String get note_sign_in =>
      'L\'app installata parte senza i tuoi dati. Accedi una volta e arriveranno dal tuo account.';
  @override
  String get note_installed =>
      'Già installata? Trovi Birdbreeder tra le tue app.';
}

// Path: backup.external
class _TranslationsBackupExternalIt extends TranslationsBackupExternalDe {
  _TranslationsBackupExternalIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get never => 'Mai salvato esternamente';
  @override
  String get today => 'Ultimo salvataggio esterno: oggi';
  @override
  String days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Ultimo salvataggio esterno: 1 giorno fa',
        other: 'Ultimo salvataggio esterno: ${Count} giorni fa',
      );
}

// Path: backup.actions
class _TranslationsBackupActionsIt extends TranslationsBackupActionsDe {
  _TranslationsBackupActionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get share_latest => 'Condividi ultimo backup';
  @override
  String get create_now => 'Crea backup ora';
  @override
  String get create_and_save => 'Crea e salva backup';
  @override
  String get restore => 'Ripristina backup';
  @override
  String get manage => 'Gestisci tutti i backup…';
  @override
  String get kNew => 'Nuovo';
}

// Path: backup.restore_sheet
class _TranslationsBackupRestoreSheetIt
    extends TranslationsBackupRestoreSheetDe {
  _TranslationsBackupRestoreSheetIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seleziona backup';
  @override
  String get available => 'Backup disponibili';
  @override
  String get kind_cloud => 'CLOUD';
  @override
  String get kind_local => 'DISPOSITIVO';
  @override
  String get pick_file_title => 'Scegli file dal dispositivo';
  @override
  String get pick_file_sub => 'Seleziona manualmente un backup .zip';
  @override
  String get empty => 'Nessun backup trovato';
  @override
  String get choose_folder_first => 'Scegli prima una cartella cloud';
  @override
  String get confirm_title => 'Ripristinare il backup?';
  @override
  String warning({required Object Name}) =>
      'I dati attuali su questo dispositivo verranno sostituiti da questo stato. Le modifiche successive a «${Name}» andranno perse.';
  @override
  String get confirm_button => 'Sì, sostituisci e ripristina';
  @override
  String get restoring => 'Ripristino in corso …';
  @override
  String get back => 'Indietro';
}

// Path: backup.menu
class _TranslationsBackupMenuIt extends TranslationsBackupMenuDe {
  _TranslationsBackupMenuIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get share => 'Condividi';
  @override
  String get restore => 'Ripristina';
  @override
  String get delete => 'Elimina';
}

// Path: backup.delete_dialog
class _TranslationsBackupDeleteDialogIt
    extends TranslationsBackupDeleteDialogDe {
  _TranslationsBackupDeleteDialogIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Eliminare il backup?';
  @override
  String get confirm => 'Elimina';
}

// Path: backup.restore_dialog
class _TranslationsBackupRestoreDialogIt
    extends TranslationsBackupRestoreDialogDe {
  _TranslationsBackupRestoreDialogIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ripristina backup';
  @override
  String get content_picked =>
      'I dati locali attuali verranno sovrascritti dal backup selezionato. Continuare?';
  @override
  String content_named({required Object Name}) =>
      'I dati locali attuali verranno sovrascritti dal backup\n"${Name}".\n\nContinuare?';
  @override
  String get confirm => 'Ripristina';
}

// Path: backup.reminder
class _TranslationsBackupReminderIt extends TranslationsBackupReminderDe {
  _TranslationsBackupReminderIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Metti al sicuro il backup';
  @override
  String get never => 'Non hai ancora salvato alcun backup esterno.';
  @override
  String age({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Il tuo ultimo backup esterno risale a 1 giorno fa.',
        other: 'Il tuo ultimo backup esterno risale a ${Count} giorni fa.',
      );
  @override
  String get body =>
      'Salvalo ora in un luogo sicuro (iCloud, Drive, e-mail) affinché i tuoi dati non vadano persi in caso di smarrimento del dispositivo.';
  @override
  String get snooze => 'Ricordamelo più tardi';
  @override
  String get already_saved => 'Già salvato';
  @override
  String get share_now => 'Condividi ora';
  @override
  String get cloud_hint =>
      'In alternativa puoi attivare il backup automatico nel cloud: ogni salvataggio viene caricato nel tuo cloud senza doverci pensare.';
  @override
  String get setup_cloud => 'Configura il cloud';
}

// Path: backup.events
class _TranslationsBackupEventsIt extends TranslationsBackupEventsDe {
  _TranslationsBackupEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Backup creato';
  @override
  String create_failed({required Object Error}) =>
      'Backup non riuscito: ${Error}';
  @override
  String share_failed({required Object Error}) =>
      'Condivisione non riuscita: ${Error}';
  @override
  String delete_failed({required Object Error}) =>
      'Eliminazione non riuscita: ${Error}';
  @override
  String restore_failed({required Object Error}) =>
      'Ripristino non riuscito: ${Error}';
  @override
  String get created_without_photos =>
      'Backup creato, ma senza foto: insieme superano i 100 MB. Scaricale con «Scarica foto».';
  @override
  String photos_downloaded({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: 'Foto scaricate in 1 file',
        other: 'Foto scaricate in ${N} file',
      );
  @override
  String get no_photos => 'Non ci sono ancora foto.';
  @override
  String photos_imported({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: '1 foto ripristinata',
        other: '${N} foto ripristinate',
      );
}

// Path: backup.cloud
class _TranslationsBackupCloudIt extends TranslationsBackupCloudDe {
  _TranslationsBackupCloudIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Backup cloud';
  @override
  String get enable => 'Salva automaticamente nel cloud';
  @override
  String get choose_location => 'Scegli cartella cloud…';
  @override
  String get location_none => 'Nessuna cartella cloud scelta';
  @override
  String location_set({required Object Name}) => 'Destinazione: ${Name}';
  @override
  String get sync_now => 'Sincronizza ora';
  @override
  String get auto_title => 'Backup cloud automatico';
  @override
  String get auto_on => 'Attivo · salva i tuoi dati automaticamente';
  @override
  String get auto_off => 'Disattivato';
  @override
  String get folder_label => 'Cartella cloud';
  @override
  String get change => 'Modifica';
  @override
  late final _TranslationsBackupCloudChooseFolderDialogIt choose_folder_dialog =
      _TranslationsBackupCloudChooseFolderDialogIt._(_root);
  @override
  late final _TranslationsBackupCloudSyncAfterChangeDialogIt
      sync_after_change_dialog =
      _TranslationsBackupCloudSyncAfterChangeDialogIt._(_root);
  @override
  String get last_sync_label => 'Ultima sincronizzazione';
  @override
  String get syncing => 'Sincronizzazione in corso …';
  @override
  String get syncing_hint =>
      'Le tue foto e i tuoi dati vengono caricati nel cloud.';
  @override
  String get settings => 'Impostazioni di sincronizzazione';
  @override
  late final _TranslationsBackupCloudIntervalIt interval =
      _TranslationsBackupCloudIntervalIt._(_root);
  @override
  late final _TranslationsBackupCloudStatusIt status =
      _TranslationsBackupCloudStatusIt._(_root);
  @override
  late final _TranslationsBackupCloudEventsIt events =
      _TranslationsBackupCloudEventsIt._(_root);
}

// Path: backup.browser
class _TranslationsBackupBrowserIt extends TranslationsBackupBrowserDe {
  _TranslationsBackupBrowserIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get download => 'Scarica backup';
  @override
  String get download_hint =>
      'Salva i tuoi dati, foto comprese, nei download. Se le foto superano insieme i 100 MB, le scarichi a parte.';
  @override
  String get photos_download => 'Scarica foto';
  @override
  String get photos_download_hint =>
      'Tutte le foto come file immagine, con il numero di anello come nome. Oltre 100 MB divise in più file zip.';
  @override
  String get photos_import => 'Ripristina foto';
  @override
  String get photos_import_hint =>
      'Scegli uno o più file di foto. Ogni foto ritrova da sola il suo uccello.';
}

// Path: colors.stats
class _TranslationsColorsStatsIt extends TranslationsColorsStatsDe {
  _TranslationsColorsStatsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Uccelli';
  @override
  String get male_roosters => 'Maschi';
  @override
  String get female_hens => 'Femmine';
}

// Path: cages.section
class _TranslationsCagesSectionIt extends TranslationsCagesSectionDe {
  _TranslationsCagesSectionIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get basics => 'Dati di base';
  @override
  String get capacity => 'Capienza e occupazione';
}

// Path: cages.field
class _TranslationsCagesFieldIt extends TranslationsCagesFieldDe {
  _TranslationsCagesFieldIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get type => 'Tipo';
  @override
  String get location => 'Posizione';
  @override
  String get max_capacity => 'Posti massimi';
}

// Path: cages.units
class _TranslationsCagesUnitsIt extends TranslationsCagesUnitsDe {
  _TranslationsCagesUnitsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'uccelli';
}

// Path: cages.filters
class _TranslationsCagesFiltersIt extends TranslationsCagesFiltersDe {
  _TranslationsCagesFiltersIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Vuota';
  @override
  String get breeding => 'Covata in corso';
  @override
  String show_results({required Object Count}) => 'Mostra ${Count} gabbie';
  @override
  String filtered_of({required Object Total}) => 'su ${Total} gabbie';
  @override
  String get occupied => 'Occupata';
}

// Path: cages.types
class _TranslationsCagesTypesIt extends TranslationsCagesTypesDe {
  _TranslationsCagesTypesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get aviary => 'Voliera';
  @override
  String get breeding_box => 'Gabbia da cova';
  @override
  String get quarantine => 'Quarantena';
}

// Path: species.section
class _TranslationsSpeciesSectionIt extends TranslationsSpeciesSectionDe {
  _TranslationsSpeciesSectionIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identità';
  @override
  String get lifecycle => 'Ciclo di vita';
  @override
  String get icon => 'Icona';
  @override
  String get notes => 'Note';
}

// Path: species.stats
class _TranslationsSpeciesStatsIt extends TranslationsSpeciesStatsDe {
  _TranslationsSpeciesStatsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get stock => 'In allevamento';
  @override
  String get male_roosters => 'Maschi';
  @override
  String get female_hens => 'Femmine';
}

// Path: contacts.fields
class _TranslationsContactsFieldsIt extends TranslationsContactsFieldsDe {
  _TranslationsContactsFieldsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get first_name => 'Nome';
  @override
  String get last_name => 'Cognome';
  @override
  late final _TranslationsContactsFieldsTitleIt title =
      _TranslationsContactsFieldsTitleIt._(_root);
  @override
  late final _TranslationsContactsFieldsAppUserIt app_user =
      _TranslationsContactsFieldsAppUserIt._(_root);
  @override
  String get email => 'E-mail';
  @override
  String get number => 'Numero allevatore';
  @override
  String get phone => 'Numero di telefono';
  @override
  String get cell_phone_number => 'Numero di cellulare';
  @override
  String get address => 'Indirizzo';
  @override
  String get city => 'Città';
  @override
  String get country => 'Paese';
  @override
  String get postal => 'CAP';
  @override
  String get website => 'Sito web';
}

// Path: contacts.sections
class _TranslationsContactsSectionsIt extends TranslationsContactsSectionsDe {
  _TranslationsContactsSectionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get personal => 'Informazioni personali';
  @override
  String get app_user => 'Utente dell\'app';
  @override
  String get breeder => 'Informazioni allevatore';
  @override
  String get contact => 'Recapiti';
  @override
  String get address => 'Indirizzo';
  @override
  String get meta => 'Metadati';
}

// Path: contacts.action_button
class _TranslationsContactsActionButtonIt
    extends TranslationsContactsActionButtonDe {
  _TranslationsContactsActionButtonIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get open_website_tooltipp => 'Apri sito web';
  @override
  String get send_email_tooltipp => 'Scrivi e-mail';
  @override
  String get call_tooltipp => 'Chiama';
}

// Path: contacts.overview
class _TranslationsContactsOverviewIt extends TranslationsContactsOverviewDe {
  _TranslationsContactsOverviewIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get total_label => 'Contatti';
  @override
  String bought_chip({required Object Count}) => '${Count} acquistati';
  @override
  String sold_chip({required Object Count}) => '${Count} venduti';
  @override
  String get all_contacts => 'Tutti i contatti';
  @override
  String get search_hint => 'Cerca nome, città …';
  @override
  String activity_sold({required Object Ring}) => 'Venduto ${Ring}';
  @override
  String activity_bought({required Object Ring}) => 'Acquistato ${Ring}';
}

// Path: contacts.card
class _TranslationsContactsCardIt extends TranslationsContactsCardDe {
  _TranslationsContactsCardIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get call => 'Chiama';
  @override
  String get email => 'E-mail';
  @override
  String get details => 'Dettagli';
}

// Path: contacts.detail
class _TranslationsContactsDetailIt extends TranslationsContactsDetailDe {
  _TranslationsContactsDetailIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contatto';
  @override
  String get bought => 'Acquistato';
  @override
  String get sold => 'Venduto';
  @override
  String get balance => 'Saldo';
  @override
  String get contact_data => 'Recapiti';
  @override
  String get no_contact_data => 'Nessun recapito salvato';
  @override
  String get linked_birds => 'Uccelli collegati';
  @override
  String get role_sold => 'VENDUTO';
  @override
  String get role_bought => 'ACQUISTATO';
  @override
  String get location => 'Posizione';
  @override
  String get edit => 'Modifica';
}

// Path: contacts.account
class _TranslationsContactsAccountIt extends TranslationsContactsAccountDe {
  _TranslationsContactsAccountIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Account dell\'app';
  @override
  String get linked => 'Collegato a un account dell\'app';
  @override
  String get linked_hint =>
      'I trasferimenti a questo contatto arrivano direttamente nella sua app.';
  @override
  String get not_linked => 'Non collegato';
  @override
  String get not_linked_hint =>
      'Collegalo con il codice contatto dell\'allevatore per consegnargli uccelli direttamente nell\'app.';
  @override
  String get link => 'Collega';
  @override
  String get unlink => 'Scollega';
  @override
  String get link_title => 'Collega a un account dell\'app';
  @override
  String get link_body =>
      'Chiedi all\'allevatore il suo codice contatto. Lo trova in Account → Il mio codice contatto.';
  @override
  String get code_label => 'Codice contatto';
  @override
  String get linked_done => 'Contatto collegato';
  @override
  String get unlinked_done => 'Collegamento rimosso';
  @override
  String get unlink_title => 'Rimuovere il collegamento?';
  @override
  String get unlink_body =>
      'I trasferimenti a questo contatto torneranno a passare per codice o codice QR.';
  @override
  String get my_code => 'Il mio codice contatto';
  @override
  String get my_code_hint =>
      'Dai questo codice agli allevatori da cui ricevi uccelli. Vedranno il tuo nome e il tuo numero di allevatore e potranno consegnarti uccelli direttamente nell\'app.';
  @override
  String get copy => 'Copia codice';
  @override
  String get copied => 'Codice copiato';
}

// Path: contacts.photo
class _TranslationsContactsPhotoIt extends TranslationsContactsPhotoDe {
  _TranslationsContactsPhotoIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get add => 'Aggiungi foto';
  @override
  String get change => 'Cambia foto';
  @override
  String get remove => 'Rimuovi foto';
  @override
  String get view => 'Mostra foto ingrandita';
  @override
  String get failed => 'Impossibile aggiungere la foto';
}

// Path: breeding_pairs.status
class _TranslationsBreedingPairsStatusIt
    extends TranslationsBreedingPairsStatusDe {
  _TranslationsBreedingPairsStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Stato';
  @override
  String get active => 'Attiva';
  @override
  String get paused => 'In pausa';
  @override
  String get finished => 'Conclusa';
}

// Path: breeding_pairs.year_filter
class _TranslationsBreedingPairsYearFilterIt
    extends TranslationsBreedingPairsYearFilterDe {
  _TranslationsBreedingPairsYearFilterIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'ANNO';
  @override
  String get all => 'Tutti';
}

// Path: breeding_pairs.filter
class _TranslationsBreedingPairsFilterIt
    extends TranslationsBreedingPairsFilterDe {
  _TranslationsBreedingPairsFilterIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => 'Mostra ${Count} coppie';
  @override
  String filtered_of({required Object Total}) => 'su ${Total} coppie';
}

// Path: breeding_pairs.brood_status
class _TranslationsBreedingPairsBroodStatusIt
    extends TranslationsBreedingPairsBroodStatusDe {
  _TranslationsBreedingPairsBroodStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get active => 'attiva';
  @override
  String get inactive => 'in pausa';
  @override
  String get completed => 'conclusa';
}

// Path: breeding_pairs.sort_by
class _TranslationsBreedingPairsSortByIt
    extends TranslationsBreedingPairsSortByDe {
  _TranslationsBreedingPairsSortByIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get cage => 'Voliera';
  @override
  String get updated => 'Ultima modifica';
  @override
  String get created => 'Creata';
}

// Path: breeding_pairs.stats
class _TranslationsBreedingPairsStatsIt
    extends TranslationsBreedingPairsStatsDe {
  _TranslationsBreedingPairsStatsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBreedingPairsStatsAbbrIt abbr =
      _TranslationsBreedingPairsStatsAbbrIt._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLabelIt label =
      _TranslationsBreedingPairsStatsLabelIt._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLegendIt legend =
      _TranslationsBreedingPairsStatsLegendIt._(_root);
}

// Path: resources.section
class _TranslationsResourcesSectionIt extends TranslationsResourcesSectionDe {
  _TranslationsResourcesSectionIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identità';
  @override
  String get basics => 'Dati di base';
  @override
  String get lifecycle => 'Ciclo di vita';
  @override
  String get icon => 'Icona';
  @override
  String get notes => 'Note';
  @override
  String get color => 'Colore';
}

// Path: resources.actions
class _TranslationsResourcesActionsIt extends TranslationsResourcesActionsDe {
  _TranslationsResourcesActionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get edit => 'Modifica';
}

// Path: resources.color_picker
class _TranslationsResourcesColorPickerIt
    extends TranslationsResourcesColorPickerDe {
  _TranslationsResourcesColorPickerIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Scegli colore';
}

// Path: resources.field
class _TranslationsResourcesFieldIt extends TranslationsResourcesFieldDe {
  _TranslationsResourcesFieldIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nome';
  @override
  String get required => 'Campo obbligatorio';
}

// Path: resources.delete
class _TranslationsResourcesDeleteIt extends TranslationsResourcesDeleteDe {
  _TranslationsResourcesDeleteIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String with_usage({required Object Usage}) =>
      '${Usage} collegamenti verranno rimossi. Continuare comunque?';
}

// Path: resources.sort
class _TranslationsResourcesSortIt extends TranslationsResourcesSortDe {
  _TranslationsResourcesSortIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Ordina';
  @override
  late final _TranslationsResourcesSortByIt by =
      _TranslationsResourcesSortByIt._(_root);
  @override
  String get asc => 'Crescente';
  @override
  String get desc => 'Decrescente';
}

// Path: birds.overview
class _TranslationsBirdsOverviewIt extends TranslationsBirdsOverviewDe {
  _TranslationsBirdsOverviewIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String subtitle({required Object Birds, required Object Cages}) =>
      '${Birds} uccelli · ${Cages} gabbie';
  @override
  String for_sale({required Object Count}) => '${Count} in vendita';
  @override
  String get group_by_cage => 'Raggruppa: gabbia';
  @override
  String get no_cage => 'Senza gabbia';
  @override
  String get birds_label => 'Uccelli';
  @override
  String get sale_badge => 'In vendita';
  @override
  String get empty => 'Nessun uccello trovato';
  @override
  String get view_grouped => 'Raggruppa per voliera';
  @override
  String get view_list => 'Mostra come elenco';
  @override
  String get view_table => 'Mostra come tabella';
  @override
  String get empty_none_title => 'Ancora nessun uccello';
  @override
  String get empty_none_message =>
      'Aggiungi il tuo primo uccello. Foto, genitori e vendita si possono completare in qualsiasi momento.';
  @override
  String get empty_filtered_message =>
      'Nessun uccello corrisponde al filtro o alla ricerca.';
  @override
  String get reset_filter => 'Reimposta filtro';
  @override
  String filtered_of({required Object Total}) => 'su ${Total} uccelli';
}

// Path: birds.table
class _TranslationsBirdsTableIt extends TranslationsBirdsTableDe {
  _TranslationsBirdsTableIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get status => 'Stato';
  @override
  String get select_all => 'Seleziona tutto';
  @override
  String select_bird({required Object Ring}) => 'Seleziona ${Ring}';
}

// Path: birds.filter
class _TranslationsBirdsFilterIt extends TranslationsBirdsFilterDe {
  _TranslationsBirdsFilterIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => 'Mostra ${Count} uccelli';
  @override
  String get sort_title => 'Ordina';
  @override
  String get more_title => 'Altro';
  @override
  String get show_deceased => 'Mostra deceduti';
  @override
  String get endangered_only => 'Solo specie minacciate';
  @override
  String get reportable_only => 'Solo specie da denunciare';
  @override
  String get show_external => 'Mostra antenati esterni';
  @override
  String get my_birds => 'I miei uccelli';
}

// Path: birds.age
class _TranslationsBirdsAgeIt extends TranslationsBirdsAgeDe {
  _TranslationsBirdsAgeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} giorno',
        other: '${Count} giorni',
      );
  @override
  String months({required Object Count}) => '${Count} mesi';
  @override
  String years({required Object Count}) => '${Count} anni';
  @override
  String years_months({required Object Years, required Object Months}) =>
      '${Years} a ${Months} m';
}

// Path: birds.selection
class _TranslationsBirdsSelectionIt extends TranslationsBirdsSelectionDe {
  _TranslationsBirdsSelectionIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String count({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: '1 selezionato',
        other: '${N} selezionati',
      );
  @override
  String get move_to_cage => 'In gabbia';
  @override
  String get pick_cage => 'Scegli gabbia';
  @override
  String get export => 'Esporta';
  @override
  String get delete => 'Elimina';
  @override
  String get clear => 'Annulla selezione';
  @override
  String delete_title({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: 'Eliminare 1 uccello?',
        other: 'Eliminare ${N} uccelli?',
      );
  @override
  String get delete_body =>
      'Gli uccelli finiscono nel cestino con le loro foto e schede sanitarie e lì si possono ripristinare per 30 giorni.';
  @override
  String moved({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: '1 uccello spostato',
        other: '${N} uccelli spostati',
      );
  @override
  String deleted({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one: '1 uccello eliminato',
        other: '${N} uccelli eliminati',
      );
  @override
  String get compare => 'Confronta';
}

// Path: birds.compare
class _TranslationsBirdsCompareIt extends TranslationsBirdsCompareDe {
  _TranslationsBirdsCompareIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object N}) => 'Confronto (${N})';
}

// Path: pedigree.stats
class _TranslationsPedigreeStatsIt extends TranslationsPedigreeStatsDe {
  _TranslationsPedigreeStatsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get generations => 'Generazioni';
  @override
  String get ancestors => 'Ascendenti';
  @override
  String get descendants => 'Discendenti';
  @override
  String get inbreeding => 'Consanguineità';
  @override
  String get no_inbreeding => 'Nessuna consanguineità';
}

// Path: bird.tabs
class _TranslationsBirdTabsIt extends TranslationsBirdTabsDe {
  _TranslationsBirdTabsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get general => 'Generale';
  @override
  String get state_and_life => 'Stato';
  @override
  String get breeding => 'Allevamento';
  @override
  String get purchase_and_sale => 'Finanze';
}

// Path: bird.summary
class _TranslationsBirdSummaryIt extends TranslationsBirdSummaryDe {
  _TranslationsBirdSummaryIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get sex => 'Sesso';
  @override
  String get age => 'Età';
  @override
  String get cage => 'Gabbia';
  @override
  String get offspring => 'Discendenti';
  @override
  String get unknown => '—';
}

// Path: bird.sections
class _TranslationsBirdSectionsIt extends TranslationsBirdSectionsDe {
  _TranslationsBirdSectionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBirdSectionsIdentificationIt identification =
      _TranslationsBirdSectionsIdentificationIt._(_root);
  @override
  late final _TranslationsBirdSectionsKeepingIt keeping =
      _TranslationsBirdSectionsKeepingIt._(_root);
  @override
  late final _TranslationsBirdSectionsStatusIt status =
      _TranslationsBirdSectionsStatusIt._(_root);
  @override
  late final _TranslationsBirdSectionsSaleIt sale =
      _TranslationsBirdSectionsSaleIt._(_root);
  @override
  late final _TranslationsBirdSectionsPurchaseIt purchase =
      _TranslationsBirdSectionsPurchaseIt._(_root);
  @override
  late final _TranslationsBirdSectionsHealthIt health =
      _TranslationsBirdSectionsHealthIt._(_root);
  @override
  late final _TranslationsBirdSectionsLifeIt life =
      _TranslationsBirdSectionsLifeIt._(_root);
  @override
  late final _TranslationsBirdSectionsNotesIt notes =
      _TranslationsBirdSectionsNotesIt._(_root);
  @override
  late final _TranslationsBirdSectionsPhotosIt photos =
      _TranslationsBirdSectionsPhotosIt._(_root);
  @override
  late final _TranslationsBirdSectionsParentIt parent =
      _TranslationsBirdSectionsParentIt._(_root);
  @override
  late final _TranslationsBirdSectionsBreederIt breeder =
      _TranslationsBirdSectionsBreederIt._(_root);
  @override
  late final _TranslationsBirdSectionsChildrenIt children =
      _TranslationsBirdSectionsChildrenIt._(_root);
}

// Path: bird.profile
class _TranslationsBirdProfileIt extends TranslationsBirdProfileDe {
  _TranslationsBirdProfileIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Covate';
  @override
  String in_brood({required Object Day}) => 'In cova · giorno ${Day}';
  @override
  String get deceased => 'Deceduto';
  @override
  String get edit => 'Modifica';
  @override
  late final _TranslationsBirdProfileActionsIt actions =
      _TranslationsBirdProfileActionsIt._(_root);
  @override
  late final _TranslationsBirdProfileCardsIt cards =
      _TranslationsBirdProfileCardsIt._(_root);
  @override
  late final _TranslationsBirdProfileRowsIt rows =
      _TranslationsBirdProfileRowsIt._(_root);
  @override
  String get no_notes => 'Ancora nessuna nota.';
  @override
  String get no_offspring => 'Ancora nessuna prole.';
  @override
  String offspring_show_all({required Object Count}) =>
      'Mostra tutti i ${Count}';
  @override
  String get offspring_show_less => 'Mostra meno';
  @override
  String get no_bookings => 'Nessuna registrazione per questo uccello.';
  @override
  String get timeline_empty => 'Ancora nessun dato per la storia.';
  @override
  late final _TranslationsBirdProfileEventsIt events =
      _TranslationsBirdProfileEventsIt._(_root);
  @override
  String get external => 'Antenato da un passaporto';
  @override
  String external_from({required Object Breeder}) =>
      'Antenato da un passaporto · allevatore ${Breeder}';
}

// Path: bird.create
class _TranslationsBirdCreateIt extends TranslationsBirdCreateDe {
  _TranslationsBirdCreateIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get origin_question => 'Da dove viene l\'uccello?';
  @override
  late final _TranslationsBirdCreateOriginIt origin =
      _TranslationsBirdCreateOriginIt._(_root);
  @override
  String get egg_question => 'Da quale uovo?';
  @override
  String eggs_open({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} senza uccello',
        other: '${Count} senza uccello',
      );
  @override
  String get egg_search => 'Anello dei genitori o gabbia';
  @override
  String get egg_taken =>
      'Genitori, specie, data di schiusa e allevatore vengono presi dalla covata.';
  @override
  String get pick_parents => 'Non c\'è? Scegli tu i genitori';
  @override
  String get pick_egg => 'Scegli comunque da un uovo';
  @override
  String get no_eggs =>
      'Nessun uovo schiuso senza uccello. Scegli tu i genitori.';
  @override
  String get no_match => 'Nessuna covata corrisponde alla ricerca.';
  @override
  String hatched_on({required Object Date}) => 'schiuso il ${Date}';
  @override
  String fledged_on({required Object Date}) => 'involato il ${Date}';
  @override
  String get details => 'Dati dell\'uccello';
}

// Path: bird.owner
class _TranslationsBirdOwnerIt extends TranslationsBirdOwnerDe {
  _TranslationsBirdOwnerIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get belongs_to_other => 'Appartiene a un\'altra persona';
  @override
  String get hidden_hint =>
      'Questo uccello appartiene a un\'altra persona. L\'elenco degli uccelli lo nasconde finché non cambi lì il filtro «Proprietario».';
}

// Path: pair_detail.kpi
class _TranslationsPairDetailKpiIt extends TranslationsPairDetailKpiDe {
  _TranslationsPairDetailKpiIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Covate';
  @override
  String get eggs => 'Uova';
  @override
  String get hatched => 'Schiuse';
  @override
  String get fledged => 'Involate';
}

// Path: brood.kpi
class _TranslationsBroodKpiIt extends TranslationsBroodKpiDe {
  _TranslationsBroodKpiIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get eggs => 'Uova';
  @override
  String get hatched => 'Schiuse';
  @override
  String get fledged => 'Involate';
}

// Path: egg.status
class _TranslationsEggStatusIt extends TranslationsEggStatusDe {
  _TranslationsEggStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Deposto';
  @override
  String get fertilized => 'Fecondo';
  @override
  String get unfertilized => 'Non fecondo';
  @override
  String get hatched => 'Schiuso';
  @override
  String get dead => 'Morto';
  @override
  String get fledged => 'Involato';
  @override
  String get in_stock => 'In allevamento';
  @override
  String get unknown => 'Sconosciuto';
}

// Path: egg.action
class _TranslationsEggActionIt extends TranslationsEggActionDe {
  _TranslationsEggActionIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get set_ringnumber => 'Inserisci nuovo numero anello';
}

// Path: egg.lifecycle
class _TranslationsEggLifecycleIt extends TranslationsEggLifecycleDe {
  _TranslationsEggLifecycleIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Number}) => 'Uovo ${Number}';
  @override
  String get section_cycle => 'Ciclo di vita';
  @override
  String get section_details => 'Dettagli';
  @override
  String get set_date => 'Imposta data';
  @override
  String get confirm_delete => 'Eliminare l\'uovo?';
}

// Path: common.sale_status
class _TranslationsCommonSaleStatusIt extends TranslationsCommonSaleStatusDe {
  _TranslationsCommonSaleStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Stato acquisto/vendita';
  @override
  String get not_for_sale => 'Non in vendita';
  @override
  String get listed => 'Offerto in vendita';
  @override
  String get reserved => 'Prenotato';
  @override
  String get sold => 'Venduto';
  @override
  String get not_for_sale_info => 'Questo uccello al momento non è in vendita.';
  @override
  String get listed_info => 'Questo uccello è in vendita.';
  @override
  String get reserved_info => 'Questo uccello è prenotato.';
  @override
  String get sold_info => 'Questo uccello è stato venduto.';
}

// Path: common.sex
class _TranslationsCommonSexIt extends TranslationsCommonSexDe {
  _TranslationsCommonSexIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sesso';
  @override
  String get male => 'Maschio';
  @override
  String get female => 'Femmina';
  @override
  String get unknown => 'Sconosciuto';
}

// Path: common.sell
class _TranslationsCommonSellIt extends TranslationsCommonSellDe {
  _TranslationsCommonSellIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Anno di vendita';
  @override
  String get bird => 'Vendi uccello';
  @override
  late final _TranslationsCommonSellPriceIt price =
      _TranslationsCommonSellPriceIt._(_root);
}

// Path: common.bought
class _TranslationsCommonBoughtIt extends TranslationsCommonBoughtDe {
  _TranslationsCommonBoughtIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Anno di acquisto';
  @override
  String get from => 'Acquistato da';
  @override
  String get at => 'Acquistato il';
  @override
  String get price => 'Prezzo di acquisto';
}

// Path: common.sorting
class _TranslationsCommonSortingIt extends TranslationsCommonSortingDe {
  _TranslationsCommonSortingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ordinamento';
  @override
  String get updated => 'Ultimo aggiornamento';
  @override
  String get age => 'Età';
  @override
  String get ringnumber => 'Numero anello';
}

// Path: common.sold
class _TranslationsCommonSoldIt extends TranslationsCommonSoldDe {
  _TranslationsCommonSoldIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get to => 'Venduto a';
  @override
  String get at => 'Venduto il';
}

// Path: common.unit
class _TranslationsCommonUnitIt extends TranslationsCommonUnitDe {
  _TranslationsCommonUnitIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get m => 'm';
  @override
  String get cm => 'cm';
}

// Path: common.hint
class _TranslationsCommonHintIt extends TranslationsCommonHintDe {
  _TranslationsCommonHintIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get select => 'Seleziona';
  @override
  String get text => 'Inserisci';
}

// Path: common.search_in
class _TranslationsCommonSearchInIt extends TranslationsCommonSearchInDe {
  _TranslationsCommonSearchInIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Cerca uccelli';
  @override
  String get pairs => 'Cerca coppie';
  @override
  String get contacts => 'Cerca contatti';
  @override
  String get bookings => 'Cerca registrazioni';
  @override
  String get cages => 'Cerca gabbie';
  @override
  String get species => 'Cerca specie';
  @override
  String get colors => 'Cerca colori';
  @override
  String get categories => 'Cerca categorie';
}

// Path: common.picker
class _TranslationsCommonPickerIt extends TranslationsCommonPickerDe {
  _TranslationsCommonPickerIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Ancora nessuna voce';
  @override
  String get no_match => 'Nessun risultato';
  @override
  String create({required Object Name}) => 'Crea «${Name}»';
  @override
  String get name => 'Nome';
  @override
  String get save => 'Crea';
}

// Path: common.filter
class _TranslationsCommonFilterIt extends TranslationsCommonFilterDe {
  _TranslationsCommonFilterIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Filtri';
  @override
  String active({required Object Count}) => 'Filtri, attivi: ${Count}';
  @override
  String remove({required Object Name}) => 'Rimuovi il filtro “${Name}”';
  @override
  String get all => 'Tutti';
  @override
  String get none => 'Nessuno';
  @override
  String get no_options => 'Nessuna voce trovata.';
  @override
  String column({required Object Name, required Object Value}) =>
      'Filtra per ${Name}: ${Value}';
}

// Path: common.legal
class _TranslationsCommonLegalIt extends TranslationsCommonLegalDe {
  _TranslationsCommonLegalIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get imprint => 'Note legali';
  @override
  String get privacy => 'Privacy';
}

// Path: auth.validators
class _TranslationsAuthValidatorsIt extends TranslationsAuthValidatorsDe {
  _TranslationsAuthValidatorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get email => 'Inserisci un indirizzo e-mail valido';
  @override
  String get email_format => 'Inserisci un indirizzo e-mail valido';
  @override
  String get password => 'Inserisci una password';
  @override
  String get password_length => 'La password deve contenere almeno 6 caratteri';
  @override
  String get first_name => 'Inserisci il tuo nome';
  @override
  String get first_name_length => 'Il nome deve contenere almeno 3 caratteri';
  @override
  String get last_name => 'Inserisci il tuo cognome';
}

// Path: csv_import.birds
class _TranslationsCsvImportBirdsIt extends TranslationsCsvImportBirdsDe {
  _TranslationsCsvImportBirdsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uccelli';
  @override
  String get description => 'Importa uccelli con specie,\ncolore e voliera';
  @override
  String get import_title => 'Importa uccelli da CSV';
  @override
  String get import_description =>
      'Scegli un file CSV con i dati dei tuoi uccelli.\nSpecie, colori e voliere vengono creati automaticamente se non esistono ancora. Come separatore nel file CSV è previsto il punto e virgola (;). Il formato data deve essere yyyy-MM-dd, dd.MM.yyyy oppure dd/MM/yyyy.';
  @override
  String import_button({required Object Count}) => 'Importa ${Count} uccelli';
  @override
  String get item_name => 'uccelli';
}

// Path: csv_import.contacts
class _TranslationsCsvImportContactsIt extends TranslationsCsvImportContactsDe {
  _TranslationsCsvImportContactsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contatti';
  @override
  String get description =>
      'Importa dati di contatto\ncome allevatori o acquirenti';
  @override
  String get import_title => 'Importa contatti da CSV';
  @override
  String get import_description =>
      'Scegli un file CSV con i tuoi dati di contatto. Come separatore nel file CSV è previsto il punto e virgola (;).';
  @override
  String import_button({required Object Count}) => 'Importa ${Count} contatti';
  @override
  String get item_name => 'contatti';
}

// Path: csv_import.columns
class _TranslationsCsvImportColumnsIt extends TranslationsCsvImportColumnsDe {
  _TranslationsCsvImportColumnsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Colonne supportate:';
  @override
  String get date_formats => 'Formati data: yyyy-MM-dd, dd.MM.yyyy, dd/MM/yyyy';
  @override
  String get bird_columns =>
      '• ringnumber / ring / ringnummer - Numero anello (obbligatorio)\n• species / art / vogelart - Specie\n• color / farbe / colour - Colore\n• cage / voliere / käfig - Voliera\n• sex / geschlecht - Sesso (male/female/männlich/weiblich)\n• born_at / geboren / geburtsdatum - Data di nascita\n• father / vater - Numero anello del padre\n• mother / mutter - Numero anello della madre\n• notes / notizen / bemerkungen - Note';
  @override
  String get contact_columns =>
      '• firstname / vorname - Nome\n• name / nachname / lastname - Cognome (è richiesto almeno il nome o il cognome)\n• number / nummer / kundennummer - Numero contatto\n• phone / telefon / mobil - Numero di telefono\n• email / e-mail / mail - Indirizzo e-mail\n• address / adresse / strasse - Via\n• city / stadt / ort - Città\n• postalcode / plz / zip - CAP\n• country / land - Paese\n• website / homepage / url - Sito web';
}

// Path: csv_import.preview
class _TranslationsCsvImportPreviewIt extends TranslationsCsvImportPreviewDe {
  _TranslationsCsvImportPreviewIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String valid({required Object Count}) => '${Count} validi';
  @override
  String invalid({required Object Count}) => '${Count} non validi';
}

// Path: csv_import.table
class _TranslationsCsvImportTableIt extends TranslationsCsvImportTableDe {
  _TranslationsCsvImportTableIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get row => '#';
  @override
  String get ring_number => 'Numero anello';
  @override
  String get species => 'Specie';
  @override
  String get color => 'Colore';
  @override
  String get cage => 'Voliera';
  @override
  String get sex => 'Sesso';
  @override
  String get birth_date => 'Nascita';
  @override
  String get death_date => 'Deceduto';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get breeder => 'Allevatore';
  @override
  String get owner => 'Proprietario';
  @override
  String get status => 'Stato';
  @override
  String get number => 'Numero';
  @override
  String get first_name => 'Nome';
  @override
  String get last_name => 'Cognome';
  @override
  String get phone => 'Telefono';
  @override
  String get cell_phone => 'Cellulare';
  @override
  String get email => 'E-mail';
  @override
  String get city => 'Città';
}

// Path: csv_import.status
class _TranslationsCsvImportStatusIt extends TranslationsCsvImportStatusDe {
  _TranslationsCsvImportStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get error => 'Errore';
  @override
  String get missing_ring_number => 'Numero anello mancante';
  @override
  String get missing_name => 'Nome mancante';
  @override
  String get no_ring_number => 'Nessun numero anello';
}

// Path: csv_import.summary
class _TranslationsCsvImportSummaryIt extends TranslationsCsvImportSummaryDe {
  _TranslationsCsvImportSummaryIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get successful => 'Importati con successo';
  @override
  String get failed => 'Non riusciti';
  @override
  String get skipped_duplicates => 'Saltati (duplicati)';
  @override
  String get skipped_invalid => 'Saltati (non validi)';
  @override
  String get species_created => 'Nuove specie create';
  @override
  String get colors_created => 'Nuovi colori creati';
  @override
  String get cages_created => 'Nuove voliere create';
  @override
  String get failed_imports => 'Importazioni non riuscite';
  @override
  String get skipped_entries => 'Voci saltate (duplicati)';
}

// Path: csv_import.errors
class _TranslationsCsvImportErrorsIt extends TranslationsCsvImportErrorsDe {
  _TranslationsCsvImportErrorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get select_csv_file => 'Scegli un file CSV';
  @override
  String get not_csv_file => 'Il file selezionato non è un file CSV.';
  @override
  String get could_not_read_file => 'Impossibile leggere il file';
  @override
  String get error_reading_file => 'Errore durante la lettura del file';
  @override
  String get ring_number_exists => 'Numero anello già esistente';
  @override
  String get could_not_create_bird => 'Impossibile creare l\'uccello';
  @override
  String contact_number_exists({required Object Number}) =>
      'Il numero contatto «${Number}» esiste già';
  @override
  String get could_not_create_contact => 'Impossibile creare il contatto';
}

// Path: menu.sections
class _TranslationsMenuSectionsIt extends TranslationsMenuSectionsDe {
  _TranslationsMenuSectionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get main => 'Sezioni principali';
  @override
  String get insights => 'Analisi';
  @override
  String get data => 'Dati anagrafici';
  @override
  String get settings => 'Impostazioni';
}

// Path: menu.birds
class _TranslationsMenuBirdsIt extends TranslationsMenuBirdsDe {
  _TranslationsMenuBirdsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Uccelli';
  @override
  String get description => 'Gestisci i tuoi uccelli';
}

// Path: menu.contacts
class _TranslationsMenuContactsIt extends TranslationsMenuContactsDe {
  _TranslationsMenuContactsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contatti';
  @override
  String get description => 'Gestisci i tuoi contatti';
}

// Path: menu.breedings
class _TranslationsMenuBreedingsIt extends TranslationsMenuBreedingsDe {
  _TranslationsMenuBreedingsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Allevamenti';
  @override
  String get description => 'Coppie attive e passate';
  @override
  String get short => 'Covate';
}

// Path: menu.resources
class _TranslationsMenuResourcesIt extends TranslationsMenuResourcesDe {
  _TranslationsMenuResourcesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Risorse';
  @override
  String get description => 'Colori, specie, voliere';
}

// Path: menu.finances
class _TranslationsMenuFinancesIt extends TranslationsMenuFinancesDe {
  _TranslationsMenuFinancesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Finanze';
  @override
  String get description => 'Libro cassa';
}

// Path: menu.csv_import
class _TranslationsMenuCsvImportIt extends TranslationsMenuCsvImportDe {
  _TranslationsMenuCsvImportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importazione CSV';
  @override
  String get description => 'Importa dati da CSV';
}

// Path: menu.account
class _TranslationsMenuAccountIt extends TranslationsMenuAccountDe {
  _TranslationsMenuAccountIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Account';
  @override
  String get description => 'Il tuo account';
}

// Path: menu.species
class _TranslationsMenuSpeciesIt extends TranslationsMenuSpeciesDe {
  _TranslationsMenuSpeciesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Specie';
  @override
  String get description => 'Gestisci le specie di uccelli';
}

// Path: menu.cages
class _TranslationsMenuCagesIt extends TranslationsMenuCagesDe {
  _TranslationsMenuCagesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Voliere';
  @override
  String get description => 'Voliere e gabbie';
}

// Path: menu.colors
class _TranslationsMenuColorsIt extends TranslationsMenuColorsDe {
  _TranslationsMenuColorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Colori';
  @override
  String get description => 'Varietà di colore';
}

// Path: menu.finance_categories
class _TranslationsMenuFinanceCategoriesIt
    extends TranslationsMenuFinanceCategoriesDe {
  _TranslationsMenuFinanceCategoriesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Categorie finanziarie';
  @override
  String get description => 'Categorie di entrate e uscite';
}

// Path: menu.home
class _TranslationsMenuHomeIt extends TranslationsMenuHomeDe {
  _TranslationsMenuHomeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oggi';
  @override
  String get description => 'Panoramica di soggetti e covate';
}

// Path: menu.dashboard
class _TranslationsMenuDashboardIt extends TranslationsMenuDashboardDe {
  _TranslationsMenuDashboardIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Analisi';
  @override
  String get description => 'Allevamento, effettivo e finanze negli anni';
}

// Path: menu.more
class _TranslationsMenuMoreIt extends TranslationsMenuMoreDe {
  _TranslationsMenuMoreIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Altro';
  @override
  String get description => 'Contatti, dati di base e impostazioni';
}

// Path: menu.detail_pane
class _TranslationsMenuDetailPaneIt extends TranslationsMenuDetailPaneDe {
  _TranslationsMenuDetailPaneIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nessuna selezione';
  @override
  String get message => 'Seleziona una voce a sinistra per vederne i dettagli.';
}

// Path: menu.passport_import
class _TranslationsMenuPassportImportIt
    extends TranslationsMenuPassportImportDe {
  _TranslationsMenuPassportImportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importa passaporto uccello';
  @override
  String get description => 'Ricevi un uccello da un altro allevatore';
  @override
  String get short => 'Passaporto';
}

// Path: menu.trash
class _TranslationsMenuTrashIt extends TranslationsMenuTrashDe {
  _TranslationsMenuTrashIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cestino';
  @override
  String get description => 'Ripristina gli elementi eliminati per 30 giorni';
}

// Path: menu.rail
class _TranslationsMenuRailIt extends TranslationsMenuRailDe {
  _TranslationsMenuRailIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get extend => 'Espandi navigazione';
  @override
  String get collapse => 'Comprimi navigazione';
}

// Path: dialog.discard_changes
class _TranslationsDialogDiscardChangesIt
    extends TranslationsDialogDiscardChangesDe {
  _TranslationsDialogDiscardChangesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Annullare le modifiche?';
  @override
  String get content => 'Le tue modifiche verranno annullate, sei sicuro?';
}

// Path: dialog.delete_entry
class _TranslationsDialogDeleteEntryIt extends TranslationsDialogDeleteEntryDe {
  _TranslationsDialogDeleteEntryIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get content => 'Vuoi davvero eliminare questa voce?';
}

// Path: export.events
class _TranslationsExportEventsIt extends TranslationsExportEventsDe {
  _TranslationsExportEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String succeeded({required Object FileName}) => '«${FileName}» creato.';
  @override
  String failed({required Object Error}) =>
      'Esportazione non riuscita: ${Error}';
}

// Path: export.format
class _TranslationsExportFormatIt extends TranslationsExportFormatDe {
  _TranslationsExportFormatIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Formato';
  @override
  late final _TranslationsExportFormatCsvIt csv =
      _TranslationsExportFormatCsvIt._(_root);
  @override
  late final _TranslationsExportFormatPdfIt pdf =
      _TranslationsExportFormatPdfIt._(_root);
}

// Path: export.preset
class _TranslationsExportPresetIt extends TranslationsExportPresetDe {
  _TranslationsExportPresetIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ambito';
}

// Path: export.pdf
class _TranslationsExportPdfIt extends TranslationsExportPdfDe {
  _TranslationsExportPdfIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String page({required Object Page, required Object Total}) =>
      'Pagina ${Page} di ${Total}';
}

// Path: export.header
class _TranslationsExportHeaderIt extends TranslationsExportHeaderDe {
  _TranslationsExportHeaderIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Intestazione PDF';
  @override
  String get subtitle => 'Intestazione per i PDF esportati';
  @override
  String get list_empty =>
      'Nessuna intestazione creata. Senza profilo, l\'esportazione usa il nome dell\'elenco e i dati del tuo profilo.';
  @override
  String get add => 'Crea intestazione';
  @override
  String get new_name => 'Nuova intestazione';
  @override
  String get none => 'Senza intestazione';
  @override
  String get default_badge => 'Predefinita';
  @override
  String get set_default => 'Usa come predefinita';
  @override
  String get delete_title => 'Eliminare l\'intestazione?';
  @override
  String delete_content({required Object Name}) =>
      '«${Name}» verrà eliminata definitivamente.';
  @override
  String get deleted => 'Intestazione eliminata.';
  @override
  String get saved => 'Intestazione salvata.';
  @override
  String get name_label => 'Nome del profilo';
  @override
  String get name_hint => 'ad es. associazione o vendita';
  @override
  String get section_layout => 'Disposizione';
  @override
  String get section_logo => 'Logo';
  @override
  String get section_text => 'Testi';
  @override
  String get section_meta => 'Indicazioni';
  @override
  String get section_footer => 'Piè di pagina';
  @override
  late final _TranslationsExportHeaderLayoutIt layout =
      _TranslationsExportHeaderLayoutIt._(_root);
  @override
  late final _TranslationsExportHeaderLogoSizeIt logo_size =
      _TranslationsExportHeaderLogoSizeIt._(_root);
  @override
  String get logo_pick => 'Scegli logo';
  @override
  String get logo_replace => 'Sostituisci logo';
  @override
  String get logo_remove => 'Rimuovi logo';
  @override
  String get title_label => 'Riga del titolo';
  @override
  String get subtitle_label => 'Sottotitolo';
  @override
  String get footer_label => 'Testo del piè di pagina';
  @override
  String get address_show => 'Mostra blocco indirizzo';
  @override
  String get address_override_label => 'Blocco indirizzo personalizzato';
  @override
  String get address_override_hint =>
      'Lascia vuoto per usare l\'indirizzo del tuo profilo';
  @override
  String get address_from_profile => 'Riprendi dal profilo';
  @override
  String get show_date => 'Mostra data';
  @override
  String get show_count => 'Mostra numero';
  @override
  String get show_filter => 'Mostra filtri attivi';
  @override
  String get show_breeder_number => 'Mostra numero allevatore';
  @override
  String get show_divider => 'Mostra linea di separazione';
  @override
  String get show_page_numbers => 'Mostra numeri di pagina';
  @override
  String get placeholders_hint => 'Tocca un segnaposto per inserirlo';
  @override
  String get preview_title => 'Anteprima';
  @override
  String get preview_list => 'Inventario';
  @override
  String get preview_filter => 'Specie: Pappagallino ondulato';
  @override
  String get preview_browser_hint =>
      'L\'anteprima si apre come PDF in una nuova scheda.';
  @override
  String get preview_open => 'Apri anteprima';
  @override
  String get preview_failed => 'Impossibile creare l\'anteprima.';
}

// Path: export.summary
class _TranslationsExportSummaryIt extends TranslationsExportSummaryDe {
  _TranslationsExportSummaryIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Uccelli';
  @override
  String get pairs => 'Coppie';
  @override
  String get hatch_rate => 'Tasso di schiusa';
  @override
  String get income => 'Entrate';
  @override
  String get expense => 'Uscite';
  @override
  String get net => 'Saldo';
}

// Path: export.lists
class _TranslationsExportListsIt extends TranslationsExportListsDe {
  _TranslationsExportListsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Inventario';
  @override
  String get breeding_pairs => 'Coppie riproduttive';
  @override
  String get finances => 'Libro cassa';
}

// Path: export.file_names
class _TranslationsExportFileNamesIt extends TranslationsExportFileNamesDe {
  _TranslationsExportFileNamesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'inventario';
  @override
  String get breeding_pairs => 'coppie_riproduzione';
  @override
  String get finances => 'libro_cassa';
}

// Path: export.presets
class _TranslationsExportPresetsIt extends TranslationsExportPresetsDe {
  _TranslationsExportPresetsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportPresetsBirdsIt birds =
      _TranslationsExportPresetsBirdsIt._(_root);
  @override
  late final _TranslationsExportPresetsBreedingPairsIt breeding_pairs =
      _TranslationsExportPresetsBreedingPairsIt._(_root);
  @override
  late final _TranslationsExportPresetsFinancesIt finances =
      _TranslationsExportPresetsFinancesIt._(_root);
}

// Path: export.columns
class _TranslationsExportColumnsIt extends TranslationsExportColumnsDe {
  _TranslationsExportColumnsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportColumnsBirdIt bird =
      _TranslationsExportColumnsBirdIt._(_root);
  @override
  late final _TranslationsExportColumnsBreedingPairIt breeding_pair =
      _TranslationsExportColumnsBreedingPairIt._(_root);
  @override
  late final _TranslationsExportColumnsFinanceIt finance =
      _TranslationsExportColumnsFinanceIt._(_root);
}

// Path: documents.cage_cards
class _TranslationsDocumentsCageCardsIt
    extends TranslationsDocumentsCageCardsDe {
  _TranslationsDocumentsCageCardsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Schede gabbia';
  @override
  String get file_name => 'schede_gabbia';
  @override
  String get print => 'Stampa schede gabbia';
  @override
  String get print_one => 'Stampa scheda gabbia';
  @override
  String get pair => 'Coppia riproduttiva';
  @override
  String brood_since({required Object Date}) => 'Covata dal ${Date}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} uovo',
        other: '${Count} uova',
      );
  @override
  String places({required Object Occupied, required Object Capacity}) =>
      '${Occupied} di ${Capacity} posti';
  @override
  String get birds => 'Uccelli';
  @override
  String get empty => 'Al momento vuota';
  @override
  String more({required Object Count}) => '+ altri ${Count}';
  @override
  String get notes => 'Note';
}

// Path: documents.types
class _TranslationsDocumentsTypesIt extends TranslationsDocumentsTypesDe {
  _TranslationsDocumentsTypesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDocumentsTypesProfileIt profile =
      _TranslationsDocumentsTypesProfileIt._(_root);
  @override
  late final _TranslationsDocumentsTypesPedigreeIt pedigree =
      _TranslationsDocumentsTypesPedigreeIt._(_root);
  @override
  late final _TranslationsDocumentsTypesSaleReceiptIt sale_receipt =
      _TranslationsDocumentsTypesSaleReceiptIt._(_root);
}

// Path: documents.profile
class _TranslationsDocumentsProfileIt extends TranslationsDocumentsProfileDe {
  _TranslationsDocumentsProfileIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section_general => 'Generale';
  @override
  String get section_lifecycle => 'Date di vita';
  @override
  String get section_origin => 'Origine e allevamento';
  @override
  String get section_commerce => 'Acquisto e vendita';
  @override
  String get section_notes => 'Note';
}

// Path: documents.pedigree
class _TranslationsDocumentsPedigreeIt extends TranslationsDocumentsPedigreeDe {
  _TranslationsDocumentsPedigreeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get statement =>
      'Con la presente si conferma che l\'ascendenza dell\'uccello sopra indicato è riportata correttamente secondo scienza e coscienza.';
  @override
  String get breeder => 'Allevatore';
  @override
  String get breeder_number => 'Numero di allevatore';
  @override
  String get signature => 'Luogo, data, firma dell\'allevatore';
}

// Path: documents.receipt
class _TranslationsDocumentsReceiptIt extends TranslationsDocumentsReceiptDe {
  _TranslationsDocumentsReceiptIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get seller => 'Parte cedente';
  @override
  String get buyer => 'Parte ricevente';
  @override
  String get bird_data => 'Dati dell\'uccello';
  @override
  String get price => 'Prezzo';
  @override
  String get date => 'Data della cessione';
  @override
  String get statement =>
      'L\'uccello sopra descritto viene ceduto alla parte ricevente al prezzo indicato. Al momento della cessione l\'uccello è in buono stato di salute.';
  @override
  String get signature_seller => 'Luogo, data, firma della parte cedente';
  @override
  String get signature_buyer => 'Luogo, data, firma della parte ricevente';
}

// Path: home.tasks
class _TranslationsHomeTasksIt extends TranslationsHomeTasksDe {
  _TranslationsHomeTasksIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Da fare oggi';
}

// Path: home.stats
class _TranslationsHomeStatsIt extends TranslationsHomeStatsDe {
  _TranslationsHomeStatsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Uccelli in allevamento';
  @override
  String get pairs => 'Coppie attive';
  @override
  String get eggs => 'Uova in incubazione';
  @override
  String get month_net => 'Saldo del mese';
  @override
  String for_sale({required Object Count}) => '${Count} in vendita';
}

// Path: home.actions
class _TranslationsHomeActionsIt extends TranslationsHomeActionsDe {
  _TranslationsHomeActionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get add_bird => 'Aggiungi uccello';
  @override
  String get add_booking => 'Aggiungi movimento';
}

// Path: home.hatches
class _TranslationsHomeHatchesIt extends TranslationsHomeHatchesDe {
  _TranslationsHomeHatchesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Schiuse previste';
  @override
  String egg({required Object Number}) => 'Uovo ${Number}';
  @override
  String of_clutch({required Object Count}) => 'di ${Count}';
  @override
  String get today => 'oggi';
  @override
  String in_days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'tra ${Count} giorno',
        other: 'tra ${Count} giorni',
      );
  @override
  String overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} giorno di ritardo',
        other: '${Count} giorni di ritardo',
      );
  @override
  String get calendar => 'Calendario';
  @override
  String get tomorrow => 'domani';
}

// Path: home.broods
class _TranslationsHomeBroodsIt extends TranslationsHomeBroodsDe {
  _TranslationsHomeBroodsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Covate in corso';
  @override
  String day({required Object Day}) => 'Giorno ${Day}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} uovo',
        other: '${Count} uova',
      );
  @override
  String progress({required Object Day, required Object Total}) =>
      'Giorno ${Day} di ${Total}';
  @override
  String hatch_overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Schiusa in ritardo di ${Count} giorno',
        other: 'Schiusa in ritardo di ${Count} giorni',
      );
  @override
  String rearing({required Object Day, required Object Total}) =>
      'Nidiacei · giorno ${Day} di ${Total}';
  @override
  String rearing_day({required Object Day}) => 'Nidiacei · giorno ${Day}';
  @override
  String get finished => 'Tutte le uova concluse: terminare la covata?';
  @override
  String chicks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} pulcino',
        other: '${Count} pulcini',
      );
}

// Path: home.empty
class _TranslationsHomeEmptyIt extends TranslationsHomeEmptyDe {
  _TranslationsHomeEmptyIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nessuna covata in corso';
  @override
  String get body =>
      'Avvia una covata per una coppia: qui vedrai quando nasceranno i pulcini.';
  @override
  String get action => 'Vai agli allevamenti';
}

// Path: home.hero
class _TranslationsHomeHeroIt extends TranslationsHomeHeroDe {
  _TranslationsHomeHeroIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String hatches_week({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} pulcino questa settimana',
        other: '${Count} pulcini questa settimana',
      );
  @override
  String tasks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: '${Count} attività al nido',
        other: '${Count} attività al nido',
      );
}

// Path: calendar.empty
class _TranslationsCalendarEmptyIt extends TranslationsCalendarEmptyDe {
  _TranslationsCalendarEmptyIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nessuna data';
  @override
  String get body =>
      'Quando le uova sono registrate e la specie ha i periodi di incubazione e di involo, qui compaiono le date di schiusa e di involo.';
}

// Path: reminders.kind
class _TranslationsRemindersKindIt extends TranslationsRemindersKindDe {
  _TranslationsRemindersKindIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get candling => 'Speratura';
  @override
  String get hatch => 'Schiusa prevista';
  @override
  String get ringing => 'Inanellamento';
  @override
  String get fledge => 'Involo previsto';
}

// Path: reminders.settings
class _TranslationsRemindersSettingsIt extends TranslationsRemindersSettingsDe {
  _TranslationsRemindersSettingsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Promemoria';
  @override
  String get enabled_title => 'Promemoria di allevamento';
  @override
  String get enabled_subtitle =>
      'Una notifica al mattino quando c\'è qualcosa da fare al nido';
  @override
  String get time => 'Ora';
  @override
  String candling_day({required Object Day}) =>
      'Il ${Day}° giorno dopo la deposizione';
  @override
  String ringing_day({required Object Day}) =>
      'Il ${Day}° giorno dopo la schiusa';
  @override
  String get hatch_hint => 'Secondo il periodo di incubazione della specie';
  @override
  String get fledge_hint => 'Secondo la permanenza nel nido della specie';
  @override
  String get earlier => 'Un giorno prima';
  @override
  String get later => 'Un giorno dopo';
  @override
  String get permission_denied =>
      'Le notifiche sono bloccate per l\'app. Consentile nelle impostazioni di sistema.';
}

// Path: stats.kpi
class _TranslationsStatsKpiIt extends TranslationsStatsKpiDe {
  _TranslationsStatsKpiIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get clutches => 'Covate';
  @override
  String get laid => 'Uova';
  @override
  String get hatched => 'Schiusi';
  @override
  String get fledged => 'Involati';
}

// Path: stats.rate
class _TranslationsStatsRateIt extends TranslationsStatsRateDe {
  _TranslationsStatsRateIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get fertility => 'Fertilità';
  @override
  String get hatch => 'Schiusa';
  @override
  String get rearing => 'Svezzamento';
}

// Path: stats.empty
class _TranslationsStatsEmptyIt extends TranslationsStatsEmptyDe {
  _TranslationsStatsEmptyIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ancora nessuna covata';
  @override
  String get body =>
      'Appena registri covate con uova, qui vedi il successo delle tue coppie.';
}

// Path: dashboard.column
class _TranslationsDashboardColumnIt extends TranslationsDashboardColumnDe {
  _TranslationsDashboardColumnIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Anno';
  @override
  String get bred => 'Allevati';
  @override
  String get bought => 'Acquistati';
  @override
  String get sold => 'Venduti';
  @override
  String get died => 'Morti';
  @override
  String get stock => 'Effettivo';
  @override
  String get income => 'Entrate';
  @override
  String get expense => 'Uscite';
  @override
  String get balance => 'Saldo';
}

// Path: dashboard.empty
class _TranslationsDashboardEmptyIt extends TranslationsDashboardEmptyDe {
  _TranslationsDashboardEmptyIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ancora nulla da analizzare';
  @override
  String get body =>
      'Appena registri uccelli, covate o movimenti, qui vedrai come si sviluppa il tuo allevamento negli anni.';
}

// Path: health.kind
class _TranslationsHealthKindIt extends TranslationsHealthKindDe {
  _TranslationsHealthKindIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get weight => 'Peso';
  @override
  String get medication => 'Farmaco';
  @override
  String get vaccination => 'Vaccinazione';
  @override
  String get illness => 'Malattia';
  @override
  String get care => 'Cura';
}

// Path: health.field
class _TranslationsHealthFieldIt extends TranslationsHealthFieldDe {
  _TranslationsHealthFieldIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Data';
  @override
  String get weight => 'Peso';
  @override
  String get weight_missing => 'Inserisci un peso.';
  @override
  String get name_medication => 'Farmaco';
  @override
  String get name_vaccination => 'Vaccino';
  @override
  String get name_illness => 'Diagnosi';
  @override
  String get name_care => 'Intervento';
  @override
  String get name_missing => 'Compila questo campo.';
  @override
  String get dose => 'Dose';
  @override
  String get dose_hint => 'es. 2 gocce nell\'acqua';
  @override
  String get ends_at => 'Trattamento fino al';
  @override
  String get single_dose => 'Dose singola';
}

// Path: health.card
class _TranslationsHealthCardIt extends TranslationsHealthCardDe {
  _TranslationsHealthCardIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get none =>
      'Ancora nulla di registrato. Tocca + per annotare peso, farmaci, vaccinazioni, malattie o cure.';
  @override
  String get weight => 'Peso';
  @override
  String get vaccination => 'Ultima vaccinazione';
  @override
  String get history => 'Storico';
}

// Path: health.empty
class _TranslationsHealthEmptyIt extends TranslationsHealthEmptyDe {
  _TranslationsHealthEmptyIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ancora nessuna voce';
  @override
  String get body =>
      'Annota peso, farmaci, vaccinazioni, malattie e cure per seguire lo stato del tuo uccello.';
}

// Path: passport.sheet
class _TranslationsPassportSheetIt extends TranslationsPassportSheetDe {
  _TranslationsPassportSheetIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cedi uccello';
  @override
  String get subtitle =>
      'Crea un file passaporto da inviare tramite messaggistica, e-mail o AirDrop.';
  @override
  String get contents => 'Contenuto';
  @override
  String get lifecycle => 'Storia (schiusa, involo, morte)';
  @override
  String get brood => 'Data di deposizione';
  @override
  String get health => 'Dati sanitari';
  @override
  String get images => 'Foto';
  @override
  String get notes => 'Note';
  @override
  String get notes_hint =>
      'Spesso private, quindi disattivate per impostazione predefinita.';
  @override
  String get ancestors => 'Antenati';
  @override
  String get generations => 'Generazioni';
  @override
  String get detail_basic => 'Dati di base';
  @override
  String get detail_full => 'Completo';
  @override
  String get detail_hint =>
      'Dati di base: anello, specie, colore, sesso, anno di schiusa, allevatore.';
  @override
  String get sale => 'Vendita';
  @override
  String get price => 'Prezzo (facoltativo)';
  @override
  String get mark_sold => 'Segna come venduto';
  @override
  String get book_income => 'Registra come entrata';
  @override
  String get category => 'Categoria';
  @override
  String get action => 'Crea passaporto';
  @override
  String get delivery_file => 'Come file';
  @override
  String get delivery_link => 'Tramite link e codice QR';
  @override
  String get link_hint =>
      'L’acquirente ha bisogno di un account gratuito. L’uccello viene segnato come venduto e registrato solo quando accetta.';
  @override
  String get action_link => 'Crea link';
  @override
  String get recipient => 'Destinatario';
  @override
  String get recipient_anyone => 'Chiunque abbia il codice o il codice QR';
  @override
  String get direct_hint =>
      'Il trasferimento appare direttamente nell\'app del destinatario. L\'uccello viene segnato come venduto e registrato solo quando lo accetta.';
  @override
  String get action_direct => 'Invia trasferimento';
}

// Path: passport.export
class _TranslationsPassportExportIt extends TranslationsPassportExportDe {
  _TranslationsPassportExportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get shared => 'Passaporto condiviso';
  @override
  String get failed => 'Impossibile creare il passaporto.';
  @override
  String income_title({required Object Ring}) => 'Vendita ${Ring}';
}

// Path: passport.import
class _TranslationsPassportImportIt extends TranslationsPassportImportDe {
  _TranslationsPassportImportIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importa passaporto uccello';
  @override
  String get intro =>
      'Scegli un file passaporto (.bbpass.zip) ricevuto da un altro allevatore. Prima dell’importazione vedi cosa verrà ripreso.';
  @override
  String get pick => 'Scegli file';
  @override
  String get not_a_passport => 'Questo file non è un passaporto di uccello.';
  @override
  String get newer_format =>
      'Questo passaporto proviene da una versione più recente dell’app. Aggiorna l’app.';
  @override
  String get damaged => 'Il passaporto è danneggiato.';
  @override
  String get failed => 'Importazione non riuscita. Non è stato ripreso nulla.';
  @override
  String get already_imported => 'Questo uccello è già nei tuoi dati.';
  @override
  String get takes_over =>
      'Questo uccello era salvato come antenato e ora entra nel tuo allevamento.';
  @override
  String from({required Object Name}) => 'Da ${Name}';
  @override
  String get contents => 'Contenuto';
  @override
  String ancestors({required Object Count}) => 'Antenati: ${Count}';
  @override
  String images({required Object Count}) => 'Foto: ${Count}';
  @override
  String health({required Object Count}) => 'Voci sanitarie: ${Count}';
  @override
  String known({required Object Count}) =>
      'Già presenti e riutilizzati: ${Count} antenati';
  @override
  String get matches => 'Possibili corrispondenze';
  @override
  String match({required Object Ring}) =>
      '${Ring} è già nei tuoi dati. Collegare?';
  @override
  String new_species({required Object Name}) => 'Nuova specie: ${Name}';
  @override
  String new_color({required Object Name}) => 'Nuovo colore: ${Name}';
  @override
  String get seller => 'Venditore';
  @override
  String get seller_new => 'Crea nuovo contatto';
  @override
  String get seller_none => 'Non salvare';
  @override
  String get price => 'Prezzo';
  @override
  String get book_expense => 'Registra come spesa';
  @override
  String expense_title({required Object Ring}) => 'Acquisto ${Ring}';
  @override
  String get no_category =>
      'Crea prima una categoria di spesa per registrare l’acquisto.';
  @override
  String get confirm => 'Importa';
  @override
  String done({required Object Ring}) => '${Ring} è stato ripreso.';
}

// Path: trash.kinds
class _TranslationsTrashKindsIt extends TranslationsTrashKindsDe {
  _TranslationsTrashKindsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Uccello';
  @override
  String get breeding_pair => 'Coppia';
  @override
  String get brood => 'Covata';
  @override
  String get contact => 'Contatto';
}

// Path: transfer.share
class _TranslationsTransferShareIt extends TranslationsTransferShareDe {
  _TranslationsTransferShareIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Trasferimento pronto';
  @override
  String get code_label => 'Codice di trasferimento';
  @override
  String valid_until({required Object Date}) => 'Valido fino al ${Date}';
  @override
  String get instructions =>
      'L’acquirente apre «Accetta un trasferimento» in Birdbreeder e inserisce il codice.';
  @override
  String get copy => 'Copia codice';
  @override
  String get copied => 'Copiato';
  @override
  String get share => 'Condividi';
  @override
  String share_text({required Object Code}) =>
      'Ti trasferisco un uccello in Birdbreeder. Apri «Accetta un trasferimento» e inserisci questo codice: ${Code}';
  @override
  String share_text_link({required Object Link, required Object Code}) =>
      'Ti trasferisco un uccello in Birdbreeder: ${Link} (codice ${Code})';
  @override
  String get done => 'Fatto';
}

// Path: transfer.list
class _TranslationsTransferListIt extends TranslationsTransferListDe {
  _TranslationsTransferListIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'I miei trasferimenti';
  @override
  String get tab_outgoing => 'Ceduti';
  @override
  String get tab_received => 'Ricevuti';
  @override
  String get empty_outgoing => 'Nessun trasferimento aperto';
  @override
  String get empty_received => 'Ancora nessun trasferimento accettato';
  @override
  String status_open({required Object Date}) => 'Aperto fino al ${Date}';
  @override
  String status_accepted({required Object Date}) => 'Accettato il ${Date}';
  @override
  String get show_code => 'Mostra codice';
  @override
  String get revoke => 'Ritira';
  @override
  String get revoke_title => 'Ritirare il trasferimento?';
  @override
  String get revoke_body => 'Il codice smetterà di funzionare.';
  @override
  String get revoked => 'Trasferimento ritirato';
  @override
  String get import_again => 'Importa';
  @override
  String reconciled({required Object Count}) =>
      'Trasferimenti accettati applicati: ${Count}';
  @override
  String get unknown_bird => 'Uccello';
  @override
  String tab_received_new({required Object Count}) =>
      'Ricevuti (${Count} nuovi)';
  @override
  String to({required Object Name}) => 'a ${Name}';
  @override
  String from({required Object Name}) => 'da ${Name}';
  @override
  String get accept => 'Accetta';
}

// Path: transfer.accept
class _TranslationsTransferAcceptIt extends TranslationsTransferAcceptDe {
  _TranslationsTransferAcceptIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Accetta un trasferimento';
  @override
  String get code => 'Codice di trasferimento';
  @override
  String get code_hint => 'ad es. ABCDE-FGHJK';
  @override
  String get code_invalid => 'Il codice ha 10 caratteri';
  @override
  String get share_profile =>
      'Invia il mio nome e il mio numero di allevatore al venditore';
  @override
  String get action => 'Accetta e importa';
  @override
  String get scan => 'Scansiona codice QR';
  @override
  String get sign_in_hint =>
      'Accedi con il tuo account per accettare il trasferimento. Senza account puoi scaricare l’uccello come file dalla pagina del trasferimento.';
  @override
  String get sign_in => 'Accedi';
}

// Path: transfer.events
class _TranslationsTransferEventsIt extends TranslationsTransferEventsDe {
  _TranslationsTransferEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Trasferimento creato';
  @override
  String get failed => 'Impossibile creare il trasferimento';
  @override
  String get created_direct =>
      'Trasferimento inviato. Appare direttamente nell\'app del destinatario.';
}

// Path: transfer.errors
class _TranslationsTransferErrorsIt extends TranslationsTransferErrorsDe {
  _TranslationsTransferErrorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get rate_limited => 'Troppi tentativi. Riprova più tardi';
  @override
  String get too_many_open =>
      'Hai già 50 trasferimenti aperti. Ritirane prima uno';
  @override
  String get unknown_code => 'Questo codice non esiste';
  @override
  String get own_transfer => 'È il tuo trasferimento';
  @override
  String get not_open =>
      'Questo trasferimento è scaduto, ritirato o già accettato';
  @override
  String get not_signed_in => 'Accedi di nuovo';
  @override
  String get network =>
      'Il server non è raggiungibile. Controlla la connessione a internet';
  @override
  String get unknown => 'Non ha funzionato. Riprova';
  @override
  String get not_linked =>
      'Questo contatto non è collegato a nessun account dell\'app';
}

// Path: transfer.scan
class _TranslationsTransferScanIt extends TranslationsTransferScanDe {
  _TranslationsTransferScanIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Scansiona codice QR';
  @override
  String get hint => 'Inquadra il codice QR del trasferimento.';
  @override
  String get not_a_transfer => 'Questo non è un codice di trasferimento.';
  @override
  String get no_camera =>
      'Nessun accesso alla fotocamera. Consentilo nelle impostazioni o inserisci il codice.';
}

// Path: transfer.link
class _TranslationsTransferLinkIt extends TranslationsTransferLinkDe {
  _TranslationsTransferLinkIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get no_account =>
      'I trasferimenti tramite codice richiedono un account online. Scarica l’uccello come file dalla pagina del trasferimento.';
}

// Path: bestands.errors
class _TranslationsBestandsErrorsIt extends TranslationsBestandsErrorsDe {
  _TranslationsBestandsErrorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get unknown_code => 'Questo codice non esiste.';
  @override
  String get not_open => 'Il codice è già stato usato o è scaduto.';
  @override
  String get own => 'Questo codice è per il tuo allevamento.';
  @override
  String get not_owner => 'Solo il proprietario può farlo.';
  @override
  String get rate_limited => 'Troppi tentativi. Attendi un momento.';
  @override
  String get network => 'Nessuna connessione al server.';
  @override
  String get unknown => 'Non ha funzionato. Riprova.';
}

// Path: demo_data.species
class _TranslationsDemoDataSpeciesIt extends TranslationsDemoDataSpeciesDe {
  _TranslationsDemoDataSpeciesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get canary => 'Canarino';
  @override
  String get zebra_finch => 'Diamante mandarino';
  @override
  String get budgerigar => 'Cocorita';
}

// Path: demo_data.colors
class _TranslationsDemoDataColorsIt extends TranslationsDemoDataColorsDe {
  _TranslationsDemoDataColorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get yellow => 'Giallo';
  @override
  String get intense_red => 'Rosso intenso';
  @override
  String get green => 'Verde';
  @override
  String get grey => 'Grigio';
  @override
  String get white => 'Bianco';
  @override
  String get sky_blue => 'Azzurro';
}

// Path: demo_data.cages
class _TranslationsDemoDataCagesIt extends TranslationsDemoDataCagesDe {
  _TranslationsDemoDataCagesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String breeding_box({required Object Name}) => 'Gabbia da cova ${Name}';
  @override
  String get flight_aviary => 'Voliera di volo';
  @override
  String get young_aviary => 'Voliera dei giovani';
  @override
  String get quarantine => 'Quarantena';
}

// Path: demo_data.rooms
class _TranslationsDemoDataRoomsIt extends TranslationsDemoDataRoomsDe {
  _TranslationsDemoDataRoomsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get breeding_room => 'Stanza di allevamento';
  @override
  String get bird_room => 'Stanza degli uccelli';
  @override
  String get basement => 'Cantina';
}

// Path: demo_data.death
class _TranslationsDemoDataDeathIt extends TranslationsDemoDataDeathDe {
  _TranslationsDemoDataDeathIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get cause => 'Infezione respiratoria';
  @override
  String get note => 'Morto dopo una breve malattia.';
}

// Path: demo_data.categories
class _TranslationsDemoDataCategoriesIt
    extends TranslationsDemoDataCategoriesDe {
  _TranslationsDemoDataCategoriesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get feed => 'Mangime e accessori';
  @override
  String get vet => 'Veterinario';
  @override
  String get purchases => 'Acquisto uccelli';
  @override
  String get sales => 'Vendita uccelli';
}

// Path: demo_data.bookings
class _TranslationsDemoDataBookingsIt extends TranslationsDemoDataBookingsDe {
  _TranslationsDemoDataBookingsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get canary_feed => 'Mangime per canarini 5 kg';
  @override
  String get egg_feed => 'Pastoncino all’uovo e semi germinati';
  @override
  String get nest_material => 'Materiale e cestini da nido';
  @override
  String get checkup => 'Controllo sanitario dell’allevamento';
  @override
  String get budgerigar_hen => 'Cocorita femmina';
  @override
  String get canary_hen_sale => 'Vendita di una canarina';
  @override
  String get zebra_finch_pair => 'Coppia di diamanti mandarini';
  @override
  String get budgerigar_cock => 'Cocorita maschio';
}

// Path: demo_data.health
class _TranslationsDemoDataHealthIt extends TranslationsDemoDataHealthDe {
  _TranslationsDemoDataHealthIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get deworming => 'Sverminazione';
  @override
  String get deworming_dose => '1 goccia sulla nuca';
  @override
  String get pox_vaccination => 'Vaccino contro il vaiolo';
  @override
  String get cold => 'Lieve raffreddore';
  @override
  String get cold_note =>
      'Guarito dopo tre giorni sotto la lampada riscaldante.';
  @override
  String get claws => 'Unghie accorciate';
}

// Path: finances.categories.filters
class _TranslationsFinancesCategoriesFiltersIt
    extends TranslationsFinancesCategoriesFiltersDe {
  _TranslationsFinancesCategoriesFiltersIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Tutte';
  @override
  String get income => 'Entrate';
  @override
  String get expense => 'Uscite';
}

// Path: finances.categories.groups
class _TranslationsFinancesCategoriesGroupsIt
    extends TranslationsFinancesCategoriesGroupsDe {
  _TranslationsFinancesCategoriesGroupsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Entrate';
  @override
  String get expense => 'Uscite';
}

// Path: finances.categories.kind_singular
class _TranslationsFinancesCategoriesKindSingularIt
    extends TranslationsFinancesCategoriesKindSingularDe {
  _TranslationsFinancesCategoriesKindSingularIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Entrata';
  @override
  String get expense => 'Uscita';
}

// Path: finances.categories.pill
class _TranslationsFinancesCategoriesPillIt
    extends TranslationsFinancesCategoriesPillDe {
  _TranslationsFinancesCategoriesPillIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get income => '↑ ENTRATA';
  @override
  String get expense => '↓ USCITA';
}

// Path: finances.categories.detail
class _TranslationsFinancesCategoriesDetailIt
    extends TranslationsFinancesCategoriesDetailDe {
  _TranslationsFinancesCategoriesDetailIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get bookings_label => 'Movimenti';
  @override
  String get six_months => '6 mesi';
  @override
  String get avg_per_month => 'Ø al mese';
  @override
  String get recent_bookings => 'Ultimi movimenti';
  @override
  String get no_bookings => 'Nessun movimento';
  @override
  String get last_six_months_label => 'ultimi 6 mesi';
  @override
  String get course_six_months => 'Andamento · 6 mesi';
}

// Path: finances.categories.months_short
class _TranslationsFinancesCategoriesMonthsShortIt
    extends TranslationsFinancesCategoriesMonthsShortDe {
  _TranslationsFinancesCategoriesMonthsShortIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get dec => 'dic';
  @override
  String get jan => 'gen';
  @override
  String get feb => 'feb';
  @override
  String get mar => 'mar';
  @override
  String get apr => 'apr';
  @override
  String get may => 'mag';
}

// Path: account.online.events
class _TranslationsAccountOnlineEventsIt
    extends TranslationsAccountOnlineEventsDe {
  _TranslationsAccountOnlineEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get signed_in => 'Accesso effettuato';
  @override
  String get signed_out => 'Disconnesso';
  @override
  String get deleted => 'Il tuo account è stato eliminato';
  @override
  String confirmation_sent({required Object Email}) =>
      'Abbiamo inviato un’e-mail di conferma a ${Email}';
  @override
  String get password_reset_sent => 'Abbiamo inviato il codice';
  @override
  String get password_changed => 'La tua nuova password è stata salvata';
}

// Path: account.online.errors
class _TranslationsAccountOnlineErrorsIt
    extends TranslationsAccountOnlineErrorsDe {
  _TranslationsAccountOnlineErrorsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get invalid_credentials => 'Indirizzo e-mail o password errati';
  @override
  String get email_not_confirmed => 'Conferma prima il tuo indirizzo e-mail';
  @override
  String get email_taken => 'Esiste già un account con questo indirizzo e-mail';
  @override
  String get weak_password => 'La password è troppo debole';
  @override
  String get invalid_email => 'L’indirizzo e-mail non è valido';
  @override
  String get rate_limited => 'Troppi tentativi. Riprova più tardi';
  @override
  String get network =>
      'Il server non è raggiungibile. Controlla la connessione a internet';
  @override
  String get not_signed_in => 'Accedi di nuovo';
  @override
  String get unknown => 'Non ha funzionato. Riprova';
  @override
  String get invalid_code => 'Il codice è errato o scaduto';
}

// Path: account.online.sync
class _TranslationsAccountOnlineSyncIt extends TranslationsAccountOnlineSyncDe {
  _TranslationsAccountOnlineSyncIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sincronizzazione';
  @override
  String get not_linked => 'Non ancora attivata su questo dispositivo';
  @override
  String get syncing => 'Sincronizzazione …';
  @override
  String get up_to_date => 'Aggiornato';
  @override
  String synced_at({required Object Time}) => 'Aggiornato · ${Time}';
  @override
  String failed({required Object Time}) =>
      'Server non raggiungibile, nuovo tentativo alle ${Time}';
  @override
  String get sign_in_required => 'Accedi di nuovo';
  @override
  String get sync_now => 'Sincronizza ora';
  @override
  String get turn_on => 'Attiva';
  @override
  String get outdated =>
      'Questa versione dell\'app non è più supportata. Aggiorna l\'app; le tue modifiche restano salvate.';
  @override
  String get outdated_web =>
      'Serve una nuova versione: ricarica la pagina. Le tue modifiche restano salvate.';
  @override
  String get update => 'Aggiorna';
  @override
  String get gone =>
      'La tua collezione non esiste più sul server. I tuoi dati sono rimasti su questo dispositivo; attiva la sincronizzazione per caricarli di nuovo.';
  @override
  String get resync_required =>
      'Questo dispositivo è rimasto offline troppo a lungo. Ricarica la collezione dal server perché torni a sincronizzarsi. Prima viene salvato un backup.';
  @override
  String get reload => 'Ricarica';
}

// Path: account.online.link
class _TranslationsAccountOnlineLinkIt extends TranslationsAccountOnlineLinkDe {
  _TranslationsAccountOnlineLinkIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Attiva sincronizzazione';
  @override
  String upload_body({required Object Birds, required Object Records}) =>
      'Il tuo allevamento con ${Birds} uccelli attivi e ${Records} voci verrà collegato al tuo account e caricato. Poi lo vedrai su tutti i tuoi dispositivi.';
  @override
  String adopt_body({required Object Records}) =>
      'Su questo dispositivo ci sono ${Records} voci, ad esempio da un backup, e il tuo account ha già un allevamento. Unendo, le voci di qui si aggiungono all\'allevamento del tuo account. Prima vedi che cosa cambia.';
  @override
  String get discard_local => 'Scarta i dati di qui';
  @override
  String get discard_title => 'Scartare i dati su questo dispositivo?';
  @override
  String discard_body({required Object Records}) =>
      'Le ${Records} voci su questo dispositivo vengono sostituite dall\'allevamento del tuo account.';
  @override
  String get adopt_body_empty =>
      'Il tuo account ha già un allevamento. Verrà caricato su questo dispositivo.';
  @override
  String get backup_note =>
      'Prima viene creato automaticamente un backup dei dati di questo dispositivo.';
  @override
  String get no_backup_warning =>
      'Nel browser non c\'è backup. I dati di questo browser andranno persi.';
  @override
  String get confirm_upload => 'Carica e attiva';
  @override
  String get confirm_adopt => 'Carica allevamento';
  @override
  String over_limit({required Object Birds, required Object Limit}) =>
      'Il tuo allevamento ha ${Birds} uccelli attivi; il tuo piano ne include ${Limit}. Tutto viene sincronizzato e resta modificabile; per aggiungere nuovi uccelli attivi serve un piano superiore.';
  @override
  String uploading({required Object Sent, required Object Total}) =>
      'Caricamento … ${Sent} di ${Total}';
  @override
  String get adopting => 'Caricamento allevamento …';
  @override
  String get done => 'La sincronizzazione è attiva.';
  @override
  String get done_pending =>
      'La sincronizzazione è attiva. Il resto viene caricato in background appena torna la connessione.';
  @override
  String get failed =>
      'Non ha funzionato. Controlla la connessione internet e riprova.';
  @override
  String get retry => 'Riprova';
  @override
  String get close => 'Fatto';
  @override
  String get merge_offer => 'Unisci …';
  @override
  String merge_differing({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one:
            'Per 1 di esse alcuni dati sono diversi. Resta valida la versione del tuo account.',
        other:
            'Per ${N} di esse alcuni dati sono diversi. Resta valida la versione del tuo account.',
      );
  @override
  String get confirm_merge => 'Unisci';
  @override
  String get merging => 'Unione in corso …';
  @override
  String get back => 'Indietro';
  @override
  String merge_added({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one:
            '1 voce di questo dispositivo viene aggiunta all’allevamento del tuo account.',
        other:
            '${N} voci di questo dispositivo vengono aggiunte all’allevamento del tuo account.',
      );
  @override
  String merge_matched({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        n,
        one:
            '1 voce è già presente, ad esempio un uccello con lo stesso numero di anello o una specie con lo stesso nome.',
        other:
            '${N} voci sono già presenti, ad esempio uccelli con lo stesso numero di anello o specie con lo stesso nome.',
      );
  @override
  String get merge_no_backup =>
      'Nel browser non c’è un backup. I dati diversi su questo dispositivo vanno persi.';
  @override
  String get overwrite_body =>
      'I dati su questo dispositivo sono un\'altra versione del tuo allevamento, ad esempio da un backup. Quale versione deve valere? Le voci che esistono solo nel tuo account restano in entrambi i casi.';
  @override
  String get confirm_overwrite => 'Versione di questo dispositivo';
  @override
  String get keep_account => 'Versione dell\'account';
}

// Path: account.online.plan
class _TranslationsAccountOnlinePlanIt extends TranslationsAccountOnlinePlanDe {
  _TranslationsAccountOnlinePlanIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Plan}) => 'Piano: ${Plan}';
  @override
  String active_of({required Object Count, required Object Max}) =>
      '${Count} di ${Max} uccelli attivi';
  @override
  String active_unlimited({required Object Count}) => '${Count} uccelli attivi';
  @override
  String get limit_reached =>
      'Limite raggiunto: potrai aggiungere nuovi uccelli attivi con un piano superiore o dopo aver venduto o rimosso degli uccelli. Tutto il resto funziona come sempre.';
  @override
  late final _TranslationsAccountOnlinePlanNamesIt names =
      _TranslationsAccountOnlinePlanNamesIt._(_root);
  @override
  String bird_blocked({required Object Limit}) =>
      'Il tuo piano consente ${Limit} uccelli attivi. Vendi o rimuovi uccelli o cambia piano per aggiungerne di nuovi.';
}

// Path: account.online.duplicates
class _TranslationsAccountOnlineDuplicatesIt
    extends TranslationsAccountOnlineDuplicatesDe {
  _TranslationsAccountOnlineDuplicatesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Possibili duplicati';
  @override
  String get none => 'Nessun duplicato trovato.';
  @override
  String get intro =>
      'Queste voci sono state create separatamente su due dispositivi e sembrano uguali. Scegli quella da tenere. Tutti i riferimenti passano a essa, le altre finiscono nel cestino.';
  @override
  String created({required Object Date}) => 'Creata il ${Date}';
  @override
  String get keep => 'Tieni';
  @override
  String get confirm_title => 'Unire?';
  @override
  String confirm_body({required Object Count}) =>
      '${Count} altre voci vengono unite a questa e spostate nel cestino.';
  @override
  String get merge => 'Unisci';
  @override
  String row_title({required Object Count}) => 'Possibili duplicati: ${Count}';
  @override
  String get row_subtitle =>
      'Controlla le voci create due volte prima della sincronizzazione';
  @override
  late final _TranslationsAccountOnlineDuplicatesKindsIt kinds =
      _TranslationsAccountOnlineDuplicatesKindsIt._(_root);
}

// Path: account.online.reset
class _TranslationsAccountOnlineResetIt
    extends TranslationsAccountOnlineResetDe {
  _TranslationsAccountOnlineResetIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Imposta una nuova password';
  @override
  String get intro =>
      'Inserisci l’indirizzo e-mail del tuo account. Ti invieremo un codice per impostare una nuova password.';
  @override
  String get request => 'Richiedi codice';
  @override
  String sent({required Object Email}) =>
      'Se esiste un account per ${Email}, è in arrivo un’e-mail con un codice. Controlla anche la cartella spam.';
  @override
  String get code => 'Codice dall’e-mail';
  @override
  String get code_missing => 'Inserisci il codice dall’e-mail';
  @override
  String get new_password => 'Nuova password';
  @override
  String get submit => 'Salva password';
  @override
  String get resend => 'Richiedi un nuovo codice';
}

// Path: backup.cloud.choose_folder_dialog
class _TranslationsBackupCloudChooseFolderDialogIt
    extends TranslationsBackupCloudChooseFolderDialogDe {
  _TranslationsBackupCloudChooseFolderDialogIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Scegliere una cartella cloud?';
  @override
  String get content =>
      'Per poter salvare i backup automatici, scegli ora una cartella nel tuo cloud (ad es. Google Drive).';
  @override
  String get confirm => 'Scegli cartella';
}

// Path: backup.cloud.sync_after_change_dialog
class _TranslationsBackupCloudSyncAfterChangeDialogIt
    extends TranslationsBackupCloudSyncAfterChangeDialogDe {
  _TranslationsBackupCloudSyncAfterChangeDialogIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sincronizzare ora?';
  @override
  String get content =>
      'La cartella cloud è stata modificata. Vuoi salvare subito lì i tuoi dati attuali?';
  @override
  String get confirm => 'Sincronizza';
}

// Path: backup.cloud.interval
class _TranslationsBackupCloudIntervalIt
    extends TranslationsBackupCloudIntervalDe {
  _TranslationsBackupCloudIntervalIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Intervallo backup automatico';
  @override
  String get sub =>
      'Con quale frequenza salvare automaticamente all\'avvio dell\'app';
  @override
  String get sheet_title => 'Scegli intervallo';
  @override
  String get every_launch => 'A ogni avvio';
  @override
  String get daily => 'Giornaliero';
  @override
  String get weekly => 'Settimanale';
  @override
  String get off => 'Manuale';
}

// Path: backup.cloud.status
class _TranslationsBackupCloudStatusIt extends TranslationsBackupCloudStatusDe {
  _TranslationsBackupCloudStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get synced_today => 'Ultima sincronizzazione: oggi';
  @override
  String synced_days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(
        count,
        one: 'Ultima sincronizzazione: 1 giorno fa',
        other: 'Ultima sincronizzazione: ${Count} giorni fa',
      );
  @override
  String get never => 'Non ancora sincronizzato';
  @override
  String get unavailable_icloud => 'Non connesso a iCloud';
  @override
  String get unavailable_folder =>
      'Nessun accesso alla cartella – scegline un\'altra';
}

// Path: backup.cloud.events
class _TranslationsBackupCloudEventsIt extends TranslationsBackupCloudEventsDe {
  _TranslationsBackupCloudEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String location_chosen({required Object Name}) =>
      'Cartella cloud impostata: ${Name}';
  @override
  String get location_failed => 'Nessuna cartella scelta';
  @override
  String get sync_succeeded => 'Salvato nel cloud';
  @override
  String sync_failed({required Object Error}) =>
      'Sincronizzazione cloud non riuscita: ${Error}';
  @override
  String get unavailable_icloud => 'Non connesso a iCloud';
  @override
  String get unavailable_folder =>
      'Nessun accesso alla cartella cloud. Scegline un\'altra.';
}

// Path: contacts.fields.title
class _TranslationsContactsFieldsTitleIt
    extends TranslationsContactsFieldsTitleDe {
  _TranslationsContactsFieldsTitleIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Titolo';
  @override
  String get none => 'Nessuno';
  @override
  String get mr => 'Sig.';
  @override
  String get ms => 'Sig.ra';
}

// Path: contacts.fields.app_user
class _TranslationsContactsFieldsAppUserIt
    extends TranslationsContactsFieldsAppUserDe {
  _TranslationsContactsFieldsAppUserIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Questo contatto sono io';
  @override
  String get sub_title => 'Contrassegna il contatto come utente dell\'app.';
}

// Path: breeding_pairs.stats.abbr
class _TranslationsBreedingPairsStatsAbbrIt
    extends TranslationsBreedingPairsStatsAbbrDe {
  _TranslationsBreedingPairsStatsAbbrIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'DP';
  @override
  String get fertilized => 'FE';
  @override
  String get hatched => 'SC';
  @override
  String get fledged => 'IN';
}

// Path: breeding_pairs.stats.label
class _TranslationsBreedingPairsStatsLabelIt
    extends TranslationsBreedingPairsStatsLabelDe {
  _TranslationsBreedingPairsStatsLabelIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Uova deposte';
  @override
  String get fertilized => 'Feconde';
  @override
  String get hatched => 'Schiuse';
  @override
  String get fledged => 'Involate';
}

// Path: breeding_pairs.stats.legend
class _TranslationsBreedingPairsStatsLegendIt
    extends TranslationsBreedingPairsStatsLegendDe {
  _TranslationsBreedingPairsStatsLegendIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Legenda';
}

// Path: resources.sort.by
class _TranslationsResourcesSortByIt extends TranslationsResourcesSortByDe {
  _TranslationsResourcesSortByIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nome';
  @override
  String get created => 'Creato';
  @override
  String get capacity => 'Capienza';
  @override
  String get kind => 'Tipo';
  @override
  String get lat_name => 'Nome lat.';
  @override
  String get hex => 'Codice colore';
  @override
  String get stock => 'Allevamento';
}

// Path: bird.sections.identification
class _TranslationsBirdSectionsIdentificationIt
    extends TranslationsBirdSectionsIdentificationDe {
  _TranslationsBirdSectionsIdentificationIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Identificazione';
  @override
  String get sub_title => 'Informazioni per l\'identificazione dell\'uccello';
}

// Path: bird.sections.keeping
class _TranslationsBirdSectionsKeepingIt
    extends TranslationsBirdSectionsKeepingDe {
  _TranslationsBirdSectionsKeepingIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sistemazione';
  @override
  String get sub_title => 'Informazioni sulla sistemazione dell\'uccello';
}

// Path: bird.sections.status
class _TranslationsBirdSectionsStatusIt
    extends TranslationsBirdSectionsStatusDe {
  _TranslationsBirdSectionsStatusIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Stato';
  @override
  String get sub_title => 'Informazioni sullo stato dell\'uccello';
}

// Path: bird.sections.sale
class _TranslationsBirdSectionsSaleIt extends TranslationsBirdSectionsSaleDe {
  _TranslationsBirdSectionsSaleIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vendita';
  @override
  String get sub_title => 'Informazioni sulla vendita dell\'uccello';
}

// Path: bird.sections.purchase
class _TranslationsBirdSectionsPurchaseIt
    extends TranslationsBirdSectionsPurchaseDe {
  _TranslationsBirdSectionsPurchaseIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Acquisto';
  @override
  String get sub_title => 'Informazioni sull\'acquisto dell\'uccello';
}

// Path: bird.sections.health
class _TranslationsBirdSectionsHealthIt
    extends TranslationsBirdSectionsHealthDe {
  _TranslationsBirdSectionsHealthIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Salute';
  @override
  String get sub_title => 'Informazioni sulla salute dell\'uccello';
}

// Path: bird.sections.life
class _TranslationsBirdSectionsLifeIt extends TranslationsBirdSectionsLifeDe {
  _TranslationsBirdSectionsLifeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fase di vita';
  @override
  String get sub_title => 'Informazioni sulla fase di vita dell\'uccello';
  @override
  String get unknown_lifecycle_title => 'Dati del ciclo di vita sconosciuti?';
  @override
  String get unknown_lifecycle_sub_title =>
      'Attiva questa opzione se i dati del ciclo di vita non sono noti.';
  @override
  String get unknown_lifecycle_description =>
      'Se è presente una data di nascita, l\'uccello viene considerato adulto. Se è presente una data di morte, l\'uccello viene considerato deceduto.';
}

// Path: bird.sections.notes
class _TranslationsBirdSectionsNotesIt extends TranslationsBirdSectionsNotesDe {
  _TranslationsBirdSectionsNotesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Note';
  @override
  String get sub_title => 'Informazioni sulle note dell\'uccello';
}

// Path: bird.sections.photos
class _TranslationsBirdSectionsPhotosIt
    extends TranslationsBirdSectionsPhotosDe {
  _TranslationsBirdSectionsPhotosIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Foto';
  @override
  String get sub_title => 'Gestisci le foto di questo uccello';
  @override
  String get add_camera => 'Fotocamera';
  @override
  String get add_gallery => 'Galleria';
  @override
  String get save_first => 'Salva prima l\'uccello per aggiungere delle foto.';
  @override
  String get empty => 'Ancora nessuna foto';
  @override
  String get delete_title => 'Eliminare la foto?';
  @override
  String get delete_confirm => 'Elimina';
  @override
  String get manage => 'Gestisci foto';
  @override
  String get capture => 'Scatta foto';
  @override
  String get capture_sub => 'o scegli dalla galleria · più foto possibili';
  @override
  String get section_label => 'Foto di questo uccello';
  @override
  String get add_tile => 'Aggiungi';
  @override
  String get cover_badge => 'Copertina';
  @override
  String get set_cover => 'Imposta come foto di copertina';
  @override
  String get remove => 'Rimuovi';
  @override
  String get source_camera => 'Fotocamera';
  @override
  String get source_gallery => 'Galleria';
  @override
  String get hint =>
      'Tocca una foto per vederla in grande. Tieni premuta una foto e trascinala in un\'altra posizione – la prima foto è quella di copertina e compare negli elenchi e nella pagina di dettaglio dell\'uccello.';
  @override
  String get done => 'Fatto';
  @override
  String count_preview_one({required Object Count}) => '${Count} foto';
  @override
  String count_preview_other({required Object Count}) => '${Count} foto';
  @override
  String get loading => 'Caricamento della foto';
  @override
  String get local_only =>
      'Solo su questo dispositivo: il tuo piano sincronizza meno foto per uccello';
}

// Path: bird.sections.parent
class _TranslationsBirdSectionsParentIt
    extends TranslationsBirdSectionsParentDe {
  _TranslationsBirdSectionsParentIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Genitori';
  @override
  String get sub_title => 'Informazioni sui genitori dell\'uccello';
  @override
  String get full_pedigree => 'Vedi il pedigree completo';
}

// Path: bird.sections.breeder
class _TranslationsBirdSectionsBreederIt
    extends TranslationsBirdSectionsBreederDe {
  _TranslationsBirdSectionsBreederIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Allevatore';
  @override
  String get sub_title => 'Informazioni sull\'allevatore dell\'uccello';
}

// Path: bird.sections.children
class _TranslationsBirdSectionsChildrenIt
    extends TranslationsBirdSectionsChildrenDe {
  _TranslationsBirdSectionsChildrenIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Discendenti';
  @override
  String get sub_title => 'Informazioni sui discendenti dell\'uccello';
}

// Path: bird.profile.actions
class _TranslationsBirdProfileActionsIt
    extends TranslationsBirdProfileActionsDe {
  _TranslationsBirdProfileActionsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get move => 'Sposta';
  @override
  String get photos => 'Foto';
  @override
  String get pedigree => 'Pedigree';
  @override
  String get sell => 'Vendi';
  @override
  String get documents => 'Documenti';
}

// Path: bird.profile.cards
class _TranslationsBirdProfileCardsIt extends TranslationsBirdProfileCardsDe {
  _TranslationsBirdProfileCardsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get profile => 'Scheda';
  @override
  String get lineage => 'Discendenza';
  @override
  String get breeding => 'Allevamento';
  @override
  String get life => 'Dati di vita';
  @override
  String get trade => 'Commercio';
  @override
  String get notes => 'Note';
  @override
  String get timeline => 'Storia';
}

// Path: bird.profile.rows
class _TranslationsBirdProfileRowsIt extends TranslationsBirdProfileRowsDe {
  _TranslationsBirdProfileRowsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get ring => 'Numero anello';
  @override
  String get species => 'Specie';
  @override
  String get color => 'Colore';
  @override
  String get sex => 'Sesso';
  @override
  String get owner => 'Proprietario';
  @override
  String get cage => 'Gabbia';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get grandparents => 'Nonni';
  @override
  String grandparents_known({required Object Known}) => '${Known} su 4 noti';
  @override
  String get breeder => 'Allevatore';
  @override
  String get partner => 'Partner attuale';
  @override
  String get offspring => 'Prole';
  @override
  String get hatched => 'Schiuso';
  @override
  String get fledged => 'Involato';
  @override
  String get died => 'Deceduto';
  @override
  String get status => 'Stato';
  @override
  String get price => 'Prezzo';
  @override
  String get bought => 'Acquistato';
  @override
  String get sold => 'Venduto';
  @override
  String get bookings => 'Registrazioni';
}

// Path: bird.profile.events
class _TranslationsBirdProfileEventsIt extends TranslationsBirdProfileEventsDe {
  _TranslationsBirdProfileEventsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Uovo deposto';
  @override
  String get hatched => 'Schiuso';
  @override
  String get fledged => 'Involato';
  @override
  String get bought => 'Acquistato';
  @override
  String bought_from({required Object Name}) => 'Acquistato da ${Name}';
  @override
  String get listed => 'Messo in vendita';
  @override
  String get sold => 'Venduto';
  @override
  String sold_to({required Object Name}) => 'Venduto a ${Name}';
  @override
  String get brood => 'Covata iniziata';
  @override
  String brood_with({required Object Partner}) =>
      'Covata con ${Partner} iniziata';
  @override
  String get died => 'Deceduto';
}

// Path: bird.create.origin
class _TranslationsBirdCreateOriginIt extends TranslationsBirdCreateOriginDe {
  _TranslationsBirdCreateOriginIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get own => 'Allevato';
  @override
  String get bought => 'Acquistato';
  @override
  String get other => 'Altro';
}

// Path: common.sell.price
class _TranslationsCommonSellPriceIt extends TranslationsCommonSellPriceDe {
  _TranslationsCommonSellPriceIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get kFinal => 'Prezzo di vendita effettivo';
  @override
  String get asking => 'Prezzo di vendita desiderato';
}

// Path: export.format.csv
class _TranslationsExportFormatCsvIt extends TranslationsExportFormatCsvDe {
  _TranslationsExportFormatCsvIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'CSV';
  @override
  String get description => 'Per Excel e fogli di calcolo';
}

// Path: export.format.pdf
class _TranslationsExportFormatPdfIt extends TranslationsExportFormatPdfDe {
  _TranslationsExportFormatPdfIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'PDF';
  @override
  String get description => 'Per stampare e condividere';
}

// Path: export.header.layout
class _TranslationsExportHeaderLayoutIt
    extends TranslationsExportHeaderLayoutDe {
  _TranslationsExportHeaderLayoutIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get logo_left => 'Logo a sinistra';
  @override
  String get centered => 'Centrato';
  @override
  String get address_left_logo_right => 'Indirizzo a sinistra, logo a destra';
}

// Path: export.header.logo_size
class _TranslationsExportHeaderLogoSizeIt
    extends TranslationsExportHeaderLogoSizeDe {
  _TranslationsExportHeaderLogoSizeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Dimensione';
  @override
  String get small => 'Piccolo';
  @override
  String get medium => 'Medio';
  @override
  String get large => 'Grande';
}

// Path: export.presets.birds
class _TranslationsExportPresetsBirdsIt
    extends TranslationsExportPresetsBirdsDe {
  _TranslationsExportPresetsBirdsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Panoramica';
  @override
  String get sale => 'Lista di vendita';
  @override
  String get full => 'Completo';
}

// Path: export.presets.breeding_pairs
class _TranslationsExportPresetsBreedingPairsIt
    extends TranslationsExportPresetsBreedingPairsDe {
  _TranslationsExportPresetsBreedingPairsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Panoramica';
  @override
  String get full => 'Completo';
}

// Path: export.presets.finances
class _TranslationsExportPresetsFinancesIt
    extends TranslationsExportPresetsFinancesDe {
  _TranslationsExportPresetsFinancesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get bookings => 'Movimenti';
  @override
  String get full => 'Completo';
}

// Path: export.columns.bird
class _TranslationsExportColumnsBirdIt extends TranslationsExportColumnsBirdDe {
  _TranslationsExportColumnsBirdIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get ring_number => 'Numero anello';
  @override
  String get species => 'Specie';
  @override
  String get color => 'Colore';
  @override
  String get cage => 'Voliera';
  @override
  String get sex => 'Sesso';
  @override
  String get laid_at => 'Deposto il';
  @override
  String get hatched_at => 'Schiuso il';
  @override
  String get fledged_at => 'Involato il';
  @override
  String get born_at => 'Nato il';
  @override
  String get died_at => 'Morto il';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get breeder => 'Allevatore';
  @override
  String get breeder_number => 'Numero allevatore';
  @override
  String get owner => 'Proprietario';
  @override
  String get owner_number => 'Numero proprietario';
  @override
  String get bought_at => 'Acquistato il';
  @override
  String get bought_price => 'Prezzo di acquisto';
  @override
  String get bought_from => 'Acquistato da';
  @override
  String get sale_status => 'Stato di vendita';
  @override
  String get asking_price => 'Prezzo richiesto';
  @override
  String get final_price => 'Prezzo finale';
  @override
  String get sold_at => 'Venduto il';
  @override
  String get sold_to => 'Venduto a';
  @override
  String get notes => 'Note';
}

// Path: export.columns.breeding_pair
class _TranslationsExportColumnsBreedingPairIt
    extends TranslationsExportColumnsBreedingPairDe {
  _TranslationsExportColumnsBreedingPairIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get father_ring => 'Padre (anello)';
  @override
  String get father_species => 'Padre (specie)';
  @override
  String get mother_ring => 'Madre (anello)';
  @override
  String get mother_species => 'Madre (specie)';
  @override
  String get cage => 'Voliera';
  @override
  String get status => 'Stato';
  @override
  String get start => 'Inizio';
  @override
  String get end => 'Fine';
  @override
  String get broods => 'Covate';
  @override
  String get laid => 'Deposte';
  @override
  String get fertilized => 'Feconde';
  @override
  String get hatched => 'Schiuse';
  @override
  String get fledged => 'Involate';
  @override
  String get notes => 'Note';
}

// Path: export.columns.finance
class _TranslationsExportColumnsFinanceIt
    extends TranslationsExportColumnsFinanceDe {
  _TranslationsExportColumnsFinanceIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Data';
  @override
  String get title => 'Titolo';
  @override
  String get category => 'Categoria';
  @override
  String get kind => 'Tipo';
  @override
  String get amount => 'Importo';
  @override
  String get bird => 'Uccello';
  @override
  String get notes => 'Note';
}

// Path: documents.types.profile
class _TranslationsDocumentsTypesProfileIt
    extends TranslationsDocumentsTypesProfileDe {
  _TranslationsDocumentsTypesProfileIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Scheda';
  @override
  String get description => 'Tutti i dati anagrafici su una pagina';
  @override
  String get file_name => 'scheda';
}

// Path: documents.types.pedigree
class _TranslationsDocumentsTypesPedigreeIt
    extends TranslationsDocumentsTypesPedigreeDe {
  _TranslationsDocumentsTypesPedigreeIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Certificato di ascendenza';
  @override
  String get description => 'Albero genealogico su tre generazioni';
  @override
  String get file_name => 'certificato_ascendenza';
}

// Path: documents.types.sale_receipt
class _TranslationsDocumentsTypesSaleReceiptIt
    extends TranslationsDocumentsTypesSaleReceiptDe {
  _TranslationsDocumentsTypesSaleReceiptIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Ricevuta di cessione';
  @override
  String get description => 'Ricevuta per vendita o cessione';
  @override
  String get file_name => 'ricevuta_cessione';
}

// Path: account.online.plan.names
class _TranslationsAccountOnlinePlanNamesIt
    extends TranslationsAccountOnlinePlanNamesDe {
  _TranslationsAccountOnlinePlanNamesIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get free => 'Gratis';
  @override
  String get s => 'Piano S';
  @override
  String get m => 'Piano M';
  @override
  String get l => 'Piano L';
  @override
  String get internal => 'Interno';
}

// Path: account.online.duplicates.kinds
class _TranslationsAccountOnlineDuplicatesKindsIt
    extends TranslationsAccountOnlineDuplicatesKindsDe {
  _TranslationsAccountOnlineDuplicatesKindsIt._(TranslationsIt root)
      : this._root = root,
        super.internal(root);

  final TranslationsIt _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Uccello';
  @override
  String get contact => 'Contatto';
  @override
  String get species => 'Specie';
  @override
  String get color => 'Colore';
}
