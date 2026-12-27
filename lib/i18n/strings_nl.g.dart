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
class TranslationsNl extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsNl(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.nl,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <nl>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsNl _root = this; // ignore: unused_field

  @override
  TranslationsNl $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsNl(meta: meta ?? this.$meta);

  // Translations
  @override
  late final _TranslationsAppNl app = _TranslationsAppNl._(_root);
  @override
  late final _TranslationsOnboardingNl onboarding =
      _TranslationsOnboardingNl._(_root);
  @override
  late final _TranslationsFinancesNl finances =
      _TranslationsFinancesNl._(_root);
  @override
  late final _TranslationsAccountNl account = _TranslationsAccountNl._(_root);
  @override
  late final _TranslationsBackupNl backup = _TranslationsBackupNl._(_root);
  @override
  late final _TranslationsBreedingsNl breedings =
      _TranslationsBreedingsNl._(_root);
  @override
  late final _TranslationsColorsNl colors = _TranslationsColorsNl._(_root);
  @override
  late final _TranslationsCagesNl cages = _TranslationsCagesNl._(_root);
  @override
  late final _TranslationsSpeciesNl species = _TranslationsSpeciesNl._(_root);
  @override
  late final _TranslationsContactsNl contacts =
      _TranslationsContactsNl._(_root);
  @override
  late final _TranslationsBreedingPlannerNl breeding_planner =
      _TranslationsBreedingPlannerNl._(_root);
  @override
  late final _TranslationsBreedingPairsNl breeding_pairs =
      _TranslationsBreedingPairsNl._(_root);
  @override
  late final _TranslationsResourcesNl resources =
      _TranslationsResourcesNl._(_root);
  @override
  late final _TranslationsBirdsNl birds = _TranslationsBirdsNl._(_root);
  @override
  late final _TranslationsPedigreeNl pedigree =
      _TranslationsPedigreeNl._(_root);
  @override
  late final _TranslationsInbreedingNl inbreeding =
      _TranslationsInbreedingNl._(_root);
  @override
  late final _TranslationsBirdNl bird = _TranslationsBirdNl._(_root);
  @override
  late final _TranslationsPairDetailNl pair_detail =
      _TranslationsPairDetailNl._(_root);
  @override
  late final _TranslationsBroodNl brood = _TranslationsBroodNl._(_root);
  @override
  late final _TranslationsEggNl egg = _TranslationsEggNl._(_root);
  @override
  late final _TranslationsCommonNl common = _TranslationsCommonNl._(_root);
  @override
  late final _TranslationsAuthNl auth = _TranslationsAuthNl._(_root);
  @override
  late final _TranslationsCsvImportNl csv_import =
      _TranslationsCsvImportNl._(_root);
  @override
  late final _TranslationsMenuNl menu = _TranslationsMenuNl._(_root);
  @override
  late final _TranslationsErrorNl error = _TranslationsErrorNl._(_root);
  @override
  late final _TranslationsDialogNl dialog = _TranslationsDialogNl._(_root);
  @override
  late final _TranslationsPopUpMenuNl pop_up_menu =
      _TranslationsPopUpMenuNl._(_root);
  @override
  late final _TranslationsExportNl export = _TranslationsExportNl._(_root);
  @override
  late final _TranslationsDocumentsNl documents =
      _TranslationsDocumentsNl._(_root);
  @override
  late final _TranslationsSnackbarsNl snackbars =
      _TranslationsSnackbarsNl._(_root);
  @override
  late final _TranslationsHomeNl home = _TranslationsHomeNl._(_root);
  @override
  late final _TranslationsCalendarNl calendar =
      _TranslationsCalendarNl._(_root);
  @override
  late final _TranslationsRemindersNl reminders =
      _TranslationsRemindersNl._(_root);
  @override
  late final _TranslationsStatsNl stats = _TranslationsStatsNl._(_root);
  @override
  late final _TranslationsDashboardNl dashboard =
      _TranslationsDashboardNl._(_root);
  @override
  late final _TranslationsHealthNl health = _TranslationsHealthNl._(_root);
  @override
  late final _TranslationsPassportNl passport =
      _TranslationsPassportNl._(_root);
  @override
  late final _TranslationsTrashNl trash = _TranslationsTrashNl._(_root);
  @override
  late final _TranslationsTransferNl transfer =
      _TranslationsTransferNl._(_root);
  @override
  late final _TranslationsWebUpdateNl web_update =
      _TranslationsWebUpdateNl._(_root);
  @override
  late final _TranslationsWebTabsNl web_tabs = _TranslationsWebTabsNl._(_root);
  @override
  late final _TranslationsBestandsNl bestands =
      _TranslationsBestandsNl._(_root);
  @override
  late final _TranslationsGateNl gate = _TranslationsGateNl._(_root);
  @override
  late final _TranslationsForeignBirdsNl foreign_birds =
      _TranslationsForeignBirdsNl._(_root);
  @override
  late final _TranslationsDemoDataNl demo_data =
      _TranslationsDemoDataNl._(_root);
}

// Path: app
class _TranslationsAppNl extends TranslationsAppDe {
  _TranslationsAppNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Birdbreeder';
}

// Path: onboarding
class _TranslationsOnboardingNl extends TranslationsOnboardingDe {
  _TranslationsOnboardingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Profiel instellen';
  @override
  String get subtitle =>
      'Maak je eigen profiel aan. Het wordt gebruikt als app-gebruiker, bijvoorbeeld om je eigen vogels te markeren.';
  @override
  String get first_name => 'Voornaam';
  @override
  String get last_name => 'Achternaam';
  @override
  String get last_name_required => 'Voer een achternaam in.';
  @override
  String get breeder_number => 'Kwekernummer';
  @override
  String get breeder_number_required => 'Voer een kwekernummer in.';
  @override
  String get save => 'Profiel opslaan';
  @override
  String get or => 'of';
  @override
  String get restore_backup => 'Back-up terugzetten';
}

// Path: finances
class _TranslationsFinancesNl extends TranslationsFinancesDe {
  _TranslationsFinancesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Financiën';
  @override
  String get overview => 'Overzicht';
  @override
  late final _TranslationsFinancesCategoriesNl categories =
      _TranslationsFinancesCategoriesNl._(_root);
  @override
  String get delete => 'Boeking verwijderen?';
  @override
  late final _TranslationsFinancesAddNl add =
      _TranslationsFinancesAddNl._(_root);
  @override
  late final _TranslationsFinancesKindNl kind =
      _TranslationsFinancesKindNl._(_root);
  @override
  late final _TranslationsFinancesSummaryNl summary =
      _TranslationsFinancesSummaryNl._(_root);
  @override
  late final _TranslationsFinancesViewNl view =
      _TranslationsFinancesViewNl._(_root);
  @override
  late final _TranslationsFinancesScopeNl scope =
      _TranslationsFinancesScopeNl._(_root);
  @override
  late final _TranslationsFinancesFilterNl filter =
      _TranslationsFinancesFilterNl._(_root);
  @override
  late final _TranslationsFinancesSortingNl sorting =
      _TranslationsFinancesSortingNl._(_root);
  @override
  late final _TranslationsFinancesPriceBookingNl price_booking =
      _TranslationsFinancesPriceBookingNl._(_root);
}

// Path: account
class _TranslationsAccountNl extends TranslationsAccountDe {
  _TranslationsAccountNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Account';
  @override
  String get logout => 'Uitloggen';
  @override
  String get switch_to_local => 'Naar lokale modus wisselen';
  @override
  late final _TranslationsAccountSwitchToLocalDialogNl switch_to_local_dialog =
      _TranslationsAccountSwitchToLocalDialogNl._(_root);
  @override
  late final _TranslationsAccountLocalModeNl local_mode =
      _TranslationsAccountLocalModeNl._(_root);
  @override
  late final _TranslationsAccountAppearanceNl appearance =
      _TranslationsAccountAppearanceNl._(_root);
  @override
  late final _TranslationsAccountLanguageNl language =
      _TranslationsAccountLanguageNl._(_root);
  @override
  late final _TranslationsAccountCurrencyNl currency =
      _TranslationsAccountCurrencyNl._(_root);
  @override
  late final _TranslationsAccountProfileNl profile =
      _TranslationsAccountProfileNl._(_root);
  @override
  late final _TranslationsAccountUserNl user =
      _TranslationsAccountUserNl._(_root);
  @override
  late final _TranslationsAccountEventsNl events =
      _TranslationsAccountEventsNl._(_root);
  @override
  late final _TranslationsAccountDemoNl demo =
      _TranslationsAccountDemoNl._(_root);
  @override
  late final _TranslationsAccountOnlineNl online =
      _TranslationsAccountOnlineNl._(_root);
  @override
  late final _TranslationsAccountBrowserDataNl browser_data =
      _TranslationsAccountBrowserDataNl._(_root);
  @override
  late final _TranslationsAccountPriceBookingNl price_booking =
      _TranslationsAccountPriceBookingNl._(_root);
  @override
  late final _TranslationsAccountInstallNl install =
      _TranslationsAccountInstallNl._(_root);
}

// Path: backup
class _TranslationsBackupNl extends TranslationsBackupDe {
  _TranslationsBackupNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Back-up';
  @override
  String get page_title => 'Back-ups';
  @override
  String get empty => 'Nog geen back-ups aanwezig.';
  @override
  String get loading => 'Bezig met laden…';
  @override
  String get no_backup_yet => 'Nog geen back-up';
  @override
  String last_backup({required Object Date}) => 'Laatste back-up: ${Date}';
  @override
  late final _TranslationsBackupExternalNl external =
      _TranslationsBackupExternalNl._(_root);
  @override
  late final _TranslationsBackupActionsNl actions =
      _TranslationsBackupActionsNl._(_root);
  @override
  String get manual_section => 'Handmatige back-up';
  @override
  String get last_backup_label => 'Laatste back-up';
  @override
  String get no_backup_size => 'Nog geen back-up';
  @override
  String get create_hint =>
      'Opent het deelvenster – kies Drive, Bestanden, e-mail of iets anders. Foto\'s zijn inbegrepen.';
  @override
  String get restore_hint =>
      'Bijv. na het wisselen van apparaat – zet een oudere stand terug.';
  @override
  late final _TranslationsBackupRestoreSheetNl restore_sheet =
      _TranslationsBackupRestoreSheetNl._(_root);
  @override
  late final _TranslationsBackupMenuNl menu =
      _TranslationsBackupMenuNl._(_root);
  @override
  late final _TranslationsBackupDeleteDialogNl delete_dialog =
      _TranslationsBackupDeleteDialogNl._(_root);
  @override
  late final _TranslationsBackupRestoreDialogNl restore_dialog =
      _TranslationsBackupRestoreDialogNl._(_root);
  @override
  late final _TranslationsBackupReminderNl reminder =
      _TranslationsBackupReminderNl._(_root);
  @override
  late final _TranslationsBackupEventsNl events =
      _TranslationsBackupEventsNl._(_root);
  @override
  late final _TranslationsBackupCloudNl cloud =
      _TranslationsBackupCloudNl._(_root);
  @override
  late final _TranslationsBackupBrowserNl browser =
      _TranslationsBackupBrowserNl._(_root);
}

// Path: breedings
class _TranslationsBreedingsNl extends TranslationsBreedingsDe {
  _TranslationsBreedingsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweek';
}

// Path: colors
class _TranslationsColorsNl extends TranslationsColorsDe {
  _TranslationsColorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kleuren';
  @override
  String get add => 'Kleur toevoegen';
  @override
  String get edit => 'Kleur bewerken';
  @override
  String get select => 'Kleur kiezen';
  @override
  String get pick => 'Kleur kiezen';
  @override
  String get delete => 'Kleur verwijderen?';
  @override
  String get color => 'Kleur';
  @override
  String get list_title => 'Kleurslagen';
  @override
  String get value_label => 'Kleurwaarde';
  @override
  String get genetics_section => 'Genetica (optioneel)';
  @override
  String get inheritance_label => 'Vererving';
  @override
  String get inheritance_hint => 'bijv. autosomaal dominant';
  @override
  String get birds_with_color => 'Vogels met deze kleur';
  @override
  String get no_birds_with_color => 'Geen vogels met deze kleur';
  @override
  String get empty => 'Geen kleuren';
  @override
  String get detail_title => 'Kleur';
  @override
  late final _TranslationsColorsStatsNl stats =
      _TranslationsColorsStatsNl._(_root);
  @override
  String get add_new => 'Nieuwe kleur';
}

// Path: cages
class _TranslationsCagesNl extends TranslationsCagesDe {
  _TranslationsCagesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Volières';
  @override
  String get add => 'Volière toevoegen';
  @override
  String get edit => 'Volière bewerken';
  @override
  String get select => 'Volière kiezen';
  @override
  String get delete => 'Volière verwijderen?';
  @override
  String get name => 'Naam van de volière';
  @override
  String get description => 'Omschrijving';
  @override
  String get height => 'Hoogte';
  @override
  String get width => 'Breedte';
  @override
  String get depth => 'Diepte';
  @override
  String get list_title => 'Kooien';
  @override
  String get detail_title => 'Volière';
  @override
  late final _TranslationsCagesSectionNl section =
      _TranslationsCagesSectionNl._(_root);
  @override
  late final _TranslationsCagesFieldNl field =
      _TranslationsCagesFieldNl._(_root);
  @override
  late final _TranslationsCagesUnitsNl units =
      _TranslationsCagesUnitsNl._(_root);
  @override
  String get occupancy => 'Bezetting';
  @override
  String get occupied_label => 'Bezet';
  @override
  String get free_label => 'Vrij';
  @override
  String get birds_count_label => 'Vogels';
  @override
  String capacity_hint({required Object Occupied}) =>
      'Momenteel bezet: ${Occupied}. Verlagen onder ${Occupied} is niet mogelijk.';
  @override
  String get capacity_missing_hint =>
      'Capaciteit niet ingesteld — voer een waarde in';
  @override
  String get empty_badge => 'LEEG';
  @override
  String places_occupied(
          {required Object Occupied, required Object Capacity}) =>
      '${Occupied}/${Capacity} plaatsen bezet';
  @override
  String get empty_filter => 'Geen kooien voor dit filter';
  @override
  late final _TranslationsCagesFiltersNl filters =
      _TranslationsCagesFiltersNl._(_root);
  @override
  late final _TranslationsCagesTypesNl types =
      _TranslationsCagesTypesNl._(_root);
  @override
  String brood_day({required Object Day}) => 'Broed · dag ${Day}';
  @override
  String get add_new => 'Nieuwe volière';
  @override
  String get no_location => 'Geen locatie';
}

// Path: species
class _TranslationsSpeciesNl extends TranslationsSpeciesDe {
  _TranslationsSpeciesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Soorten';
  @override
  String get add => 'Soort toevoegen';
  @override
  String get edit => 'Soort bewerken';
  @override
  String get select => 'Soort kiezen';
  @override
  String get delete => 'Soort verwijderen?';
  @override
  String get name => 'Naam van de soort';
  @override
  String get latin_name => 'Latijnse naam';
  @override
  String get detail_title => 'Soort';
  @override
  late final _TranslationsSpeciesSectionNl section =
      _TranslationsSpeciesSectionNl._(_root);
  @override
  String get incubation => 'Broedduur';
  @override
  String get fledge => 'Uitvliegen';
  @override
  String get days_short => 'd';
  @override
  String lifecycle_total({required Object Days}) => '${Days}d totaal';
  @override
  String get lifecycle_hint =>
      'Wordt automatisch gebruikt voor voorspellingen van uitkomen en uitvliegen.';
  @override
  String lifecycle_label_total({required Object Total}) =>
      '${Total} DAGEN TOTAAL';
  @override
  String get chick_until_fledge => 'Jong tot uitvliegen';
  @override
  String hatch_label({required Object Day}) => 'Uitkomen · D${Day}';
  @override
  String fledge_label({required Object Day}) => 'Uitvliegen · D${Day}';
  @override
  String get latin_hint_example => 'bijv. Melopsittacus undulatus';
  @override
  String get latin_hint => 'Latijnse soortnaam voor exacte identificatie.';
  @override
  String get endangered => 'Bedreigde soort';
  @override
  String get endangered_hint =>
      'Markeert soorten die beschermd zijn of als bedreigd gelden.';
  @override
  String get endangered_not => 'Geen bedreigde soort';
  @override
  String get reportable => 'Meldingsplichtig';
  @override
  String get reportable_hint =>
      'Het houden van deze soort moet bij de autoriteiten worden gemeld.';
  @override
  String get reportable_not => 'Niet meldingsplichtig';
  @override
  String get suggestions => 'Suggesties';
  @override
  String get incubation_found => 'Broedduur overgenomen';
  @override
  String get incubation_missing =>
      'Geen broedduur gevonden – voer deze zelf in.';
  @override
  String get scientific_name => 'Wetenschappelijke naam';
  @override
  String get empty => 'Geen soorten';
  @override
  String get birds_in_stock => 'Vogels in bestand';
  @override
  String get no_birds => 'Geen vogels';
  @override
  late final _TranslationsSpeciesStatsNl stats =
      _TranslationsSpeciesStatsNl._(_root);
  @override
  String stock_summary({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} vogel in bestand',
        other: '${Count} vogels in bestand',
      );
  @override
  String get already_added => 'Al toegevoegd';
  @override
  String get duplicate_warning => 'Er bestaat al een soort met deze naam.';
  @override
  String get image_remove => 'Afbeelding verwijderen';
  @override
  String get add_new => 'Nieuwe soort';
}

// Path: contacts
class _TranslationsContactsNl extends TranslationsContactsDe {
  _TranslationsContactsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Count}) => 'Contacten (${Count})';
  @override
  String get edit => 'Contact bewerken';
  @override
  String get create => 'Contact aanmaken';
  @override
  String get deleted => 'Contact verwijderd';
  @override
  String get saved => 'Contact opgeslagen';
  @override
  late final _TranslationsContactsFieldsNl fields =
      _TranslationsContactsFieldsNl._(_root);
  @override
  String get empty_list_information =>
      'Er zijn nog geen contacten. Je kunt contacten toevoegen of importeren uit een CSV-bestand.';
  @override
  String get import_button_text => 'Contacten importeren';
  @override
  String get add_contact_button_text => 'Contact toevoegen';
  @override
  String get delete => 'Contact verwijderen?';
  @override
  String get add => 'Contact toevoegen?';
  @override
  String get select => 'Contact kiezen';
  @override
  late final _TranslationsContactsSectionsNl sections =
      _TranslationsContactsSectionsNl._(_root);
  @override
  late final _TranslationsContactsActionButtonNl action_button =
      _TranslationsContactsActionButtonNl._(_root);
  @override
  late final _TranslationsContactsOverviewNl overview =
      _TranslationsContactsOverviewNl._(_root);
  @override
  late final _TranslationsContactsCardNl card =
      _TranslationsContactsCardNl._(_root);
  @override
  late final _TranslationsContactsDetailNl detail =
      _TranslationsContactsDetailNl._(_root);
  @override
  late final _TranslationsContactsAccountNl account =
      _TranslationsContactsAccountNl._(_root);
  @override
  String get add_new => 'Nieuw contact';
  @override
  late final _TranslationsContactsPhotoNl photo =
      _TranslationsContactsPhotoNl._(_root);
}

// Path: breeding_planner
class _TranslationsBreedingPlannerNl extends TranslationsBreedingPlannerDe {
  _TranslationsBreedingPlannerNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweekplanning';
  @override
  String get open => 'Kweekplanning';
  @override
  String get males => 'Mannen';
  @override
  String get females => 'Poppen';
  @override
  String get planned_pairs => 'Geplande koppels';
  @override
  String get hint =>
      'Sleep een man en een pop naar een koppel of tik ze aan. De inteeltcoëfficiënt staat er meteen bij, ook bij elke vogel voor het gekozen koppel.';
  @override
  String get new_pair => 'Nieuw koppel';
  @override
  String pair_number({required Object Number}) => 'Koppel ${Number}';
  @override
  String get drop_male => 'Sleep of tik een man';
  @override
  String get drop_female => 'Sleep of tik een pop';
  @override
  String get clear => 'Verwijderen';
  @override
  String get discard => 'Weggooien';
  @override
  String get create => 'Koppel aanmaken';
  @override
  String get created => 'Koppel aangemaakt';
  @override
  String get mixed_species => 'Man en pop zijn van verschillende soorten.';
  @override
  String get in_pair => 'gekoppeld';
  @override
  String get planned => 'gepland';
  @override
  String get all_species => 'Alle soorten';
  @override
  String get no_candidates => 'Geen passende vogels in de stam';
  @override
  String inbreeding({required Object Value}) => 'Inteelt ${Value}';
}

// Path: breeding_pairs
class _TranslationsBreedingPairsNl extends TranslationsBreedingPairsDe {
  _TranslationsBreedingPairsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweekkoppel';
  @override
  String get add => 'Kweekkoppel toevoegen';
  @override
  String get edit => 'Kweekkoppel bewerken';
  @override
  String get delete => 'Kweekkoppel verwijderen?';
  @override
  late final _TranslationsBreedingPairsStatusNl status =
      _TranslationsBreedingPairsStatusNl._(_root);
  @override
  String get start_date => 'Startdatum';
  @override
  String get end_date => 'Einddatum';
  @override
  String get notes => 'Notities';
  @override
  late final _TranslationsBreedingPairsYearFilterNl year_filter =
      _TranslationsBreedingPairsYearFilterNl._(_root);
  @override
  late final _TranslationsBreedingPairsFilterNl filter =
      _TranslationsBreedingPairsFilterNl._(_root);
  @override
  String get pair_one => 'Koppel';
  @override
  String get pair_other => 'Koppels';
  @override
  String cages_count({required Object Count}) => '${Count} kooien';
  @override
  String active_broods_one({required Object Count}) =>
      '${Count} actief broedsel';
  @override
  String active_broods_other({required Object Count}) =>
      '${Count} actieve broedsels';
  @override
  String broods_total_one({required Object Count}) => '${Count} broedsel';
  @override
  String broods_total_other({required Object Count}) => '${Count} broedsels';
  @override
  late final _TranslationsBreedingPairsBroodStatusNl brood_status =
      _TranslationsBreedingPairsBroodStatusNl._(_root);
  @override
  String get finished_tag => 'BEËINDIGD';
  @override
  String get no_cage => 'Zonder kooi';
  @override
  String since({required Object Date}) => 'sinds ${Date}';
  @override
  String until({required Object Date}) => 'tot ${Date}';
  @override
  String empty_for_year({required Object Year}) =>
      'Geen kweekkoppels in ${Year}.';
  @override
  String get empty => 'Geen kweekkoppels.';
  @override
  String get search_hint => 'Ring, kooi zoeken …';
  @override
  late final _TranslationsBreedingPairsSortByNl sort_by =
      _TranslationsBreedingPairsSortByNl._(_root);
  @override
  late final _TranslationsBreedingPairsStatsNl stats =
      _TranslationsBreedingPairsStatsNl._(_root);
  @override
  String get empty_message =>
      'Een kweekkoppel verbindt man en pop. Daaronder leg je broedsels en eieren vast.';
  @override
  String get empty_filtered_message => 'Geen kweekkoppel past bij het filter.';
}

// Path: resources
class _TranslationsResourcesNl extends TranslationsResourcesDe {
  _TranslationsResourcesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bronnen';
  @override
  String usage_count({required num count, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        zero: 'Bij geen enkele vogel gebruikt',
        one: 'Gebruikt bij één vogel',
        other: 'Gebruikt bij ${N} vogels',
      );
  @override
  late final _TranslationsResourcesSectionNl section =
      _TranslationsResourcesSectionNl._(_root);
  @override
  late final _TranslationsResourcesActionsNl actions =
      _TranslationsResourcesActionsNl._(_root);
  @override
  late final _TranslationsResourcesColorPickerNl color_picker =
      _TranslationsResourcesColorPickerNl._(_root);
  @override
  late final _TranslationsResourcesFieldNl field =
      _TranslationsResourcesFieldNl._(_root);
  @override
  late final _TranslationsResourcesDeleteNl delete =
      _TranslationsResourcesDeleteNl._(_root);
  @override
  late final _TranslationsResourcesSortNl sort =
      _TranslationsResourcesSortNl._(_root);
}

// Path: birds
class _TranslationsBirdsNl extends TranslationsBirdsDe {
  _TranslationsBirdsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogels';
  @override
  late final _TranslationsBirdsOverviewNl overview =
      _TranslationsBirdsOverviewNl._(_root);
  @override
  late final _TranslationsBirdsTableNl table =
      _TranslationsBirdsTableNl._(_root);
  @override
  late final _TranslationsBirdsFilterNl filter =
      _TranslationsBirdsFilterNl._(_root);
  @override
  late final _TranslationsBirdsAgeNl age = _TranslationsBirdsAgeNl._(_root);
  @override
  late final _TranslationsBirdsSelectionNl selection =
      _TranslationsBirdsSelectionNl._(_root);
  @override
  late final _TranslationsBirdsCompareNl compare =
      _TranslationsBirdsCompareNl._(_root);
}

// Path: pedigree
class _TranslationsPedigreeNl extends TranslationsPedigreeDe {
  _TranslationsPedigreeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Stamboom';
  @override
  String get subtitle => 'Afstammingskaart';
  @override
  String get col_bird => 'Vogel';
  @override
  String get col_parents => 'Ouders';
  @override
  String get col_grandparents => 'Grootouders';
  @override
  String get col_greatgrandparents => 'Overgrootouders';
  @override
  String get col_ancestors => 'Voorouders';
  @override
  String get section_ancestors => 'Voorouders';
  @override
  String get section_descendants => 'Nakomelingen';
  @override
  String get no_descendants => 'Geen nakomelingen vastgelegd';
  @override
  String get unknown => 'Onbekend';
  @override
  String get assign_parent => 'Ouder toewijzen';
  @override
  String get add_father => 'Vader toevoegen';
  @override
  String get add_mother => 'Moeder toevoegen';
  @override
  String get common_ancestor => 'Gemeenschappelijke voorouder (inteelt)';
  @override
  String get sold => 'Verkocht';
  @override
  String get not_own => 'Niet in bezit';
  @override
  String get deceased => 'Overleden';
  @override
  String get share => 'Delen';
  @override
  String share_filename({required Object Ring}) => 'stamboom_${Ring}';
  @override
  String get depth => 'Diepte';
  @override
  String get depth_all => 'Alle';
  @override
  String get inbreeding_explainer =>
      'Deze vogels zijn zowel via de vaderlijke als via de moederlijke lijn verwant.';
  @override
  String get via_father => 'via vader';
  @override
  String get via_mother => 'via moeder';
  @override
  late final _TranslationsPedigreeStatsNl stats =
      _TranslationsPedigreeStatsNl._(_root);
  @override
  String get swipe_hint => 'Veeg voor meer overzicht';
  @override
  String get external => 'Externe voorouder';
  @override
  String external_from({required Object Breeder}) =>
      'Externe voorouder · fokker ${Breeder}';
  @override
  String get zoom_in => 'Inzoomen';
  @override
  String get zoom_out => 'Uitzoomen';
  @override
  String get fit => 'Passend maken';
  @override
  String get center_here => 'Hier centreren';
  @override
  String get open_profile => 'Profiel openen';
  @override
  String get details => 'Details';
  @override
  String get trail => 'Bekeken vogels';
}

// Path: inbreeding
class _TranslationsInbreedingNl extends TranslationsInbreedingDe {
  _TranslationsInbreedingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get coefficient => 'Inteeltcoëfficiënt';
  @override
  String get coefficient_short => 'F';
  @override
  String get severity_none => 'Geen inteelt';
  @override
  String get severity_low => 'Laag';
  @override
  String get severity_elevated => 'Verhoogd';
  @override
  String get severity_high => 'Hoog';
  @override
  String get common_ancestors_one => '1 gemeenschappelijke voorouder';
  @override
  String common_ancestors_other({required Object Count}) =>
      '${Count} gemeenschappelijke voorouders';
  @override
  String get path_contribution => 'Bijdrage';
  @override
  String banner_label({required Object Percent}) =>
      'Inteeltcoëfficiënt: ${Percent}';
  @override
  String get pair_warning_title => 'Inteeltwaarschuwing';
  @override
  String pair_warning_body(
          {required Object Percent, required Object Severity}) =>
      'Het koppelen van deze vogels geeft een inteeltcoëfficiënt van ${Percent} (${Severity}). Toch aanmaken?';
  @override
  String get proceed_anyway => 'Toch aanmaken';
  @override
  String picker_hint({required Object Partner}) =>
      'Gemarkeerd: inteelt van de jongen met ${Partner}';
}

// Path: bird
class _TranslationsBirdNl extends TranslationsBirdDe {
  _TranslationsBirdNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogel';
  @override
  String get edit => 'Vogel bewerken';
  @override
  String get deleted => 'Vogel verwijderd';
  @override
  String get saved => 'Vogel opgeslagen';
  @override
  String get delete => 'Vogel verwijderen?';
  @override
  String get duplicate => 'Vogel dupliceren';
  @override
  String get add => 'Vogel toevoegen';
  @override
  String get select_color_label => 'Kleur kiezen';
  @override
  String get select_species_label => 'Soort kiezen';
  @override
  String get select_cage_label => 'Volière kiezen';
  @override
  String get select_owner_label => 'Eigenaar kiezen';
  @override
  String get select_sold_to_label => 'Koper kiezen';
  @override
  String get select_bought_from_label => 'Verkoper kiezen';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Aangemaakt op ${DateTimeDate} om ${Time}';
  @override
  late final _TranslationsBirdTabsNl tabs = _TranslationsBirdTabsNl._(_root);
  @override
  late final _TranslationsBirdSummaryNl summary =
      _TranslationsBirdSummaryNl._(_root);
  @override
  late final _TranslationsBirdSectionsNl sections =
      _TranslationsBirdSectionsNl._(_root);
  @override
  String get more_after_save =>
      'Foto\'s, ouders, conditie en verkoop vul je aan na het aanmaken.';
  @override
  late final _TranslationsBirdProfileNl profile =
      _TranslationsBirdProfileNl._(_root);
  @override
  late final _TranslationsBirdCreateNl create =
      _TranslationsBirdCreateNl._(_root);
  @override
  late final _TranslationsBirdOwnerNl owner = _TranslationsBirdOwnerNl._(_root);
}

// Path: pair_detail
class _TranslationsPairDetailNl extends TranslationsPairDetailDe {
  _TranslationsPairDetailNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get father_label => 'VADER';
  @override
  String get mother_label => 'MOEDER';
  @override
  String get current_brood => 'Huidig broedsel';
  @override
  String get history => 'Verloop';
  @override
  String history_count_one({required Object Count}) => '${Count} broedsel';
  @override
  String history_count_other({required Object Count}) => '${Count} broedsels';
  @override
  String get brood_short => 'BROEDSEL';
  @override
  String day({required Object Day}) => 'Dag ${Day}';
  @override
  String start_label({required Object Date}) => 'Start: ${Date}';
  @override
  String get no_current_brood => 'Geen actief broedsel';
  @override
  late final _TranslationsPairDetailKpiNl kpi =
      _TranslationsPairDetailKpiNl._(_root);
  @override
  String get new_brood => 'Nieuw broedsel';
  @override
  String since({required Object Date}) => 'sinds ${Date}';
  @override
  String get empty_hint =>
      'Voeg het eerste broedsel toe zodra het koppel de eerste eieren legt.';
}

// Path: brood
class _TranslationsBroodNl extends TranslationsBroodDe {
  _TranslationsBroodNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Legsel';
  @override
  String get overview => 'Broedoverzicht';
  @override
  String get latest => 'Laatste broedsel';
  @override
  String get add => 'Legsel toevoegen';
  @override
  String get delete => 'Legsel verwijderen?';
  @override
  String get edit => 'Legsel bewerken';
  @override
  String get empty => 'Nog geen legsel toegevoegd';
  @override
  String since({required Object Date}) => 'Sinds ${Date}';
  @override
  String eggs_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        zero: 'Geen eieren',
        one: '1 ei',
        other: '${Count} eieren',
      );
  @override
  late final _TranslationsBroodKpiNl kpi = _TranslationsBroodKpiNl._(_root);
  @override
  String hatched_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        zero: 'Geen uitgekomen',
        one: '1 uitgekomen',
        other: '${Count} uitgekomen',
      );
  @override
  String fledged_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        zero: 'Geen uitgevlogen',
        one: '1 uitgevlogen',
        other: '${Count} uitgevlogen',
      );
  @override
  String get notes => 'Notities (optioneel)';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Aangemaakt op ${DateTimeDate} om ${Time}';
}

// Path: egg
class _TranslationsEggNl extends TranslationsEggDe {
  _TranslationsEggNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ei';
  @override
  String get add => 'Ei toevoegen';
  @override
  late final _TranslationsEggStatusNl status =
      _TranslationsEggStatusNl._(_root);
  @override
  late final _TranslationsEggActionNl action =
      _TranslationsEggActionNl._(_root);
  @override
  String get pick_laid_date => 'Legdatum kiezen';
  @override
  String get pick_fledged_date => 'Datum uitvliegen kiezen';
  @override
  String get pick_hatched_date => 'Datum uitkomen kiezen';
  @override
  String get pick_fertilized_date => 'Datum bevruchting kiezen';
  @override
  String get pick_unfertilized_date => 'Datum onbevrucht kiezen';
  @override
  String get pick_died_date => 'Sterfdatum kiezen';
  @override
  String get in_stock => 'In bestand';
  @override
  late final _TranslationsEggLifecycleNl lifecycle =
      _TranslationsEggLifecycleNl._(_root);
}

// Path: common
class _TranslationsCommonNl extends TranslationsCommonDe {
  _TranslationsCommonNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsCommonSaleStatusNl sale_status =
      _TranslationsCommonSaleStatusNl._(_root);
  @override
  String get all_label => 'Alle';
  @override
  String get more_label => 'Meer';
  @override
  String get less_label => 'Minder';
  @override
  String get search => 'Zoeken';
  @override
  String get search_hint => 'Zoeken ...';
  @override
  String countbird({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        zero: 'Geen vogels',
        one: '1 vogel',
        other: '${Count} vogels',
      );
  @override
  String get optional => 'Optioneel';
  @override
  String get apply => 'Toepassen';
  @override
  String get reset => 'Herstellen';
  @override
  String get add => 'Toevoegen';
  @override
  String get close => 'Sluiten';
  @override
  String get cancel => 'Annuleren';
  @override
  String get ok => 'Ok';
  @override
  late final _TranslationsCommonSexNl sex = _TranslationsCommonSexNl._(_root);
  @override
  late final _TranslationsCommonSellNl sell =
      _TranslationsCommonSellNl._(_root);
  @override
  late final _TranslationsCommonBoughtNl bought =
      _TranslationsCommonBoughtNl._(_root);
  @override
  String eggs_short({required num n}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: 'Ei',
        other: 'Eieren',
      );
  @override
  String get laid_short => 'gel.';
  @override
  String get fertilzed_short => 'bevr.';
  @override
  String get hatched_short => 'uitgek.';
  @override
  String get fledged_short => 'uitgev.';
  @override
  String get died_short => 'gest.';
  @override
  late final _TranslationsCommonSortingNl sorting =
      _TranslationsCommonSortingNl._(_root);
  @override
  String get something_went_wrong => 'Oeps, er is iets misgegaan.';
  @override
  String get save => 'Opslaan';
  @override
  String get general => 'Algemeen';
  @override
  String get ringnumber => 'Ringnummer';
  @override
  String get notes => 'Notities';
  @override
  String get clutches => 'Legsels';
  @override
  String get laid => 'Gelegd';
  @override
  String get fertilzed => 'Bevrucht';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
  @override
  String get origin => 'Herkomst';
  @override
  String get species => 'Soort';
  @override
  String get color => 'Kleur';
  @override
  String get cage => 'Volière';
  @override
  String get owner => 'Eigenaar';
  @override
  late final _TranslationsCommonSoldNl sold =
      _TranslationsCommonSoldNl._(_root);
  @override
  String get gender => 'Geslacht';
  @override
  String get died_at => 'Sterfdatum';
  @override
  String get born_at => 'Geboortedatum';
  @override
  String get father => 'Vader';
  @override
  String get mother => 'Moeder';
  @override
  String get partner => 'Partner';
  @override
  String get is_for_sale => 'Te koop';
  @override
  String get yes => 'Ja';
  @override
  String get no => 'Nee';
  @override
  late final _TranslationsCommonUnitNl unit =
      _TranslationsCommonUnitNl._(_root);
  @override
  String get email => 'E-mail';
  @override
  String get password => 'Wachtwoord';
  @override
  late final _TranslationsCommonHintNl hint =
      _TranslationsCommonHintNl._(_root);
  @override
  String get required => 'Dit veld moet ingevuld worden';
  @override
  late final _TranslationsCommonSearchInNl search_in =
      _TranslationsCommonSearchInNl._(_root);
  @override
  late final _TranslationsCommonPickerNl picker =
      _TranslationsCommonPickerNl._(_root);
  @override
  late final _TranslationsCommonFilterNl filter =
      _TranslationsCommonFilterNl._(_root);
  @override
  String get device => 'Apparaat';
  @override
  late final _TranslationsCommonLegalNl legal =
      _TranslationsCommonLegalNl._(_root);
}

// Path: auth
class _TranslationsAuthNl extends TranslationsAuthDe {
  _TranslationsAuthNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in => 'Inloggen';
  @override
  String get sign_up => 'Registreren';
  @override
  String get confirm_password => 'Wachtwoord bevestigen';
  @override
  String get passwords_do_not_match => 'Wachtwoorden komen niet overeen';
  @override
  String get create_account => 'Account aanmaken';
  @override
  String get first_name => 'Voornaam';
  @override
  String get last_name => 'Achternaam';
  @override
  String get sign_in_text =>
      'Log in om verder te gaan. Als je nog geen account hebt, kun je er een aanmaken. Ga daarvoor naar het tabblad "Account aanmaken".';
  @override
  String get sign_up_text =>
      'Maak een account aan om verder te gaan. Als je al een account hebt, kun je gewoon inloggen. Ga daarvoor naar het tabblad "Inloggen".';
  @override
  late final _TranslationsAuthValidatorsNl validators =
      _TranslationsAuthValidatorsNl._(_root);
}

// Path: csv_import
class _TranslationsCsvImportNl extends TranslationsCsvImportDe {
  _TranslationsCsvImportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'CSV-import';
  @override
  String get select_type => 'Kies wat je wilt importeren:';
  @override
  String get back => 'Terug';
  @override
  String get select_file => 'CSV-bestand kiezen';
  @override
  String get cancel => 'Annuleren';
  @override
  String get new_import => 'Nieuwe import';
  @override
  String get retry => 'Opnieuw proberen';
  @override
  String reading({required Object FileName}) =>
      '"${FileName}" wordt gelezen...';
  @override
  String importing({required Object ItemName}) =>
      '${ItemName} worden geïmporteerd...';
  @override
  String progress({required Object Current, required Object Total}) =>
      '${Current} van ${Total}';
  @override
  String get completed => 'Import voltooid';
  @override
  late final _TranslationsCsvImportBirdsNl birds =
      _TranslationsCsvImportBirdsNl._(_root);
  @override
  late final _TranslationsCsvImportContactsNl contacts =
      _TranslationsCsvImportContactsNl._(_root);
  @override
  late final _TranslationsCsvImportColumnsNl columns =
      _TranslationsCsvImportColumnsNl._(_root);
  @override
  late final _TranslationsCsvImportPreviewNl preview =
      _TranslationsCsvImportPreviewNl._(_root);
  @override
  late final _TranslationsCsvImportTableNl table =
      _TranslationsCsvImportTableNl._(_root);
  @override
  late final _TranslationsCsvImportStatusNl status =
      _TranslationsCsvImportStatusNl._(_root);
  @override
  late final _TranslationsCsvImportSummaryNl summary =
      _TranslationsCsvImportSummaryNl._(_root);
  @override
  late final _TranslationsCsvImportErrorsNl errors =
      _TranslationsCsvImportErrorsNl._(_root);
}

// Path: menu
class _TranslationsMenuNl extends TranslationsMenuDe {
  _TranslationsMenuNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsMenuSectionsNl sections =
      _TranslationsMenuSectionsNl._(_root);
  @override
  late final _TranslationsMenuBirdsNl birds = _TranslationsMenuBirdsNl._(_root);
  @override
  late final _TranslationsMenuContactsNl contacts =
      _TranslationsMenuContactsNl._(_root);
  @override
  late final _TranslationsMenuBreedingsNl breedings =
      _TranslationsMenuBreedingsNl._(_root);
  @override
  late final _TranslationsMenuResourcesNl resources =
      _TranslationsMenuResourcesNl._(_root);
  @override
  late final _TranslationsMenuFinancesNl finances =
      _TranslationsMenuFinancesNl._(_root);
  @override
  late final _TranslationsMenuCsvImportNl csv_import =
      _TranslationsMenuCsvImportNl._(_root);
  @override
  late final _TranslationsMenuAccountNl account =
      _TranslationsMenuAccountNl._(_root);
  @override
  late final _TranslationsMenuSpeciesNl species =
      _TranslationsMenuSpeciesNl._(_root);
  @override
  late final _TranslationsMenuCagesNl cages = _TranslationsMenuCagesNl._(_root);
  @override
  late final _TranslationsMenuColorsNl colors =
      _TranslationsMenuColorsNl._(_root);
  @override
  late final _TranslationsMenuFinanceCategoriesNl finance_categories =
      _TranslationsMenuFinanceCategoriesNl._(_root);
  @override
  String get add_bird => 'Vogel toevoegen';
  @override
  late final _TranslationsMenuHomeNl home = _TranslationsMenuHomeNl._(_root);
  @override
  late final _TranslationsMenuDashboardNl dashboard =
      _TranslationsMenuDashboardNl._(_root);
  @override
  late final _TranslationsMenuMoreNl more = _TranslationsMenuMoreNl._(_root);
  @override
  late final _TranslationsMenuDetailPaneNl detail_pane =
      _TranslationsMenuDetailPaneNl._(_root);
  @override
  late final _TranslationsMenuPassportImportNl passport_import =
      _TranslationsMenuPassportImportNl._(_root);
  @override
  late final _TranslationsMenuTrashNl trash = _TranslationsMenuTrashNl._(_root);
  @override
  late final _TranslationsMenuRailNl rail = _TranslationsMenuRailNl._(_root);
}

// Path: error
class _TranslationsErrorNl extends TranslationsErrorDe {
  _TranslationsErrorNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get message => 'Sorry, er is een fout opgetreden';
}

// Path: dialog
class _TranslationsDialogNl extends TranslationsDialogDe {
  _TranslationsDialogNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDialogDiscardChangesNl discard_changes =
      _TranslationsDialogDiscardChangesNl._(_root);
  @override
  late final _TranslationsDialogDeleteEntryNl delete_entry =
      _TranslationsDialogDeleteEntryNl._(_root);
}

// Path: pop_up_menu
class _TranslationsPopUpMenuNl extends TranslationsPopUpMenuDe {
  _TranslationsPopUpMenuNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Openen';
  @override
  String get edit => 'Bewerken';
  @override
  String get show => 'Tonen';
  @override
  String get pedigree => 'Stamboom';
  @override
  String get documents => 'Documenten';
  @override
  String get set_ringnumber => 'Ringnummer instellen';
  @override
  String get set_color => 'Kleur instellen';
  @override
  String get add_to_stock => 'In bestand opnemen';
  @override
  String get duplicate => 'Dupliceren';
  @override
  String get delete => 'Verwijderen';
  @override
  String get hand_over => 'Overdragen';
}

// Path: export
class _TranslationsExportNl extends TranslationsExportDe {
  _TranslationsExportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Exporteren';
  @override
  String get action => 'Exporteren';
  @override
  String get scope_hint => 'Precies de nu getoonde lijst wordt geëxporteerd.';
  @override
  String get file_name_label => 'Bestandsnaam';
  @override
  String get empty => 'Er is niets om te exporteren.';
  @override
  late final _TranslationsExportEventsNl events =
      _TranslationsExportEventsNl._(_root);
  @override
  String get row_count_one => '1 vermelding';
  @override
  String row_count_other({required Object Count}) => '${Count} vermeldingen';
  @override
  late final _TranslationsExportFormatNl format =
      _TranslationsExportFormatNl._(_root);
  @override
  late final _TranslationsExportPresetNl preset =
      _TranslationsExportPresetNl._(_root);
  @override
  late final _TranslationsExportPdfNl pdf = _TranslationsExportPdfNl._(_root);
  @override
  late final _TranslationsExportHeaderNl header =
      _TranslationsExportHeaderNl._(_root);
  @override
  String get profile_label => 'Briefhoofd';
  @override
  late final _TranslationsExportSummaryNl summary =
      _TranslationsExportSummaryNl._(_root);
  @override
  late final _TranslationsExportListsNl lists =
      _TranslationsExportListsNl._(_root);
  @override
  late final _TranslationsExportFileNamesNl file_names =
      _TranslationsExportFileNamesNl._(_root);
  @override
  late final _TranslationsExportPresetsNl presets =
      _TranslationsExportPresetsNl._(_root);
  @override
  late final _TranslationsExportColumnsNl columns =
      _TranslationsExportColumnsNl._(_root);
}

// Path: documents
class _TranslationsDocumentsNl extends TranslationsDocumentsDe {
  _TranslationsDocumentsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Document aanmaken';
  @override
  String get action => 'Aanmaken';
  @override
  late final _TranslationsDocumentsCageCardsNl cage_cards =
      _TranslationsDocumentsCageCardsNl._(_root);
  @override
  String get type_label => 'Document';
  @override
  late final _TranslationsDocumentsTypesNl types =
      _TranslationsDocumentsTypesNl._(_root);
  @override
  late final _TranslationsDocumentsProfileNl profile =
      _TranslationsDocumentsProfileNl._(_root);
  @override
  late final _TranslationsDocumentsPedigreeNl pedigree =
      _TranslationsDocumentsPedigreeNl._(_root);
  @override
  late final _TranslationsDocumentsReceiptNl receipt =
      _TranslationsDocumentsReceiptNl._(_root);
}

// Path: snackbars
class _TranslationsSnackbarsNl extends TranslationsSnackbarsDe {
  _TranslationsSnackbarsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in_failed =>
      'Inloggen mislukt, controleer je inloggegevens en je internetverbinding.';
  @override
  String get sign_up_failed =>
      'Registreren mislukt, controleer je invoer en je internetverbinding.';
  @override
  String get sign_up_success =>
      'Registratie geslaagd, je wordt automatisch ingelogd.';
}

// Path: home
class _TranslationsHomeNl extends TranslationsHomeDe {
  _TranslationsHomeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String greeting({required Object Name}) => 'Hallo, ${Name}';
  @override
  String get greeting_anonymous => 'Hallo';
  @override
  late final _TranslationsHomeTasksNl tasks = _TranslationsHomeTasksNl._(_root);
  @override
  late final _TranslationsHomeStatsNl stats = _TranslationsHomeStatsNl._(_root);
  @override
  late final _TranslationsHomeActionsNl actions =
      _TranslationsHomeActionsNl._(_root);
  @override
  late final _TranslationsHomeHatchesNl hatches =
      _TranslationsHomeHatchesNl._(_root);
  @override
  late final _TranslationsHomeBroodsNl broods =
      _TranslationsHomeBroodsNl._(_root);
  @override
  late final _TranslationsHomeEmptyNl empty = _TranslationsHomeEmptyNl._(_root);
  @override
  late final _TranslationsHomeHeroNl hero = _TranslationsHomeHeroNl._(_root);
}

// Path: calendar
class _TranslationsCalendarNl extends TranslationsCalendarDe {
  _TranslationsCalendarNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweekkalender';
  @override
  String get hatch => 'Uitkomen verwacht';
  @override
  String get fledge => 'Uitvliegen verwacht';
  @override
  String get today => 'Vandaag';
  @override
  String get tomorrow => 'Morgen';
  @override
  String get overdue => 'Te laat';
  @override
  String get set_status => 'Status wijzigen';
  @override
  String get show_all => 'Alle data';
  @override
  String get day_empty => 'Op deze dag staat niets gepland.';
  @override
  late final _TranslationsCalendarEmptyNl empty =
      _TranslationsCalendarEmptyNl._(_root);
}

// Path: reminders
class _TranslationsRemindersNl extends TranslationsRemindersDe {
  _TranslationsRemindersNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get channel_name => 'Kweekherinneringen';
  @override
  String get channel_description =>
      'Dagelijkse meldingen voor schouwen, uitkomen, ringen en uitvliegen';
  @override
  String title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'Vandaag ${Count} taak bij het nest',
        other: 'Vandaag ${Count} taken bij het nest',
      );
  @override
  String line(
          {required Object Task, required Object Pair, required Object Eggs}) =>
      '${Task}: ${Pair} · ${Eggs}';
  @override
  String bestand_header({required Object Name}) => '${Name}:';
  @override
  String eggs({required num count, required Object Numbers}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'ei ${Numbers}',
        other: 'eieren ${Numbers}',
      );
  @override
  late final _TranslationsRemindersKindNl kind =
      _TranslationsRemindersKindNl._(_root);
  @override
  late final _TranslationsRemindersSettingsNl settings =
      _TranslationsRemindersSettingsNl._(_root);
}

// Path: stats
class _TranslationsStatsNl extends TranslationsStatsDe {
  _TranslationsStatsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweekstatistiek';
  @override
  String get open => 'Kweekstatistiek openen';
  @override
  late final _TranslationsStatsKpiNl kpi = _TranslationsStatsKpiNl._(_root);
  @override
  late final _TranslationsStatsRateNl rate = _TranslationsStatsRateNl._(_root);
  @override
  String get pairs => 'Koppels';
  @override
  String get seasons => 'Seizoenen';
  @override
  String per_clutch({required Object Value}) => '${Value} jongen per legsel';
  @override
  String clutches({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} legsel',
        other: '${Count} legsels',
      );
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} ei',
        other: '${Count} eieren',
      );
  @override
  String fledged({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} uitgevlogen',
        other: '${Count} uitgevlogen',
      );
  @override
  String get explainer =>
      'Percentages tellen alleen eieren waarvan de uitkomst bekend is. Eieren die nog bebroed worden en jongen in het nest tellen mee zodra duidelijk is hoe het afloopt. Een uitgekomen ei telt als bevrucht en een jong dat in het bestand is opgenomen als uitgevlogen, ook zonder ingevoerde datum.';
  @override
  late final _TranslationsStatsEmptyNl empty =
      _TranslationsStatsEmptyNl._(_root);
}

// Path: dashboard
class _TranslationsDashboardNl extends TranslationsDashboardDe {
  _TranslationsDashboardNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Analyse';
  @override
  String get open => 'Analyse per jaar openen';
  @override
  String get breeding => 'Kweeksucces';
  @override
  String get breeding_chart => 'Uitgevlogen jongen per jaar';
  @override
  String get stock => 'Bestandsontwikkeling';
  @override
  String get stock_chart => 'Bestand aan het jaareinde';
  @override
  String get stock_note =>
      'Bestand op 31 december; voor het lopende jaar de stand van vandaag. Gekochte vogels tellen vanaf de aankoop, eigen kweek vanaf het uitkomen.';
  @override
  String get money => 'Financiën';
  @override
  String get money_chart => 'Saldo per jaar';
  @override
  String chart_years({required Object Count}) =>
      'Grafiek: de laatste ${Count} jaar';
  @override
  String get no_rows => 'In deze jaren niets geregistreerd.';
  @override
  late final _TranslationsDashboardColumnNl column =
      _TranslationsDashboardColumnNl._(_root);
  @override
  late final _TranslationsDashboardEmptyNl empty =
      _TranslationsDashboardEmptyNl._(_root);
}

// Path: health
class _TranslationsHealthNl extends TranslationsHealthDe {
  _TranslationsHealthNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gezondheid';
  @override
  String get add => 'Invoer toevoegen';
  @override
  String get new_entry => 'Nieuwe invoer';
  @override
  String get edit_entry => 'Invoer bewerken';
  @override
  String get delete_title => 'Invoer verwijderen';
  @override
  String get all => 'Alle';
  @override
  String get active_course => 'Behandeling loopt';
  @override
  String get chart_title => 'Gewichtsverloop';
  @override
  String chart_semantics(
          {required Object Count, required Object From, required Object To}) =>
      'Gewichtsverloop uit ${Count} wegingen, van ${From} naar ${To}';
  @override
  String grams({required Object Value}) => '${Value} g';
  @override
  String change({required Object Value}) =>
      '${Value} g sinds de laatste weging';
  @override
  String until({required Object Date}) => 'tot ${Date}';
  @override
  String get unit_grams => 'g';
  @override
  String entries({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} invoer',
        other: '${Count} invoeren',
      );
  @override
  late final _TranslationsHealthKindNl kind =
      _TranslationsHealthKindNl._(_root);
  @override
  late final _TranslationsHealthFieldNl field =
      _TranslationsHealthFieldNl._(_root);
  @override
  late final _TranslationsHealthCardNl card =
      _TranslationsHealthCardNl._(_root);
  @override
  late final _TranslationsHealthEmptyNl empty =
      _TranslationsHealthEmptyNl._(_root);
  @override
  String get death_cause => 'Doodsoorzaak';
  @override
  String get death_cause_hint => 'bijv. legnood, infectie, onbekend';
}

// Path: passport
class _TranslationsPassportNl extends TranslationsPassportDe {
  _TranslationsPassportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsPassportSheetNl sheet =
      _TranslationsPassportSheetNl._(_root);
  @override
  late final _TranslationsPassportExportNl export =
      _TranslationsPassportExportNl._(_root);
  @override
  late final _TranslationsPassportImportNl import =
      _TranslationsPassportImportNl._(_root);
}

// Path: trash
class _TranslationsTrashNl extends TranslationsTrashDe {
  _TranslationsTrashNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prullenbak';
  @override
  String get hint =>
      'Verwijderde vogels, koppels, broedsels en contacten blijven hier 30 dagen. Herstellen brengt ook terug wat samen met ze is verwijderd.';
  @override
  String get empty_title => 'De prullenbak is leeg';
  @override
  String get empty_message =>
      'Wat je verwijdert, komt eerst hier terecht en kan 30 dagen worden hersteld.';
  @override
  String get unnamed => 'Zonder naam';
  @override
  String get restore => 'Herstellen';
  @override
  String get restored => 'Hersteld';
  @override
  String get purge => 'Definitief verwijderen';
  @override
  String get purge_title => 'Definitief verwijderen?';
  @override
  String get purge_message =>
      'Het item en alles wat ermee is verwijderd, wordt voorgoed gewist. Dit kan niet ongedaan worden gemaakt.';
  @override
  String dependents({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '1 bijbehorend item',
        other: '${Count} bijbehorende items',
      );
  @override
  String days_left({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'nog 1 dag',
        other: 'nog ${Count} dagen',
      );
  @override
  late final _TranslationsTrashKindsNl kinds =
      _TranslationsTrashKindsNl._(_root);
  @override
  String get delete_hint =>
      'Het item gaat naar de prullenbak en kan 30 dagen worden hersteld.';
}

// Path: transfer
class _TranslationsTransferNl extends TranslationsTransferDe {
  _TranslationsTransferNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsTransferShareNl share =
      _TranslationsTransferShareNl._(_root);
  @override
  late final _TranslationsTransferListNl list =
      _TranslationsTransferListNl._(_root);
  @override
  late final _TranslationsTransferAcceptNl accept =
      _TranslationsTransferAcceptNl._(_root);
  @override
  late final _TranslationsTransferEventsNl events =
      _TranslationsTransferEventsNl._(_root);
  @override
  late final _TranslationsTransferErrorsNl errors =
      _TranslationsTransferErrorsNl._(_root);
  @override
  late final _TranslationsTransferScanNl scan =
      _TranslationsTransferScanNl._(_root);
  @override
  late final _TranslationsTransferLinkNl link =
      _TranslationsTransferLinkNl._(_root);
}

// Path: web_update
class _TranslationsWebUpdateNl extends TranslationsWebUpdateDe {
  _TranslationsWebUpdateNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get available => 'Er is een nieuwe versie beschikbaar.';
  @override
  String get reload => 'Opnieuw laden';
}

// Path: web_tabs
class _TranslationsWebTabsNl extends TranslationsWebTabsDe {
  _TranslationsWebTabsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get in_use_title => 'BirdBreeder is al geopend';
  @override
  String get in_use_body =>
      'De app draait al in een ander tabblad of venster. Zodat wijzigingen elkaar niet overlappen, is hij steeds maar in één tabblad actief.';
  @override
  String get yielded_title => 'Geopend in een ander tabblad';
  @override
  String get yielded_body =>
      'BirdBreeder wordt nu in een ander tabblad gebruikt. Hier is de app gepauzeerd.';
  @override
  String get use_here => 'Hier gebruiken';
}

// Path: bestands
class _TranslationsBestandsNl extends TranslationsBestandsDe {
  _TranslationsBestandsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gedeelde bestanden';
  @override
  String get intro =>
      'Deel je bestand met familie of kweekvrienden. Elk bestand heeft zijn eigen gegevens; je wisselt ertussen en je eigen bestand blijft ongewijzigd.';
  @override
  String get own => 'Mijn bestand';
  @override
  String of_owner({required Object Name}) => 'Bestand van ${Name}';
  @override
  String get someone => 'Onbekend';
  @override
  String get shown => 'getoond';
  @override
  String get open => 'Openen';
  @override
  String get join => 'Deelnemen met code';
  @override
  String get join_body =>
      'Voer de uitnodigingscode in die je van de eigenaar hebt gekregen.';
  @override
  String get join_action => 'Deelnemen';
  @override
  String get code_label => 'Uitnodigingscode';
  @override
  String get leave => 'Verlaten';
  @override
  String get leave_title => 'Dit bestand verlaten?';
  @override
  String get leave_body =>
      'De gegevens van dit bestand worden van dit apparaat verwijderd. De eigenaar houdt ze en kan je opnieuw uitnodigen.';
  @override
  String get left => 'Je hebt het bestand verlaten.';
  @override
  String get members_title => 'Leden van mijn bestand';
  @override
  String get sync_first =>
      'Zet eerst synchronisatie aan, zodat je bestand op de server staat. Daarna kun je anderen uitnodigen.';
  @override
  String get sync_first_shared =>
      'Wissel naar je eigen bestand en zet daar synchronisatie aan. Daarna kun je anderen uitnodigen.';
  @override
  String get role_owner => 'Eigenaar';
  @override
  String get role_member => 'Lid';
  @override
  String get you => 'jij';
  @override
  String get remove => 'Verwijderen';
  @override
  String remove_title({required Object Name}) => '${Name} verwijderen?';
  @override
  String get remove_body =>
      'Het lid ziet je bestand daarna niet meer. Je kunt het later opnieuw uitnodigen.';
  @override
  String get removed => 'Lid verwijderd.';
  @override
  String get invite => 'Uitnodigingscode maken';
  @override
  String invite_hint({required Object Date}) =>
      'Geef deze code aan de persoon die mee moet doen. Hij werkt tot ${Date} en maar één keer.';
  @override
  String get copy => 'Kopiëren';
  @override
  String get copied => 'Code gekopieerd.';
  @override
  String get revoke => 'Intrekken';
  @override
  late final _TranslationsBestandsErrorsNl errors =
      _TranslationsBestandsErrorsNl._(_root);
  @override
  String members_count({required num n, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: '1 lid',
        other: '${Count} leden',
      );
}

// Path: gate
class _TranslationsGateNl extends TranslationsGateDe {
  _TranslationsGateNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Je kweek, op al je apparaten';
  @override
  String get subtitle =>
      'Met een gratis account zijn je gegevens bewaard en hetzelfde op telefoon, tablet en in de browser. Na het inloggen werk je ook zonder internet verder.';
  @override
  String get register => 'Gratis account maken';
  @override
  String get sign_in => 'Ik heb al een account';
  @override
  String get demo => 'Eerst rondkijken (demo)';
  @override
  String get demo_breeder => 'Demo-kweker';
  @override
  String get demo_banner =>
      'Demo met voorbeeldgegevens. Wat je invoert, blijft niet bewaard.';
  @override
  String get demo_leave => 'Demo beëindigen';
  @override
  String get backup_hint =>
      'Heb je een back-up? Log in en zet hem daarna terug.';
  @override
  String get linking_title => 'Bestand verbinden';
  @override
  String get later => 'Later';
  @override
  String get foreign_title => 'Gegevens van een ander account';
  @override
  String get foreign_body =>
      'Op dit apparaat staan de gegevens van een ander account. Log in met dat account om ermee verder te werken. Of verwijder de gegevens van dit apparaat en ga verder met het huidige account. Nog niet gesynchroniseerde wijzigingen gaan verloren.';
  @override
  String get foreign_sign_out => 'Inloggen met het andere account';
  @override
  String get foreign_remove => 'Gegevens verwijderen en doorgaan';
  @override
  String grace_banner({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one:
            'Birdbreeder heeft nu een gratis account nodig. Zonder account kun je nog 1 dag doorwerken.',
        other:
            'Birdbreeder heeft nu een gratis account nodig. Zonder account kun je nog ${Count} dagen doorwerken.',
      );
  @override
  String get grace_register => 'Account aanmaken';
  @override
  String get locked_banner =>
      'Zonder account kun je je gegevens alleen nog bekijken en exporteren.';
  @override
  String get locked_refused =>
      'Niet opgeslagen. Maak een gratis account aan om door te werken.';
}

// Path: foreign_birds
class _TranslationsForeignBirdsNl extends TranslationsForeignBirdsDe {
  _TranslationsForeignBirdsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Als verkocht markeren';
  @override
  String get intro =>
      'Deze vogels zijn van een ander contact. Heb je ze verkocht, dan legt de app de huidige eigenaar vast als koper. Ze tellen dan niet meer mee in je bestand en staan in geen volière meer. Stambomen veranderen niet.';
  @override
  String get bred_title => 'Door jou gekweekt';
  @override
  String get bred_hint => 'Waarschijnlijk verkocht, daarom al geselecteerd';
  @override
  String get others_title => 'Andere of onbekende kweker';
  @override
  String get others_hint =>
      'Dit kunnen ook voorouders van anderen of geleende vogels zijn. Selecteer alleen wat je hebt verkocht.';
  @override
  String buyer({required Object Name}) => 'Koper: ${Name}';
  @override
  String get choose => 'Vogels selecteren';
  @override
  String action({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} vogel als verkocht markeren',
        other: '${Count} vogels als verkocht markeren',
      );
  @override
  String confirm_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} vogel als verkocht markeren?',
        other: '${Count} vogels als verkocht markeren?',
      );
  @override
  String get confirm_body =>
      'De huidige eigenaar wordt de koper. De verkoopdatum blijft leeg; je kunt die bij de vogel aanvullen.';
  @override
  String get backup_note => 'De app maakt eerst een back-up.';
  @override
  String get confirm => 'Als verkocht markeren';
  @override
  String get backup_failed => 'De back-up is mislukt. Er is niets gewijzigd.';
  @override
  String get none => 'Geen enkele vogel is van een ander contact.';
  @override
  String done({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} vogel is als verkocht vastgelegd',
        other: '${Count} vogels zijn als verkocht vastgelegd',
      );
  @override
  String get done_hint => 'Je ziet de verkoop bij de koper onder ‘Contacten’.';
  @override
  String get undo => 'Ongedaan maken';
  @override
  String get finish => 'Klaar';
  @override
  String offer_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} vogel is van een ander contact',
        other: '${Count} vogels zijn van een ander contact',
      );
  @override
  String get offer_body => 'Verkocht? Leg dan de verkoop vast.';
  @override
  String get offer_hide_hint => 'Je vindt dit later terug onder ‘Account’.';
  @override
  String get offer_action => 'Bekijken';
  @override
  String get offer_hide => 'Verbergen';
}

// Path: demo_data
class _TranslationsDemoDataNl extends TranslationsDemoDataDe {
  _TranslationsDemoDataNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get country => 'Duitsland';
  @override
  String get pet_shop => 'Dierenwinkel';
  @override
  late final _TranslationsDemoDataSpeciesNl species =
      _TranslationsDemoDataSpeciesNl._(_root);
  @override
  late final _TranslationsDemoDataColorsNl colors =
      _TranslationsDemoDataColorsNl._(_root);
  @override
  late final _TranslationsDemoDataCagesNl cages =
      _TranslationsDemoDataCagesNl._(_root);
  @override
  late final _TranslationsDemoDataRoomsNl rooms =
      _TranslationsDemoDataRoomsNl._(_root);
  @override
  late final _TranslationsDemoDataDeathNl death =
      _TranslationsDemoDataDeathNl._(_root);
  @override
  late final _TranslationsDemoDataCategoriesNl categories =
      _TranslationsDemoDataCategoriesNl._(_root);
  @override
  late final _TranslationsDemoDataBookingsNl bookings =
      _TranslationsDemoDataBookingsNl._(_root);
  @override
  late final _TranslationsDemoDataHealthNl health =
      _TranslationsDemoDataHealthNl._(_root);
}

// Path: finances.categories
class _TranslationsFinancesCategoriesNl
    extends TranslationsFinancesCategoriesDe {
  _TranslationsFinancesCategoriesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Categorieën';
  @override
  String get category => 'Categorie';
  @override
  String get add => 'Categorie toevoegen';
  @override
  String get edit => 'Categorie bewerken';
  @override
  String get select => 'Categorie kiezen';
  @override
  String get delete => 'Categorie verwijderen?';
  @override
  String get name => 'Naam van de categorie';
  @override
  String get color => 'Kleur van de categorie';
  @override
  String get description => 'Omschrijving';
  @override
  String get list_title => 'Categorieën';
  @override
  String get designation => 'Aanduiding';
  @override
  String get bookings => 'Boekingen';
  @override
  late final _TranslationsFinancesCategoriesFiltersNl filters =
      _TranslationsFinancesCategoriesFiltersNl._(_root);
  @override
  late final _TranslationsFinancesCategoriesGroupsNl groups =
      _TranslationsFinancesCategoriesGroupsNl._(_root);
  @override
  late final _TranslationsFinancesCategoriesKindSingularNl kind_singular =
      _TranslationsFinancesCategoriesKindSingularNl._(_root);
  @override
  late final _TranslationsFinancesCategoriesPillNl pill =
      _TranslationsFinancesCategoriesPillNl._(_root);
  @override
  String get empty => 'Geen categorieën';
  @override
  String type_lock_hint({required Object Usage}) =>
      'Type kan na het aanmaken niet meer worden gewijzigd — ${Usage} boekingen gekoppeld.';
  @override
  String get type_lock_default => 'Bepaalt het rekenteken voor boekingen.';
  @override
  String get detail_title => 'Financiële categorie';
  @override
  late final _TranslationsFinancesCategoriesDetailNl detail =
      _TranslationsFinancesCategoriesDetailNl._(_root);
  @override
  late final _TranslationsFinancesCategoriesMonthsShortNl months_short =
      _TranslationsFinancesCategoriesMonthsShortNl._(_root);
  @override
  String get add_new => 'Nieuwe categorie';
}

// Path: finances.add
class _TranslationsFinancesAddNl extends TranslationsFinancesAddDe {
  _TranslationsFinancesAddNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Boeking toevoegen';
  @override
  String get title => 'Omschrijving';
  @override
  String get date => 'Datum';
  @override
  String get category => 'Categorie kiezen';
  @override
  String get amount => 'Bedrag invoeren';
  @override
  String get amount_invalid => 'Voer een geldig bedrag in';
  @override
  String new_category_kind({required Object Name}) =>
      'Is "${Name}" een inkomst of een uitgave?';
  @override
  String get notes => 'Omschrijving';
  @override
  String get bird => 'Betreffende vogel';
}

// Path: finances.kind
class _TranslationsFinancesKindNl extends TranslationsFinancesKindDe {
  _TranslationsFinancesKindNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Soort';
  @override
  String get income => 'Inkomsten';
  @override
  String get expense => 'Uitgaven';
}

// Path: finances.summary
class _TranslationsFinancesSummaryNl extends TranslationsFinancesSummaryDe {
  _TranslationsFinancesSummaryNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get net => 'Saldo';
  @override
  String get net_label => 'NETTO';
  @override
  String get today => 'VANDAAG';
  @override
  String get income_label => 'INKOMSTEN';
  @override
  String get expense_label => 'UITGAVEN';
}

// Path: finances.view
class _TranslationsFinancesViewNl extends TranslationsFinancesViewDe {
  _TranslationsFinancesViewNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Alle';
  @override
  String get today => 'Vandaag';
  @override
  String get yesterday => 'Gisteren';
  @override
  String get search_hint => 'Boeking zoeken …';
  @override
  String get empty => 'Geen boekingen in deze periode';
  @override
  String get categories_filter_title => 'Op categorie filteren';
  @override
  String get all_categories => 'Alle categorieën';
  @override
  String get empty_message =>
      'Leg inkomsten en uitgaven vast, bijvoorbeeld voer, dierenarts of verkopen.';
  @override
  String show_results({required Object Count}) => '${Count} boekingen tonen';
  @override
  String filtered_of({required Object Total}) => 'van ${Total} boekingen';
  @override
  String get empty_filtered => 'Geen boeking past bij het filter.';
}

// Path: finances.scope
class _TranslationsFinancesScopeNl extends TranslationsFinancesScopeDe {
  _TranslationsFinancesScopeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get month => 'Maand';
  @override
  String get year => 'Jaar';
  @override
  String get all => 'Alle';
  @override
  String get custom => 'Periode';
  @override
  String get current_year => 'DIT JAAR';
  @override
  String get from_short => 'Van';
  @override
  String get to_short => 'Tot';
  @override
  String get pick_date => 'Datum kiezen';
  @override
  String get previous => 'Vorige periode';
  @override
  String get next => 'Volgende periode';
}

// Path: finances.filter
class _TranslationsFinancesFilterNl extends TranslationsFinancesFilterDe {
  _TranslationsFinancesFilterNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Vogel';
  @override
  String get date_range => 'Periode';
  @override
  String get from => 'Van';
  @override
  String get to => 'Tot';
  @override
  String get all_years => 'Alle';
}

// Path: finances.sorting
class _TranslationsFinancesSortingNl extends TranslationsFinancesSortingDe {
  _TranslationsFinancesSortingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get date_desc => 'Datum (nieuw → oud)';
  @override
  String get date_asc => 'Datum (oud → nieuw)';
  @override
  String get amount_desc => 'Bedrag (hoog → laag)';
  @override
  String get amount_asc => 'Bedrag (laag → hoog)';
}

// Path: finances.price_booking
class _TranslationsFinancesPriceBookingNl
    extends TranslationsFinancesPriceBookingDe {
  _TranslationsFinancesPriceBookingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get book_expense => 'Aankoop als uitgave boeken?';
  @override
  String get book_income => 'Verkoop als inkomst boeken?';
  @override
  String get already_booked => 'Al geboekt voor deze vogel:';
  @override
  String get stop_asking => 'Niet meer vragen';
  @override
  String get stop_asking_hint => 'Weer in te schakelen onder Account.';
  @override
  String get skip => 'Niet boeken';
  @override
  String get book => 'Boeken';
  @override
  String get adjust_title => 'Boeking aanpassen?';
  @override
  String adjust_body(
          {required Object Title, required Object Old, required Object New}) =>
      '“${Title}” is geboekt voor ${Old}. De nieuwe prijs is ${New}.';
  @override
  String get adjust_keep => 'Zo laten';
  @override
  String get adjust => 'Aanpassen';
  @override
  String get delete_title => 'Boeking verwijderen?';
  @override
  String delete_body({required Object Title, required Object Amount}) =>
      'De verkoop is teruggedraaid. “${Title}” van ${Amount} staat nog in de financiën.';
  @override
  String get delete_keep => 'Behouden';
  @override
  String get delete => 'Verwijderen';
}

// Path: account.switch_to_local_dialog
class _TranslationsAccountSwitchToLocalDialogNl
    extends TranslationsAccountSwitchToLocalDialogDe {
  _TranslationsAccountSwitchToLocalDialogNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Naar lokale modus wisselen';
  @override
  String get content =>
      'Al je gegevens worden van de server naar de lokale database gekopieerd. Daarna start de app opnieuw op in lokale modus.\n\nWil je doorgaan?';
  @override
  String get confirm => 'Wisselen';
}

// Path: account.local_mode
class _TranslationsAccountLocalModeNl extends TranslationsAccountLocalModeDe {
  _TranslationsAccountLocalModeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lokale modus';
  @override
  String get description =>
      'Alle gegevens worden lokaal op dit apparaat opgeslagen.';
}

// Path: account.appearance
class _TranslationsAccountAppearanceNl extends TranslationsAccountAppearanceDe {
  _TranslationsAccountAppearanceNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Weergave';
  @override
  String get system => 'Systeem';
  @override
  String get light => 'Licht';
  @override
  String get dark => 'Donker';
}

// Path: account.language
class _TranslationsAccountLanguageNl extends TranslationsAccountLanguageDe {
  _TranslationsAccountLanguageNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Taal';
  @override
  String get system => 'Systeemtaal';
  @override
  String get sheet_title => 'Taal kiezen';
}

// Path: account.currency
class _TranslationsAccountCurrencyNl extends TranslationsAccountCurrencyDe {
  _TranslationsAccountCurrencyNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Valuta';
  @override
  String get sheet_title => 'Valuta kiezen';
  @override
  String get hint =>
      'Bedragen krijgen alleen een ander label, ze worden niet omgerekend.';
}

// Path: account.profile
class _TranslationsAccountProfileNl extends TranslationsAccountProfileDe {
  _TranslationsAccountProfileNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String breeder_number({required Object Value}) => 'Kwekernummer ${Value}';
  @override
  String get no_contact => 'Geen profielcontact ingesteld';
  @override
  String get edit => 'Profiel bewerken';
}

// Path: account.user
class _TranslationsAccountUserNl extends TranslationsAccountUserDe {
  _TranslationsAccountUserNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String email({required Object Value}) => 'E-mail: ${Value}';
  @override
  String first_name({required Object Value}) => 'Voornaam: ${Value}';
  @override
  String last_name({required Object Value}) => 'Achternaam: ${Value}';
}

// Path: account.events
class _TranslationsAccountEventsNl extends TranslationsAccountEventsDe {
  _TranslationsAccountEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String switch_failed({required Object Error}) => 'Wisselen mislukt: ${Error}';
  @override
  String switched_to_local({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '1 vermelding overgezet. Lokale modus actief.',
        other: '${Count} vermeldingen overgezet. Lokale modus actief.',
      );
}

// Path: account.demo
class _TranslationsAccountDemoNl extends TranslationsAccountDemoDe {
  _TranslationsAccountDemoNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Ontwikkeling';
  @override
  String get title => 'Demogegevens laden';
  @override
  String get subtitle =>
      'Maakt een volledig voorbeeldbestand aan: vogels over drie generaties, koppels, lopende broedsels, kooien, contacten en boekingen.';
  @override
  String get confirm_title => 'Demogegevens laden?';
  @override
  String get confirm_body =>
      'Er worden ongeveer 20 vogels met broedsels, kooien, contacten en boekingen toegevoegd. Bestaande gegevens blijven ongewijzigd.';
  @override
  String get confirm_action => 'Laden';
  @override
  String get done => 'Demogegevens geladen';
  @override
  String get failed => 'De demogegevens konden niet volledig worden geladen.';
}

// Path: account.online
class _TranslationsAccountOnlineNl extends TranslationsAccountOnlineDe {
  _TranslationsAccountOnlineNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Online account';
  @override
  String get sign_in_title => 'Inloggen of registreren';
  @override
  String get sign_in_subtitle =>
      'Zodat je gegevens bewaard zijn en op al je apparaten hetzelfde.';
  @override
  String signed_in_as({required Object Email}) => 'Ingelogd als ${Email}';
  @override
  String get email_unconfirmed => 'E-mailadres nog niet bevestigd';
  @override
  String get resend_confirmation => 'Bevestigingsmail opnieuw sturen';
  @override
  String get sign_out => 'Uitloggen';
  @override
  String get sign_out_title => 'Uitloggen?';
  @override
  String get sign_out_body =>
      'Je wordt op dit apparaat uitgelogd. Je gegevens op het apparaat blijven ongewijzigd.';
  @override
  String get delete => 'Account verwijderen';
  @override
  String get delete_title => 'Account definitief verwijderen?';
  @override
  String get delete_body =>
      'Je account en alle gegevens worden verwijderd, op de server en op dit apparaat, ook openstaande overdrachten. Dit kan niet ongedaan worden gemaakt. Exporteer eerst je gegevens als je ze wilt bewaren. Een abonnement in de App Store of op Google Play zeg je daar op.';
  @override
  String get delete_confirm => 'Definitief verwijderen';
  @override
  String get export => 'Gegevens exporteren';
  @override
  String get export_subtitle => 'Alle gegevens met foto\'s als back-upbestand';
  @override
  String get page_title => 'Online account';
  @override
  String get tab_sign_in => 'Inloggen';
  @override
  String get tab_register => 'Registreren';
  @override
  String get email => 'E-mailadres';
  @override
  String get password => 'Wachtwoord';
  @override
  String get password_repeat => 'Wachtwoord herhalen';
  @override
  String get password_too_short => 'Minstens 8 tekens';
  @override
  String get passwords_differ => 'De wachtwoorden komen niet overeen';
  @override
  String get email_invalid => 'Voer een geldig e-mailadres in';
  @override
  String get forgot_password => 'Wachtwoord vergeten?';
  @override
  String get continue_with_google => 'Doorgaan met Google';
  @override
  String get or_with_email => 'of met e-mail';
  @override
  String get submit_sign_in => 'Inloggen';
  @override
  String get submit_register => 'Account aanmaken';
  @override
  String get register_hint =>
      'Het account is gratis. Je gegevens worden automatisch gesynchroniseerd.';
  @override
  late final _TranslationsAccountOnlineEventsNl events =
      _TranslationsAccountOnlineEventsNl._(_root);
  @override
  late final _TranslationsAccountOnlineErrorsNl errors =
      _TranslationsAccountOnlineErrorsNl._(_root);
  @override
  String get my_transfers => 'Mijn overdrachten';
  @override
  String get accept_transfer => 'Overdracht accepteren';
  @override
  late final _TranslationsAccountOnlineSyncNl sync =
      _TranslationsAccountOnlineSyncNl._(_root);
  @override
  late final _TranslationsAccountOnlineLinkNl link =
      _TranslationsAccountOnlineLinkNl._(_root);
  @override
  late final _TranslationsAccountOnlinePlanNl plan =
      _TranslationsAccountOnlinePlanNl._(_root);
  @override
  late final _TranslationsAccountOnlineDuplicatesNl duplicates =
      _TranslationsAccountOnlineDuplicatesNl._(_root);
  @override
  String get contact_code => 'Mijn contactcode';
  @override
  String get contact_code_subtitle =>
      'Zodat andere kwekers je vogels direct kunnen overdragen';
  @override
  String get bestands => 'Gedeelde bestanden';
  @override
  String get bestands_own => 'Getoond: je eigen bestand';
  @override
  String get bestands_shared => 'Getoond: een gedeeld bestand';
  @override
  String get switch_first_title => 'Eerst naar je eigen bestand';
  @override
  String get switch_first_body =>
      'Je bekijkt een gedeeld bestand. Wissel naar je eigen bestand voordat je uitlogt.';
  @override
  String get switch_first_delete_body =>
      'Je bekijkt een gedeeld bestand. Wissel naar je eigen bestand voordat je je account verwijdert.';
  @override
  String get switch_first_action => 'Naar mijn bestand';
  @override
  String get sign_out_linked_body =>
      'De app synchroniseert nog één keer en verwijdert daarna de gegevens van dit apparaat. In je account blijft alles bewaard.';
  @override
  String get sign_out_loss_title => 'Niet alles is bewaard';
  @override
  String sign_out_loss_body(
          {required Object Changes, required Object Photos}) =>
      'Nog niet in je account: ${Changes} wijzigingen, ${Photos} foto\'s. Ze gaan verloren als je nu uitlogt. Controleer je internetverbinding of exporteer eerst je gegevens.';
  @override
  String get sign_out_anyway => 'Toch uitloggen';
  @override
  late final _TranslationsAccountOnlineResetNl reset =
      _TranslationsAccountOnlineResetNl._(_root);
  @override
  String confirm_first({required Object Email}) =>
      'Open de link in de e-mail aan ${Email}, daarna kun je inloggen.';
  @override
  String get change_password => 'Wachtwoord wijzigen';
}

// Path: account.browser_data
class _TranslationsAccountBrowserDataNl
    extends TranslationsAccountBrowserDataDe {
  _TranslationsAccountBrowserDataNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Deze browser';
  @override
  String get title => 'Lokale gegevens resetten';
  @override
  String get subtitle =>
      'Verwijdert gegevens, foto\'s en instellingen uit deze browser';
  @override
  String get confirm_title => 'Lokale gegevens resetten?';
  @override
  String get confirm_body =>
      'Alle gegevens, foto\'s en instellingen in deze browser worden verwijderd en je wordt afgemeld. Wat met je account is gesynchroniseerd, blijft op de server en komt terug na het aanmelden. Niet-gesynchroniseerde wijzigingen gaan verloren: download eerst een back-up.';
  @override
  String get confirm_action => 'Resetten';
}

// Path: account.price_booking
class _TranslationsAccountPriceBookingNl
    extends TranslationsAccountPriceBookingDe {
  _TranslationsAccountPriceBookingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prijzen boeken';
  @override
  String get subtitle =>
      'Vragen na het opslaan van een aankoop- of verkoopprijs';
}

// Path: account.install
class _TranslationsAccountInstallNl extends TranslationsAccountInstallDe {
  _TranslationsAccountInstallNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'App installeren';
  @override
  String get subtitle =>
      'Open Birdbreeder via een eigen pictogram, zonder adresbalk';
  @override
  List<String> get steps_ios => [
        'Tik op ‘Deel’. Zie je het symbool niet, open dan eerst het menu ‘…’.',
        'Kies ‘Zet op beginscherm’.',
        'Bevestig met ‘Voeg toe’.',
      ];
  @override
  List<String> get steps_mac => [
        'Open in Safari het menu ‘Archief’.',
        'Kies ‘Voeg toe aan Dock’.',
        'Bevestig met ‘Voeg toe’.',
      ];
  @override
  List<String> get steps_android => [
        'Open het menu van de browser.',
        'Kies ‘App installeren’ of ‘Toevoegen aan startscherm’.',
        'Bevestig de installatie.',
      ];
  @override
  List<String> get steps_desktop => [
        'Klik rechts in de adresbalk op het installatiepictogram.',
        'Ontbreekt het, zoek dan in het browsermenu naar ‘installeren’.',
      ];
  @override
  String get other_browser =>
      'Deze browser kan Birdbreeder niet installeren. Open de pagina in Chrome of Edge en probeer het daar opnieuw.';
  @override
  String get note_sign_in =>
      'De geïnstalleerde app start zonder je gegevens. Log er één keer in, dan komen ze uit je account.';
  @override
  String get note_installed =>
      'Al geïnstalleerd? Je vindt Birdbreeder bij je apps.';
}

// Path: backup.external
class _TranslationsBackupExternalNl extends TranslationsBackupExternalDe {
  _TranslationsBackupExternalNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get never => 'Nog nooit extern opgeslagen';
  @override
  String get today => 'Laatst extern opgeslagen: vandaag';
  @override
  String days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'Laatst extern opgeslagen: 1 dag geleden',
        other: 'Laatst extern opgeslagen: ${Count} dagen geleden',
      );
}

// Path: backup.actions
class _TranslationsBackupActionsNl extends TranslationsBackupActionsDe {
  _TranslationsBackupActionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get share_latest => 'Laatste back-up delen';
  @override
  String get create_now => 'Nu back-up maken';
  @override
  String get create_and_save => 'Back-up maken & opslaan';
  @override
  String get restore => 'Back-up terugzetten';
  @override
  String get manage => 'Alle back-ups beheren…';
  @override
  String get kNew => 'Nieuw';
}

// Path: backup.restore_sheet
class _TranslationsBackupRestoreSheetNl
    extends TranslationsBackupRestoreSheetDe {
  _TranslationsBackupRestoreSheetNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Back-up kiezen';
  @override
  String get available => 'Beschikbare back-ups';
  @override
  String get kind_cloud => 'CLOUD';
  @override
  String get kind_local => 'APPARAAT';
  @override
  String get pick_file_title => 'Bestand van apparaat kiezen';
  @override
  String get pick_file_sub => 'Handmatig een .zip-back-up kiezen';
  @override
  String get empty => 'Geen back-ups gevonden';
  @override
  String get choose_folder_first => 'Kies eerst een cloudmap';
  @override
  String get confirm_title => 'Back-up terugzetten?';
  @override
  String warning({required Object Name}) =>
      'Je huidige gegevens op dit apparaat worden door deze stand vervangen. Wijzigingen van na „${Name}” gaan verloren.';
  @override
  String get confirm_button => 'Ja, vervangen en terugzetten';
  @override
  String get restoring => 'Bezig met terugzetten …';
  @override
  String get back => 'Terug';
}

// Path: backup.menu
class _TranslationsBackupMenuNl extends TranslationsBackupMenuDe {
  _TranslationsBackupMenuNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get share => 'Delen';
  @override
  String get restore => 'Terugzetten';
  @override
  String get delete => 'Verwijderen';
}

// Path: backup.delete_dialog
class _TranslationsBackupDeleteDialogNl
    extends TranslationsBackupDeleteDialogDe {
  _TranslationsBackupDeleteDialogNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Back-up verwijderen?';
  @override
  String get confirm => 'Verwijderen';
}

// Path: backup.restore_dialog
class _TranslationsBackupRestoreDialogNl
    extends TranslationsBackupRestoreDialogDe {
  _TranslationsBackupRestoreDialogNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Back-up terugzetten';
  @override
  String get content_picked =>
      'Huidige lokale gegevens worden overschreven met de gekozen back-up. Doorgaan?';
  @override
  String content_named({required Object Name}) =>
      'Huidige lokale gegevens worden overschreven met de back-up\n"${Name}".\n\nDoorgaan?';
  @override
  String get confirm => 'Terugzetten';
}

// Path: backup.reminder
class _TranslationsBackupReminderNl extends TranslationsBackupReminderDe {
  _TranslationsBackupReminderNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Back-up veiligstellen';
  @override
  String get never => 'Je hebt nog geen externe back-up opgeslagen.';
  @override
  String age({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'Je laatste externe back-up is 1 dag geleden.',
        other: 'Je laatste externe back-up is ${Count} dagen geleden.',
      );
  @override
  String get body =>
      'Sla hem nu op een veilige plek op (iCloud, Drive, mail), zodat je gegevens niet verloren gaan als je je apparaat kwijtraakt.';
  @override
  String get snooze => 'Later herinneren';
  @override
  String get already_saved => 'Al opgeslagen';
  @override
  String get share_now => 'Nu delen';
  @override
  String get cloud_hint =>
      'Je kunt ook de automatische cloudback-up inschakelen – elke back-up wordt dan zonder omkijken naar je cloud geüpload.';
  @override
  String get setup_cloud => 'Cloud instellen';
}

// Path: backup.events
class _TranslationsBackupEventsNl extends TranslationsBackupEventsDe {
  _TranslationsBackupEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Back-up gemaakt';
  @override
  String create_failed({required Object Error}) => 'Back-up mislukt: ${Error}';
  @override
  String share_failed({required Object Error}) => 'Delen mislukt: ${Error}';
  @override
  String delete_failed({required Object Error}) =>
      'Verwijderen mislukt: ${Error}';
  @override
  String restore_failed({required Object Error}) =>
      'Terugzetten mislukt: ${Error}';
  @override
  String get created_without_photos =>
      'Back-up gemaakt, maar zonder foto\'s: samen zijn ze groter dan 100 MB. Download ze met ‘Foto\'s downloaden’.';
  @override
  String photos_downloaded({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: 'Foto\'s gedownload als 1 bestand',
        other: 'Foto\'s gedownload als ${N} bestanden',
      );
  @override
  String get no_photos => 'Er zijn nog geen foto\'s.';
  @override
  String photos_imported({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: '1 foto teruggezet',
        other: '${N} foto\'s teruggezet',
      );
}

// Path: backup.cloud
class _TranslationsBackupCloudNl extends TranslationsBackupCloudDe {
  _TranslationsBackupCloudNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Cloudback-up';
  @override
  String get enable => 'Automatisch in de cloud opslaan';
  @override
  String get choose_location => 'Cloudmap kiezen…';
  @override
  String get location_none => 'Geen cloudmap gekozen';
  @override
  String location_set({required Object Name}) => 'Doel: ${Name}';
  @override
  String get sync_now => 'Nu synchroniseren';
  @override
  String get auto_title => 'Automatische cloudback-up';
  @override
  String get auto_on => 'Actief · slaat je gegevens automatisch op';
  @override
  String get auto_off => 'Uitgeschakeld';
  @override
  String get folder_label => 'Cloudmap';
  @override
  String get change => 'Wijzigen';
  @override
  late final _TranslationsBackupCloudChooseFolderDialogNl choose_folder_dialog =
      _TranslationsBackupCloudChooseFolderDialogNl._(_root);
  @override
  late final _TranslationsBackupCloudSyncAfterChangeDialogNl
      sync_after_change_dialog =
      _TranslationsBackupCloudSyncAfterChangeDialogNl._(_root);
  @override
  String get last_sync_label => 'Laatste synchronisatie';
  @override
  String get syncing => 'Bezig met synchroniseren …';
  @override
  String get syncing_hint =>
      'Je foto\'s en gegevens worden naar de cloud geüpload.';
  @override
  String get settings => 'Sync-instellingen';
  @override
  late final _TranslationsBackupCloudIntervalNl interval =
      _TranslationsBackupCloudIntervalNl._(_root);
  @override
  late final _TranslationsBackupCloudStatusNl status =
      _TranslationsBackupCloudStatusNl._(_root);
  @override
  late final _TranslationsBackupCloudEventsNl events =
      _TranslationsBackupCloudEventsNl._(_root);
}

// Path: backup.browser
class _TranslationsBackupBrowserNl extends TranslationsBackupBrowserDe {
  _TranslationsBackupBrowserNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get download => 'Back-up downloaden';
  @override
  String get download_hint =>
      'Slaat je gegevens inclusief foto\'s op in je downloads. Zijn de foto\'s samen groter dan 100 MB, dan download je ze apart.';
  @override
  String get photos_download => 'Foto\'s downloaden';
  @override
  String get photos_download_hint =>
      'Alle foto\'s als afbeeldingsbestanden, genoemd naar ringnummer. Boven 100 MB verdeeld over meerdere zip-bestanden.';
  @override
  String get photos_import => 'Foto\'s terugzetten';
  @override
  String get photos_import_hint =>
      'Kies een of meer fotobestanden. Elke foto vindt zelf zijn vogel terug.';
}

// Path: colors.stats
class _TranslationsColorsStatsNl extends TranslationsColorsStatsDe {
  _TranslationsColorsStatsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Vogels';
  @override
  String get male_roosters => 'Mannen';
  @override
  String get female_hens => 'Poppen';
}

// Path: cages.section
class _TranslationsCagesSectionNl extends TranslationsCagesSectionDe {
  _TranslationsCagesSectionNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get basics => 'Basisgegevens';
  @override
  String get capacity => 'Capaciteit & bezetting';
}

// Path: cages.field
class _TranslationsCagesFieldNl extends TranslationsCagesFieldDe {
  _TranslationsCagesFieldNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get type => 'Type';
  @override
  String get location => 'Locatie';
  @override
  String get max_capacity => 'Maximaal aantal plaatsen';
}

// Path: cages.units
class _TranslationsCagesUnitsNl extends TranslationsCagesUnitsDe {
  _TranslationsCagesUnitsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'vogels';
}

// Path: cages.filters
class _TranslationsCagesFiltersNl extends TranslationsCagesFiltersDe {
  _TranslationsCagesFiltersNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Leeg';
  @override
  String get breeding => 'Broed loopt';
  @override
  String show_results({required Object Count}) => '${Count} kooien tonen';
  @override
  String filtered_of({required Object Total}) => 'van ${Total} kooien';
  @override
  String get occupied => 'Bezet';
}

// Path: cages.types
class _TranslationsCagesTypesNl extends TranslationsCagesTypesDe {
  _TranslationsCagesTypesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get aviary => 'Volière';
  @override
  String get breeding_box => 'Broedkooi';
  @override
  String get quarantine => 'Quarantaine';
}

// Path: species.section
class _TranslationsSpeciesSectionNl extends TranslationsSpeciesSectionDe {
  _TranslationsSpeciesSectionNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identiteit';
  @override
  String get lifecycle => 'Levenscyclus';
  @override
  String get icon => 'Pictogram';
  @override
  String get notes => 'Notities';
}

// Path: species.stats
class _TranslationsSpeciesStatsNl extends TranslationsSpeciesStatsDe {
  _TranslationsSpeciesStatsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get stock => 'In bestand';
  @override
  String get male_roosters => 'Mannen';
  @override
  String get female_hens => 'Poppen';
}

// Path: contacts.fields
class _TranslationsContactsFieldsNl extends TranslationsContactsFieldsDe {
  _TranslationsContactsFieldsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get first_name => 'Voornaam';
  @override
  String get last_name => 'Achternaam';
  @override
  late final _TranslationsContactsFieldsTitleNl title =
      _TranslationsContactsFieldsTitleNl._(_root);
  @override
  late final _TranslationsContactsFieldsAppUserNl app_user =
      _TranslationsContactsFieldsAppUserNl._(_root);
  @override
  String get email => 'E-mail';
  @override
  String get number => 'Kwekernummer';
  @override
  String get phone => 'Telefoonnummer';
  @override
  String get cell_phone_number => 'Mobiel nummer';
  @override
  String get address => 'Adres';
  @override
  String get city => 'Plaats';
  @override
  String get country => 'Land';
  @override
  String get postal => 'Postcode';
  @override
  String get website => 'Website';
}

// Path: contacts.sections
class _TranslationsContactsSectionsNl extends TranslationsContactsSectionsDe {
  _TranslationsContactsSectionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get personal => 'Persoonlijke gegevens';
  @override
  String get app_user => 'App-gebruiker';
  @override
  String get breeder => 'Kwekergegevens';
  @override
  String get contact => 'Contactgegevens';
  @override
  String get address => 'Adres';
  @override
  String get meta => 'Metagegevens';
}

// Path: contacts.action_button
class _TranslationsContactsActionButtonNl
    extends TranslationsContactsActionButtonDe {
  _TranslationsContactsActionButtonNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get open_website_tooltipp => 'Website openen';
  @override
  String get send_email_tooltipp => 'E-mail schrijven';
  @override
  String get call_tooltipp => 'Bellen';
}

// Path: contacts.overview
class _TranslationsContactsOverviewNl extends TranslationsContactsOverviewDe {
  _TranslationsContactsOverviewNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get total_label => 'Contacten';
  @override
  String bought_chip({required Object Count}) => '${Count} gekocht';
  @override
  String sold_chip({required Object Count}) => '${Count} verkocht';
  @override
  String get all_contacts => 'Alle contacten';
  @override
  String get search_hint => 'Naam, plaats zoeken …';
  @override
  String activity_sold({required Object Ring}) => 'Verkocht ${Ring}';
  @override
  String activity_bought({required Object Ring}) => 'Gekocht ${Ring}';
}

// Path: contacts.card
class _TranslationsContactsCardNl extends TranslationsContactsCardDe {
  _TranslationsContactsCardNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get call => 'Bellen';
  @override
  String get email => 'E-mail';
  @override
  String get details => 'Details';
}

// Path: contacts.detail
class _TranslationsContactsDetailNl extends TranslationsContactsDetailDe {
  _TranslationsContactsDetailNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contact';
  @override
  String get bought => 'Gekocht';
  @override
  String get sold => 'Verkocht';
  @override
  String get balance => 'Saldo';
  @override
  String get contact_data => 'Contactgegevens';
  @override
  String get no_contact_data => 'Geen contactgegevens opgeslagen';
  @override
  String get linked_birds => 'Gekoppelde vogels';
  @override
  String get role_sold => 'VERKOCHT';
  @override
  String get role_bought => 'GEKOCHT';
  @override
  String get location => 'Locatie';
  @override
  String get edit => 'Bewerken';
}

// Path: contacts.account
class _TranslationsContactsAccountNl extends TranslationsContactsAccountDe {
  _TranslationsContactsAccountNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'App-account';
  @override
  String get linked => 'Gekoppeld aan een app-account';
  @override
  String get linked_hint =>
      'Overdrachten aan dit contact komen direct in zijn app aan.';
  @override
  String get not_linked => 'Niet gekoppeld';
  @override
  String get not_linked_hint =>
      'Koppel met de contactcode van de kweker om vogels direct in zijn app over te dragen.';
  @override
  String get link => 'Koppelen';
  @override
  String get unlink => 'Ontkoppelen';
  @override
  String get link_title => 'Koppelen aan een app-account';
  @override
  String get link_body =>
      'Vraag de kweker om zijn contactcode. Hij vindt die onder Account → Mijn contactcode.';
  @override
  String get code_label => 'Contactcode';
  @override
  String get linked_done => 'Contact gekoppeld';
  @override
  String get unlinked_done => 'Koppeling verwijderd';
  @override
  String get unlink_title => 'Koppeling verwijderen?';
  @override
  String get unlink_body =>
      'Overdrachten aan dit contact lopen dan weer via code of QR-code.';
  @override
  String get my_code => 'Mijn contactcode';
  @override
  String get my_code_hint =>
      'Geef deze code aan kwekers van wie je vogels krijgt. Zij zien dan je naam en kwekersnummer en kunnen vogels direct in je app overdragen.';
  @override
  String get copy => 'Code kopiëren';
  @override
  String get copied => 'Code gekopieerd';
}

// Path: contacts.photo
class _TranslationsContactsPhotoNl extends TranslationsContactsPhotoDe {
  _TranslationsContactsPhotoNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get add => 'Foto toevoegen';
  @override
  String get change => 'Foto wijzigen';
  @override
  String get remove => 'Foto verwijderen';
  @override
  String get view => 'Foto groot bekijken';
  @override
  String get failed => 'De foto kon niet worden toegevoegd';
}

// Path: breeding_pairs.status
class _TranslationsBreedingPairsStatusNl
    extends TranslationsBreedingPairsStatusDe {
  _TranslationsBreedingPairsStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Status';
  @override
  String get active => 'Actief';
  @override
  String get paused => 'Gepauzeerd';
  @override
  String get finished => 'Beëindigd';
}

// Path: breeding_pairs.year_filter
class _TranslationsBreedingPairsYearFilterNl
    extends TranslationsBreedingPairsYearFilterDe {
  _TranslationsBreedingPairsYearFilterNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'JAAR';
  @override
  String get all => 'Alle';
}

// Path: breeding_pairs.filter
class _TranslationsBreedingPairsFilterNl
    extends TranslationsBreedingPairsFilterDe {
  _TranslationsBreedingPairsFilterNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => '${Count} kweekkoppels tonen';
  @override
  String filtered_of({required Object Total}) => 'van ${Total} kweekkoppels';
}

// Path: breeding_pairs.brood_status
class _TranslationsBreedingPairsBroodStatusNl
    extends TranslationsBreedingPairsBroodStatusDe {
  _TranslationsBreedingPairsBroodStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get active => 'actief';
  @override
  String get inactive => 'gepauzeerd';
  @override
  String get completed => 'beëindigd';
}

// Path: breeding_pairs.sort_by
class _TranslationsBreedingPairsSortByNl
    extends TranslationsBreedingPairsSortByDe {
  _TranslationsBreedingPairsSortByNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get cage => 'Volière';
  @override
  String get updated => 'Laatst gewijzigd';
  @override
  String get created => 'Aangemaakt';
}

// Path: breeding_pairs.stats
class _TranslationsBreedingPairsStatsNl
    extends TranslationsBreedingPairsStatsDe {
  _TranslationsBreedingPairsStatsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBreedingPairsStatsAbbrNl abbr =
      _TranslationsBreedingPairsStatsAbbrNl._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLabelNl label =
      _TranslationsBreedingPairsStatsLabelNl._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLegendNl legend =
      _TranslationsBreedingPairsStatsLegendNl._(_root);
}

// Path: resources.section
class _TranslationsResourcesSectionNl extends TranslationsResourcesSectionDe {
  _TranslationsResourcesSectionNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identiteit';
  @override
  String get basics => 'Basisgegevens';
  @override
  String get lifecycle => 'Levenscyclus';
  @override
  String get icon => 'Pictogram';
  @override
  String get notes => 'Notities';
  @override
  String get color => 'Kleur';
}

// Path: resources.actions
class _TranslationsResourcesActionsNl extends TranslationsResourcesActionsDe {
  _TranslationsResourcesActionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get edit => 'Bewerken';
}

// Path: resources.color_picker
class _TranslationsResourcesColorPickerNl
    extends TranslationsResourcesColorPickerDe {
  _TranslationsResourcesColorPickerNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kleur kiezen';
}

// Path: resources.field
class _TranslationsResourcesFieldNl extends TranslationsResourcesFieldDe {
  _TranslationsResourcesFieldNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Naam';
  @override
  String get required => 'Verplicht veld';
}

// Path: resources.delete
class _TranslationsResourcesDeleteNl extends TranslationsResourcesDeleteDe {
  _TranslationsResourcesDeleteNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String with_usage({required Object Usage}) =>
      '${Usage} koppelingen worden verbroken. Toch doorgaan?';
}

// Path: resources.sort
class _TranslationsResourcesSortNl extends TranslationsResourcesSortDe {
  _TranslationsResourcesSortNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Sorteren';
  @override
  late final _TranslationsResourcesSortByNl by =
      _TranslationsResourcesSortByNl._(_root);
  @override
  String get asc => 'Oplopend';
  @override
  String get desc => 'Aflopend';
}

// Path: birds.overview
class _TranslationsBirdsOverviewNl extends TranslationsBirdsOverviewDe {
  _TranslationsBirdsOverviewNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String subtitle({required Object Birds, required Object Cages}) =>
      '${Birds} vogels · ${Cages} kooien';
  @override
  String for_sale({required Object Count}) => '${Count} te koop';
  @override
  String get group_by_cage => 'Groeperen: kooi';
  @override
  String get no_cage => 'Zonder kooi';
  @override
  String get birds_label => 'Vogels';
  @override
  String get sale_badge => 'Te koop';
  @override
  String get empty => 'Geen vogels gevonden';
  @override
  String get view_grouped => 'Op volière groeperen';
  @override
  String get view_list => 'Als lijst tonen';
  @override
  String get view_table => 'Als tabel tonen';
  @override
  String get empty_none_title => 'Nog geen vogels';
  @override
  String get empty_none_message =>
      'Voeg je eerste vogel toe. Foto\'s, ouders en verkoop kun je altijd later aanvullen.';
  @override
  String get empty_filtered_message =>
      'Geen vogel past bij filter of zoekopdracht.';
  @override
  String get reset_filter => 'Filter resetten';
  @override
  String filtered_of({required Object Total}) => 'van ${Total} vogels';
}

// Path: birds.table
class _TranslationsBirdsTableNl extends TranslationsBirdsTableDe {
  _TranslationsBirdsTableNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get status => 'Status';
  @override
  String get select_all => 'Alles selecteren';
  @override
  String select_bird({required Object Ring}) => '${Ring} selecteren';
}

// Path: birds.filter
class _TranslationsBirdsFilterNl extends TranslationsBirdsFilterDe {
  _TranslationsBirdsFilterNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => '${Count} vogels tonen';
  @override
  String get sort_title => 'Sorteren';
  @override
  String get more_title => 'Meer';
  @override
  String get show_deceased => 'Overleden tonen';
  @override
  String get endangered_only => 'Alleen bedreigde soorten';
  @override
  String get reportable_only => 'Alleen meldingsplichtige soorten';
  @override
  String get show_external => 'Externe voorouders tonen';
  @override
  String get my_birds => 'Mijn vogels';
}

// Path: birds.age
class _TranslationsBirdsAgeNl extends TranslationsBirdsAgeDe {
  _TranslationsBirdsAgeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} dag',
        other: '${Count} dagen',
      );
  @override
  String months({required Object Count}) => '${Count} mnd';
  @override
  String years({required Object Count}) => '${Count} jr';
  @override
  String years_months({required Object Years, required Object Months}) =>
      '${Years} jr ${Months} mnd';
}

// Path: birds.selection
class _TranslationsBirdsSelectionNl extends TranslationsBirdsSelectionDe {
  _TranslationsBirdsSelectionNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String count({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: '1 geselecteerd',
        other: '${N} geselecteerd',
      );
  @override
  String get move_to_cage => 'Naar kooi';
  @override
  String get pick_cage => 'Kooi kiezen';
  @override
  String get export => 'Exporteren';
  @override
  String get delete => 'Verwijderen';
  @override
  String get clear => 'Selectie opheffen';
  @override
  String delete_title({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: '1 vogel verwijderen?',
        other: '${N} vogels verwijderen?',
      );
  @override
  String get delete_body =>
      'De vogels gaan met hun foto\'s en gezondheidsgegevens naar de prullenbak en zijn daar 30 dagen te herstellen.';
  @override
  String moved({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: '1 vogel verplaatst',
        other: '${N} vogels verplaatst',
      );
  @override
  String deleted({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one: '1 vogel verwijderd',
        other: '${N} vogels verwijderd',
      );
  @override
  String get compare => 'Vergelijken';
}

// Path: birds.compare
class _TranslationsBirdsCompareNl extends TranslationsBirdsCompareDe {
  _TranslationsBirdsCompareNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object N}) => 'Vergelijking (${N})';
}

// Path: pedigree.stats
class _TranslationsPedigreeStatsNl extends TranslationsPedigreeStatsDe {
  _TranslationsPedigreeStatsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get generations => 'Generaties';
  @override
  String get ancestors => 'Voorouders';
  @override
  String get descendants => 'Nakomelingen';
  @override
  String get inbreeding => 'Inteelt';
  @override
  String get no_inbreeding => 'Geen inteelt';
}

// Path: bird.tabs
class _TranslationsBirdTabsNl extends TranslationsBirdTabsDe {
  _TranslationsBirdTabsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get general => 'Algemeen';
  @override
  String get state_and_life => 'Status';
  @override
  String get breeding => 'Kweek';
  @override
  String get purchase_and_sale => 'Financiën';
}

// Path: bird.summary
class _TranslationsBirdSummaryNl extends TranslationsBirdSummaryDe {
  _TranslationsBirdSummaryNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get sex => 'Geslacht';
  @override
  String get age => 'Leeftijd';
  @override
  String get cage => 'Kooi';
  @override
  String get offspring => 'Nakomelingen';
  @override
  String get unknown => '—';
}

// Path: bird.sections
class _TranslationsBirdSectionsNl extends TranslationsBirdSectionsDe {
  _TranslationsBirdSectionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBirdSectionsIdentificationNl identification =
      _TranslationsBirdSectionsIdentificationNl._(_root);
  @override
  late final _TranslationsBirdSectionsKeepingNl keeping =
      _TranslationsBirdSectionsKeepingNl._(_root);
  @override
  late final _TranslationsBirdSectionsStatusNl status =
      _TranslationsBirdSectionsStatusNl._(_root);
  @override
  late final _TranslationsBirdSectionsSaleNl sale =
      _TranslationsBirdSectionsSaleNl._(_root);
  @override
  late final _TranslationsBirdSectionsPurchaseNl purchase =
      _TranslationsBirdSectionsPurchaseNl._(_root);
  @override
  late final _TranslationsBirdSectionsHealthNl health =
      _TranslationsBirdSectionsHealthNl._(_root);
  @override
  late final _TranslationsBirdSectionsLifeNl life =
      _TranslationsBirdSectionsLifeNl._(_root);
  @override
  late final _TranslationsBirdSectionsNotesNl notes =
      _TranslationsBirdSectionsNotesNl._(_root);
  @override
  late final _TranslationsBirdSectionsPhotosNl photos =
      _TranslationsBirdSectionsPhotosNl._(_root);
  @override
  late final _TranslationsBirdSectionsParentNl parent =
      _TranslationsBirdSectionsParentNl._(_root);
  @override
  late final _TranslationsBirdSectionsBreederNl breeder =
      _TranslationsBirdSectionsBreederNl._(_root);
  @override
  late final _TranslationsBirdSectionsChildrenNl children =
      _TranslationsBirdSectionsChildrenNl._(_root);
}

// Path: bird.profile
class _TranslationsBirdProfileNl extends TranslationsBirdProfileDe {
  _TranslationsBirdProfileNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Broedsels';
  @override
  String in_brood({required Object Day}) => 'Broedt · dag ${Day}';
  @override
  String get deceased => 'Overleden';
  @override
  String get edit => 'Bewerken';
  @override
  late final _TranslationsBirdProfileActionsNl actions =
      _TranslationsBirdProfileActionsNl._(_root);
  @override
  late final _TranslationsBirdProfileCardsNl cards =
      _TranslationsBirdProfileCardsNl._(_root);
  @override
  late final _TranslationsBirdProfileRowsNl rows =
      _TranslationsBirdProfileRowsNl._(_root);
  @override
  String get no_notes => 'Nog geen notities.';
  @override
  String get no_offspring => 'Nog geen nakomelingen.';
  @override
  String offspring_show_all({required Object Count}) => 'Alle ${Count} tonen';
  @override
  String get offspring_show_less => 'Minder tonen';
  @override
  String get no_bookings => 'Geen boekingen voor deze vogel.';
  @override
  String get timeline_empty => 'Nog geen gegevens voor de levensloop.';
  @override
  late final _TranslationsBirdProfileEventsNl events =
      _TranslationsBirdProfileEventsNl._(_root);
  @override
  String get external => 'Voorouder uit een vogelpaspoort';
  @override
  String external_from({required Object Breeder}) =>
      'Voorouder uit een vogelpaspoort · fokker ${Breeder}';
}

// Path: bird.create
class _TranslationsBirdCreateNl extends TranslationsBirdCreateDe {
  _TranslationsBirdCreateNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get origin_question => 'Waar komt de vogel vandaan?';
  @override
  late final _TranslationsBirdCreateOriginNl origin =
      _TranslationsBirdCreateOriginNl._(_root);
  @override
  String get egg_question => 'Uit welk ei?';
  @override
  String eggs_open({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} zonder vogel',
        other: '${Count} zonder vogel',
      );
  @override
  String get egg_search => 'Ring van de ouders of kooi';
  @override
  String get egg_taken =>
      'Ouders, soort, uitkomstdatum en kweker worden uit het broedsel overgenomen.';
  @override
  String get pick_parents => 'Staat er niet bij? Kies de ouders zelf';
  @override
  String get pick_egg => 'Toch uit een ei kiezen';
  @override
  String get no_eggs =>
      'Geen uitgekomen ei zonder vogel gevonden. Kies de ouders zelf.';
  @override
  String get no_match => 'Geen broedsel past bij de zoekopdracht.';
  @override
  String hatched_on({required Object Date}) => 'uitgekomen ${Date}';
  @override
  String fledged_on({required Object Date}) => 'uitgevlogen ${Date}';
  @override
  String get details => 'Over de vogel';
}

// Path: bird.owner
class _TranslationsBirdOwnerNl extends TranslationsBirdOwnerDe {
  _TranslationsBirdOwnerNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get belongs_to_other => 'Is van iemand anders';
  @override
  String get hidden_hint =>
      'Deze vogel is van iemand anders. De vogellijst verbergt hem totdat je daar het filter ‘Eigenaar’ wijzigt.';
}

// Path: pair_detail.kpi
class _TranslationsPairDetailKpiNl extends TranslationsPairDetailKpiDe {
  _TranslationsPairDetailKpiNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Broedsels';
  @override
  String get eggs => 'Eieren';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevl.';
}

// Path: brood.kpi
class _TranslationsBroodKpiNl extends TranslationsBroodKpiDe {
  _TranslationsBroodKpiNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get eggs => 'Eieren';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
}

// Path: egg.status
class _TranslationsEggStatusNl extends TranslationsEggStatusDe {
  _TranslationsEggStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Gelegd';
  @override
  String get fertilized => 'Bevrucht';
  @override
  String get unfertilized => 'Onbevrucht';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get dead => 'Gestorven';
  @override
  String get fledged => 'Uitgevlogen';
  @override
  String get in_stock => 'In bestand';
  @override
  String get unknown => 'Onbekend';
}

// Path: egg.action
class _TranslationsEggActionNl extends TranslationsEggActionDe {
  _TranslationsEggActionNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get set_ringnumber => 'Nieuw ringnummer invoeren';
}

// Path: egg.lifecycle
class _TranslationsEggLifecycleNl extends TranslationsEggLifecycleDe {
  _TranslationsEggLifecycleNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Number}) => 'Ei ${Number}';
  @override
  String get section_cycle => 'Levenscyclus';
  @override
  String get section_details => 'Details';
  @override
  String get set_date => 'Datum instellen';
  @override
  String get confirm_delete => 'Ei verwijderen?';
}

// Path: common.sale_status
class _TranslationsCommonSaleStatusNl extends TranslationsCommonSaleStatusDe {
  _TranslationsCommonSaleStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Aan-/verkoopstatus';
  @override
  String get not_for_sale => 'Niet te koop';
  @override
  String get listed => 'Te koop aangeboden';
  @override
  String get reserved => 'Gereserveerd';
  @override
  String get sold => 'Verkocht';
  @override
  String get not_for_sale_info => 'Deze vogel is momenteel niet te koop.';
  @override
  String get listed_info => 'Deze vogel wordt te koop aangeboden.';
  @override
  String get reserved_info => 'Deze vogel is gereserveerd.';
  @override
  String get sold_info => 'Deze vogel is verkocht.';
}

// Path: common.sex
class _TranslationsCommonSexNl extends TranslationsCommonSexDe {
  _TranslationsCommonSexNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Geslacht';
  @override
  String get male => 'Man';
  @override
  String get female => 'Pop';
  @override
  String get unknown => 'Onbekend';
}

// Path: common.sell
class _TranslationsCommonSellNl extends TranslationsCommonSellDe {
  _TranslationsCommonSellNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Verkoopjaar';
  @override
  String get bird => 'Vogel verkopen';
  @override
  late final _TranslationsCommonSellPriceNl price =
      _TranslationsCommonSellPriceNl._(_root);
}

// Path: common.bought
class _TranslationsCommonBoughtNl extends TranslationsCommonBoughtDe {
  _TranslationsCommonBoughtNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Aankoopjaar';
  @override
  String get from => 'Gekocht van';
  @override
  String get at => 'Gekocht op';
  @override
  String get price => 'Aankoopprijs';
}

// Path: common.sorting
class _TranslationsCommonSortingNl extends TranslationsCommonSortingDe {
  _TranslationsCommonSortingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sortering';
  @override
  String get updated => 'Laatst bijgewerkt';
  @override
  String get age => 'Leeftijd';
  @override
  String get ringnumber => 'Ringnummer';
}

// Path: common.sold
class _TranslationsCommonSoldNl extends TranslationsCommonSoldDe {
  _TranslationsCommonSoldNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get to => 'Verkocht aan';
  @override
  String get at => 'Verkocht op';
}

// Path: common.unit
class _TranslationsCommonUnitNl extends TranslationsCommonUnitDe {
  _TranslationsCommonUnitNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get m => 'm';
  @override
  String get cm => 'cm';
}

// Path: common.hint
class _TranslationsCommonHintNl extends TranslationsCommonHintDe {
  _TranslationsCommonHintNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get select => 'Kiezen';
  @override
  String get text => 'Invoeren';
}

// Path: common.search_in
class _TranslationsCommonSearchInNl extends TranslationsCommonSearchInDe {
  _TranslationsCommonSearchInNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Vogels zoeken';
  @override
  String get pairs => 'Koppels zoeken';
  @override
  String get contacts => 'Contacten zoeken';
  @override
  String get bookings => 'Boekingen zoeken';
  @override
  String get cages => 'Kooien zoeken';
  @override
  String get species => 'Soorten zoeken';
  @override
  String get colors => 'Kleuren zoeken';
  @override
  String get categories => 'Categorieën zoeken';
}

// Path: common.picker
class _TranslationsCommonPickerNl extends TranslationsCommonPickerDe {
  _TranslationsCommonPickerNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Nog geen vermeldingen';
  @override
  String get no_match => 'Niets gevonden';
  @override
  String create({required Object Name}) => '“${Name}” aanmaken';
  @override
  String get name => 'Naam';
  @override
  String get save => 'Aanmaken';
}

// Path: common.filter
class _TranslationsCommonFilterNl extends TranslationsCommonFilterDe {
  _TranslationsCommonFilterNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Filters';
  @override
  String active({required Object Count}) => 'Filters, ${Count} actief';
  @override
  String remove({required Object Name}) => 'Filter “${Name}” verwijderen';
  @override
  String get all => 'Alle';
  @override
  String get none => 'Geen';
  @override
  String get no_options => 'Geen item gevonden.';
  @override
  String column({required Object Name, required Object Value}) =>
      'Filteren op ${Name}: ${Value}';
}

// Path: common.legal
class _TranslationsCommonLegalNl extends TranslationsCommonLegalDe {
  _TranslationsCommonLegalNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get imprint => 'Colofon';
  @override
  String get privacy => 'Privacy';
}

// Path: auth.validators
class _TranslationsAuthValidatorsNl extends TranslationsAuthValidatorsDe {
  _TranslationsAuthValidatorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get email => 'Voer een geldig e-mailadres in';
  @override
  String get email_format => 'Voer een geldig e-mailadres in';
  @override
  String get password => 'Voer een wachtwoord in';
  @override
  String get password_length =>
      'Het wachtwoord moet minstens 6 tekens lang zijn';
  @override
  String get first_name => 'Voer je voornaam in';
  @override
  String get first_name_length =>
      'De voornaam moet minstens 3 tekens lang zijn';
  @override
  String get last_name => 'Voer je achternaam in';
}

// Path: csv_import.birds
class _TranslationsCsvImportBirdsNl extends TranslationsCsvImportBirdsDe {
  _TranslationsCsvImportBirdsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogels';
  @override
  String get description => 'Importeer vogels met soort,\nkleur en volière';
  @override
  String get import_title => 'Vogels uit CSV importeren';
  @override
  String get import_description =>
      'Kies een CSV-bestand met je vogelgegevens.\nSoorten, kleuren en volières worden automatisch aangemaakt als ze nog niet bestaan. Als scheidingsteken in het CSV-bestand wordt een puntkomma (;) verwacht. Het datumformaat moet yyyy-MM-dd, dd.MM.yyyy of dd/MM/yyyy zijn.';
  @override
  String import_button({required Object Count}) => '${Count} vogels importeren';
  @override
  String get item_name => 'vogels';
}

// Path: csv_import.contacts
class _TranslationsCsvImportContactsNl extends TranslationsCsvImportContactsDe {
  _TranslationsCsvImportContactsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contacten';
  @override
  String get description =>
      'Importeer contactgegevens\nzoals kwekers of kopers';
  @override
  String get import_title => 'Contacten uit CSV importeren';
  @override
  String get import_description =>
      'Kies een CSV-bestand met je contactgegevens. Als scheidingsteken in het CSV-bestand wordt een puntkomma (;) verwacht.';
  @override
  String import_button({required Object Count}) =>
      '${Count} contacten importeren';
  @override
  String get item_name => 'contacten';
}

// Path: csv_import.columns
class _TranslationsCsvImportColumnsNl extends TranslationsCsvImportColumnsDe {
  _TranslationsCsvImportColumnsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ondersteunde kolommen:';
  @override
  String get date_formats =>
      'Datumformaten: yyyy-MM-dd, dd.MM.yyyy, dd/MM/yyyy';
  @override
  String get bird_columns =>
      '• ringnumber / ring / ringnummer - Ringnummer (verplicht)\n• species / art / vogelart - Vogelsoort\n• color / farbe / colour - Kleur\n• cage / voliere / käfig - Volière\n• sex / geschlecht - Geslacht (male/female/männlich/weiblich)\n• born_at / geboren / geburtsdatum - Geboortedatum\n• father / vater - Ringnummer vader\n• mother / mutter - Ringnummer moeder\n• notes / notizen / bemerkungen - Notities';
  @override
  String get contact_columns =>
      '• firstname / vorname - Voornaam\n• name / nachname / lastname - Achternaam (minstens voor- of achternaam vereist)\n• number / nummer / kundennummer - Contactnummer\n• phone / telefon / mobil - Telefoonnummer\n• email / e-mail / mail - E-mailadres\n• address / adresse / strasse - Straat\n• city / stadt / ort - Plaats\n• postalcode / plz / zip - Postcode\n• country / land - Land\n• website / homepage / url - Website';
}

// Path: csv_import.preview
class _TranslationsCsvImportPreviewNl extends TranslationsCsvImportPreviewDe {
  _TranslationsCsvImportPreviewNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String valid({required Object Count}) => '${Count} geldig';
  @override
  String invalid({required Object Count}) => '${Count} ongeldig';
}

// Path: csv_import.table
class _TranslationsCsvImportTableNl extends TranslationsCsvImportTableDe {
  _TranslationsCsvImportTableNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get row => '#';
  @override
  String get ring_number => 'Ringnummer';
  @override
  String get species => 'Soort';
  @override
  String get color => 'Kleur';
  @override
  String get cage => 'Volière';
  @override
  String get sex => 'Geslacht';
  @override
  String get birth_date => 'Geb.datum';
  @override
  String get death_date => 'Overleden';
  @override
  String get father => 'Vader';
  @override
  String get mother => 'Moeder';
  @override
  String get breeder => 'Kweker';
  @override
  String get owner => 'Eigenaar';
  @override
  String get status => 'Status';
  @override
  String get number => 'Nummer';
  @override
  String get first_name => 'Voornaam';
  @override
  String get last_name => 'Achternaam';
  @override
  String get phone => 'Telefoon';
  @override
  String get cell_phone => 'Mobiel';
  @override
  String get email => 'E-mail';
  @override
  String get city => 'Plaats';
}

// Path: csv_import.status
class _TranslationsCsvImportStatusNl extends TranslationsCsvImportStatusDe {
  _TranslationsCsvImportStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get error => 'Fout';
  @override
  String get missing_ring_number => 'Ringnummer ontbreekt';
  @override
  String get missing_name => 'Naam ontbreekt';
  @override
  String get no_ring_number => 'Geen ringnummer';
}

// Path: csv_import.summary
class _TranslationsCsvImportSummaryNl extends TranslationsCsvImportSummaryDe {
  _TranslationsCsvImportSummaryNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get successful => 'Succesvol geïmporteerd';
  @override
  String get failed => 'Mislukt';
  @override
  String get skipped_duplicates => 'Overgeslagen (duplicaten)';
  @override
  String get skipped_invalid => 'Overgeslagen (ongeldig)';
  @override
  String get species_created => 'Nieuwe soorten aangemaakt';
  @override
  String get colors_created => 'Nieuwe kleuren aangemaakt';
  @override
  String get cages_created => 'Nieuwe volières aangemaakt';
  @override
  String get failed_imports => 'Mislukte imports';
  @override
  String get skipped_entries => 'Overgeslagen vermeldingen (duplicaten)';
}

// Path: csv_import.errors
class _TranslationsCsvImportErrorsNl extends TranslationsCsvImportErrorsDe {
  _TranslationsCsvImportErrorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get select_csv_file => 'Kies een CSV-bestand';
  @override
  String get not_csv_file => 'Het gekozen bestand is geen CSV-bestand.';
  @override
  String get could_not_read_file => 'Bestand kon niet gelezen worden';
  @override
  String get error_reading_file => 'Fout bij het lezen van het bestand';
  @override
  String get ring_number_exists => 'Ringnummer bestaat al';
  @override
  String get could_not_create_bird => 'Vogel kon niet aangemaakt worden';
  @override
  String contact_number_exists({required Object Number}) =>
      'Contactnummer "${Number}" bestaat al';
  @override
  String get could_not_create_contact => 'Contact kon niet aangemaakt worden';
}

// Path: menu.sections
class _TranslationsMenuSectionsNl extends TranslationsMenuSectionsDe {
  _TranslationsMenuSectionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get main => 'Hoofdonderdelen';
  @override
  String get insights => 'Analyse';
  @override
  String get data => 'Stamgegevens';
  @override
  String get settings => 'Instellingen';
}

// Path: menu.birds
class _TranslationsMenuBirdsNl extends TranslationsMenuBirdsDe {
  _TranslationsMenuBirdsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogels';
  @override
  String get description => 'Beheer je vogels';
}

// Path: menu.contacts
class _TranslationsMenuContactsNl extends TranslationsMenuContactsDe {
  _TranslationsMenuContactsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contacten';
  @override
  String get description => 'Beheer je contacten';
}

// Path: menu.breedings
class _TranslationsMenuBreedingsNl extends TranslationsMenuBreedingsDe {
  _TranslationsMenuBreedingsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweek';
  @override
  String get description => 'Actieve & afgeronde kweekkoppels';
  @override
  String get short => 'Kweek';
}

// Path: menu.resources
class _TranslationsMenuResourcesNl extends TranslationsMenuResourcesDe {
  _TranslationsMenuResourcesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Bronnen';
  @override
  String get description => 'Kleuren, soorten, volières';
}

// Path: menu.finances
class _TranslationsMenuFinancesNl extends TranslationsMenuFinancesDe {
  _TranslationsMenuFinancesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Financiën';
  @override
  String get description => 'Kasboek';
}

// Path: menu.csv_import
class _TranslationsMenuCsvImportNl extends TranslationsMenuCsvImportDe {
  _TranslationsMenuCsvImportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'CSV-import';
  @override
  String get description => 'Importeer gegevens uit CSV';
}

// Path: menu.account
class _TranslationsMenuAccountNl extends TranslationsMenuAccountDe {
  _TranslationsMenuAccountNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Account';
  @override
  String get description => 'Je account';
}

// Path: menu.species
class _TranslationsMenuSpeciesNl extends TranslationsMenuSpeciesDe {
  _TranslationsMenuSpeciesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Soorten';
  @override
  String get description => 'Vogelsoorten beheren';
}

// Path: menu.cages
class _TranslationsMenuCagesNl extends TranslationsMenuCagesDe {
  _TranslationsMenuCagesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Volières';
  @override
  String get description => 'Volières & kooien';
}

// Path: menu.colors
class _TranslationsMenuColorsNl extends TranslationsMenuColorsDe {
  _TranslationsMenuColorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kleuren';
  @override
  String get description => 'Kleurslagen';
}

// Path: menu.finance_categories
class _TranslationsMenuFinanceCategoriesNl
    extends TranslationsMenuFinanceCategoriesDe {
  _TranslationsMenuFinanceCategoriesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Financiële categorieën';
  @override
  String get description => 'Categorieën voor inkomsten en uitgaven';
}

// Path: menu.home
class _TranslationsMenuHomeNl extends TranslationsMenuHomeDe {
  _TranslationsMenuHomeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vandaag';
  @override
  String get description => 'Overzicht van bestand en broedsels';
}

// Path: menu.dashboard
class _TranslationsMenuDashboardNl extends TranslationsMenuDashboardDe {
  _TranslationsMenuDashboardNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Analyse';
  @override
  String get description => 'Kweek, bestand en financiën door de jaren heen';
}

// Path: menu.more
class _TranslationsMenuMoreNl extends TranslationsMenuMoreDe {
  _TranslationsMenuMoreNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Meer';
  @override
  String get description => 'Contacten, stamgegevens en instellingen';
}

// Path: menu.detail_pane
class _TranslationsMenuDetailPaneNl extends TranslationsMenuDetailPaneDe {
  _TranslationsMenuDetailPaneNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Niets geselecteerd';
  @override
  String get message => 'Selecteer links een item om de details te zien.';
}

// Path: menu.passport_import
class _TranslationsMenuPassportImportNl
    extends TranslationsMenuPassportImportDe {
  _TranslationsMenuPassportImportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogelpaspoort importeren';
  @override
  String get description => 'Een vogel van een andere kweker overnemen';
  @override
  String get short => 'Paspoort';
}

// Path: menu.trash
class _TranslationsMenuTrashNl extends TranslationsMenuTrashDe {
  _TranslationsMenuTrashNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Prullenbak';
  @override
  String get description => 'Verwijderde items 30 dagen herstellen';
}

// Path: menu.rail
class _TranslationsMenuRailNl extends TranslationsMenuRailDe {
  _TranslationsMenuRailNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get extend => 'Navigatie uitklappen';
  @override
  String get collapse => 'Navigatie inklappen';
}

// Path: dialog.discard_changes
class _TranslationsDialogDiscardChangesNl
    extends TranslationsDialogDiscardChangesDe {
  _TranslationsDialogDiscardChangesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Wijzigingen verwerpen?';
  @override
  String get content => 'Je wijzigingen worden verworpen, weet je het zeker?';
}

// Path: dialog.delete_entry
class _TranslationsDialogDeleteEntryNl extends TranslationsDialogDeleteEntryDe {
  _TranslationsDialogDeleteEntryNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get content => 'Wil je deze vermelding echt verwijderen?';
}

// Path: export.events
class _TranslationsExportEventsNl extends TranslationsExportEventsDe {
  _TranslationsExportEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String succeeded({required Object FileName}) => '"${FileName}" aangemaakt.';
  @override
  String failed({required Object Error}) => 'Export mislukt: ${Error}';
}

// Path: export.format
class _TranslationsExportFormatNl extends TranslationsExportFormatDe {
  _TranslationsExportFormatNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Formaat';
  @override
  late final _TranslationsExportFormatCsvNl csv =
      _TranslationsExportFormatCsvNl._(_root);
  @override
  late final _TranslationsExportFormatPdfNl pdf =
      _TranslationsExportFormatPdfNl._(_root);
}

// Path: export.preset
class _TranslationsExportPresetNl extends TranslationsExportPresetDe {
  _TranslationsExportPresetNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Omvang';
}

// Path: export.pdf
class _TranslationsExportPdfNl extends TranslationsExportPdfDe {
  _TranslationsExportPdfNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String page({required Object Page, required Object Total}) =>
      'Pagina ${Page} van ${Total}';
}

// Path: export.header
class _TranslationsExportHeaderNl extends TranslationsExportHeaderDe {
  _TranslationsExportHeaderNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'PDF-briefhoofd';
  @override
  String get subtitle => 'Koptekst voor geëxporteerde PDF\'s';
  @override
  String get list_empty =>
      'Nog geen briefhoofd aangemaakt. Zonder profiel gebruikt de export de naam van de lijst en je profielgegevens.';
  @override
  String get add => 'Briefhoofd aanmaken';
  @override
  String get new_name => 'Nieuw briefhoofd';
  @override
  String get none => 'Zonder briefhoofd';
  @override
  String get default_badge => 'Standaard';
  @override
  String get set_default => 'Als standaard gebruiken';
  @override
  String get delete_title => 'Briefhoofd verwijderen?';
  @override
  String delete_content({required Object Name}) =>
      '"${Name}" wordt definitief verwijderd.';
  @override
  String get deleted => 'Briefhoofd verwijderd.';
  @override
  String get saved => 'Briefhoofd opgeslagen.';
  @override
  String get name_label => 'Naam van het profiel';
  @override
  String get name_hint => 'bijv. vereniging of verkoop';
  @override
  String get section_layout => 'Indeling';
  @override
  String get section_logo => 'Logo';
  @override
  String get section_text => 'Teksten';
  @override
  String get section_meta => 'Gegevens';
  @override
  String get section_footer => 'Voettekst';
  @override
  late final _TranslationsExportHeaderLayoutNl layout =
      _TranslationsExportHeaderLayoutNl._(_root);
  @override
  late final _TranslationsExportHeaderLogoSizeNl logo_size =
      _TranslationsExportHeaderLogoSizeNl._(_root);
  @override
  String get logo_pick => 'Logo kiezen';
  @override
  String get logo_replace => 'Logo vervangen';
  @override
  String get logo_remove => 'Logo verwijderen';
  @override
  String get title_label => 'Titelregel';
  @override
  String get subtitle_label => 'Ondertitel';
  @override
  String get footer_label => 'Voettekst';
  @override
  String get address_show => 'Adresblok tonen';
  @override
  String get address_override_label => 'Eigen adresblok';
  @override
  String get address_override_hint =>
      'Leeg laten om het adres uit je profiel te gebruiken';
  @override
  String get address_from_profile => 'Uit profiel overnemen';
  @override
  String get show_date => 'Datum tonen';
  @override
  String get show_count => 'Aantal tonen';
  @override
  String get show_filter => 'Actieve filters tonen';
  @override
  String get show_breeder_number => 'Kwekernummer tonen';
  @override
  String get show_divider => 'Scheidingslijn tonen';
  @override
  String get show_page_numbers => 'Paginanummers tonen';
  @override
  String get placeholders_hint =>
      'Tik op een tijdelijke aanduiding om hem in te voegen';
  @override
  String get preview_title => 'Voorbeeld';
  @override
  String get preview_list => 'Bestandslijst';
  @override
  String get preview_filter => 'Soort: Grasparkiet';
  @override
  String get preview_browser_hint =>
      'Het voorbeeld opent als pdf in een nieuw tabblad.';
  @override
  String get preview_open => 'Voorbeeld openen';
  @override
  String get preview_failed => 'Het voorbeeld kon niet worden gemaakt.';
}

// Path: export.summary
class _TranslationsExportSummaryNl extends TranslationsExportSummaryDe {
  _TranslationsExportSummaryNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Vogels';
  @override
  String get pairs => 'Koppels';
  @override
  String get hatch_rate => 'Uitkomstpercentage';
  @override
  String get income => 'Inkomsten';
  @override
  String get expense => 'Uitgaven';
  @override
  String get net => 'Saldo';
}

// Path: export.lists
class _TranslationsExportListsNl extends TranslationsExportListsDe {
  _TranslationsExportListsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Bestandslijst';
  @override
  String get breeding_pairs => 'Kweekkoppels';
  @override
  String get finances => 'Kasboek';
}

// Path: export.file_names
class _TranslationsExportFileNamesNl extends TranslationsExportFileNamesDe {
  _TranslationsExportFileNamesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'bestandslijst';
  @override
  String get breeding_pairs => 'kweekkoppels';
  @override
  String get finances => 'kasboek';
}

// Path: export.presets
class _TranslationsExportPresetsNl extends TranslationsExportPresetsDe {
  _TranslationsExportPresetsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportPresetsBirdsNl birds =
      _TranslationsExportPresetsBirdsNl._(_root);
  @override
  late final _TranslationsExportPresetsBreedingPairsNl breeding_pairs =
      _TranslationsExportPresetsBreedingPairsNl._(_root);
  @override
  late final _TranslationsExportPresetsFinancesNl finances =
      _TranslationsExportPresetsFinancesNl._(_root);
}

// Path: export.columns
class _TranslationsExportColumnsNl extends TranslationsExportColumnsDe {
  _TranslationsExportColumnsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportColumnsBirdNl bird =
      _TranslationsExportColumnsBirdNl._(_root);
  @override
  late final _TranslationsExportColumnsBreedingPairNl breeding_pair =
      _TranslationsExportColumnsBreedingPairNl._(_root);
  @override
  late final _TranslationsExportColumnsFinanceNl finance =
      _TranslationsExportColumnsFinanceNl._(_root);
}

// Path: documents.cage_cards
class _TranslationsDocumentsCageCardsNl
    extends TranslationsDocumentsCageCardsDe {
  _TranslationsDocumentsCageCardsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kooikaarten';
  @override
  String get file_name => 'kooikaarten';
  @override
  String get print => 'Kooikaarten afdrukken';
  @override
  String get print_one => 'Kooikaart afdrukken';
  @override
  String get pair => 'Kweekpaar';
  @override
  String brood_since({required Object Date}) => 'Broedsel sinds ${Date}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} ei',
        other: '${Count} eieren',
      );
  @override
  String places({required Object Occupied, required Object Capacity}) =>
      '${Occupied} van ${Capacity} plaatsen';
  @override
  String get birds => 'Vogels';
  @override
  String get empty => 'Momenteel leeg';
  @override
  String more({required Object Count}) => '+ ${Count} meer';
  @override
  String get notes => 'Notities';
}

// Path: documents.types
class _TranslationsDocumentsTypesNl extends TranslationsDocumentsTypesDe {
  _TranslationsDocumentsTypesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDocumentsTypesProfileNl profile =
      _TranslationsDocumentsTypesProfileNl._(_root);
  @override
  late final _TranslationsDocumentsTypesPedigreeNl pedigree =
      _TranslationsDocumentsTypesPedigreeNl._(_root);
  @override
  late final _TranslationsDocumentsTypesSaleReceiptNl sale_receipt =
      _TranslationsDocumentsTypesSaleReceiptNl._(_root);
}

// Path: documents.profile
class _TranslationsDocumentsProfileNl extends TranslationsDocumentsProfileDe {
  _TranslationsDocumentsProfileNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section_general => 'Algemeen';
  @override
  String get section_lifecycle => 'Levensdata';
  @override
  String get section_origin => 'Herkomst en kweek';
  @override
  String get section_commerce => 'Aankoop en verkoop';
  @override
  String get section_notes => 'Notities';
}

// Path: documents.pedigree
class _TranslationsDocumentsPedigreeNl extends TranslationsDocumentsPedigreeDe {
  _TranslationsDocumentsPedigreeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get statement =>
      'Hierbij wordt bevestigd dat de afstamming van de hierboven genoemde vogel naar beste weten correct is weergegeven.';
  @override
  String get breeder => 'Kweker';
  @override
  String get breeder_number => 'Kwekersnummer';
  @override
  String get signature => 'Plaats, datum, handtekening van de kweker';
}

// Path: documents.receipt
class _TranslationsDocumentsReceiptNl extends TranslationsDocumentsReceiptDe {
  _TranslationsDocumentsReceiptNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get seller => 'Overdragende partij';
  @override
  String get buyer => 'Ontvangende partij';
  @override
  String get bird_data => 'Gegevens van de vogel';
  @override
  String get price => 'Prijs';
  @override
  String get date => 'Datum van overdracht';
  @override
  String get statement =>
      'De hierboven beschreven vogel wordt tegen de genoemde prijs overgedragen aan de ontvangende partij. De vogel verkeert op het moment van overdracht in goede gezondheid.';
  @override
  String get signature_seller =>
      'Plaats, datum, handtekening overdragende partij';
  @override
  String get signature_buyer =>
      'Plaats, datum, handtekening ontvangende partij';
}

// Path: home.tasks
class _TranslationsHomeTasksNl extends TranslationsHomeTasksDe {
  _TranslationsHomeTasksNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vandaag te doen';
}

// Path: home.stats
class _TranslationsHomeStatsNl extends TranslationsHomeStatsDe {
  _TranslationsHomeStatsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Vogels in bestand';
  @override
  String get pairs => 'Actieve koppels';
  @override
  String get eggs => 'Eieren in broed';
  @override
  String get month_net => 'Saldo deze maand';
  @override
  String for_sale({required Object Count}) => '${Count} te koop';
}

// Path: home.actions
class _TranslationsHomeActionsNl extends TranslationsHomeActionsDe {
  _TranslationsHomeActionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get add_bird => 'Vogel toevoegen';
  @override
  String get add_booking => 'Boeking toevoegen';
}

// Path: home.hatches
class _TranslationsHomeHatchesNl extends TranslationsHomeHatchesDe {
  _TranslationsHomeHatchesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verwacht uitkomen';
  @override
  String egg({required Object Number}) => 'Ei ${Number}';
  @override
  String of_clutch({required Object Count}) => 'van ${Count}';
  @override
  String get today => 'vandaag';
  @override
  String in_days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'over ${Count} dag',
        other: 'over ${Count} dagen',
      );
  @override
  String overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} dag te laat',
        other: '${Count} dagen te laat',
      );
  @override
  String get calendar => 'Kalender';
  @override
  String get tomorrow => 'morgen';
}

// Path: home.broods
class _TranslationsHomeBroodsNl extends TranslationsHomeBroodsDe {
  _TranslationsHomeBroodsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Lopende broedsels';
  @override
  String day({required Object Day}) => 'Dag ${Day}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} ei',
        other: '${Count} eieren',
      );
  @override
  String progress({required Object Day, required Object Total}) =>
      'Dag ${Day} van ${Total}';
  @override
  String hatch_overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'Uitkomen ${Count} dag te laat',
        other: 'Uitkomen ${Count} dagen te laat',
      );
  @override
  String rearing({required Object Day, required Object Total}) =>
      'Nestjongen · dag ${Day} van ${Total}';
  @override
  String rearing_day({required Object Day}) => 'Nestjongen · dag ${Day}';
  @override
  String get finished => 'Alle eieren afgehandeld – broedsel beëindigen?';
  @override
  String chicks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} kuiken',
        other: '${Count} kuikens',
      );
}

// Path: home.empty
class _TranslationsHomeEmptyNl extends TranslationsHomeEmptyDe {
  _TranslationsHomeEmptyNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Er loopt geen broedsel';
  @override
  String get body =>
      'Start een broedsel bij een kweekkoppel, dan zie je hier wanneer de kuikens uitkomen.';
  @override
  String get action => 'Naar kweken';
}

// Path: home.hero
class _TranslationsHomeHeroNl extends TranslationsHomeHeroDe {
  _TranslationsHomeHeroNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String hatches_week({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} kuiken deze week',
        other: '${Count} kuikens deze week',
      );
  @override
  String tasks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: '${Count} taak bij het nest',
        other: '${Count} taken bij het nest',
      );
}

// Path: calendar.empty
class _TranslationsCalendarEmptyNl extends TranslationsCalendarEmptyDe {
  _TranslationsCalendarEmptyNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Geen data';
  @override
  String get body =>
      'Zodra eieren zijn vastgelegd en de soort een broed- en nestduur heeft, verschijnen hier de data voor uitkomen en uitvliegen.';
}

// Path: reminders.kind
class _TranslationsRemindersKindNl extends TranslationsRemindersKindDe {
  _TranslationsRemindersKindNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get candling => 'Schouwen';
  @override
  String get hatch => 'Uitkomen verwacht';
  @override
  String get ringing => 'Ringen';
  @override
  String get fledge => 'Uitvliegen verwacht';
}

// Path: reminders.settings
class _TranslationsRemindersSettingsNl extends TranslationsRemindersSettingsDe {
  _TranslationsRemindersSettingsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Herinneringen';
  @override
  String get enabled_title => 'Kweekherinneringen';
  @override
  String get enabled_subtitle =>
      '\'s Ochtends een melding als er iets te doen is bij het nest';
  @override
  String get time => 'Tijd';
  @override
  String candling_day({required Object Day}) => 'Op dag ${Day} na het leggen';
  @override
  String ringing_day({required Object Day}) => 'Op dag ${Day} na het uitkomen';
  @override
  String get hatch_hint => 'Volgens de broedduur van de soort';
  @override
  String get fledge_hint => 'Volgens de nestduur van de soort';
  @override
  String get earlier => 'Een dag eerder';
  @override
  String get later => 'Een dag later';
  @override
  String get permission_denied =>
      'Meldingen zijn geblokkeerd voor de app. Sta ze toe in de systeeminstellingen.';
}

// Path: stats.kpi
class _TranslationsStatsKpiNl extends TranslationsStatsKpiDe {
  _TranslationsStatsKpiNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get clutches => 'Legsels';
  @override
  String get laid => 'Eieren';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
}

// Path: stats.rate
class _TranslationsStatsRateNl extends TranslationsStatsRateDe {
  _TranslationsStatsRateNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get fertility => 'Bevruchting';
  @override
  String get hatch => 'Uitkomst';
  @override
  String get rearing => 'Opfok';
}

// Path: stats.empty
class _TranslationsStatsEmptyNl extends TranslationsStatsEmptyDe {
  _TranslationsStatsEmptyNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nog geen legsels';
  @override
  String get body =>
      'Zodra broedsels met eieren zijn vastgelegd, zie je hier hoe succesvol je koppels zijn.';
}

// Path: dashboard.column
class _TranslationsDashboardColumnNl extends TranslationsDashboardColumnDe {
  _TranslationsDashboardColumnNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Jaar';
  @override
  String get bred => 'Eigen kweek';
  @override
  String get bought => 'Gekocht';
  @override
  String get sold => 'Verkocht';
  @override
  String get died => 'Gestorven';
  @override
  String get stock => 'Bestand';
  @override
  String get income => 'Inkomsten';
  @override
  String get expense => 'Uitgaven';
  @override
  String get balance => 'Saldo';
}

// Path: dashboard.empty
class _TranslationsDashboardEmptyNl extends TranslationsDashboardEmptyDe {
  _TranslationsDashboardEmptyNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nog niets te analyseren';
  @override
  String get body =>
      'Zodra er vogels, broedsels of boekingen zijn vastgelegd, zie je hier hoe je kweek zich door de jaren heen ontwikkelt.';
}

// Path: health.kind
class _TranslationsHealthKindNl extends TranslationsHealthKindDe {
  _TranslationsHealthKindNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get weight => 'Gewicht';
  @override
  String get medication => 'Medicijn';
  @override
  String get vaccination => 'Vaccinatie';
  @override
  String get illness => 'Ziekte';
  @override
  String get care => 'Verzorging';
}

// Path: health.field
class _TranslationsHealthFieldNl extends TranslationsHealthFieldDe {
  _TranslationsHealthFieldNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Datum';
  @override
  String get weight => 'Gewicht';
  @override
  String get weight_missing => 'Vul een gewicht in.';
  @override
  String get name_medication => 'Medicijn';
  @override
  String get name_vaccination => 'Vaccin';
  @override
  String get name_illness => 'Bevinding';
  @override
  String get name_care => 'Maatregel';
  @override
  String get name_missing => 'Vul dit veld in.';
  @override
  String get dose => 'Dosis';
  @override
  String get dose_hint => 'bijv. 2 druppels in het drinkwater';
  @override
  String get ends_at => 'Behandeling tot';
  @override
  String get single_dose => 'Eenmalige dosis';
}

// Path: health.card
class _TranslationsHealthCardNl extends TranslationsHealthCardDe {
  _TranslationsHealthCardNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get none =>
      'Nog niets vastgelegd. Tik op + om gewicht, medicijnen, vaccinaties, ziektes of verzorging te noteren.';
  @override
  String get weight => 'Gewicht';
  @override
  String get vaccination => 'Laatste vaccinatie';
  @override
  String get history => 'Verloop';
}

// Path: health.empty
class _TranslationsHealthEmptyNl extends TranslationsHealthEmptyDe {
  _TranslationsHealthEmptyNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nog geen invoer';
  @override
  String get body =>
      'Leg gewicht, medicijnen, vaccinaties, ziektes en verzorging vast, zodat je het verloop ziet.';
}

// Path: passport.sheet
class _TranslationsPassportSheetNl extends TranslationsPassportSheetDe {
  _TranslationsPassportSheetNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogel overdragen';
  @override
  String get subtitle =>
      'Maakt een vogelpaspoort-bestand om te delen via messenger, e-mail of AirDrop.';
  @override
  String get contents => 'Inhoud';
  @override
  String get lifecycle => 'Levensloop (uitkomen, uitvliegen, overlijden)';
  @override
  String get brood => 'Legdatum';
  @override
  String get health => 'Gezondheidsgegevens';
  @override
  String get images => 'Foto’s';
  @override
  String get notes => 'Notities';
  @override
  String get notes_hint => 'Vaak privé, daarom standaard uit.';
  @override
  String get ancestors => 'Voorouders';
  @override
  String get generations => 'Generaties';
  @override
  String get detail_basic => 'Basisgegevens';
  @override
  String get detail_full => 'Volledig';
  @override
  String get detail_hint =>
      'Basisgegevens: ringnummer, soort, kleur, geslacht, uitkomstjaar, kweker.';
  @override
  String get sale => 'Verkoop';
  @override
  String get price => 'Prijs (optioneel)';
  @override
  String get mark_sold => 'Als verkocht markeren';
  @override
  String get book_income => 'Als inkomst boeken';
  @override
  String get category => 'Categorie';
  @override
  String get action => 'Vogelpaspoort maken';
  @override
  String get delivery_file => 'Als bestand';
  @override
  String get delivery_link => 'Via link en QR-code';
  @override
  String get link_hint =>
      'De koper heeft een gratis account nodig. De vogel wordt pas als verkocht gemarkeerd en geboekt als hij de overdracht accepteert.';
  @override
  String get action_link => 'Link maken';
  @override
  String get recipient => 'Ontvanger';
  @override
  String get recipient_anyone => 'Iedereen met de code of QR-code';
  @override
  String get direct_hint =>
      'De overdracht verschijnt direct in de app van de ontvanger. Als verkocht gemarkeerd en geboekt wordt pas als hij die accepteert.';
  @override
  String get action_direct => 'Overdracht verzenden';
}

// Path: passport.export
class _TranslationsPassportExportNl extends TranslationsPassportExportDe {
  _TranslationsPassportExportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get shared => 'Vogelpaspoort gedeeld';
  @override
  String get failed => 'Het vogelpaspoort kon niet worden gemaakt.';
  @override
  String income_title({required Object Ring}) => 'Verkoop ${Ring}';
}

// Path: passport.import
class _TranslationsPassportImportNl extends TranslationsPassportImportDe {
  _TranslationsPassportImportNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vogelpaspoort importeren';
  @override
  String get intro =>
      'Kies een vogelpaspoort-bestand (.bbpass.zip) dat je van een andere kweker hebt gekregen. Voor het importeren zie je wat wordt overgenomen.';
  @override
  String get pick => 'Bestand kiezen';
  @override
  String get not_a_passport => 'Dit bestand is geen vogelpaspoort.';
  @override
  String get newer_format =>
      'Dit vogelpaspoort komt uit een nieuwere app-versie. Werk de app bij.';
  @override
  String get damaged => 'Het vogelpaspoort is beschadigd.';
  @override
  String get failed => 'Het importeren is mislukt. Er is niets overgenomen.';
  @override
  String get already_imported => 'Deze vogel staat al in je gegevens.';
  @override
  String get takes_over =>
      'Deze vogel was tot nu toe als voorouder opgeslagen en wordt nu in je bestand opgenomen.';
  @override
  String from({required Object Name}) => 'Van ${Name}';
  @override
  String get contents => 'Inhoud';
  @override
  String ancestors({required Object Count}) => 'Voorouders: ${Count}';
  @override
  String images({required Object Count}) => 'Foto’s: ${Count}';
  @override
  String health({required Object Count}) => 'Gezondheidsitems: ${Count}';
  @override
  String known({required Object Count}) =>
      'Al aanwezig en hergebruikt: ${Count} voorouders';
  @override
  String get matches => 'Mogelijke overeenkomsten';
  @override
  String match({required Object Ring}) =>
      '${Ring} staat al in je gegevens. Koppelen?';
  @override
  String new_species({required Object Name}) => 'Nieuwe soort: ${Name}';
  @override
  String new_color({required Object Name}) => 'Nieuwe kleur: ${Name}';
  @override
  String get seller => 'Verkoper';
  @override
  String get seller_new => 'Als nieuw contact toevoegen';
  @override
  String get seller_none => 'Niet opslaan';
  @override
  String get price => 'Prijs';
  @override
  String get book_expense => 'Als uitgave boeken';
  @override
  String expense_title({required Object Ring}) => 'Aankoop ${Ring}';
  @override
  String get no_category =>
      'Maak eerst een uitgavencategorie aan om de aankoop te boeken.';
  @override
  String get confirm => 'Importeren';
  @override
  String done({required Object Ring}) => '${Ring} is overgenomen.';
}

// Path: trash.kinds
class _TranslationsTrashKindsNl extends TranslationsTrashKindsDe {
  _TranslationsTrashKindsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Vogel';
  @override
  String get breeding_pair => 'Kweekpaar';
  @override
  String get brood => 'Broedsel';
  @override
  String get contact => 'Contact';
}

// Path: transfer.share
class _TranslationsTransferShareNl extends TranslationsTransferShareDe {
  _TranslationsTransferShareNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Overdracht klaar';
  @override
  String get code_label => 'Overdrachtscode';
  @override
  String valid_until({required Object Date}) => 'Geldig tot ${Date}';
  @override
  String get instructions =>
      'De koper opent ‘Overdracht accepteren’ in Birdbreeder en voert de code in.';
  @override
  String get copy => 'Code kopiëren';
  @override
  String get copied => 'Gekopieerd';
  @override
  String get share => 'Delen';
  @override
  String share_text({required Object Code}) =>
      'Ik draag een vogel aan je over in Birdbreeder. Open ‘Overdracht accepteren’ en voer deze code in: ${Code}';
  @override
  String share_text_link({required Object Link, required Object Code}) =>
      'Ik draag een vogel aan je over in Birdbreeder: ${Link} (code ${Code})';
  @override
  String get done => 'Klaar';
}

// Path: transfer.list
class _TranslationsTransferListNl extends TranslationsTransferListDe {
  _TranslationsTransferListNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mijn overdrachten';
  @override
  String get tab_outgoing => 'Overgedragen';
  @override
  String get tab_received => 'Ontvangen';
  @override
  String get empty_outgoing => 'Geen open overdrachten';
  @override
  String get empty_received => 'Nog geen geaccepteerde overdrachten';
  @override
  String status_open({required Object Date}) => 'Open tot ${Date}';
  @override
  String status_accepted({required Object Date}) => 'Geaccepteerd op ${Date}';
  @override
  String get show_code => 'Code tonen';
  @override
  String get revoke => 'Intrekken';
  @override
  String get revoke_title => 'Overdracht intrekken?';
  @override
  String get revoke_body => 'De code werkt daarna niet meer.';
  @override
  String get revoked => 'Overdracht ingetrokken';
  @override
  String get import_again => 'Importeren';
  @override
  String reconciled({required Object Count}) =>
      'Geaccepteerde overdrachten verwerkt: ${Count}';
  @override
  String get unknown_bird => 'Vogel';
  @override
  String tab_received_new({required Object Count}) =>
      'Ontvangen (${Count} nieuw)';
  @override
  String to({required Object Name}) => 'aan ${Name}';
  @override
  String from({required Object Name}) => 'van ${Name}';
  @override
  String get accept => 'Accepteren';
}

// Path: transfer.accept
class _TranslationsTransferAcceptNl extends TranslationsTransferAcceptDe {
  _TranslationsTransferAcceptNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Overdracht accepteren';
  @override
  String get code => 'Overdrachtscode';
  @override
  String get code_hint => 'bijv. ABCDE-FGHJK';
  @override
  String get code_invalid => 'De code heeft 10 tekens';
  @override
  String get share_profile =>
      'Mijn naam en kwekersnummer naar de verkoper sturen';
  @override
  String get action => 'Accepteren en importeren';
  @override
  String get scan => 'QR-code scannen';
  @override
  String get sign_in_hint =>
      'Meld je aan met je account om de overdracht te accepteren. Zonder account kun je de vogel als bestand downloaden op de overdrachtspagina.';
  @override
  String get sign_in => 'Aanmelden';
}

// Path: transfer.events
class _TranslationsTransferEventsNl extends TranslationsTransferEventsDe {
  _TranslationsTransferEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Overdracht gemaakt';
  @override
  String get failed => 'De overdracht kon niet worden gemaakt';
  @override
  String get created_direct =>
      'Overdracht verzonden. Die verschijnt direct in de app van de ontvanger.';
}

// Path: transfer.errors
class _TranslationsTransferErrorsNl extends TranslationsTransferErrorsDe {
  _TranslationsTransferErrorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get rate_limited => 'Te veel pogingen. Probeer het later opnieuw';
  @override
  String get too_many_open =>
      'Je hebt al 50 open overdrachten. Trek er eerst een in';
  @override
  String get unknown_code => 'Deze code bestaat niet';
  @override
  String get own_transfer => 'Dit is je eigen overdracht';
  @override
  String get not_open =>
      'Deze overdracht is verlopen, ingetrokken of al geaccepteerd';
  @override
  String get not_signed_in => 'Log opnieuw in';
  @override
  String get network =>
      'De server is niet bereikbaar. Controleer je internetverbinding';
  @override
  String get unknown => 'Dat is niet gelukt. Probeer het opnieuw';
  @override
  String get not_linked => 'Dit contact is aan geen app-account gekoppeld';
}

// Path: transfer.scan
class _TranslationsTransferScanNl extends TranslationsTransferScanDe {
  _TranslationsTransferScanNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'QR-code scannen';
  @override
  String get hint => 'Richt de camera op de QR-code van de overdracht.';
  @override
  String get not_a_transfer => 'Dit is geen overdrachtscode.';
  @override
  String get no_camera =>
      'Geen toegang tot de camera. Sta het toe in de instellingen of voer de code in.';
}

// Path: transfer.link
class _TranslationsTransferLinkNl extends TranslationsTransferLinkDe {
  _TranslationsTransferLinkNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get no_account =>
      'Overdrachten met een code vereisen een online account. Download de vogel als bestand op de overdrachtspagina.';
}

// Path: bestands.errors
class _TranslationsBestandsErrorsNl extends TranslationsBestandsErrorsDe {
  _TranslationsBestandsErrorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get unknown_code => 'Deze code bestaat niet.';
  @override
  String get not_open => 'De code is al gebruikt of verlopen.';
  @override
  String get own => 'Dit is een code voor je eigen bestand.';
  @override
  String get not_owner => 'Alleen de eigenaar mag dit.';
  @override
  String get rate_limited => 'Te veel pogingen. Wacht even.';
  @override
  String get network => 'Geen verbinding met de server.';
  @override
  String get unknown => 'Dat is niet gelukt. Probeer het opnieuw.';
}

// Path: demo_data.species
class _TranslationsDemoDataSpeciesNl extends TranslationsDemoDataSpeciesDe {
  _TranslationsDemoDataSpeciesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get canary => 'Kanarie';
  @override
  String get zebra_finch => 'Zebravink';
  @override
  String get budgerigar => 'Grasparkiet';
}

// Path: demo_data.colors
class _TranslationsDemoDataColorsNl extends TranslationsDemoDataColorsDe {
  _TranslationsDemoDataColorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get yellow => 'Geel';
  @override
  String get intense_red => 'Rood intensief';
  @override
  String get green => 'Groen';
  @override
  String get grey => 'Grijs';
  @override
  String get white => 'Wit';
  @override
  String get sky_blue => 'Hemelsblauw';
}

// Path: demo_data.cages
class _TranslationsDemoDataCagesNl extends TranslationsDemoDataCagesDe {
  _TranslationsDemoDataCagesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String breeding_box({required Object Name}) => 'Broedkooi ${Name}';
  @override
  String get flight_aviary => 'Vliegvolière';
  @override
  String get young_aviary => 'Jongenvolière';
  @override
  String get quarantine => 'Quarantaine';
}

// Path: demo_data.rooms
class _TranslationsDemoDataRoomsNl extends TranslationsDemoDataRoomsDe {
  _TranslationsDemoDataRoomsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get breeding_room => 'Broedruimte';
  @override
  String get bird_room => 'Vogelkamer';
  @override
  String get basement => 'Kelder';
}

// Path: demo_data.death
class _TranslationsDemoDataDeathNl extends TranslationsDemoDataDeathDe {
  _TranslationsDemoDataDeathNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get cause => 'Luchtweginfectie';
  @override
  String get note => 'Overleden na een korte ziekte.';
}

// Path: demo_data.categories
class _TranslationsDemoDataCategoriesNl
    extends TranslationsDemoDataCategoriesDe {
  _TranslationsDemoDataCategoriesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get feed => 'Voer & toebehoren';
  @override
  String get vet => 'Dierenarts';
  @override
  String get purchases => 'Vogelaankoop';
  @override
  String get sales => 'Vogelverkoop';
}

// Path: demo_data.bookings
class _TranslationsDemoDataBookingsNl extends TranslationsDemoDataBookingsDe {
  _TranslationsDemoDataBookingsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get canary_feed => 'Kanariezaad 5 kg';
  @override
  String get egg_feed => 'Eivoer en kiemzaad';
  @override
  String get nest_material => 'Nestmateriaal en nestkommen';
  @override
  String get checkup => 'Gezondheidscontrole van de vogels';
  @override
  String get budgerigar_hen => 'Grasparkietpop';
  @override
  String get canary_hen_sale => 'Verkoop kanariepop';
  @override
  String get zebra_finch_pair => 'Koppel zebravinken';
  @override
  String get budgerigar_cock => 'Grasparkietman';
}

// Path: demo_data.health
class _TranslationsDemoDataHealthNl extends TranslationsDemoDataHealthDe {
  _TranslationsDemoDataHealthNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get deworming => 'Ontworming';
  @override
  String get deworming_dose => '1 druppel in de nek';
  @override
  String get pox_vaccination => 'Pokkenvaccinatie';
  @override
  String get cold => 'Lichte verkoudheid';
  @override
  String get cold_note => 'Na drie dagen onder de warmtelamp weer fit.';
  @override
  String get claws => 'Nagels geknipt';
}

// Path: finances.categories.filters
class _TranslationsFinancesCategoriesFiltersNl
    extends TranslationsFinancesCategoriesFiltersDe {
  _TranslationsFinancesCategoriesFiltersNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Alle';
  @override
  String get income => 'Inkomsten';
  @override
  String get expense => 'Uitgaven';
}

// Path: finances.categories.groups
class _TranslationsFinancesCategoriesGroupsNl
    extends TranslationsFinancesCategoriesGroupsDe {
  _TranslationsFinancesCategoriesGroupsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Inkomsten';
  @override
  String get expense => 'Uitgaven';
}

// Path: finances.categories.kind_singular
class _TranslationsFinancesCategoriesKindSingularNl
    extends TranslationsFinancesCategoriesKindSingularDe {
  _TranslationsFinancesCategoriesKindSingularNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Inkomst';
  @override
  String get expense => 'Uitgave';
}

// Path: finances.categories.pill
class _TranslationsFinancesCategoriesPillNl
    extends TranslationsFinancesCategoriesPillDe {
  _TranslationsFinancesCategoriesPillNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get income => '↑ INKOMSTEN';
  @override
  String get expense => '↓ UITGAVEN';
}

// Path: finances.categories.detail
class _TranslationsFinancesCategoriesDetailNl
    extends TranslationsFinancesCategoriesDetailDe {
  _TranslationsFinancesCategoriesDetailNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get bookings_label => 'Boekingen';
  @override
  String get six_months => '6 maanden';
  @override
  String get avg_per_month => 'Ø per maand';
  @override
  String get recent_bookings => 'Laatste boekingen';
  @override
  String get no_bookings => 'Geen boekingen';
  @override
  String get last_six_months_label => 'laatste 6 maanden';
  @override
  String get course_six_months => 'Verloop · 6 maanden';
}

// Path: finances.categories.months_short
class _TranslationsFinancesCategoriesMonthsShortNl
    extends TranslationsFinancesCategoriesMonthsShortDe {
  _TranslationsFinancesCategoriesMonthsShortNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get dec => 'dec';
  @override
  String get jan => 'jan';
  @override
  String get feb => 'feb';
  @override
  String get mar => 'mrt';
  @override
  String get apr => 'apr';
  @override
  String get may => 'mei';
}

// Path: account.online.events
class _TranslationsAccountOnlineEventsNl
    extends TranslationsAccountOnlineEventsDe {
  _TranslationsAccountOnlineEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get signed_in => 'Ingelogd';
  @override
  String get signed_out => 'Uitgelogd';
  @override
  String get deleted => 'Je account is verwijderd';
  @override
  String confirmation_sent({required Object Email}) =>
      'We hebben een bevestigingsmail gestuurd naar ${Email}';
  @override
  String get password_reset_sent => 'We hebben de code verstuurd';
  @override
  String get password_changed => 'Je nieuwe wachtwoord is opgeslagen';
}

// Path: account.online.errors
class _TranslationsAccountOnlineErrorsNl
    extends TranslationsAccountOnlineErrorsDe {
  _TranslationsAccountOnlineErrorsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get invalid_credentials => 'E-mailadres of wachtwoord is onjuist';
  @override
  String get email_not_confirmed => 'Bevestig eerst je e-mailadres';
  @override
  String get email_taken => 'Er bestaat al een account met dit e-mailadres';
  @override
  String get weak_password => 'Het wachtwoord is te zwak';
  @override
  String get invalid_email => 'Het e-mailadres is ongeldig';
  @override
  String get rate_limited => 'Te veel pogingen. Probeer het later opnieuw';
  @override
  String get network =>
      'De server is niet bereikbaar. Controleer je internetverbinding';
  @override
  String get not_signed_in => 'Log opnieuw in';
  @override
  String get unknown => 'Dat is niet gelukt. Probeer het opnieuw';
  @override
  String get invalid_code => 'De code is onjuist of verlopen';
}

// Path: account.online.sync
class _TranslationsAccountOnlineSyncNl extends TranslationsAccountOnlineSyncDe {
  _TranslationsAccountOnlineSyncNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Synchronisatie';
  @override
  String get not_linked => 'Nog niet ingeschakeld op dit apparaat';
  @override
  String get syncing => 'Bezig met synchroniseren …';
  @override
  String get up_to_date => 'Bijgewerkt';
  @override
  String synced_at({required Object Time}) => 'Bijgewerkt · ${Time}';
  @override
  String failed({required Object Time}) =>
      'Server niet bereikbaar, nieuwe poging om ${Time}';
  @override
  String get sign_in_required => 'Meld je opnieuw aan';
  @override
  String get sync_now => 'Nu synchroniseren';
  @override
  String get turn_on => 'Inschakelen';
  @override
  String get outdated =>
      'Deze appversie wordt niet meer ondersteund. Werk de app bij; je wijzigingen blijven bewaard.';
  @override
  String get outdated_web =>
      'Een nieuwe versie is nodig: laad de pagina opnieuw. Je wijzigingen blijven bewaard.';
  @override
  String get update => 'Bijwerken';
  @override
  String get gone =>
      'Je bestand bestaat niet meer op de server. Je gegevens zijn op dit apparaat gebleven; zet de synchronisatie aan om ze opnieuw te uploaden.';
  @override
  String get resync_required =>
      'Dit apparaat was te lang offline. Laad het bestand opnieuw van de server zodat het weer synchroniseert. Eerst wordt een back-up gemaakt.';
  @override
  String get reload => 'Opnieuw laden';
}

// Path: account.online.link
class _TranslationsAccountOnlineLinkNl extends TranslationsAccountOnlineLinkDe {
  _TranslationsAccountOnlineLinkNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Synchronisatie inschakelen';
  @override
  String upload_body({required Object Birds, required Object Records}) =>
      'Je kweek met ${Birds} actieve vogels en ${Records} items wordt aan je account gekoppeld en geüpload. Daarna zie je hem op al je apparaten.';
  @override
  String adopt_body({required Object Records}) =>
      'Op dit apparaat staan ${Records} items, bijvoorbeeld uit een back-up, en je account heeft al een kweek. Bij het samenvoegen komen de items van hier bij de kweek in je account. Je ziet vooraf wat er verandert.';
  @override
  String get discard_local => 'Gegevens hier weggooien';
  @override
  String get discard_title => 'Gegevens op dit apparaat weggooien?';
  @override
  String discard_body({required Object Records}) =>
      'De ${Records} items op dit apparaat worden vervangen door de kweek uit je account.';
  @override
  String get adopt_body_empty =>
      'Je account heeft al een kweek. Die wordt op dit apparaat geladen.';
  @override
  String get backup_note =>
      'Eerst wordt automatisch een back-up van de gegevens op dit apparaat gemaakt.';
  @override
  String get no_backup_warning =>
      'In de browser is er geen back-up. De gegevens in deze browser gaan verloren.';
  @override
  String get confirm_upload => 'Uploaden en inschakelen';
  @override
  String get confirm_adopt => 'Kweek laden';
  @override
  String over_limit({required Object Birds, required Object Limit}) =>
      'Je kweek heeft ${Birds} actieve vogels; je abonnement bevat er ${Limit}. Alles wordt gesynchroniseerd en blijft bewerkbaar; voor nieuwe actieve vogels heb je een groter abonnement nodig.';
  @override
  String uploading({required Object Sent, required Object Total}) =>
      'Uploaden … ${Sent} van ${Total}';
  @override
  String get adopting => 'Kweek wordt geladen …';
  @override
  String get done => 'Synchronisatie is ingeschakeld.';
  @override
  String get done_pending =>
      'Synchronisatie is ingeschakeld. De rest wordt op de achtergrond geüpload zodra de verbinding terug is.';
  @override
  String get failed =>
      'Dat is niet gelukt. Controleer je internetverbinding en probeer het opnieuw.';
  @override
  String get retry => 'Opnieuw proberen';
  @override
  String get close => 'Klaar';
  @override
  String get merge_offer => 'Samenvoegen …';
  @override
  String merge_differing({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one:
            'Bij 1 daarvan wijken gegevens af. Daar blijft de versie in je account gelden.',
        other:
            'Bij ${N} daarvan wijken gegevens af. Daar blijft de versie in je account gelden.',
      );
  @override
  String get confirm_merge => 'Samenvoegen';
  @override
  String get merging => 'Bezig met samenvoegen …';
  @override
  String get back => 'Terug';
  @override
  String merge_added({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one:
            '1 item van dit apparaat wordt toegevoegd aan de kweek in je account.',
        other:
            '${N} items van dit apparaat worden toegevoegd aan de kweek in je account.',
      );
  @override
  String merge_matched({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        n,
        one:
            '1 item staat er al, bijvoorbeeld een vogel met hetzelfde ringnummer of een soort met dezelfde naam.',
        other:
            '${N} items staan er al, bijvoorbeeld vogels met hetzelfde ringnummer of soorten met dezelfde naam.',
      );
  @override
  String get merge_no_backup =>
      'In de browser is er geen back-up. Afwijkende gegevens op dit apparaat gaan verloren.';
  @override
  String get overwrite_body =>
      'De gegevens op dit apparaat zijn een andere versie van je bestand, bijvoorbeeld uit een back-up. Welke versie moet gelden? Items die alleen in je account staan, blijven in beide gevallen bewaard.';
  @override
  String get confirm_overwrite => 'Versie van dit apparaat';
  @override
  String get keep_account => 'Versie uit het account';
}

// Path: account.online.plan
class _TranslationsAccountOnlinePlanNl extends TranslationsAccountOnlinePlanDe {
  _TranslationsAccountOnlinePlanNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Plan}) => 'Abonnement: ${Plan}';
  @override
  String active_of({required Object Count, required Object Max}) =>
      '${Count} van ${Max} actieve vogels';
  @override
  String active_unlimited({required Object Count}) => '${Count} actieve vogels';
  @override
  String get limit_reached =>
      'Limiet bereikt: nieuwe actieve vogels kun je weer toevoegen met een groter abonnement, of nadat je vogels hebt verkocht of verwijderd. Al het andere werkt zoals altijd.';
  @override
  late final _TranslationsAccountOnlinePlanNamesNl names =
      _TranslationsAccountOnlinePlanNamesNl._(_root);
  @override
  String bird_blocked({required Object Limit}) =>
      'Je abonnement staat ${Limit} actieve vogels toe. Verkoop of verwijder vogels of kies een ander abonnement om nieuwe toe te voegen.';
}

// Path: account.online.duplicates
class _TranslationsAccountOnlineDuplicatesNl
    extends TranslationsAccountOnlineDuplicatesDe {
  _TranslationsAccountOnlineDuplicatesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mogelijke dubbele items';
  @override
  String get none => 'Geen dubbele items gevonden.';
  @override
  String get intro =>
      'Deze items zijn los van elkaar op twee apparaten aangemaakt en lijken hetzelfde. Kies het item dat je wilt houden. Alle verwijzingen gaan ernaar, de andere gaan naar de prullenbak.';
  @override
  String created({required Object Date}) => 'Aangemaakt op ${Date}';
  @override
  String get keep => 'Houden';
  @override
  String get confirm_title => 'Samenvoegen?';
  @override
  String confirm_body({required Object Count}) =>
      '${Count} andere items worden in dit item samengevoegd en naar de prullenbak verplaatst.';
  @override
  String get merge => 'Samenvoegen';
  @override
  String row_title({required Object Count}) =>
      'Mogelijke dubbele items: ${Count}';
  @override
  String get row_subtitle =>
      'Controleer items die voor de synchronisatie dubbel zijn aangemaakt';
  @override
  late final _TranslationsAccountOnlineDuplicatesKindsNl kinds =
      _TranslationsAccountOnlineDuplicatesKindsNl._(_root);
}

// Path: account.online.reset
class _TranslationsAccountOnlineResetNl
    extends TranslationsAccountOnlineResetDe {
  _TranslationsAccountOnlineResetNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nieuw wachtwoord instellen';
  @override
  String get intro =>
      'Vul het e-mailadres van je account in. We sturen je een code waarmee je een nieuw wachtwoord instelt.';
  @override
  String get request => 'Code aanvragen';
  @override
  String sent({required Object Email}) =>
      'Als er een account is voor ${Email}, is er een e-mail met een code onderweg. Kijk ook in je spammap.';
  @override
  String get code => 'Code uit de e-mail';
  @override
  String get code_missing => 'Vul de code uit de e-mail in';
  @override
  String get new_password => 'Nieuw wachtwoord';
  @override
  String get submit => 'Wachtwoord opslaan';
  @override
  String get resend => 'Nieuwe code aanvragen';
}

// Path: backup.cloud.choose_folder_dialog
class _TranslationsBackupCloudChooseFolderDialogNl
    extends TranslationsBackupCloudChooseFolderDialogDe {
  _TranslationsBackupCloudChooseFolderDialogNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cloudmap kiezen?';
  @override
  String get content =>
      'Kies nu een map in je cloud (bijv. Google Drive), zodat automatische back-ups opgeslagen kunnen worden.';
  @override
  String get confirm => 'Map kiezen';
}

// Path: backup.cloud.sync_after_change_dialog
class _TranslationsBackupCloudSyncAfterChangeDialogNl
    extends TranslationsBackupCloudSyncAfterChangeDialogDe {
  _TranslationsBackupCloudSyncAfterChangeDialogNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nu synchroniseren?';
  @override
  String get content =>
      'De cloudmap is gewijzigd. Moeten je huidige gegevens daar nu heen worden opgeslagen?';
  @override
  String get confirm => 'Synchroniseren';
}

// Path: backup.cloud.interval
class _TranslationsBackupCloudIntervalNl
    extends TranslationsBackupCloudIntervalDe {
  _TranslationsBackupCloudIntervalNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Interval automatische back-up';
  @override
  String get sub =>
      'Hoe vaak er bij het starten van de app automatisch wordt opgeslagen';
  @override
  String get sheet_title => 'Interval kiezen';
  @override
  String get every_launch => 'Bij elke start';
  @override
  String get daily => 'Dagelijks';
  @override
  String get weekly => 'Wekelijks';
  @override
  String get off => 'Handmatig';
}

// Path: backup.cloud.status
class _TranslationsBackupCloudStatusNl extends TranslationsBackupCloudStatusDe {
  _TranslationsBackupCloudStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get synced_today => 'Laatst gesynchroniseerd: vandaag';
  @override
  String synced_days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(
        count,
        one: 'Laatst gesynchroniseerd: 1 dag geleden',
        other: 'Laatst gesynchroniseerd: ${Count} dagen geleden',
      );
  @override
  String get never => 'Nog niet gesynchroniseerd';
  @override
  String get unavailable_icloud => 'Niet aangemeld bij iCloud';
  @override
  String get unavailable_folder => 'Geen toegang tot de map – kies opnieuw';
}

// Path: backup.cloud.events
class _TranslationsBackupCloudEventsNl extends TranslationsBackupCloudEventsDe {
  _TranslationsBackupCloudEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String location_chosen({required Object Name}) =>
      'Cloudmap ingesteld: ${Name}';
  @override
  String get location_failed => 'Geen map gekozen';
  @override
  String get sync_succeeded => 'In de cloud opgeslagen';
  @override
  String sync_failed({required Object Error}) =>
      'Cloudsynchronisatie mislukt: ${Error}';
  @override
  String get unavailable_icloud => 'Niet aangemeld bij iCloud';
  @override
  String get unavailable_folder =>
      'Geen toegang tot de cloudmap. Kies opnieuw.';
}

// Path: contacts.fields.title
class _TranslationsContactsFieldsTitleNl
    extends TranslationsContactsFieldsTitleDe {
  _TranslationsContactsFieldsTitleNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Aanhef';
  @override
  String get none => 'Geen';
  @override
  String get mr => 'Dhr.';
  @override
  String get ms => 'Mevr.';
}

// Path: contacts.fields.app_user
class _TranslationsContactsFieldsAppUserNl
    extends TranslationsContactsFieldsAppUserDe {
  _TranslationsContactsFieldsAppUserNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Dit contact ben ik';
  @override
  String get sub_title => 'Markeert het contact als app-gebruiker.';
}

// Path: breeding_pairs.stats.abbr
class _TranslationsBreedingPairsStatsAbbrNl
    extends TranslationsBreedingPairsStatsAbbrDe {
  _TranslationsBreedingPairsStatsAbbrNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'GL';
  @override
  String get fertilized => 'BV';
  @override
  String get hatched => 'UK';
  @override
  String get fledged => 'UV';
}

// Path: breeding_pairs.stats.label
class _TranslationsBreedingPairsStatsLabelNl
    extends TranslationsBreedingPairsStatsLabelDe {
  _TranslationsBreedingPairsStatsLabelNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Eieren gelegd';
  @override
  String get fertilized => 'Bevrucht';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
}

// Path: breeding_pairs.stats.legend
class _TranslationsBreedingPairsStatsLegendNl
    extends TranslationsBreedingPairsStatsLegendDe {
  _TranslationsBreedingPairsStatsLegendNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Legenda';
}

// Path: resources.sort.by
class _TranslationsResourcesSortByNl extends TranslationsResourcesSortByDe {
  _TranslationsResourcesSortByNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Naam';
  @override
  String get created => 'Aangemaakt';
  @override
  String get capacity => 'Capaciteit';
  @override
  String get kind => 'Type';
  @override
  String get lat_name => 'Lat. naam';
  @override
  String get hex => 'Kleurcode';
  @override
  String get stock => 'Bestand';
}

// Path: bird.sections.identification
class _TranslationsBirdSectionsIdentificationNl
    extends TranslationsBirdSectionsIdentificationDe {
  _TranslationsBirdSectionsIdentificationNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Identificatie';
  @override
  String get sub_title => 'Gegevens ter identificatie van de vogel';
}

// Path: bird.sections.keeping
class _TranslationsBirdSectionsKeepingNl
    extends TranslationsBirdSectionsKeepingDe {
  _TranslationsBirdSectionsKeepingNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Huisvesting';
  @override
  String get sub_title => 'Gegevens over de huisvesting van de vogel';
}

// Path: bird.sections.status
class _TranslationsBirdSectionsStatusNl
    extends TranslationsBirdSectionsStatusDe {
  _TranslationsBirdSectionsStatusNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Status';
  @override
  String get sub_title => 'Gegevens over de status van de vogel';
}

// Path: bird.sections.sale
class _TranslationsBirdSectionsSaleNl extends TranslationsBirdSectionsSaleDe {
  _TranslationsBirdSectionsSaleNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Verkoop';
  @override
  String get sub_title => 'Gegevens over de verkoop van de vogel';
}

// Path: bird.sections.purchase
class _TranslationsBirdSectionsPurchaseNl
    extends TranslationsBirdSectionsPurchaseDe {
  _TranslationsBirdSectionsPurchaseNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aankoop';
  @override
  String get sub_title => 'Gegevens over de aankoop van de vogel';
}

// Path: bird.sections.health
class _TranslationsBirdSectionsHealthNl
    extends TranslationsBirdSectionsHealthDe {
  _TranslationsBirdSectionsHealthNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Gezondheid';
  @override
  String get sub_title => 'Gegevens over de gezondheid van de vogel';
}

// Path: bird.sections.life
class _TranslationsBirdSectionsLifeNl extends TranslationsBirdSectionsLifeDe {
  _TranslationsBirdSectionsLifeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Levensfase';
  @override
  String get sub_title => 'Gegevens over de levensfase van de vogel';
  @override
  String get unknown_lifecycle_title => 'Levenscyclusgegevens onbekend?';
  @override
  String get unknown_lifecycle_sub_title =>
      'Schakel deze optie in als de levenscyclusgegevens niet bekend zijn.';
  @override
  String get unknown_lifecycle_description =>
      'Als er een geboortedatum is, wordt de vogel als volwassen beschouwd. Als er een sterfdatum is, wordt de vogel als overleden beschouwd.';
}

// Path: bird.sections.notes
class _TranslationsBirdSectionsNotesNl extends TranslationsBirdSectionsNotesDe {
  _TranslationsBirdSectionsNotesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Notities';
  @override
  String get sub_title => 'Gegevens over de notities van de vogel';
}

// Path: bird.sections.photos
class _TranslationsBirdSectionsPhotosNl
    extends TranslationsBirdSectionsPhotosDe {
  _TranslationsBirdSectionsPhotosNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Foto\'s';
  @override
  String get sub_title => 'Foto\'s van deze vogel beheren';
  @override
  String get add_camera => 'Camera';
  @override
  String get add_gallery => 'Galerij';
  @override
  String get save_first => 'Sla de vogel eerst op om foto\'s toe te voegen.';
  @override
  String get empty => 'Nog geen foto\'s';
  @override
  String get delete_title => 'Foto verwijderen?';
  @override
  String get delete_confirm => 'Verwijderen';
  @override
  String get manage => 'Foto\'s beheren';
  @override
  String get capture => 'Foto maken';
  @override
  String get capture_sub => 'of uit galerij kiezen · meerdere mogelijk';
  @override
  String get section_label => 'Foto\'s van deze vogel';
  @override
  String get add_tile => 'Toevoegen';
  @override
  String get cover_badge => 'Omslag';
  @override
  String get set_cover => 'Als omslagfoto instellen';
  @override
  String get remove => 'Verwijderen';
  @override
  String get source_camera => 'Camera';
  @override
  String get source_gallery => 'Galerij';
  @override
  String get hint =>
      'Tik op een foto om hem groot te bekijken. Houd een foto ingedrukt en sleep hem naar een andere positie – de eerste foto is de omslagfoto en verschijnt in lijsten en op de detailpagina van de vogel.';
  @override
  String get done => 'Klaar';
  @override
  String count_preview_one({required Object Count}) => '${Count} foto';
  @override
  String count_preview_other({required Object Count}) => '${Count} foto\'s';
  @override
  String get loading => 'Foto wordt geladen';
  @override
  String get local_only =>
      'Alleen op dit apparaat – je abonnement synchroniseert minder foto\'s per vogel';
}

// Path: bird.sections.parent
class _TranslationsBirdSectionsParentNl
    extends TranslationsBirdSectionsParentDe {
  _TranslationsBirdSectionsParentNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ouders';
  @override
  String get sub_title => 'Gegevens over de ouders van de vogel';
  @override
  String get full_pedigree => 'Volledige stamboom bekijken';
}

// Path: bird.sections.breeder
class _TranslationsBirdSectionsBreederNl
    extends TranslationsBirdSectionsBreederDe {
  _TranslationsBirdSectionsBreederNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Kweker';
  @override
  String get sub_title => 'Gegevens over de kweker van de vogel';
}

// Path: bird.sections.children
class _TranslationsBirdSectionsChildrenNl
    extends TranslationsBirdSectionsChildrenDe {
  _TranslationsBirdSectionsChildrenNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nakomelingen';
  @override
  String get sub_title => 'Gegevens over de nakomelingen van de vogel';
}

// Path: bird.profile.actions
class _TranslationsBirdProfileActionsNl
    extends TranslationsBirdProfileActionsDe {
  _TranslationsBirdProfileActionsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get move => 'Verplaatsen';
  @override
  String get photos => 'Foto\'s';
  @override
  String get pedigree => 'Stamboom';
  @override
  String get sell => 'Verkopen';
  @override
  String get documents => 'Documenten';
}

// Path: bird.profile.cards
class _TranslationsBirdProfileCardsNl extends TranslationsBirdProfileCardsDe {
  _TranslationsBirdProfileCardsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get profile => 'Profiel';
  @override
  String get lineage => 'Afstamming';
  @override
  String get breeding => 'Kweek';
  @override
  String get life => 'Levensgegevens';
  @override
  String get trade => 'Handel';
  @override
  String get notes => 'Notities';
  @override
  String get timeline => 'Levensloop';
}

// Path: bird.profile.rows
class _TranslationsBirdProfileRowsNl extends TranslationsBirdProfileRowsDe {
  _TranslationsBirdProfileRowsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get ring => 'Ringnummer';
  @override
  String get species => 'Soort';
  @override
  String get color => 'Kleur';
  @override
  String get sex => 'Geslacht';
  @override
  String get owner => 'Eigenaar';
  @override
  String get cage => 'Kooi';
  @override
  String get father => 'Vader';
  @override
  String get mother => 'Moeder';
  @override
  String get grandparents => 'Grootouders';
  @override
  String grandparents_known({required Object Known}) => '${Known} van 4 bekend';
  @override
  String get breeder => 'Kweker';
  @override
  String get partner => 'Huidige partner';
  @override
  String get offspring => 'Nakomelingen';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
  @override
  String get died => 'Overleden';
  @override
  String get status => 'Status';
  @override
  String get price => 'Prijs';
  @override
  String get bought => 'Gekocht';
  @override
  String get sold => 'Verkocht';
  @override
  String get bookings => 'Boekingen';
}

// Path: bird.profile.events
class _TranslationsBirdProfileEventsNl extends TranslationsBirdProfileEventsDe {
  _TranslationsBirdProfileEventsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Ei gelegd';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
  @override
  String get bought => 'Gekocht';
  @override
  String bought_from({required Object Name}) => 'Gekocht van ${Name}';
  @override
  String get listed => 'Te koop gezet';
  @override
  String get sold => 'Verkocht';
  @override
  String sold_to({required Object Name}) => 'Verkocht aan ${Name}';
  @override
  String get brood => 'Broedsel gestart';
  @override
  String brood_with({required Object Partner}) =>
      'Broedsel met ${Partner} gestart';
  @override
  String get died => 'Overleden';
}

// Path: bird.create.origin
class _TranslationsBirdCreateOriginNl extends TranslationsBirdCreateOriginDe {
  _TranslationsBirdCreateOriginNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get own => 'Eigen kweek';
  @override
  String get bought => 'Gekocht';
  @override
  String get other => 'Overig';
}

// Path: common.sell.price
class _TranslationsCommonSellPriceNl extends TranslationsCommonSellPriceDe {
  _TranslationsCommonSellPriceNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get kFinal => 'Werkelijke verkoopprijs';
  @override
  String get asking => 'Gewenste verkoopprijs';
}

// Path: export.format.csv
class _TranslationsExportFormatCsvNl extends TranslationsExportFormatCsvDe {
  _TranslationsExportFormatCsvNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'CSV';
  @override
  String get description => 'Voor Excel en spreadsheets';
}

// Path: export.format.pdf
class _TranslationsExportFormatPdfNl extends TranslationsExportFormatPdfDe {
  _TranslationsExportFormatPdfNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'PDF';
  @override
  String get description => 'Om af te drukken en door te geven';
}

// Path: export.header.layout
class _TranslationsExportHeaderLayoutNl
    extends TranslationsExportHeaderLayoutDe {
  _TranslationsExportHeaderLayoutNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get logo_left => 'Logo links';
  @override
  String get centered => 'Gecentreerd';
  @override
  String get address_left_logo_right => 'Adres links, logo rechts';
}

// Path: export.header.logo_size
class _TranslationsExportHeaderLogoSizeNl
    extends TranslationsExportHeaderLogoSizeDe {
  _TranslationsExportHeaderLogoSizeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Grootte';
  @override
  String get small => 'Klein';
  @override
  String get medium => 'Middel';
  @override
  String get large => 'Groot';
}

// Path: export.presets.birds
class _TranslationsExportPresetsBirdsNl
    extends TranslationsExportPresetsBirdsDe {
  _TranslationsExportPresetsBirdsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Overzicht';
  @override
  String get sale => 'Verkooplijst';
  @override
  String get full => 'Volledig';
}

// Path: export.presets.breeding_pairs
class _TranslationsExportPresetsBreedingPairsNl
    extends TranslationsExportPresetsBreedingPairsDe {
  _TranslationsExportPresetsBreedingPairsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Overzicht';
  @override
  String get full => 'Volledig';
}

// Path: export.presets.finances
class _TranslationsExportPresetsFinancesNl
    extends TranslationsExportPresetsFinancesDe {
  _TranslationsExportPresetsFinancesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get bookings => 'Boekingen';
  @override
  String get full => 'Volledig';
}

// Path: export.columns.bird
class _TranslationsExportColumnsBirdNl extends TranslationsExportColumnsBirdDe {
  _TranslationsExportColumnsBirdNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get ring_number => 'Ringnummer';
  @override
  String get species => 'Soort';
  @override
  String get color => 'Kleur';
  @override
  String get cage => 'Volière';
  @override
  String get sex => 'Geslacht';
  @override
  String get laid_at => 'Gelegd op';
  @override
  String get hatched_at => 'Uitgekomen op';
  @override
  String get fledged_at => 'Uitgevlogen op';
  @override
  String get born_at => 'Geboren op';
  @override
  String get died_at => 'Gestorven op';
  @override
  String get father => 'Vader';
  @override
  String get mother => 'Moeder';
  @override
  String get breeder => 'Kweker';
  @override
  String get breeder_number => 'Kwekernummer';
  @override
  String get owner => 'Eigenaar';
  @override
  String get owner_number => 'Eigenaarsnummer';
  @override
  String get bought_at => 'Gekocht op';
  @override
  String get bought_price => 'Aankoopprijs';
  @override
  String get bought_from => 'Gekocht van';
  @override
  String get sale_status => 'Verkoopstatus';
  @override
  String get asking_price => 'Vraagprijs';
  @override
  String get final_price => 'Eindprijs';
  @override
  String get sold_at => 'Verkocht op';
  @override
  String get sold_to => 'Verkocht aan';
  @override
  String get notes => 'Notities';
}

// Path: export.columns.breeding_pair
class _TranslationsExportColumnsBreedingPairNl
    extends TranslationsExportColumnsBreedingPairDe {
  _TranslationsExportColumnsBreedingPairNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get father_ring => 'Vader (ring)';
  @override
  String get father_species => 'Vader (soort)';
  @override
  String get mother_ring => 'Moeder (ring)';
  @override
  String get mother_species => 'Moeder (soort)';
  @override
  String get cage => 'Volière';
  @override
  String get status => 'Status';
  @override
  String get start => 'Begin';
  @override
  String get end => 'Einde';
  @override
  String get broods => 'Broedsels';
  @override
  String get laid => 'Gelegd';
  @override
  String get fertilized => 'Bevrucht';
  @override
  String get hatched => 'Uitgekomen';
  @override
  String get fledged => 'Uitgevlogen';
  @override
  String get notes => 'Notities';
}

// Path: export.columns.finance
class _TranslationsExportColumnsFinanceNl
    extends TranslationsExportColumnsFinanceDe {
  _TranslationsExportColumnsFinanceNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Datum';
  @override
  String get title => 'Titel';
  @override
  String get category => 'Categorie';
  @override
  String get kind => 'Soort';
  @override
  String get amount => 'Bedrag';
  @override
  String get bird => 'Vogel';
  @override
  String get notes => 'Notities';
}

// Path: documents.types.profile
class _TranslationsDocumentsTypesProfileNl
    extends TranslationsDocumentsTypesProfileDe {
  _TranslationsDocumentsTypesProfileNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Gegevensblad';
  @override
  String get description => 'Alle stamgegevens op één pagina';
  @override
  String get file_name => 'gegevensblad';
}

// Path: documents.types.pedigree
class _TranslationsDocumentsTypesPedigreeNl
    extends TranslationsDocumentsTypesPedigreeDe {
  _TranslationsDocumentsTypesPedigreeNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Afstammingsbewijs';
  @override
  String get description => 'Stamboom over drie generaties';
  @override
  String get file_name => 'afstammingsbewijs';
}

// Path: documents.types.sale_receipt
class _TranslationsDocumentsTypesSaleReceiptNl
    extends TranslationsDocumentsTypesSaleReceiptDe {
  _TranslationsDocumentsTypesSaleReceiptNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Overdrachtsbewijs';
  @override
  String get description => 'Bewijs voor verkoop of overdracht';
  @override
  String get file_name => 'overdrachtsbewijs';
}

// Path: account.online.plan.names
class _TranslationsAccountOnlinePlanNamesNl
    extends TranslationsAccountOnlinePlanNamesDe {
  _TranslationsAccountOnlinePlanNamesNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get free => 'Gratis';
  @override
  String get s => 'Abonnement S';
  @override
  String get m => 'Abonnement M';
  @override
  String get l => 'Abonnement L';
  @override
  String get internal => 'Intern';
}

// Path: account.online.duplicates.kinds
class _TranslationsAccountOnlineDuplicatesKindsNl
    extends TranslationsAccountOnlineDuplicatesKindsDe {
  _TranslationsAccountOnlineDuplicatesKindsNl._(TranslationsNl root)
      : this._root = root,
        super.internal(root);

  final TranslationsNl _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Vogel';
  @override
  String get contact => 'Contact';
  @override
  String get species => 'Soort';
  @override
  String get color => 'Kleur';
}
