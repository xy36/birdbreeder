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
class TranslationsFr extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsFr(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.fr,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <fr>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsFr _root = this; // ignore: unused_field

  @override
  TranslationsFr $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsFr(meta: meta ?? this.$meta);

  // Translations
  @override
  late final _TranslationsAppFr app = _TranslationsAppFr._(_root);
  @override
  late final _TranslationsOnboardingFr onboarding =
      _TranslationsOnboardingFr._(_root);
  @override
  late final _TranslationsFinancesFr finances =
      _TranslationsFinancesFr._(_root);
  @override
  late final _TranslationsAccountFr account = _TranslationsAccountFr._(_root);
  @override
  late final _TranslationsBackupFr backup = _TranslationsBackupFr._(_root);
  @override
  late final _TranslationsBreedingsFr breedings =
      _TranslationsBreedingsFr._(_root);
  @override
  late final _TranslationsColorsFr colors = _TranslationsColorsFr._(_root);
  @override
  late final _TranslationsCagesFr cages = _TranslationsCagesFr._(_root);
  @override
  late final _TranslationsSpeciesFr species = _TranslationsSpeciesFr._(_root);
  @override
  late final _TranslationsContactsFr contacts =
      _TranslationsContactsFr._(_root);
  @override
  late final _TranslationsBreedingPlannerFr breeding_planner =
      _TranslationsBreedingPlannerFr._(_root);
  @override
  late final _TranslationsBreedingPairsFr breeding_pairs =
      _TranslationsBreedingPairsFr._(_root);
  @override
  late final _TranslationsResourcesFr resources =
      _TranslationsResourcesFr._(_root);
  @override
  late final _TranslationsBirdsFr birds = _TranslationsBirdsFr._(_root);
  @override
  late final _TranslationsPedigreeFr pedigree =
      _TranslationsPedigreeFr._(_root);
  @override
  late final _TranslationsInbreedingFr inbreeding =
      _TranslationsInbreedingFr._(_root);
  @override
  late final _TranslationsBirdFr bird = _TranslationsBirdFr._(_root);
  @override
  late final _TranslationsPairDetailFr pair_detail =
      _TranslationsPairDetailFr._(_root);
  @override
  late final _TranslationsBroodFr brood = _TranslationsBroodFr._(_root);
  @override
  late final _TranslationsEggFr egg = _TranslationsEggFr._(_root);
  @override
  late final _TranslationsCommonFr common = _TranslationsCommonFr._(_root);
  @override
  late final _TranslationsAuthFr auth = _TranslationsAuthFr._(_root);
  @override
  late final _TranslationsCsvImportFr csv_import =
      _TranslationsCsvImportFr._(_root);
  @override
  late final _TranslationsMenuFr menu = _TranslationsMenuFr._(_root);
  @override
  late final _TranslationsErrorFr error = _TranslationsErrorFr._(_root);
  @override
  late final _TranslationsDialogFr dialog = _TranslationsDialogFr._(_root);
  @override
  late final _TranslationsPopUpMenuFr pop_up_menu =
      _TranslationsPopUpMenuFr._(_root);
  @override
  late final _TranslationsExportFr export = _TranslationsExportFr._(_root);
  @override
  late final _TranslationsDocumentsFr documents =
      _TranslationsDocumentsFr._(_root);
  @override
  late final _TranslationsSnackbarsFr snackbars =
      _TranslationsSnackbarsFr._(_root);
  @override
  late final _TranslationsHomeFr home = _TranslationsHomeFr._(_root);
  @override
  late final _TranslationsCalendarFr calendar =
      _TranslationsCalendarFr._(_root);
  @override
  late final _TranslationsRemindersFr reminders =
      _TranslationsRemindersFr._(_root);
  @override
  late final _TranslationsStatsFr stats = _TranslationsStatsFr._(_root);
  @override
  late final _TranslationsDashboardFr dashboard =
      _TranslationsDashboardFr._(_root);
  @override
  late final _TranslationsHealthFr health = _TranslationsHealthFr._(_root);
  @override
  late final _TranslationsPassportFr passport =
      _TranslationsPassportFr._(_root);
  @override
  late final _TranslationsTrashFr trash = _TranslationsTrashFr._(_root);
  @override
  late final _TranslationsTransferFr transfer =
      _TranslationsTransferFr._(_root);
  @override
  late final _TranslationsWebUpdateFr web_update =
      _TranslationsWebUpdateFr._(_root);
  @override
  late final _TranslationsWebTabsFr web_tabs = _TranslationsWebTabsFr._(_root);
  @override
  late final _TranslationsBestandsFr bestands =
      _TranslationsBestandsFr._(_root);
  @override
  late final _TranslationsGateFr gate = _TranslationsGateFr._(_root);
  @override
  late final _TranslationsForeignBirdsFr foreign_birds =
      _TranslationsForeignBirdsFr._(_root);
  @override
  late final _TranslationsDemoDataFr demo_data =
      _TranslationsDemoDataFr._(_root);
}

// Path: app
class _TranslationsAppFr extends TranslationsAppDe {
  _TranslationsAppFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Birdbreeder';
}

// Path: onboarding
class _TranslationsOnboardingFr extends TranslationsOnboardingDe {
  _TranslationsOnboardingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Configurer le profil';
  @override
  String get subtitle =>
      'Créez votre propre profil. Il sert d\'utilisateur de l\'application, par exemple pour identifier vos propres oiseaux.';
  @override
  String get first_name => 'Prénom';
  @override
  String get last_name => 'Nom';
  @override
  String get last_name_required => 'Veuillez saisir un nom.';
  @override
  String get breeder_number => 'Numéro d\'éleveur';
  @override
  String get breeder_number_required => 'Veuillez saisir un numéro d\'éleveur.';
  @override
  String get save => 'Enregistrer le profil';
  @override
  String get or => 'ou';
  @override
  String get restore_backup => 'Restaurer une sauvegarde';
}

// Path: finances
class _TranslationsFinancesFr extends TranslationsFinancesDe {
  _TranslationsFinancesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Finances';
  @override
  String get overview => 'Aperçu';
  @override
  late final _TranslationsFinancesCategoriesFr categories =
      _TranslationsFinancesCategoriesFr._(_root);
  @override
  String get delete => 'Supprimer l\'écriture ?';
  @override
  late final _TranslationsFinancesAddFr add =
      _TranslationsFinancesAddFr._(_root);
  @override
  late final _TranslationsFinancesKindFr kind =
      _TranslationsFinancesKindFr._(_root);
  @override
  late final _TranslationsFinancesSummaryFr summary =
      _TranslationsFinancesSummaryFr._(_root);
  @override
  late final _TranslationsFinancesViewFr view =
      _TranslationsFinancesViewFr._(_root);
  @override
  late final _TranslationsFinancesScopeFr scope =
      _TranslationsFinancesScopeFr._(_root);
  @override
  late final _TranslationsFinancesFilterFr filter =
      _TranslationsFinancesFilterFr._(_root);
  @override
  late final _TranslationsFinancesSortingFr sorting =
      _TranslationsFinancesSortingFr._(_root);
  @override
  late final _TranslationsFinancesPriceBookingFr price_booking =
      _TranslationsFinancesPriceBookingFr._(_root);
}

// Path: account
class _TranslationsAccountFr extends TranslationsAccountDe {
  _TranslationsAccountFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compte';
  @override
  String get logout => 'Déconnexion';
  @override
  String get switch_to_local => 'Passer en mode local';
  @override
  late final _TranslationsAccountSwitchToLocalDialogFr switch_to_local_dialog =
      _TranslationsAccountSwitchToLocalDialogFr._(_root);
  @override
  late final _TranslationsAccountLocalModeFr local_mode =
      _TranslationsAccountLocalModeFr._(_root);
  @override
  late final _TranslationsAccountAppearanceFr appearance =
      _TranslationsAccountAppearanceFr._(_root);
  @override
  late final _TranslationsAccountLanguageFr language =
      _TranslationsAccountLanguageFr._(_root);
  @override
  late final _TranslationsAccountCurrencyFr currency =
      _TranslationsAccountCurrencyFr._(_root);
  @override
  late final _TranslationsAccountProfileFr profile =
      _TranslationsAccountProfileFr._(_root);
  @override
  late final _TranslationsAccountUserFr user =
      _TranslationsAccountUserFr._(_root);
  @override
  late final _TranslationsAccountEventsFr events =
      _TranslationsAccountEventsFr._(_root);
  @override
  late final _TranslationsAccountDemoFr demo =
      _TranslationsAccountDemoFr._(_root);
  @override
  late final _TranslationsAccountOnlineFr online =
      _TranslationsAccountOnlineFr._(_root);
  @override
  late final _TranslationsAccountBrowserDataFr browser_data =
      _TranslationsAccountBrowserDataFr._(_root);
  @override
  late final _TranslationsAccountPriceBookingFr price_booking =
      _TranslationsAccountPriceBookingFr._(_root);
  @override
  late final _TranslationsAccountInstallFr install =
      _TranslationsAccountInstallFr._(_root);
}

// Path: backup
class _TranslationsBackupFr extends TranslationsBackupDe {
  _TranslationsBackupFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Sauvegarde';
  @override
  String get page_title => 'Sauvegardes';
  @override
  String get empty => 'Aucune sauvegarde pour le moment.';
  @override
  String get loading => 'Chargement…';
  @override
  String get no_backup_yet => 'Aucune sauvegarde';
  @override
  String last_backup({required Object Date}) => 'Dernière sauvegarde : ${Date}';
  @override
  late final _TranslationsBackupExternalFr external =
      _TranslationsBackupExternalFr._(_root);
  @override
  late final _TranslationsBackupActionsFr actions =
      _TranslationsBackupActionsFr._(_root);
  @override
  String get manual_section => 'Sauvegarde manuelle';
  @override
  String get last_backup_label => 'Dernière sauvegarde';
  @override
  String get no_backup_size => 'Aucune sauvegarde';
  @override
  String get create_hint =>
      'Ouvre la boîte de partage – choisissez Drive, Fichiers, e-mail, etc. Les photos sont incluses.';
  @override
  String get restore_hint =>
      'Par ex. après un changement d\'appareil – restaure un état antérieur.';
  @override
  late final _TranslationsBackupRestoreSheetFr restore_sheet =
      _TranslationsBackupRestoreSheetFr._(_root);
  @override
  late final _TranslationsBackupMenuFr menu =
      _TranslationsBackupMenuFr._(_root);
  @override
  late final _TranslationsBackupDeleteDialogFr delete_dialog =
      _TranslationsBackupDeleteDialogFr._(_root);
  @override
  late final _TranslationsBackupRestoreDialogFr restore_dialog =
      _TranslationsBackupRestoreDialogFr._(_root);
  @override
  late final _TranslationsBackupReminderFr reminder =
      _TranslationsBackupReminderFr._(_root);
  @override
  late final _TranslationsBackupEventsFr events =
      _TranslationsBackupEventsFr._(_root);
  @override
  late final _TranslationsBackupCloudFr cloud =
      _TranslationsBackupCloudFr._(_root);
  @override
  late final _TranslationsBackupBrowserFr browser =
      _TranslationsBackupBrowserFr._(_root);
}

// Path: breedings
class _TranslationsBreedingsFr extends TranslationsBreedingsDe {
  _TranslationsBreedingsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Élevages';
}

// Path: colors
class _TranslationsColorsFr extends TranslationsColorsDe {
  _TranslationsColorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Couleurs';
  @override
  String get add => 'Ajouter une couleur';
  @override
  String get edit => 'Modifier la couleur';
  @override
  String get select => 'Choisir une couleur';
  @override
  String get pick => 'Choisir une couleur';
  @override
  String get delete => 'Supprimer la couleur ?';
  @override
  String get color => 'Couleur';
  @override
  String get list_title => 'Variétés de couleur';
  @override
  String get value_label => 'Valeur de couleur';
  @override
  String get genetics_section => 'Génétique (facultatif)';
  @override
  String get inheritance_label => 'Hérédité';
  @override
  String get inheritance_hint => 'par ex. autosomique dominant';
  @override
  String get birds_with_color => 'Oiseaux de cette couleur';
  @override
  String get no_birds_with_color => 'Aucun oiseau de cette couleur';
  @override
  String get empty => 'Aucune couleur';
  @override
  String get detail_title => 'Couleur';
  @override
  late final _TranslationsColorsStatsFr stats =
      _TranslationsColorsStatsFr._(_root);
  @override
  String get add_new => 'Nouvelle couleur';
}

// Path: cages
class _TranslationsCagesFr extends TranslationsCagesDe {
  _TranslationsCagesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Volières';
  @override
  String get add => 'Ajouter une volière';
  @override
  String get edit => 'Modifier la volière';
  @override
  String get select => 'Choisir une volière';
  @override
  String get delete => 'Supprimer la volière ?';
  @override
  String get name => 'Nom de la volière';
  @override
  String get description => 'Description';
  @override
  String get height => 'Hauteur';
  @override
  String get width => 'Largeur';
  @override
  String get depth => 'Profondeur';
  @override
  String get list_title => 'Cages';
  @override
  String get detail_title => 'Volière';
  @override
  late final _TranslationsCagesSectionFr section =
      _TranslationsCagesSectionFr._(_root);
  @override
  late final _TranslationsCagesFieldFr field =
      _TranslationsCagesFieldFr._(_root);
  @override
  late final _TranslationsCagesUnitsFr units =
      _TranslationsCagesUnitsFr._(_root);
  @override
  String get occupancy => 'Occupation';
  @override
  String get occupied_label => 'Occupées';
  @override
  String get free_label => 'Libres';
  @override
  String get birds_count_label => 'Oiseaux';
  @override
  String capacity_hint({required Object Occupied}) =>
      'Actuellement occupées : ${Occupied}. Impossible de descendre sous ${Occupied}.';
  @override
  String get capacity_missing_hint =>
      'Capacité non définie — veuillez saisir une valeur';
  @override
  String get empty_badge => 'VIDE';
  @override
  String places_occupied(
          {required Object Occupied, required Object Capacity}) =>
      '${Occupied}/${Capacity} places occupées';
  @override
  String get empty_filter => 'Aucune cage pour ce filtre';
  @override
  late final _TranslationsCagesFiltersFr filters =
      _TranslationsCagesFiltersFr._(_root);
  @override
  late final _TranslationsCagesTypesFr types =
      _TranslationsCagesTypesFr._(_root);
  @override
  String brood_day({required Object Day}) => 'Couvée · jour ${Day}';
  @override
  String get add_new => 'Nouvelle volière';
  @override
  String get no_location => 'Sans emplacement';
}

// Path: species
class _TranslationsSpeciesFr extends TranslationsSpeciesDe {
  _TranslationsSpeciesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Espèces';
  @override
  String get add => 'Ajouter une espèce';
  @override
  String get edit => 'Modifier l\'espèce';
  @override
  String get select => 'Choisir une espèce';
  @override
  String get delete => 'Supprimer l\'espèce ?';
  @override
  String get name => 'Nom de l\'espèce';
  @override
  String get latin_name => 'Nom latin';
  @override
  String get detail_title => 'Espèce';
  @override
  late final _TranslationsSpeciesSectionFr section =
      _TranslationsSpeciesSectionFr._(_root);
  @override
  String get incubation => 'Incubation';
  @override
  String get fledge => 'Envol';
  @override
  String get days_short => 'j';
  @override
  String lifecycle_total({required Object Days}) => '${Days}j au total';
  @override
  String get lifecycle_hint =>
      'Utilisé automatiquement pour les prévisions d\'éclosion et d\'envol.';
  @override
  String lifecycle_label_total({required Object Total}) =>
      '${Total} JOURS AU TOTAL';
  @override
  String get chick_until_fledge => 'Poussin jusqu\'à l\'envol';
  @override
  String hatch_label({required Object Day}) => 'Éclosion · J${Day}';
  @override
  String fledge_label({required Object Day}) => 'Envol · J${Day}';
  @override
  String get latin_hint_example => 'par ex. Melopsittacus undulatus';
  @override
  String get latin_hint =>
      'Nom latin de l\'espèce pour une identification précise.';
  @override
  String get endangered => 'Espèce menacée';
  @override
  String get endangered_hint =>
      'Signale les espèces protégées ou considérées comme menacées.';
  @override
  String get endangered_not => 'Espèce non menacée';
  @override
  String get reportable => 'Soumise à déclaration';
  @override
  String get reportable_hint =>
      'La détention de cette espèce doit être déclarée aux autorités.';
  @override
  String get reportable_not => 'Sans obligation de déclaration';
  @override
  String get suggestions => 'Suggestions';
  @override
  String get incubation_found => 'Durée d\'incubation reprise';
  @override
  String get incubation_missing =>
      'Aucune durée d\'incubation trouvée – veuillez la saisir vous-même.';
  @override
  String get scientific_name => 'Nom scientifique';
  @override
  String get empty => 'Aucune espèce';
  @override
  String get birds_in_stock => 'Oiseaux en cheptel';
  @override
  String get no_birds => 'Aucun oiseau';
  @override
  late final _TranslationsSpeciesStatsFr stats =
      _TranslationsSpeciesStatsFr._(_root);
  @override
  String stock_summary({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} oiseau dans le cheptel',
        other: '${Count} oiseaux dans le cheptel',
      );
  @override
  String get already_added => 'Déjà ajoutée';
  @override
  String get duplicate_warning => 'Une espèce portant ce nom existe déjà.';
  @override
  String get image_remove => 'Supprimer l\'image';
  @override
  String get add_new => 'Nouvelle espèce';
}

// Path: contacts
class _TranslationsContactsFr extends TranslationsContactsDe {
  _TranslationsContactsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Count}) => 'Contacts (${Count})';
  @override
  String get edit => 'Modifier le contact';
  @override
  String get create => 'Créer un contact';
  @override
  String get deleted => 'Contact supprimé';
  @override
  String get saved => 'Contact enregistré';
  @override
  late final _TranslationsContactsFieldsFr fields =
      _TranslationsContactsFieldsFr._(_root);
  @override
  String get empty_list_information =>
      'Il n\'y a encore aucun contact. Vous pouvez ajouter des contacts ou les importer depuis un fichier CSV.';
  @override
  String get import_button_text => 'Importer des contacts';
  @override
  String get add_contact_button_text => 'Ajouter un contact';
  @override
  String get delete => 'Supprimer le contact ?';
  @override
  String get add => 'Ajouter le contact ?';
  @override
  String get select => 'Choisir un contact';
  @override
  late final _TranslationsContactsSectionsFr sections =
      _TranslationsContactsSectionsFr._(_root);
  @override
  late final _TranslationsContactsActionButtonFr action_button =
      _TranslationsContactsActionButtonFr._(_root);
  @override
  late final _TranslationsContactsOverviewFr overview =
      _TranslationsContactsOverviewFr._(_root);
  @override
  late final _TranslationsContactsCardFr card =
      _TranslationsContactsCardFr._(_root);
  @override
  late final _TranslationsContactsDetailFr detail =
      _TranslationsContactsDetailFr._(_root);
  @override
  late final _TranslationsContactsAccountFr account =
      _TranslationsContactsAccountFr._(_root);
  @override
  String get add_new => 'Nouveau contact';
  @override
  late final _TranslationsContactsPhotoFr photo =
      _TranslationsContactsPhotoFr._(_root);
}

// Path: breeding_planner
class _TranslationsBreedingPlannerFr extends TranslationsBreedingPlannerDe {
  _TranslationsBreedingPlannerFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Plan d\'élevage';
  @override
  String get open => 'Plan d\'élevage';
  @override
  String get males => 'Mâles';
  @override
  String get females => 'Femelles';
  @override
  String get planned_pairs => 'Couples prévus';
  @override
  String get hint =>
      'Fais glisser un mâle et une femelle sur un couple ou touche-les. Le coefficient de consanguinité s\'affiche aussitôt, aussi sur chaque oiseau pour le couple choisi.';
  @override
  String get new_pair => 'Nouveau couple';
  @override
  String pair_number({required Object Number}) => 'Couple ${Number}';
  @override
  String get drop_male => 'Glisse ou touche un mâle';
  @override
  String get drop_female => 'Glisse ou touche une femelle';
  @override
  String get clear => 'Retirer';
  @override
  String get discard => 'Abandonner';
  @override
  String get create => 'Créer le couple';
  @override
  String get created => 'Couple créé';
  @override
  String get mixed_species =>
      'Le mâle et la femelle sont d\'espèces différentes.';
  @override
  String get in_pair => 'en couple';
  @override
  String get planned => 'prévu';
  @override
  String get all_species => 'Toutes les espèces';
  @override
  String get no_candidates => 'Aucun oiseau correspondant dans l\'effectif';
  @override
  String inbreeding({required Object Value}) => 'Consanguinité ${Value}';
}

// Path: breeding_pairs
class _TranslationsBreedingPairsFr extends TranslationsBreedingPairsDe {
  _TranslationsBreedingPairsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Couple reproducteur';
  @override
  String get add => 'Ajouter un couple';
  @override
  String get edit => 'Modifier le couple';
  @override
  String get delete => 'Supprimer le couple ?';
  @override
  late final _TranslationsBreedingPairsStatusFr status =
      _TranslationsBreedingPairsStatusFr._(_root);
  @override
  String get start_date => 'Date de début';
  @override
  String get end_date => 'Date de fin';
  @override
  String get notes => 'Notes';
  @override
  late final _TranslationsBreedingPairsYearFilterFr year_filter =
      _TranslationsBreedingPairsYearFilterFr._(_root);
  @override
  late final _TranslationsBreedingPairsFilterFr filter =
      _TranslationsBreedingPairsFilterFr._(_root);
  @override
  String get pair_one => 'Couple';
  @override
  String get pair_other => 'Couples';
  @override
  String cages_count({required Object Count}) => '${Count} cages';
  @override
  String active_broods_one({required Object Count}) => '${Count} nichée active';
  @override
  String active_broods_other({required Object Count}) =>
      '${Count} nichées actives';
  @override
  String broods_total_one({required Object Count}) => '${Count} nichée';
  @override
  String broods_total_other({required Object Count}) => '${Count} nichées';
  @override
  late final _TranslationsBreedingPairsBroodStatusFr brood_status =
      _TranslationsBreedingPairsBroodStatusFr._(_root);
  @override
  String get finished_tag => 'TERMINÉ';
  @override
  String get no_cage => 'Sans cage';
  @override
  String since({required Object Date}) => 'depuis le ${Date}';
  @override
  String until({required Object Date}) => 'jusqu\'au ${Date}';
  @override
  String empty_for_year({required Object Year}) => 'Aucun couple en ${Year}.';
  @override
  String get empty => 'Aucun couple reproducteur.';
  @override
  String get search_hint => 'Rechercher une bague, une cage …';
  @override
  late final _TranslationsBreedingPairsSortByFr sort_by =
      _TranslationsBreedingPairsSortByFr._(_root);
  @override
  late final _TranslationsBreedingPairsStatsFr stats =
      _TranslationsBreedingPairsStatsFr._(_root);
  @override
  String get empty_message =>
      'Un couple relie un mâle et une femelle. Les couvées et les œufs se saisissent en dessous.';
  @override
  String get empty_filtered_message => 'Aucun couple ne correspond au filtre.';
}

// Path: resources
class _TranslationsResourcesFr extends TranslationsResourcesDe {
  _TranslationsResourcesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ressources';
  @override
  String usage_count({required num count, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        zero: 'Utilisé par aucun oiseau',
        one: 'Utilisé par un oiseau',
        other: 'Utilisé par ${N} oiseaux',
      );
  @override
  late final _TranslationsResourcesSectionFr section =
      _TranslationsResourcesSectionFr._(_root);
  @override
  late final _TranslationsResourcesActionsFr actions =
      _TranslationsResourcesActionsFr._(_root);
  @override
  late final _TranslationsResourcesColorPickerFr color_picker =
      _TranslationsResourcesColorPickerFr._(_root);
  @override
  late final _TranslationsResourcesFieldFr field =
      _TranslationsResourcesFieldFr._(_root);
  @override
  late final _TranslationsResourcesDeleteFr delete =
      _TranslationsResourcesDeleteFr._(_root);
  @override
  late final _TranslationsResourcesSortFr sort =
      _TranslationsResourcesSortFr._(_root);
}

// Path: birds
class _TranslationsBirdsFr extends TranslationsBirdsDe {
  _TranslationsBirdsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oiseaux';
  @override
  late final _TranslationsBirdsOverviewFr overview =
      _TranslationsBirdsOverviewFr._(_root);
  @override
  late final _TranslationsBirdsTableFr table =
      _TranslationsBirdsTableFr._(_root);
  @override
  late final _TranslationsBirdsFilterFr filter =
      _TranslationsBirdsFilterFr._(_root);
  @override
  late final _TranslationsBirdsAgeFr age = _TranslationsBirdsAgeFr._(_root);
  @override
  late final _TranslationsBirdsSelectionFr selection =
      _TranslationsBirdsSelectionFr._(_root);
  @override
  late final _TranslationsBirdsCompareFr compare =
      _TranslationsBirdsCompareFr._(_root);
}

// Path: pedigree
class _TranslationsPedigreeFr extends TranslationsPedigreeDe {
  _TranslationsPedigreeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pedigree';
  @override
  String get subtitle => 'Arbre généalogique';
  @override
  String get col_bird => 'Oiseau';
  @override
  String get col_parents => 'Parents';
  @override
  String get col_grandparents => 'Grands-parents';
  @override
  String get col_greatgrandparents => 'Arrière-grands-parents';
  @override
  String get col_ancestors => 'Ancêtres';
  @override
  String get section_ancestors => 'Ascendants';
  @override
  String get section_descendants => 'Descendants';
  @override
  String get no_descendants => 'Aucun descendant enregistré';
  @override
  String get unknown => 'Inconnu';
  @override
  String get assign_parent => 'Attribuer un parent';
  @override
  String get add_father => 'Ajouter le père';
  @override
  String get add_mother => 'Ajouter la mère';
  @override
  String get common_ancestor => 'Ancêtre commun (consanguinité)';
  @override
  String get sold => 'Vendu';
  @override
  String get not_own => 'Pas en possession';
  @override
  String get deceased => 'Décédé';
  @override
  String get share => 'Partager';
  @override
  String share_filename({required Object Ring}) => 'pedigree_${Ring}';
  @override
  String get depth => 'Profondeur';
  @override
  String get depth_all => 'Tout';
  @override
  String get inbreeding_explainer =>
      'Ces oiseaux sont apparentés à la fois par la lignée paternelle et par la lignée maternelle.';
  @override
  String get via_father => 'par le père';
  @override
  String get via_mother => 'par la mère';
  @override
  late final _TranslationsPedigreeStatsFr stats =
      _TranslationsPedigreeStatsFr._(_root);
  @override
  String get swipe_hint => 'Balayez pour une meilleure vue d\'ensemble';
  @override
  String get external => 'Ancêtre externe';
  @override
  String external_from({required Object Breeder}) =>
      'Ancêtre externe · éleveur ${Breeder}';
  @override
  String get zoom_in => 'Zoom avant';
  @override
  String get zoom_out => 'Zoom arrière';
  @override
  String get fit => 'Ajuster à l\'écran';
  @override
  String get center_here => 'Centrer ici';
  @override
  String get open_profile => 'Ouvrir le profil';
  @override
  String get details => 'Détails';
  @override
  String get trail => 'Oiseaux consultés';
}

// Path: inbreeding
class _TranslationsInbreedingFr extends TranslationsInbreedingDe {
  _TranslationsInbreedingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get coefficient => 'Coefficient de consanguinité';
  @override
  String get coefficient_short => 'F';
  @override
  String get severity_none => 'Aucune consanguinité';
  @override
  String get severity_low => 'Faible';
  @override
  String get severity_elevated => 'Élevé';
  @override
  String get severity_high => 'Fort';
  @override
  String get common_ancestors_one => '1 ancêtre commun';
  @override
  String common_ancestors_other({required Object Count}) =>
      '${Count} ancêtres communs';
  @override
  String get path_contribution => 'Contribution';
  @override
  String banner_label({required Object Percent}) =>
      'Coefficient de consanguinité : ${Percent}';
  @override
  String get pair_warning_title => 'Avertissement de consanguinité';
  @override
  String pair_warning_body(
          {required Object Percent, required Object Severity}) =>
      'L\'accouplement de ces oiseaux donne un coefficient de consanguinité de ${Percent} (${Severity}). Créer quand même ?';
  @override
  String get proceed_anyway => 'Créer quand même';
  @override
  String picker_hint({required Object Partner}) =>
      'En couleur : consanguinité des jeunes avec ${Partner}';
}

// Path: bird
class _TranslationsBirdFr extends TranslationsBirdDe {
  _TranslationsBirdFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oiseau';
  @override
  String get edit => 'Modifier l\'oiseau';
  @override
  String get deleted => 'Oiseau supprimé';
  @override
  String get saved => 'Oiseau enregistré';
  @override
  String get delete => 'Supprimer l\'oiseau ?';
  @override
  String get duplicate => 'Dupliquer l\'oiseau';
  @override
  String get add => 'Ajouter un oiseau';
  @override
  String get select_color_label => 'Choisir une couleur';
  @override
  String get select_species_label => 'Choisir une espèce';
  @override
  String get select_cage_label => 'Choisir une volière';
  @override
  String get select_owner_label => 'Choisir un propriétaire';
  @override
  String get select_sold_to_label => 'Choisir l\'acheteur';
  @override
  String get select_bought_from_label => 'Choisir le vendeur';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Créé le ${DateTimeDate} à ${Time}';
  @override
  late final _TranslationsBirdTabsFr tabs = _TranslationsBirdTabsFr._(_root);
  @override
  late final _TranslationsBirdSummaryFr summary =
      _TranslationsBirdSummaryFr._(_root);
  @override
  late final _TranslationsBirdSectionsFr sections =
      _TranslationsBirdSectionsFr._(_root);
  @override
  String get more_after_save =>
      'Photos, parents, état et vente se complètent après la création.';
  @override
  late final _TranslationsBirdProfileFr profile =
      _TranslationsBirdProfileFr._(_root);
  @override
  late final _TranslationsBirdCreateFr create =
      _TranslationsBirdCreateFr._(_root);
  @override
  late final _TranslationsBirdOwnerFr owner = _TranslationsBirdOwnerFr._(_root);
}

// Path: pair_detail
class _TranslationsPairDetailFr extends TranslationsPairDetailDe {
  _TranslationsPairDetailFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get father_label => 'PÈRE';
  @override
  String get mother_label => 'MÈRE';
  @override
  String get current_brood => 'Nichée en cours';
  @override
  String get history => 'Historique';
  @override
  String history_count_one({required Object Count}) => '${Count} nichée';
  @override
  String history_count_other({required Object Count}) => '${Count} nichées';
  @override
  String get brood_short => 'NICHÉE';
  @override
  String day({required Object Day}) => 'Jour ${Day}';
  @override
  String start_label({required Object Date}) => 'Début : ${Date}';
  @override
  String get no_current_brood => 'Aucune nichée active';
  @override
  late final _TranslationsPairDetailKpiFr kpi =
      _TranslationsPairDetailKpiFr._(_root);
  @override
  String get new_brood => 'Nouvelle nichée';
  @override
  String since({required Object Date}) => 'depuis le ${Date}';
  @override
  String get empty_hint =>
      'Ajoutez la première couvée dès que le couple pond ses premiers œufs.';
}

// Path: brood
class _TranslationsBroodFr extends TranslationsBroodDe {
  _TranslationsBroodFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ponte';
  @override
  String get overview => 'Aperçu des nichées';
  @override
  String get latest => 'Dernière nichée';
  @override
  String get add => 'Ajouter une ponte';
  @override
  String get delete => 'Supprimer la ponte ?';
  @override
  String get edit => 'Modifier la ponte';
  @override
  String get empty => 'Aucune ponte ajoutée pour le moment';
  @override
  String since({required Object Date}) => 'Depuis le ${Date}';
  @override
  String eggs_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        zero: 'Aucun œuf',
        one: '1 œuf',
        other: '${Count} œufs',
      );
  @override
  late final _TranslationsBroodKpiFr kpi = _TranslationsBroodKpiFr._(_root);
  @override
  String hatched_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        zero: 'Aucun éclos',
        one: '1 éclos',
        other: '${Count} éclos',
      );
  @override
  String fledged_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        zero: 'Aucun envolé',
        one: '1 envolé',
        other: '${Count} envolés',
      );
  @override
  String get notes => 'Notes (facultatif)';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Créé le ${DateTimeDate} à ${Time}';
}

// Path: egg
class _TranslationsEggFr extends TranslationsEggDe {
  _TranslationsEggFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Œuf';
  @override
  String get add => 'Ajouter un œuf';
  @override
  late final _TranslationsEggStatusFr status =
      _TranslationsEggStatusFr._(_root);
  @override
  late final _TranslationsEggActionFr action =
      _TranslationsEggActionFr._(_root);
  @override
  String get pick_laid_date => 'Choisir la date de ponte';
  @override
  String get pick_fledged_date => 'Choisir la date d\'envol';
  @override
  String get pick_hatched_date => 'Choisir la date d\'éclosion';
  @override
  String get pick_fertilized_date => 'Choisir la date de fécondation';
  @override
  String get pick_unfertilized_date => 'Choisir la date de non-fécondation';
  @override
  String get pick_died_date => 'Choisir la date de décès';
  @override
  String get in_stock => 'En cheptel';
  @override
  late final _TranslationsEggLifecycleFr lifecycle =
      _TranslationsEggLifecycleFr._(_root);
}

// Path: common
class _TranslationsCommonFr extends TranslationsCommonDe {
  _TranslationsCommonFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsCommonSaleStatusFr sale_status =
      _TranslationsCommonSaleStatusFr._(_root);
  @override
  String get all_label => 'Tout';
  @override
  String get more_label => 'Plus';
  @override
  String get less_label => 'Moins';
  @override
  String get search => 'Rechercher';
  @override
  String get search_hint => 'Rechercher ...';
  @override
  String countbird({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        zero: 'Aucun oiseau',
        one: '1 oiseau',
        other: '${Count} oiseaux',
      );
  @override
  String get optional => 'Facultatif';
  @override
  String get apply => 'Appliquer';
  @override
  String get reset => 'Réinitialiser';
  @override
  String get add => 'Ajouter';
  @override
  String get close => 'Fermer';
  @override
  String get cancel => 'Annuler';
  @override
  String get ok => 'Ok';
  @override
  late final _TranslationsCommonSexFr sex = _TranslationsCommonSexFr._(_root);
  @override
  late final _TranslationsCommonSellFr sell =
      _TranslationsCommonSellFr._(_root);
  @override
  late final _TranslationsCommonBoughtFr bought =
      _TranslationsCommonBoughtFr._(_root);
  @override
  String eggs_short({required num n}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: 'Œuf',
        other: 'Œufs',
      );
  @override
  String get laid_short => 'pond.';
  @override
  String get fertilzed_short => 'féc.';
  @override
  String get hatched_short => 'écl.';
  @override
  String get fledged_short => 'env.';
  @override
  String get died_short => 'mort';
  @override
  late final _TranslationsCommonSortingFr sorting =
      _TranslationsCommonSortingFr._(_root);
  @override
  String get something_went_wrong => 'Oups, une erreur s\'est produite.';
  @override
  String get save => 'Enregistrer';
  @override
  String get general => 'Général';
  @override
  String get ringnumber => 'Numéro de bague';
  @override
  String get notes => 'Notes';
  @override
  String get clutches => 'Pontes';
  @override
  String get laid => 'Pondu';
  @override
  String get fertilzed => 'Fécondé';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolé';
  @override
  String get origin => 'Origine';
  @override
  String get species => 'Espèce';
  @override
  String get color => 'Couleur';
  @override
  String get cage => 'Volière';
  @override
  String get owner => 'Propriétaire';
  @override
  late final _TranslationsCommonSoldFr sold =
      _TranslationsCommonSoldFr._(_root);
  @override
  String get gender => 'Sexe';
  @override
  String get died_at => 'Date de décès';
  @override
  String get born_at => 'Date de naissance';
  @override
  String get father => 'Père';
  @override
  String get mother => 'Mère';
  @override
  String get partner => 'Partenaire';
  @override
  String get is_for_sale => 'À vendre';
  @override
  String get yes => 'Oui';
  @override
  String get no => 'Non';
  @override
  late final _TranslationsCommonUnitFr unit =
      _TranslationsCommonUnitFr._(_root);
  @override
  String get email => 'E-mail';
  @override
  String get password => 'Mot de passe';
  @override
  late final _TranslationsCommonHintFr hint =
      _TranslationsCommonHintFr._(_root);
  @override
  String get required => 'Ce champ doit être rempli';
  @override
  late final _TranslationsCommonSearchInFr search_in =
      _TranslationsCommonSearchInFr._(_root);
  @override
  late final _TranslationsCommonPickerFr picker =
      _TranslationsCommonPickerFr._(_root);
  @override
  late final _TranslationsCommonFilterFr filter =
      _TranslationsCommonFilterFr._(_root);
  @override
  String get device => 'Appareil';
  @override
  late final _TranslationsCommonLegalFr legal =
      _TranslationsCommonLegalFr._(_root);
}

// Path: auth
class _TranslationsAuthFr extends TranslationsAuthDe {
  _TranslationsAuthFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in => 'Se connecter';
  @override
  String get sign_up => 'S\'inscrire';
  @override
  String get confirm_password => 'Confirmer le mot de passe';
  @override
  String get passwords_do_not_match => 'Les mots de passe ne correspondent pas';
  @override
  String get create_account => 'Créer un compte';
  @override
  String get first_name => 'Prénom';
  @override
  String get last_name => 'Nom';
  @override
  String get sign_in_text =>
      'Connectez-vous pour continuer. Si vous n\'avez pas encore de compte, vous pouvez en créer un. Passez simplement à l\'onglet « Créer un compte ».';
  @override
  String get sign_up_text =>
      'Créez un compte pour continuer. Si vous avez déjà un compte, vous pouvez simplement vous connecter. Passez simplement à l\'onglet « Se connecter ».';
  @override
  late final _TranslationsAuthValidatorsFr validators =
      _TranslationsAuthValidatorsFr._(_root);
}

// Path: csv_import
class _TranslationsCsvImportFr extends TranslationsCsvImportDe {
  _TranslationsCsvImportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Import CSV';
  @override
  String get select_type => 'Choisissez ce que vous souhaitez importer :';
  @override
  String get back => 'Retour';
  @override
  String get select_file => 'Choisir un fichier CSV';
  @override
  String get cancel => 'Annuler';
  @override
  String get new_import => 'Nouvel import';
  @override
  String get retry => 'Réessayer';
  @override
  String reading({required Object FileName}) => 'Lecture de « ${FileName} »...';
  @override
  String importing({required Object ItemName}) =>
      'Import de ${ItemName} en cours...';
  @override
  String progress({required Object Current, required Object Total}) =>
      '${Current} sur ${Total}';
  @override
  String get completed => 'Import terminé';
  @override
  late final _TranslationsCsvImportBirdsFr birds =
      _TranslationsCsvImportBirdsFr._(_root);
  @override
  late final _TranslationsCsvImportContactsFr contacts =
      _TranslationsCsvImportContactsFr._(_root);
  @override
  late final _TranslationsCsvImportColumnsFr columns =
      _TranslationsCsvImportColumnsFr._(_root);
  @override
  late final _TranslationsCsvImportPreviewFr preview =
      _TranslationsCsvImportPreviewFr._(_root);
  @override
  late final _TranslationsCsvImportTableFr table =
      _TranslationsCsvImportTableFr._(_root);
  @override
  late final _TranslationsCsvImportStatusFr status =
      _TranslationsCsvImportStatusFr._(_root);
  @override
  late final _TranslationsCsvImportSummaryFr summary =
      _TranslationsCsvImportSummaryFr._(_root);
  @override
  late final _TranslationsCsvImportErrorsFr errors =
      _TranslationsCsvImportErrorsFr._(_root);
}

// Path: menu
class _TranslationsMenuFr extends TranslationsMenuDe {
  _TranslationsMenuFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsMenuSectionsFr sections =
      _TranslationsMenuSectionsFr._(_root);
  @override
  late final _TranslationsMenuBirdsFr birds = _TranslationsMenuBirdsFr._(_root);
  @override
  late final _TranslationsMenuContactsFr contacts =
      _TranslationsMenuContactsFr._(_root);
  @override
  late final _TranslationsMenuBreedingsFr breedings =
      _TranslationsMenuBreedingsFr._(_root);
  @override
  late final _TranslationsMenuResourcesFr resources =
      _TranslationsMenuResourcesFr._(_root);
  @override
  late final _TranslationsMenuFinancesFr finances =
      _TranslationsMenuFinancesFr._(_root);
  @override
  late final _TranslationsMenuCsvImportFr csv_import =
      _TranslationsMenuCsvImportFr._(_root);
  @override
  late final _TranslationsMenuAccountFr account =
      _TranslationsMenuAccountFr._(_root);
  @override
  late final _TranslationsMenuSpeciesFr species =
      _TranslationsMenuSpeciesFr._(_root);
  @override
  late final _TranslationsMenuCagesFr cages = _TranslationsMenuCagesFr._(_root);
  @override
  late final _TranslationsMenuColorsFr colors =
      _TranslationsMenuColorsFr._(_root);
  @override
  late final _TranslationsMenuFinanceCategoriesFr finance_categories =
      _TranslationsMenuFinanceCategoriesFr._(_root);
  @override
  String get add_bird => 'Ajouter un oiseau';
  @override
  late final _TranslationsMenuHomeFr home = _TranslationsMenuHomeFr._(_root);
  @override
  late final _TranslationsMenuDashboardFr dashboard =
      _TranslationsMenuDashboardFr._(_root);
  @override
  late final _TranslationsMenuMoreFr more = _TranslationsMenuMoreFr._(_root);
  @override
  late final _TranslationsMenuDetailPaneFr detail_pane =
      _TranslationsMenuDetailPaneFr._(_root);
  @override
  late final _TranslationsMenuPassportImportFr passport_import =
      _TranslationsMenuPassportImportFr._(_root);
  @override
  late final _TranslationsMenuTrashFr trash = _TranslationsMenuTrashFr._(_root);
  @override
  late final _TranslationsMenuRailFr rail = _TranslationsMenuRailFr._(_root);
}

// Path: error
class _TranslationsErrorFr extends TranslationsErrorDe {
  _TranslationsErrorFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get message => 'Désolé, une erreur s\'est produite';
}

// Path: dialog
class _TranslationsDialogFr extends TranslationsDialogDe {
  _TranslationsDialogFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDialogDiscardChangesFr discard_changes =
      _TranslationsDialogDiscardChangesFr._(_root);
  @override
  late final _TranslationsDialogDeleteEntryFr delete_entry =
      _TranslationsDialogDeleteEntryFr._(_root);
}

// Path: pop_up_menu
class _TranslationsPopUpMenuFr extends TranslationsPopUpMenuDe {
  _TranslationsPopUpMenuFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Ouvrir';
  @override
  String get edit => 'Modifier';
  @override
  String get show => 'Afficher';
  @override
  String get pedigree => 'Pedigree';
  @override
  String get documents => 'Documents';
  @override
  String get set_ringnumber => 'Définir le numéro de bague';
  @override
  String get set_color => 'Définir la couleur';
  @override
  String get add_to_stock => 'Intégrer au cheptel';
  @override
  String get duplicate => 'Dupliquer';
  @override
  String get delete => 'Supprimer';
  @override
  String get hand_over => 'Céder';
}

// Path: export
class _TranslationsExportFr extends TranslationsExportDe {
  _TranslationsExportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Exporter';
  @override
  String get action => 'Exporter';
  @override
  String get scope_hint =>
      'C\'est exactement la liste actuellement affichée qui est exportée.';
  @override
  String get file_name_label => 'Nom du fichier';
  @override
  String get empty => 'Il n\'y a rien à exporter.';
  @override
  late final _TranslationsExportEventsFr events =
      _TranslationsExportEventsFr._(_root);
  @override
  String get row_count_one => '1 entrée';
  @override
  String row_count_other({required Object Count}) => '${Count} entrées';
  @override
  late final _TranslationsExportFormatFr format =
      _TranslationsExportFormatFr._(_root);
  @override
  late final _TranslationsExportPresetFr preset =
      _TranslationsExportPresetFr._(_root);
  @override
  late final _TranslationsExportPdfFr pdf = _TranslationsExportPdfFr._(_root);
  @override
  late final _TranslationsExportHeaderFr header =
      _TranslationsExportHeaderFr._(_root);
  @override
  String get profile_label => 'En-tête';
  @override
  late final _TranslationsExportSummaryFr summary =
      _TranslationsExportSummaryFr._(_root);
  @override
  late final _TranslationsExportListsFr lists =
      _TranslationsExportListsFr._(_root);
  @override
  late final _TranslationsExportFileNamesFr file_names =
      _TranslationsExportFileNamesFr._(_root);
  @override
  late final _TranslationsExportPresetsFr presets =
      _TranslationsExportPresetsFr._(_root);
  @override
  late final _TranslationsExportColumnsFr columns =
      _TranslationsExportColumnsFr._(_root);
}

// Path: documents
class _TranslationsDocumentsFr extends TranslationsDocumentsDe {
  _TranslationsDocumentsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Créer un document';
  @override
  String get action => 'Créer';
  @override
  late final _TranslationsDocumentsCageCardsFr cage_cards =
      _TranslationsDocumentsCageCardsFr._(_root);
  @override
  String get type_label => 'Document';
  @override
  late final _TranslationsDocumentsTypesFr types =
      _TranslationsDocumentsTypesFr._(_root);
  @override
  late final _TranslationsDocumentsProfileFr profile =
      _TranslationsDocumentsProfileFr._(_root);
  @override
  late final _TranslationsDocumentsPedigreeFr pedigree =
      _TranslationsDocumentsPedigreeFr._(_root);
  @override
  late final _TranslationsDocumentsReceiptFr receipt =
      _TranslationsDocumentsReceiptFr._(_root);
}

// Path: snackbars
class _TranslationsSnackbarsFr extends TranslationsSnackbarsDe {
  _TranslationsSnackbarsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in_failed =>
      'Échec de la connexion, veuillez vérifier vos identifiants et votre connexion Internet.';
  @override
  String get sign_up_failed =>
      'Échec de l\'inscription, veuillez vérifier vos saisies et votre connexion Internet.';
  @override
  String get sign_up_success =>
      'Inscription réussie, vous allez être connecté automatiquement.';
}

// Path: home
class _TranslationsHomeFr extends TranslationsHomeDe {
  _TranslationsHomeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String greeting({required Object Name}) => 'Bonjour, ${Name}';
  @override
  String get greeting_anonymous => 'Bonjour';
  @override
  late final _TranslationsHomeTasksFr tasks = _TranslationsHomeTasksFr._(_root);
  @override
  late final _TranslationsHomeStatsFr stats = _TranslationsHomeStatsFr._(_root);
  @override
  late final _TranslationsHomeActionsFr actions =
      _TranslationsHomeActionsFr._(_root);
  @override
  late final _TranslationsHomeHatchesFr hatches =
      _TranslationsHomeHatchesFr._(_root);
  @override
  late final _TranslationsHomeBroodsFr broods =
      _TranslationsHomeBroodsFr._(_root);
  @override
  late final _TranslationsHomeEmptyFr empty = _TranslationsHomeEmptyFr._(_root);
  @override
  late final _TranslationsHomeHeroFr hero = _TranslationsHomeHeroFr._(_root);
}

// Path: calendar
class _TranslationsCalendarFr extends TranslationsCalendarDe {
  _TranslationsCalendarFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Calendrier d\'élevage';
  @override
  String get hatch => 'Éclosion prévue';
  @override
  String get fledge => 'Envol prévu';
  @override
  String get today => 'Aujourd\'hui';
  @override
  String get tomorrow => 'Demain';
  @override
  String get overdue => 'En retard';
  @override
  String get set_status => 'Changer le statut';
  @override
  String get show_all => 'Toutes les dates';
  @override
  String get day_empty => 'Rien de prévu ce jour-là.';
  @override
  late final _TranslationsCalendarEmptyFr empty =
      _TranslationsCalendarEmptyFr._(_root);
}

// Path: reminders
class _TranslationsRemindersFr extends TranslationsRemindersDe {
  _TranslationsRemindersFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get channel_name => 'Rappels d\'élevage';
  @override
  String get channel_description =>
      'Rappels quotidiens pour le mirage, l\'éclosion, le baguage et l\'envol';
  @override
  String title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} tâche au nid aujourd\'hui',
        other: '${Count} tâches au nid aujourd\'hui',
      );
  @override
  String line(
          {required Object Task, required Object Pair, required Object Eggs}) =>
      '${Task} : ${Pair} · ${Eggs}';
  @override
  String bestand_header({required Object Name}) => '${Name} :';
  @override
  String eggs({required num count, required Object Numbers}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'œuf ${Numbers}',
        other: 'œufs ${Numbers}',
      );
  @override
  late final _TranslationsRemindersKindFr kind =
      _TranslationsRemindersKindFr._(_root);
  @override
  late final _TranslationsRemindersSettingsFr settings =
      _TranslationsRemindersSettingsFr._(_root);
}

// Path: stats
class _TranslationsStatsFr extends TranslationsStatsDe {
  _TranslationsStatsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Statistiques d\'élevage';
  @override
  String get open => 'Ouvrir les statistiques d\'élevage';
  @override
  late final _TranslationsStatsKpiFr kpi = _TranslationsStatsKpiFr._(_root);
  @override
  late final _TranslationsStatsRateFr rate = _TranslationsStatsRateFr._(_root);
  @override
  String get pairs => 'Couples';
  @override
  String get seasons => 'Saisons';
  @override
  String per_clutch({required Object Value}) => '${Value} jeunes par ponte';
  @override
  String clutches({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} ponte',
        other: '${Count} pontes',
      );
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} œuf',
        other: '${Count} œufs',
      );
  @override
  String fledged({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} envolé',
        other: '${Count} envolés',
      );
  @override
  String get explainer =>
      'Les taux ne comptent que les œufs dont l\'issue est connue. Les œufs encore en incubation et les poussins encore au nid comptent dès que l\'issue est claire. Un œuf éclos compte comme fécond et un poussin repris dans l\'effectif comme envolé, même sans date saisie.';
  @override
  late final _TranslationsStatsEmptyFr empty =
      _TranslationsStatsEmptyFr._(_root);
}

// Path: dashboard
class _TranslationsDashboardFr extends TranslationsDashboardDe {
  _TranslationsDashboardFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Analyse';
  @override
  String get open => 'Ouvrir l\'analyse par année';
  @override
  String get breeding => 'Réussite de l\'élevage';
  @override
  String get breeding_chart => 'Jeunes sevrés par an';
  @override
  String get stock => 'Évolution de l\'effectif';
  @override
  String get stock_chart => 'Effectif en fin d\'année';
  @override
  String get stock_note =>
      'Effectif au 31 décembre ; pour l\'année en cours, celui d\'aujourd\'hui. Les oiseaux achetés comptent dès l\'achat, ceux élevés dès l\'éclosion.';
  @override
  String get money => 'Finances';
  @override
  String get money_chart => 'Solde par an';
  @override
  String chart_years({required Object Count}) =>
      'Graphique : les ${Count} dernières années';
  @override
  String get no_rows => 'Rien d\'enregistré ces années-là.';
  @override
  late final _TranslationsDashboardColumnFr column =
      _TranslationsDashboardColumnFr._(_root);
  @override
  late final _TranslationsDashboardEmptyFr empty =
      _TranslationsDashboardEmptyFr._(_root);
}

// Path: health
class _TranslationsHealthFr extends TranslationsHealthDe {
  _TranslationsHealthFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Santé';
  @override
  String get add => 'Ajouter une entrée';
  @override
  String get new_entry => 'Nouvelle entrée';
  @override
  String get edit_entry => 'Modifier l\'entrée';
  @override
  String get delete_title => 'Supprimer l\'entrée';
  @override
  String get all => 'Toutes';
  @override
  String get active_course => 'Traitement en cours';
  @override
  String get chart_title => 'Évolution du poids';
  @override
  String chart_semantics(
          {required Object Count, required Object From, required Object To}) =>
      'Évolution du poids sur ${Count} pesées, de ${From} à ${To}';
  @override
  String grams({required Object Value}) => '${Value} g';
  @override
  String change({required Object Value}) =>
      '${Value} g depuis la dernière pesée';
  @override
  String until({required Object Date}) => 'jusqu\'au ${Date}';
  @override
  String get unit_grams => 'g';
  @override
  String entries({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} entrée',
        other: '${Count} entrées',
      );
  @override
  late final _TranslationsHealthKindFr kind =
      _TranslationsHealthKindFr._(_root);
  @override
  late final _TranslationsHealthFieldFr field =
      _TranslationsHealthFieldFr._(_root);
  @override
  late final _TranslationsHealthCardFr card =
      _TranslationsHealthCardFr._(_root);
  @override
  late final _TranslationsHealthEmptyFr empty =
      _TranslationsHealthEmptyFr._(_root);
  @override
  String get death_cause => 'Cause du décès';
  @override
  String get death_cause_hint => 'p. ex. rétention d\'œuf, infection, inconnue';
}

// Path: passport
class _TranslationsPassportFr extends TranslationsPassportDe {
  _TranslationsPassportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsPassportSheetFr sheet =
      _TranslationsPassportSheetFr._(_root);
  @override
  late final _TranslationsPassportExportFr export =
      _TranslationsPassportExportFr._(_root);
  @override
  late final _TranslationsPassportImportFr import =
      _TranslationsPassportImportFr._(_root);
}

// Path: trash
class _TranslationsTrashFr extends TranslationsTrashDe {
  _TranslationsTrashFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Corbeille';
  @override
  String get hint =>
      'Les oiseaux, couples, couvées et contacts supprimés restent ici 30 jours. La restauration ramène aussi ce qui a été supprimé avec eux.';
  @override
  String get empty_title => 'La corbeille est vide';
  @override
  String get empty_message =>
      'Ce que vous supprimez arrive d\'abord ici et peut être restauré pendant 30 jours.';
  @override
  String get unnamed => 'Sans nom';
  @override
  String get restore => 'Restaurer';
  @override
  String get restored => 'Restauré';
  @override
  String get purge => 'Supprimer définitivement';
  @override
  String get purge_title => 'Supprimer définitivement ?';
  @override
  String get purge_message =>
      'L\'entrée et tout ce qui a été supprimé avec elle seront effacés pour de bon. Cette action est irréversible.';
  @override
  String dependents({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '1 élément associé',
        other: '${Count} éléments associés',
      );
  @override
  String days_left({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'encore 1 jour',
        other: 'encore ${Count} jours',
      );
  @override
  late final _TranslationsTrashKindsFr kinds =
      _TranslationsTrashKindsFr._(_root);
  @override
  String get delete_hint =>
      'L\'entrée va dans la corbeille et peut être restaurée pendant 30 jours.';
}

// Path: transfer
class _TranslationsTransferFr extends TranslationsTransferDe {
  _TranslationsTransferFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsTransferShareFr share =
      _TranslationsTransferShareFr._(_root);
  @override
  late final _TranslationsTransferListFr list =
      _TranslationsTransferListFr._(_root);
  @override
  late final _TranslationsTransferAcceptFr accept =
      _TranslationsTransferAcceptFr._(_root);
  @override
  late final _TranslationsTransferEventsFr events =
      _TranslationsTransferEventsFr._(_root);
  @override
  late final _TranslationsTransferErrorsFr errors =
      _TranslationsTransferErrorsFr._(_root);
  @override
  late final _TranslationsTransferScanFr scan =
      _TranslationsTransferScanFr._(_root);
  @override
  late final _TranslationsTransferLinkFr link =
      _TranslationsTransferLinkFr._(_root);
}

// Path: web_update
class _TranslationsWebUpdateFr extends TranslationsWebUpdateDe {
  _TranslationsWebUpdateFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get available => 'Une nouvelle version est disponible.';
  @override
  String get reload => 'Recharger';
}

// Path: web_tabs
class _TranslationsWebTabsFr extends TranslationsWebTabsDe {
  _TranslationsWebTabsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get in_use_title => 'BirdBreeder est déjà ouvert';
  @override
  String get in_use_body =>
      'L\'application est déjà ouverte dans un autre onglet ou une autre fenêtre. Pour que les modifications ne se chevauchent pas, elle n\'est active que dans un seul onglet à la fois.';
  @override
  String get yielded_title => 'Ouvert dans un autre onglet';
  @override
  String get yielded_body =>
      'BirdBreeder est maintenant utilisé dans un autre onglet. Ici, l\'application est en pause.';
  @override
  String get use_here => 'Utiliser ici';
}

// Path: bestands
class _TranslationsBestandsFr extends TranslationsBestandsDe {
  _TranslationsBestandsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cheptels partagés';
  @override
  String get intro =>
      'Partagez votre cheptel avec votre famille ou des amis éleveurs. Chaque cheptel a ses propres données ; vous passez de l\'un à l\'autre et le vôtre reste inchangé.';
  @override
  String get own => 'Mon cheptel';
  @override
  String of_owner({required Object Name}) => 'Cheptel de ${Name}';
  @override
  String get someone => 'Inconnu';
  @override
  String get shown => 'affiché';
  @override
  String get open => 'Ouvrir';
  @override
  String get join => 'Rejoindre avec un code';
  @override
  String get join_body =>
      'Saisissez le code d\'invitation reçu du propriétaire.';
  @override
  String get join_action => 'Rejoindre';
  @override
  String get code_label => 'Code d\'invitation';
  @override
  String get leave => 'Quitter';
  @override
  String get leave_title => 'Quitter ce cheptel ?';
  @override
  String get leave_body =>
      'Les données de ce cheptel sont retirées de cet appareil. Le propriétaire les conserve et peut vous réinviter.';
  @override
  String get left => 'Vous avez quitté le cheptel.';
  @override
  String get members_title => 'Membres de mon cheptel';
  @override
  String get sync_first =>
      'Activez d\'abord la synchronisation pour que votre cheptel soit sur le serveur. Vous pourrez ensuite inviter d\'autres personnes.';
  @override
  String get sync_first_shared =>
      'Revenez à votre propre cheptel et activez-y la synchronisation. Vous pourrez ensuite inviter d\'autres personnes.';
  @override
  String get role_owner => 'Propriétaire';
  @override
  String get role_member => 'Membre';
  @override
  String get you => 'vous';
  @override
  String get remove => 'Retirer';
  @override
  String remove_title({required Object Name}) => 'Retirer ${Name} ?';
  @override
  String get remove_body =>
      'Le membre ne verra plus votre cheptel. Vous pourrez l\'inviter de nouveau plus tard.';
  @override
  String get removed => 'Membre retiré.';
  @override
  String get invite => 'Créer un code d\'invitation';
  @override
  String invite_hint({required Object Date}) =>
      'Donnez ce code à la personne qui doit rejoindre. Il est valable jusqu\'au ${Date} et une seule fois.';
  @override
  String get copy => 'Copier';
  @override
  String get copied => 'Code copié.';
  @override
  String get revoke => 'Retirer le code';
  @override
  late final _TranslationsBestandsErrorsFr errors =
      _TranslationsBestandsErrorsFr._(_root);
  @override
  String members_count({required num n, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: '1 membre',
        other: '${Count} membres',
      );
}

// Path: gate
class _TranslationsGateFr extends TranslationsGateDe {
  _TranslationsGateFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Votre élevage, sur tous vos appareils';
  @override
  String get subtitle =>
      'Avec un compte gratuit, vos données sont enregistrées et identiques sur téléphone, tablette et navigateur. Une fois connecté, vous pouvez continuer sans internet.';
  @override
  String get register => 'Créer un compte gratuit';
  @override
  String get sign_in => 'J\'ai déjà un compte';
  @override
  String get demo => 'D\'abord découvrir (démo)';
  @override
  String get demo_breeder => 'Éleveur démo';
  @override
  String get demo_banner =>
      'Démo avec des données d\'exemple. Vos saisies ne sont pas conservées.';
  @override
  String get demo_leave => 'Quitter la démo';
  @override
  String get backup_hint =>
      'Vous avez une sauvegarde ? Connectez-vous, puis restaurez-la.';
  @override
  String get linking_title => 'Connexion de votre élevage';
  @override
  String get later => 'Plus tard';
  @override
  String get foreign_title => 'Données d\'un autre compte';
  @override
  String get foreign_body =>
      'Cet appareil contient les données d\'un autre compte. Connectez-vous avec cet autre compte pour continuer. Ou supprimez les données de cet appareil et continuez avec le compte actuel. Les modifications non encore synchronisées seront perdues.';
  @override
  String get foreign_sign_out => 'Se connecter avec l\'autre compte';
  @override
  String get foreign_remove => 'Supprimer les données et continuer';
  @override
  String grace_banner({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one:
            'Birdbreeder nécessite désormais un compte gratuit. Tu peux encore travailler sans compte pendant 1 jour.',
        other:
            'Birdbreeder nécessite désormais un compte gratuit. Tu peux encore travailler sans compte pendant ${Count} jours.',
      );
  @override
  String get grace_register => 'Créer un compte';
  @override
  String get locked_banner =>
      'Sans compte, tu peux seulement consulter et exporter tes données.';
  @override
  String get locked_refused =>
      'Non enregistré. Crée un compte gratuit pour continuer à travailler.';
}

// Path: foreign_birds
class _TranslationsForeignBirdsFr extends TranslationsForeignBirdsDe {
  _TranslationsForeignBirdsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Marquer comme vendus';
  @override
  String get intro =>
      'Ces oiseaux appartiennent à un autre contact. Si vous les avez vendus, l\'application enregistre le propriétaire actuel comme acheteur. Ils ne comptent alors plus dans votre effectif et quittent leur volière. Les pedigrees ne changent pas.';
  @override
  String get bred_title => 'Élevés par vous';
  @override
  String get bred_hint => 'Probablement vendus, donc déjà sélectionnés';
  @override
  String get others_title => 'Autre éleveur ou inconnu';
  @override
  String get others_hint =>
      'Il peut aussi s\'agir d\'ancêtres d\'autrui ou d\'oiseaux prêtés. Ne sélectionnez que ceux que vous avez vendus.';
  @override
  String buyer({required Object Name}) => 'Acheteur : ${Name}';
  @override
  String get choose => 'Sélectionner des oiseaux';
  @override
  String action({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'Marquer ${Count} oiseau comme vendu',
        other: 'Marquer ${Count} oiseaux comme vendus',
      );
  @override
  String confirm_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'Marquer ${Count} oiseau comme vendu ?',
        other: 'Marquer ${Count} oiseaux comme vendus ?',
      );
  @override
  String get confirm_body =>
      'Le propriétaire actuel devient l\'acheteur. La date de vente reste vide ; vous pouvez l\'ajouter sur l\'oiseau.';
  @override
  String get backup_note => 'L\'application crée d\'abord une sauvegarde.';
  @override
  String get confirm => 'Marquer comme vendus';
  @override
  String get backup_failed => 'La sauvegarde a échoué. Rien n\'a été modifié.';
  @override
  String get none => 'Aucun oiseau n\'appartient à un autre contact.';
  @override
  String done({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} oiseau est enregistré comme vendu',
        other: '${Count} oiseaux sont enregistrés comme vendus',
      );
  @override
  String get done_hint =>
      'La vente apparaît chez l\'acheteur, sous « Contacts ».';
  @override
  String get undo => 'Annuler l\'opération';
  @override
  String get finish => 'Terminé';
  @override
  String offer_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} oiseau appartient à un autre contact',
        other: '${Count} oiseaux appartiennent à un autre contact',
      );
  @override
  String get offer_body => 'Vendu ? Enregistrez alors la vente.';
  @override
  String get offer_hide_hint => 'Vous retrouverez ceci sous « Compte ».';
  @override
  String get offer_action => 'Voir';
  @override
  String get offer_hide => 'Masquer';
}

// Path: demo_data
class _TranslationsDemoDataFr extends TranslationsDemoDataDe {
  _TranslationsDemoDataFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get country => 'Allemagne';
  @override
  String get pet_shop => 'Animalerie';
  @override
  late final _TranslationsDemoDataSpeciesFr species =
      _TranslationsDemoDataSpeciesFr._(_root);
  @override
  late final _TranslationsDemoDataColorsFr colors =
      _TranslationsDemoDataColorsFr._(_root);
  @override
  late final _TranslationsDemoDataCagesFr cages =
      _TranslationsDemoDataCagesFr._(_root);
  @override
  late final _TranslationsDemoDataRoomsFr rooms =
      _TranslationsDemoDataRoomsFr._(_root);
  @override
  late final _TranslationsDemoDataDeathFr death =
      _TranslationsDemoDataDeathFr._(_root);
  @override
  late final _TranslationsDemoDataCategoriesFr categories =
      _TranslationsDemoDataCategoriesFr._(_root);
  @override
  late final _TranslationsDemoDataBookingsFr bookings =
      _TranslationsDemoDataBookingsFr._(_root);
  @override
  late final _TranslationsDemoDataHealthFr health =
      _TranslationsDemoDataHealthFr._(_root);
}

// Path: finances.categories
class _TranslationsFinancesCategoriesFr
    extends TranslationsFinancesCategoriesDe {
  _TranslationsFinancesCategoriesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Catégories';
  @override
  String get category => 'Catégorie';
  @override
  String get add => 'Ajouter une catégorie';
  @override
  String get edit => 'Modifier la catégorie';
  @override
  String get select => 'Choisir une catégorie';
  @override
  String get delete => 'Supprimer la catégorie ?';
  @override
  String get name => 'Nom de la catégorie';
  @override
  String get color => 'Couleur de la catégorie';
  @override
  String get description => 'Description';
  @override
  String get list_title => 'Catégories';
  @override
  String get designation => 'Désignation';
  @override
  String get bookings => 'Opérations';
  @override
  late final _TranslationsFinancesCategoriesFiltersFr filters =
      _TranslationsFinancesCategoriesFiltersFr._(_root);
  @override
  late final _TranslationsFinancesCategoriesGroupsFr groups =
      _TranslationsFinancesCategoriesGroupsFr._(_root);
  @override
  late final _TranslationsFinancesCategoriesKindSingularFr kind_singular =
      _TranslationsFinancesCategoriesKindSingularFr._(_root);
  @override
  late final _TranslationsFinancesCategoriesPillFr pill =
      _TranslationsFinancesCategoriesPillFr._(_root);
  @override
  String get empty => 'Aucune catégorie';
  @override
  String type_lock_hint({required Object Usage}) =>
      'Le type ne peut plus être modifié après la création — ${Usage} opérations liées.';
  @override
  String get type_lock_default =>
      'Détermine le signe de calcul des opérations.';
  @override
  String get detail_title => 'Catégorie financière';
  @override
  late final _TranslationsFinancesCategoriesDetailFr detail =
      _TranslationsFinancesCategoriesDetailFr._(_root);
  @override
  late final _TranslationsFinancesCategoriesMonthsShortFr months_short =
      _TranslationsFinancesCategoriesMonthsShortFr._(_root);
  @override
  String get add_new => 'Nouvelle catégorie';
}

// Path: finances.add
class _TranslationsFinancesAddFr extends TranslationsFinancesAddDe {
  _TranslationsFinancesAddFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ajouter une écriture';
  @override
  String get title => 'Objet';
  @override
  String get date => 'Date';
  @override
  String get category => 'Choisir une catégorie';
  @override
  String get amount => 'Saisir un montant';
  @override
  String get amount_invalid => 'Veuillez saisir un montant valide';
  @override
  String new_category_kind({required Object Name}) =>
      '« ${Name} » est-il un revenu ou une dépense ?';
  @override
  String get notes => 'Description';
  @override
  String get bird => 'Oiseau concerné';
}

// Path: finances.kind
class _TranslationsFinancesKindFr extends TranslationsFinancesKindDe {
  _TranslationsFinancesKindFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Type';
  @override
  String get income => 'Recettes';
  @override
  String get expense => 'Dépenses';
}

// Path: finances.summary
class _TranslationsFinancesSummaryFr extends TranslationsFinancesSummaryDe {
  _TranslationsFinancesSummaryFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get net => 'Solde';
  @override
  String get net_label => 'NET';
  @override
  String get today => 'AUJOURD\'HUI';
  @override
  String get income_label => 'RECETTES';
  @override
  String get expense_label => 'DÉPENSES';
}

// Path: finances.view
class _TranslationsFinancesViewFr extends TranslationsFinancesViewDe {
  _TranslationsFinancesViewFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Toutes';
  @override
  String get today => 'Aujourd\'hui';
  @override
  String get yesterday => 'Hier';
  @override
  String get search_hint => 'Rechercher une opération …';
  @override
  String get empty => 'Aucune opération sur la période';
  @override
  String get categories_filter_title => 'Filtrer par catégorie';
  @override
  String get all_categories => 'Toutes les catégories';
  @override
  String get empty_message =>
      'Saisissez recettes et dépenses : nourriture, vétérinaire ou ventes, par exemple.';
  @override
  String show_results({required Object Count}) =>
      'Afficher ${Count} opérations';
  @override
  String filtered_of({required Object Total}) => 'sur ${Total} opérations';
  @override
  String get empty_filtered => 'Aucune opération ne correspond au filtre.';
}

// Path: finances.scope
class _TranslationsFinancesScopeFr extends TranslationsFinancesScopeDe {
  _TranslationsFinancesScopeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get month => 'Mois';
  @override
  String get year => 'Année';
  @override
  String get all => 'Tout';
  @override
  String get custom => 'Période';
  @override
  String get current_year => 'CETTE ANNÉE';
  @override
  String get from_short => 'Du';
  @override
  String get to_short => 'Au';
  @override
  String get pick_date => 'Choisir une date';
  @override
  String get previous => 'Période précédente';
  @override
  String get next => 'Période suivante';
}

// Path: finances.filter
class _TranslationsFinancesFilterFr extends TranslationsFinancesFilterDe {
  _TranslationsFinancesFilterFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Oiseau';
  @override
  String get date_range => 'Période';
  @override
  String get from => 'Du';
  @override
  String get to => 'Au';
  @override
  String get all_years => 'Tout';
}

// Path: finances.sorting
class _TranslationsFinancesSortingFr extends TranslationsFinancesSortingDe {
  _TranslationsFinancesSortingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get date_desc => 'Date (récent → ancien)';
  @override
  String get date_asc => 'Date (ancien → récent)';
  @override
  String get amount_desc => 'Montant (élevé → faible)';
  @override
  String get amount_asc => 'Montant (faible → élevé)';
}

// Path: finances.price_booking
class _TranslationsFinancesPriceBookingFr
    extends TranslationsFinancesPriceBookingDe {
  _TranslationsFinancesPriceBookingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get book_expense => 'Enregistrer l\'achat comme dépense ?';
  @override
  String get book_income => 'Enregistrer la vente comme recette ?';
  @override
  String get already_booked => 'Déjà enregistré pour cet oiseau :';
  @override
  String get stop_asking => 'Ne plus demander';
  @override
  String get stop_asking_hint => 'Réactivable sous Compte.';
  @override
  String get skip => 'Ne pas enregistrer';
  @override
  String get book => 'Enregistrer';
  @override
  String get adjust_title => 'Ajuster l\'écriture ?';
  @override
  String adjust_body(
          {required Object Title, required Object Old, required Object New}) =>
      '« ${Title} » est enregistré à ${Old}. Le nouveau prix est de ${New}.';
  @override
  String get adjust_keep => 'Laisser tel quel';
  @override
  String get adjust => 'Ajuster';
  @override
  String get delete_title => 'Supprimer l\'écriture ?';
  @override
  String delete_body({required Object Title, required Object Amount}) =>
      'La vente a été annulée. « ${Title} » de ${Amount} figure encore dans les finances.';
  @override
  String get delete_keep => 'Conserver';
  @override
  String get delete => 'Supprimer';
}

// Path: account.switch_to_local_dialog
class _TranslationsAccountSwitchToLocalDialogFr
    extends TranslationsAccountSwitchToLocalDialogDe {
  _TranslationsAccountSwitchToLocalDialogFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Passer en mode local';
  @override
  String get content =>
      'Toutes vos données seront copiées du serveur vers la base de données locale. L\'application redémarrera ensuite en mode local.\n\nVoulez-vous continuer ?';
  @override
  String get confirm => 'Basculer';
}

// Path: account.local_mode
class _TranslationsAccountLocalModeFr extends TranslationsAccountLocalModeDe {
  _TranslationsAccountLocalModeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mode local';
  @override
  String get description =>
      'Toutes les données sont enregistrées localement sur cet appareil.';
}

// Path: account.appearance
class _TranslationsAccountAppearanceFr extends TranslationsAccountAppearanceDe {
  _TranslationsAccountAppearanceFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apparence';
  @override
  String get system => 'Système';
  @override
  String get light => 'Clair';
  @override
  String get dark => 'Sombre';
}

// Path: account.language
class _TranslationsAccountLanguageFr extends TranslationsAccountLanguageDe {
  _TranslationsAccountLanguageFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Langue';
  @override
  String get system => 'Langue du système';
  @override
  String get sheet_title => 'Choisir la langue';
}

// Path: account.currency
class _TranslationsAccountCurrencyFr extends TranslationsAccountCurrencyDe {
  _TranslationsAccountCurrencyFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Devise';
  @override
  String get sheet_title => 'Choisir la devise';
  @override
  String get hint => 'Les montants sont seulement réétiquetés, pas convertis.';
}

// Path: account.profile
class _TranslationsAccountProfileFr extends TranslationsAccountProfileDe {
  _TranslationsAccountProfileFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String breeder_number({required Object Value}) =>
      'Numéro d\'éleveur ${Value}';
  @override
  String get no_contact => 'Aucun contact de profil enregistré';
  @override
  String get edit => 'Modifier le profil';
}

// Path: account.user
class _TranslationsAccountUserFr extends TranslationsAccountUserDe {
  _TranslationsAccountUserFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String email({required Object Value}) => 'E-mail : ${Value}';
  @override
  String first_name({required Object Value}) => 'Prénom : ${Value}';
  @override
  String last_name({required Object Value}) => 'Nom : ${Value}';
}

// Path: account.events
class _TranslationsAccountEventsFr extends TranslationsAccountEventsDe {
  _TranslationsAccountEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String switch_failed({required Object Error}) =>
      'Basculement échoué : ${Error}';
  @override
  String switched_to_local({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '1 entrée transférée. Mode local actif.',
        other: '${Count} entrées transférées. Mode local actif.',
      );
}

// Path: account.demo
class _TranslationsAccountDemoFr extends TranslationsAccountDemoDe {
  _TranslationsAccountDemoFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Développement';
  @override
  String get title => 'Charger des données de démo';
  @override
  String get subtitle =>
      'Crée un élevage d\'exemple complet : oiseaux sur trois générations, couples, couvées en cours, cages, contacts et écritures.';
  @override
  String get confirm_title => 'Charger des données de démo ?';
  @override
  String get confirm_body =>
      'Environ 20 oiseaux avec couvées, cages, contacts et écritures sont ajoutés. Les données existantes restent inchangées.';
  @override
  String get confirm_action => 'Charger';
  @override
  String get done => 'Données de démo chargées';
  @override
  String get failed =>
      'Les données de démo n\'ont pas pu être chargées entièrement.';
}

// Path: account.online
class _TranslationsAccountOnlineFr extends TranslationsAccountOnlineDe {
  _TranslationsAccountOnlineFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Compte en ligne';
  @override
  String get sign_in_title => 'Se connecter ou créer un compte';
  @override
  String get sign_in_subtitle =>
      'Pour que vos données soient enregistrées et identiques sur tous vos appareils.';
  @override
  String signed_in_as({required Object Email}) =>
      'Connecté en tant que ${Email}';
  @override
  String get email_unconfirmed => 'Adresse e-mail pas encore confirmée';
  @override
  String get resend_confirmation => 'Renvoyer l’e-mail de confirmation';
  @override
  String get sign_out => 'Se déconnecter';
  @override
  String get sign_out_title => 'Se déconnecter ?';
  @override
  String get sign_out_body =>
      'Vous serez déconnecté sur cet appareil. Vos données sur l’appareil restent inchangées.';
  @override
  String get delete => 'Supprimer le compte';
  @override
  String get delete_title => 'Supprimer définitivement le compte ?';
  @override
  String get delete_body =>
      'Votre compte et toutes les données seront supprimés, sur le serveur et sur cet appareil, y compris les transferts en cours. Cette action est irréversible. Exportez d\'abord vos données si vous voulez les conserver. Un abonnement App Store ou Google Play se résilie là-bas.';
  @override
  String get delete_confirm => 'Supprimer définitivement';
  @override
  String get export => 'Exporter les données';
  @override
  String get export_subtitle =>
      'Toutes les données avec photos dans un fichier de sauvegarde';
  @override
  String get page_title => 'Compte en ligne';
  @override
  String get tab_sign_in => 'Se connecter';
  @override
  String get tab_register => 'S’inscrire';
  @override
  String get email => 'Adresse e-mail';
  @override
  String get password => 'Mot de passe';
  @override
  String get password_repeat => 'Répéter le mot de passe';
  @override
  String get password_too_short => 'Au moins 8 caractères';
  @override
  String get passwords_differ => 'Les mots de passe ne correspondent pas';
  @override
  String get email_invalid => 'Veuillez saisir une adresse e-mail valide';
  @override
  String get forgot_password => 'Mot de passe oublié ?';
  @override
  String get continue_with_google => 'Continuer avec Google';
  @override
  String get or_with_email => 'ou par e-mail';
  @override
  String get submit_sign_in => 'Se connecter';
  @override
  String get submit_register => 'Créer un compte';
  @override
  String get register_hint =>
      'Le compte est gratuit. Vos données sont synchronisées automatiquement.';
  @override
  late final _TranslationsAccountOnlineEventsFr events =
      _TranslationsAccountOnlineEventsFr._(_root);
  @override
  late final _TranslationsAccountOnlineErrorsFr errors =
      _TranslationsAccountOnlineErrorsFr._(_root);
  @override
  String get my_transfers => 'Mes transferts';
  @override
  String get accept_transfer => 'Accepter un transfert';
  @override
  late final _TranslationsAccountOnlineSyncFr sync =
      _TranslationsAccountOnlineSyncFr._(_root);
  @override
  late final _TranslationsAccountOnlineLinkFr link =
      _TranslationsAccountOnlineLinkFr._(_root);
  @override
  late final _TranslationsAccountOnlinePlanFr plan =
      _TranslationsAccountOnlinePlanFr._(_root);
  @override
  late final _TranslationsAccountOnlineDuplicatesFr duplicates =
      _TranslationsAccountOnlineDuplicatesFr._(_root);
  @override
  String get contact_code => 'Mon code contact';
  @override
  String get contact_code_subtitle =>
      'Pour que d\'autres éleveurs vous remettent des oiseaux directement';
  @override
  String get bestands => 'Cheptels partagés';
  @override
  String get bestands_own => 'Affiché : votre propre cheptel';
  @override
  String get bestands_shared => 'Affiché : un cheptel partagé';
  @override
  String get switch_first_title => 'Revenez d\'abord à votre cheptel';
  @override
  String get switch_first_body =>
      'Vous consultez un cheptel partagé. Revenez à votre propre cheptel avant de vous déconnecter.';
  @override
  String get switch_first_delete_body =>
      'Vous consultez un cheptel partagé. Revenez à votre propre cheptel avant de supprimer votre compte.';
  @override
  String get switch_first_action => 'Vers mon cheptel';
  @override
  String get sign_out_linked_body =>
      'L\'application synchronise une dernière fois, puis supprime les données de cet appareil. Tout reste dans votre compte.';
  @override
  String get sign_out_loss_title => 'Tout n\'est pas enregistré';
  @override
  String sign_out_loss_body(
          {required Object Changes, required Object Photos}) =>
      'Pas encore dans votre compte : ${Changes} modifications, ${Photos} photos. Elles seront perdues si vous vous déconnectez maintenant. Vérifiez votre connexion internet ou exportez d\'abord vos données.';
  @override
  String get sign_out_anyway => 'Se déconnecter quand même';
  @override
  late final _TranslationsAccountOnlineResetFr reset =
      _TranslationsAccountOnlineResetFr._(_root);
  @override
  String confirm_first({required Object Email}) =>
      'Ouvre le lien dans l’e-mail envoyé à ${Email}, tu pourras ensuite te connecter.';
  @override
  String get change_password => 'Changer le mot de passe';
}

// Path: account.browser_data
class _TranslationsAccountBrowserDataFr
    extends TranslationsAccountBrowserDataDe {
  _TranslationsAccountBrowserDataFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Ce navigateur';
  @override
  String get title => 'Réinitialiser les données locales';
  @override
  String get subtitle =>
      'Supprime les données, les photos et les réglages de ce navigateur';
  @override
  String get confirm_title => 'Réinitialiser les données locales ?';
  @override
  String get confirm_body =>
      'Toutes les données, photos et réglages de ce navigateur seront supprimés et vous serez déconnecté. Ce qui est synchronisé avec votre compte reste sur le serveur et revient après la connexion. Les modifications non synchronisées seront perdues : téléchargez d\'abord une sauvegarde.';
  @override
  String get confirm_action => 'Réinitialiser';
}

// Path: account.price_booking
class _TranslationsAccountPriceBookingFr
    extends TranslationsAccountPriceBookingDe {
  _TranslationsAccountPriceBookingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Enregistrer les prix';
  @override
  String get subtitle =>
      'Demander après la saisie d\'un prix d\'achat ou de vente';
}

// Path: account.install
class _TranslationsAccountInstallFr extends TranslationsAccountInstallDe {
  _TranslationsAccountInstallFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Installer l\'application';
  @override
  String get subtitle =>
      'Ouvrir Birdbreeder depuis sa propre icône, sans barre d\'adresse';
  @override
  List<String> get steps_ios => [
        'Touchez « Partager ». Si l\'icône n\'apparaît pas, ouvrez d\'abord le menu « … ».',
        'Choisissez « Sur l\'écran d\'accueil ».',
        'Confirmez avec « Ajouter ».',
      ];
  @override
  List<String> get steps_mac => [
        'Ouvrez le menu « Fichier » dans Safari.',
        'Choisissez « Ajouter au Dock ».',
        'Confirmez avec « Ajouter ».',
      ];
  @override
  List<String> get steps_android => [
        'Ouvrez le menu du navigateur.',
        'Choisissez « Installer l\'application » ou « Ajouter à l\'écran d\'accueil ».',
        'Confirmez l\'installation.',
      ];
  @override
  List<String> get steps_desktop => [
        'Cliquez sur l\'icône d\'installation à droite de la barre d\'adresse.',
        'Si elle est absente, cherchez « installer » dans le menu du navigateur.',
      ];
  @override
  String get other_browser =>
      'Ce navigateur ne peut pas installer Birdbreeder. Ouvrez la page dans Chrome ou Edge et réessayez.';
  @override
  String get note_sign_in =>
      'L\'application installée démarre sans vos données. Connectez-vous-y une fois et elles arriveront depuis votre compte.';
  @override
  String get note_installed =>
      'Déjà installée ? Vous trouverez Birdbreeder parmi vos applications.';
}

// Path: backup.external
class _TranslationsBackupExternalFr extends TranslationsBackupExternalDe {
  _TranslationsBackupExternalFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get never => 'Jamais sauvegardé en externe';
  @override
  String get today => 'Dernière sauvegarde externe : aujourd\'hui';
  @override
  String days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'Dernière sauvegarde externe : il y a 1 jour',
        other: 'Dernière sauvegarde externe : il y a ${Count} jours',
      );
}

// Path: backup.actions
class _TranslationsBackupActionsFr extends TranslationsBackupActionsDe {
  _TranslationsBackupActionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get share_latest => 'Partager la dernière sauvegarde';
  @override
  String get create_now => 'Créer une sauvegarde';
  @override
  String get create_and_save => 'Créer et enregistrer une sauvegarde';
  @override
  String get restore => 'Restaurer une sauvegarde';
  @override
  String get manage => 'Gérer toutes les sauvegardes…';
  @override
  String get kNew => 'Nouveau';
}

// Path: backup.restore_sheet
class _TranslationsBackupRestoreSheetFr
    extends TranslationsBackupRestoreSheetDe {
  _TranslationsBackupRestoreSheetFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Choisir une sauvegarde';
  @override
  String get available => 'Sauvegardes disponibles';
  @override
  String get kind_cloud => 'CLOUD';
  @override
  String get kind_local => 'APPAREIL';
  @override
  String get pick_file_title => 'Choisir un fichier sur l\'appareil';
  @override
  String get pick_file_sub => 'Sélectionner manuellement une sauvegarde .zip';
  @override
  String get empty => 'Aucune sauvegarde trouvée';
  @override
  String get choose_folder_first => 'Choisissez d\'abord un dossier cloud';
  @override
  String get confirm_title => 'Restaurer la sauvegarde ?';
  @override
  String warning({required Object Name}) =>
      'Vos données actuelles sur cet appareil seront remplacées par cet état. Les modifications postérieures à « ${Name} » seront perdues.';
  @override
  String get confirm_button => 'Oui, remplacer et restaurer';
  @override
  String get restoring => 'Restauration en cours …';
  @override
  String get back => 'Retour';
}

// Path: backup.menu
class _TranslationsBackupMenuFr extends TranslationsBackupMenuDe {
  _TranslationsBackupMenuFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get share => 'Partager';
  @override
  String get restore => 'Restaurer';
  @override
  String get delete => 'Supprimer';
}

// Path: backup.delete_dialog
class _TranslationsBackupDeleteDialogFr
    extends TranslationsBackupDeleteDialogDe {
  _TranslationsBackupDeleteDialogFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Supprimer la sauvegarde ?';
  @override
  String get confirm => 'Supprimer';
}

// Path: backup.restore_dialog
class _TranslationsBackupRestoreDialogFr
    extends TranslationsBackupRestoreDialogDe {
  _TranslationsBackupRestoreDialogFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Restaurer la sauvegarde';
  @override
  String get content_picked =>
      'Les données locales actuelles seront écrasées par la sauvegarde sélectionnée. Continuer ?';
  @override
  String content_named({required Object Name}) =>
      'Les données locales actuelles seront écrasées par la sauvegarde\n"${Name}".\n\nContinuer ?';
  @override
  String get confirm => 'Restaurer';
}

// Path: backup.reminder
class _TranslationsBackupReminderFr extends TranslationsBackupReminderDe {
  _TranslationsBackupReminderFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mettre la sauvegarde à l\'abri';
  @override
  String get never =>
      'Vous n\'avez encore enregistré aucune sauvegarde externe.';
  @override
  String age({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'Votre dernière sauvegarde externe date d\'1 jour.',
        other: 'Votre dernière sauvegarde externe date de ${Count} jours.',
      );
  @override
  String get body =>
      'Enregistrez-la dès maintenant en lieu sûr (iCloud, Drive, e-mail) afin de ne pas perdre vos données en cas de perte de l\'appareil.';
  @override
  String get snooze => 'Me rappeler plus tard';
  @override
  String get already_saved => 'Déjà enregistrée';
  @override
  String get share_now => 'Partager maintenant';
  @override
  String get cloud_hint =>
      'Tu peux aussi activer la sauvegarde automatique dans le cloud : chaque sauvegarde est alors envoyée dans ton cloud sans rien faire.';
  @override
  String get setup_cloud => 'Configurer le cloud';
}

// Path: backup.events
class _TranslationsBackupEventsFr extends TranslationsBackupEventsDe {
  _TranslationsBackupEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Sauvegarde créée';
  @override
  String create_failed({required Object Error}) =>
      'Échec de la sauvegarde : ${Error}';
  @override
  String share_failed({required Object Error}) => 'Échec du partage : ${Error}';
  @override
  String delete_failed({required Object Error}) =>
      'Échec de la suppression : ${Error}';
  @override
  String restore_failed({required Object Error}) =>
      'Échec de la restauration : ${Error}';
  @override
  String get created_without_photos =>
      'Sauvegarde créée, mais sans les photos : ensemble, elles dépassent 100 Mo. Téléchargez-les avec « Télécharger les photos ».';
  @override
  String photos_downloaded({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: 'Photos téléchargées en 1 fichier',
        other: 'Photos téléchargées en ${N} fichiers',
      );
  @override
  String get no_photos => 'Il n\'y a pas encore de photos.';
  @override
  String photos_imported({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: '1 photo restaurée',
        other: '${N} photos restaurées',
      );
}

// Path: backup.cloud
class _TranslationsBackupCloudFr extends TranslationsBackupCloudDe {
  _TranslationsBackupCloudFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Sauvegarde cloud';
  @override
  String get enable => 'Sauvegarder automatiquement dans le cloud';
  @override
  String get choose_location => 'Choisir un dossier cloud…';
  @override
  String get location_none => 'Aucun dossier cloud choisi';
  @override
  String location_set({required Object Name}) => 'Destination : ${Name}';
  @override
  String get sync_now => 'Synchroniser maintenant';
  @override
  String get auto_title => 'Sauvegarde cloud automatique';
  @override
  String get auto_on => 'Active · sauvegarde vos données automatiquement';
  @override
  String get auto_off => 'Désactivée';
  @override
  String get folder_label => 'Dossier cloud';
  @override
  String get change => 'Modifier';
  @override
  late final _TranslationsBackupCloudChooseFolderDialogFr choose_folder_dialog =
      _TranslationsBackupCloudChooseFolderDialogFr._(_root);
  @override
  late final _TranslationsBackupCloudSyncAfterChangeDialogFr
      sync_after_change_dialog =
      _TranslationsBackupCloudSyncAfterChangeDialogFr._(_root);
  @override
  String get last_sync_label => 'Dernière synchronisation';
  @override
  String get syncing => 'Synchronisation en cours …';
  @override
  String get syncing_hint =>
      'Vos photos et vos données sont envoyées vers le cloud.';
  @override
  String get settings => 'Paramètres de synchronisation';
  @override
  late final _TranslationsBackupCloudIntervalFr interval =
      _TranslationsBackupCloudIntervalFr._(_root);
  @override
  late final _TranslationsBackupCloudStatusFr status =
      _TranslationsBackupCloudStatusFr._(_root);
  @override
  late final _TranslationsBackupCloudEventsFr events =
      _TranslationsBackupCloudEventsFr._(_root);
}

// Path: backup.browser
class _TranslationsBackupBrowserFr extends TranslationsBackupBrowserDe {
  _TranslationsBackupBrowserFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get download => 'Télécharger la sauvegarde';
  @override
  String get download_hint =>
      'Enregistre vos données, photos comprises, dans vos téléchargements. Si les photos dépassent ensemble 100 Mo, vous les téléchargez séparément.';
  @override
  String get photos_download => 'Télécharger les photos';
  @override
  String get photos_download_hint =>
      'Toutes les photos en fichiers image, nommées d\'après le numéro de bague. Au-delà de 100 Mo, réparties en plusieurs fichiers zip.';
  @override
  String get photos_import => 'Restaurer les photos';
  @override
  String get photos_import_hint =>
      'Choisissez un ou plusieurs fichiers de photos. Chaque photo retrouve son oiseau d\'elle-même.';
}

// Path: colors.stats
class _TranslationsColorsStatsFr extends TranslationsColorsStatsDe {
  _TranslationsColorsStatsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Oiseaux';
  @override
  String get male_roosters => 'Mâles';
  @override
  String get female_hens => 'Femelles';
}

// Path: cages.section
class _TranslationsCagesSectionFr extends TranslationsCagesSectionDe {
  _TranslationsCagesSectionFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get basics => 'Données de base';
  @override
  String get capacity => 'Capacité et occupation';
}

// Path: cages.field
class _TranslationsCagesFieldFr extends TranslationsCagesFieldDe {
  _TranslationsCagesFieldFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get type => 'Type';
  @override
  String get location => 'Emplacement';
  @override
  String get max_capacity => 'Places maximales';
}

// Path: cages.units
class _TranslationsCagesUnitsFr extends TranslationsCagesUnitsDe {
  _TranslationsCagesUnitsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'oiseaux';
}

// Path: cages.filters
class _TranslationsCagesFiltersFr extends TranslationsCagesFiltersDe {
  _TranslationsCagesFiltersFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Vide';
  @override
  String get breeding => 'Couvée en cours';
  @override
  String show_results({required Object Count}) => 'Afficher ${Count} cages';
  @override
  String filtered_of({required Object Total}) => 'sur ${Total} cages';
  @override
  String get occupied => 'Occupée';
}

// Path: cages.types
class _TranslationsCagesTypesFr extends TranslationsCagesTypesDe {
  _TranslationsCagesTypesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get aviary => 'Volière';
  @override
  String get breeding_box => 'Cage d\'élevage';
  @override
  String get quarantine => 'Quarantaine';
}

// Path: species.section
class _TranslationsSpeciesSectionFr extends TranslationsSpeciesSectionDe {
  _TranslationsSpeciesSectionFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identité';
  @override
  String get lifecycle => 'Cycle de vie';
  @override
  String get icon => 'Icône';
  @override
  String get notes => 'Notes';
}

// Path: species.stats
class _TranslationsSpeciesStatsFr extends TranslationsSpeciesStatsDe {
  _TranslationsSpeciesStatsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get stock => 'En cheptel';
  @override
  String get male_roosters => 'Mâles';
  @override
  String get female_hens => 'Femelles';
}

// Path: contacts.fields
class _TranslationsContactsFieldsFr extends TranslationsContactsFieldsDe {
  _TranslationsContactsFieldsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get first_name => 'Prénom';
  @override
  String get last_name => 'Nom';
  @override
  late final _TranslationsContactsFieldsTitleFr title =
      _TranslationsContactsFieldsTitleFr._(_root);
  @override
  late final _TranslationsContactsFieldsAppUserFr app_user =
      _TranslationsContactsFieldsAppUserFr._(_root);
  @override
  String get email => 'E-mail';
  @override
  String get number => 'Numéro d\'éleveur';
  @override
  String get phone => 'Numéro de téléphone';
  @override
  String get cell_phone_number => 'Numéro de mobile';
  @override
  String get address => 'Adresse';
  @override
  String get city => 'Ville';
  @override
  String get country => 'Pays';
  @override
  String get postal => 'Code postal';
  @override
  String get website => 'Site web';
}

// Path: contacts.sections
class _TranslationsContactsSectionsFr extends TranslationsContactsSectionsDe {
  _TranslationsContactsSectionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get personal => 'Informations personnelles';
  @override
  String get app_user => 'Utilisateur de l\'application';
  @override
  String get breeder => 'Informations sur l\'éleveur';
  @override
  String get contact => 'Coordonnées';
  @override
  String get address => 'Adresse';
  @override
  String get meta => 'Métadonnées';
}

// Path: contacts.action_button
class _TranslationsContactsActionButtonFr
    extends TranslationsContactsActionButtonDe {
  _TranslationsContactsActionButtonFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get open_website_tooltipp => 'Ouvrir le site web';
  @override
  String get send_email_tooltipp => 'Écrire un e-mail';
  @override
  String get call_tooltipp => 'Appeler';
}

// Path: contacts.overview
class _TranslationsContactsOverviewFr extends TranslationsContactsOverviewDe {
  _TranslationsContactsOverviewFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get total_label => 'Contacts';
  @override
  String bought_chip({required Object Count}) => '${Count} achetés';
  @override
  String sold_chip({required Object Count}) => '${Count} vendus';
  @override
  String get all_contacts => 'Tous les contacts';
  @override
  String get search_hint => 'Rechercher un nom, une ville …';
  @override
  String activity_sold({required Object Ring}) => 'Vendu ${Ring}';
  @override
  String activity_bought({required Object Ring}) => 'Acheté ${Ring}';
}

// Path: contacts.card
class _TranslationsContactsCardFr extends TranslationsContactsCardDe {
  _TranslationsContactsCardFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get call => 'Appeler';
  @override
  String get email => 'E-mail';
  @override
  String get details => 'Détails';
}

// Path: contacts.detail
class _TranslationsContactsDetailFr extends TranslationsContactsDetailDe {
  _TranslationsContactsDetailFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contact';
  @override
  String get bought => 'Acheté';
  @override
  String get sold => 'Vendu';
  @override
  String get balance => 'Solde';
  @override
  String get contact_data => 'Coordonnées';
  @override
  String get no_contact_data => 'Aucune coordonnée enregistrée';
  @override
  String get linked_birds => 'Oiseaux liés';
  @override
  String get role_sold => 'VENDU';
  @override
  String get role_bought => 'ACHETÉ';
  @override
  String get location => 'Emplacement';
  @override
  String get edit => 'Modifier';
}

// Path: contacts.account
class _TranslationsContactsAccountFr extends TranslationsContactsAccountDe {
  _TranslationsContactsAccountFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compte de l\'app';
  @override
  String get linked => 'Lié à un compte de l\'app';
  @override
  String get linked_hint =>
      'Les transferts vers ce contact arrivent directement dans son app.';
  @override
  String get not_linked => 'Non lié';
  @override
  String get not_linked_hint =>
      'Liez-le avec le code contact de l\'éleveur pour lui remettre des oiseaux directement dans son app.';
  @override
  String get link => 'Lier';
  @override
  String get unlink => 'Délier';
  @override
  String get link_title => 'Lier à un compte de l\'app';
  @override
  String get link_body =>
      'Demandez à l\'éleveur son code contact. Il le trouve sous Compte → Mon code contact.';
  @override
  String get code_label => 'Code contact';
  @override
  String get linked_done => 'Contact lié';
  @override
  String get unlinked_done => 'Lien supprimé';
  @override
  String get unlink_title => 'Supprimer le lien ?';
  @override
  String get unlink_body =>
      'Les transferts vers ce contact repasseront par code ou code QR.';
  @override
  String get my_code => 'Mon code contact';
  @override
  String get my_code_hint =>
      'Donnez ce code aux éleveurs dont vous recevez des oiseaux. Ils verront votre nom et votre numéro d\'éleveur et pourront vous remettre des oiseaux directement dans l\'app.';
  @override
  String get copy => 'Copier le code';
  @override
  String get copied => 'Code copié';
}

// Path: contacts.photo
class _TranslationsContactsPhotoFr extends TranslationsContactsPhotoDe {
  _TranslationsContactsPhotoFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get add => 'Ajouter une photo';
  @override
  String get change => 'Changer la photo';
  @override
  String get remove => 'Supprimer la photo';
  @override
  String get view => 'Afficher la photo en grand';
  @override
  String get failed => 'La photo n\'a pas pu être ajoutée';
}

// Path: breeding_pairs.status
class _TranslationsBreedingPairsStatusFr
    extends TranslationsBreedingPairsStatusDe {
  _TranslationsBreedingPairsStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Statut';
  @override
  String get active => 'Actif';
  @override
  String get paused => 'En pause';
  @override
  String get finished => 'Terminé';
}

// Path: breeding_pairs.year_filter
class _TranslationsBreedingPairsYearFilterFr
    extends TranslationsBreedingPairsYearFilterDe {
  _TranslationsBreedingPairsYearFilterFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'ANNÉE';
  @override
  String get all => 'Toutes';
}

// Path: breeding_pairs.filter
class _TranslationsBreedingPairsFilterFr
    extends TranslationsBreedingPairsFilterDe {
  _TranslationsBreedingPairsFilterFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => 'Afficher ${Count} couples';
  @override
  String filtered_of({required Object Total}) => 'sur ${Total} couples';
}

// Path: breeding_pairs.brood_status
class _TranslationsBreedingPairsBroodStatusFr
    extends TranslationsBreedingPairsBroodStatusDe {
  _TranslationsBreedingPairsBroodStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get active => 'active';
  @override
  String get inactive => 'en pause';
  @override
  String get completed => 'terminée';
}

// Path: breeding_pairs.sort_by
class _TranslationsBreedingPairsSortByFr
    extends TranslationsBreedingPairsSortByDe {
  _TranslationsBreedingPairsSortByFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get cage => 'Volière';
  @override
  String get updated => 'Dernière modification';
  @override
  String get created => 'Créé le';
}

// Path: breeding_pairs.stats
class _TranslationsBreedingPairsStatsFr
    extends TranslationsBreedingPairsStatsDe {
  _TranslationsBreedingPairsStatsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBreedingPairsStatsAbbrFr abbr =
      _TranslationsBreedingPairsStatsAbbrFr._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLabelFr label =
      _TranslationsBreedingPairsStatsLabelFr._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLegendFr legend =
      _TranslationsBreedingPairsStatsLegendFr._(_root);
}

// Path: resources.section
class _TranslationsResourcesSectionFr extends TranslationsResourcesSectionDe {
  _TranslationsResourcesSectionFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identité';
  @override
  String get basics => 'Données de base';
  @override
  String get lifecycle => 'Cycle de vie';
  @override
  String get icon => 'Icône';
  @override
  String get notes => 'Notes';
  @override
  String get color => 'Couleur';
}

// Path: resources.actions
class _TranslationsResourcesActionsFr extends TranslationsResourcesActionsDe {
  _TranslationsResourcesActionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get edit => 'Modifier';
}

// Path: resources.color_picker
class _TranslationsResourcesColorPickerFr
    extends TranslationsResourcesColorPickerDe {
  _TranslationsResourcesColorPickerFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Choisir une couleur';
}

// Path: resources.field
class _TranslationsResourcesFieldFr extends TranslationsResourcesFieldDe {
  _TranslationsResourcesFieldFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nom';
  @override
  String get required => 'Champ obligatoire';
}

// Path: resources.delete
class _TranslationsResourcesDeleteFr extends TranslationsResourcesDeleteDe {
  _TranslationsResourcesDeleteFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String with_usage({required Object Usage}) =>
      '${Usage} liens seront rompus. Continuer malgré tout ?';
}

// Path: resources.sort
class _TranslationsResourcesSortFr extends TranslationsResourcesSortDe {
  _TranslationsResourcesSortFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Trier';
  @override
  late final _TranslationsResourcesSortByFr by =
      _TranslationsResourcesSortByFr._(_root);
  @override
  String get asc => 'Croissant';
  @override
  String get desc => 'Décroissant';
}

// Path: birds.overview
class _TranslationsBirdsOverviewFr extends TranslationsBirdsOverviewDe {
  _TranslationsBirdsOverviewFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String subtitle({required Object Birds, required Object Cages}) =>
      '${Birds} oiseaux · ${Cages} cages';
  @override
  String for_sale({required Object Count}) => '${Count} à vendre';
  @override
  String get group_by_cage => 'Grouper : cage';
  @override
  String get no_cage => 'Sans cage';
  @override
  String get birds_label => 'Oiseaux';
  @override
  String get sale_badge => 'À vendre';
  @override
  String get empty => 'Aucun oiseau trouvé';
  @override
  String get view_grouped => 'Grouper par volière';
  @override
  String get view_list => 'Afficher en liste';
  @override
  String get view_table => 'Afficher en tableau';
  @override
  String get empty_none_title => 'Aucun oiseau pour l\'instant';
  @override
  String get empty_none_message =>
      'Ajoutez votre premier oiseau. Photos, parents et vente peuvent être complétés à tout moment.';
  @override
  String get empty_filtered_message =>
      'Aucun oiseau ne correspond au filtre ou à la recherche.';
  @override
  String get reset_filter => 'Réinitialiser le filtre';
  @override
  String filtered_of({required Object Total}) => 'sur ${Total} oiseaux';
}

// Path: birds.table
class _TranslationsBirdsTableFr extends TranslationsBirdsTableDe {
  _TranslationsBirdsTableFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get status => 'Statut';
  @override
  String get select_all => 'Tout sélectionner';
  @override
  String select_bird({required Object Ring}) => 'Sélectionner ${Ring}';
}

// Path: birds.filter
class _TranslationsBirdsFilterFr extends TranslationsBirdsFilterDe {
  _TranslationsBirdsFilterFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => 'Afficher ${Count} oiseaux';
  @override
  String get sort_title => 'Trier';
  @override
  String get more_title => 'Plus';
  @override
  String get show_deceased => 'Afficher les décédés';
  @override
  String get endangered_only => 'Espèces menacées uniquement';
  @override
  String get reportable_only => 'Espèces à déclarer uniquement';
  @override
  String get show_external => 'Afficher les ancêtres externes';
  @override
  String get my_birds => 'Mes oiseaux';
}

// Path: birds.age
class _TranslationsBirdsAgeFr extends TranslationsBirdsAgeDe {
  _TranslationsBirdsAgeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} jour',
        other: '${Count} jours',
      );
  @override
  String months({required Object Count}) => '${Count} mois';
  @override
  String years({required Object Count}) => '${Count} an(s)';
  @override
  String years_months({required Object Years, required Object Months}) =>
      '${Years} an(s) ${Months} mois';
}

// Path: birds.selection
class _TranslationsBirdsSelectionFr extends TranslationsBirdsSelectionDe {
  _TranslationsBirdsSelectionFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String count({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: '1 sélectionné',
        other: '${N} sélectionnés',
      );
  @override
  String get move_to_cage => 'Dans une cage';
  @override
  String get pick_cage => 'Choisir une cage';
  @override
  String get export => 'Exporter';
  @override
  String get delete => 'Supprimer';
  @override
  String get clear => 'Annuler la sélection';
  @override
  String delete_title({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: 'Supprimer 1 oiseau ?',
        other: 'Supprimer ${N} oiseaux ?',
      );
  @override
  String get delete_body =>
      'Les oiseaux vont à la corbeille avec leurs photos et leurs fiches de santé, et peuvent y être restaurés pendant 30 jours.';
  @override
  String moved({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: '1 oiseau déplacé',
        other: '${N} oiseaux déplacés',
      );
  @override
  String deleted({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one: '1 oiseau supprimé',
        other: '${N} oiseaux supprimés',
      );
  @override
  String get compare => 'Comparer';
}

// Path: birds.compare
class _TranslationsBirdsCompareFr extends TranslationsBirdsCompareDe {
  _TranslationsBirdsCompareFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object N}) => 'Comparaison (${N})';
}

// Path: pedigree.stats
class _TranslationsPedigreeStatsFr extends TranslationsPedigreeStatsDe {
  _TranslationsPedigreeStatsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get generations => 'Générations';
  @override
  String get ancestors => 'Ascendants';
  @override
  String get descendants => 'Descendants';
  @override
  String get inbreeding => 'Consanguinité';
  @override
  String get no_inbreeding => 'Aucune consanguinité';
}

// Path: bird.tabs
class _TranslationsBirdTabsFr extends TranslationsBirdTabsDe {
  _TranslationsBirdTabsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get general => 'Général';
  @override
  String get state_and_life => 'État';
  @override
  String get breeding => 'Élevage';
  @override
  String get purchase_and_sale => 'Finances';
}

// Path: bird.summary
class _TranslationsBirdSummaryFr extends TranslationsBirdSummaryDe {
  _TranslationsBirdSummaryFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get sex => 'Sexe';
  @override
  String get age => 'Âge';
  @override
  String get cage => 'Cage';
  @override
  String get offspring => 'Descendants';
  @override
  String get unknown => '—';
}

// Path: bird.sections
class _TranslationsBirdSectionsFr extends TranslationsBirdSectionsDe {
  _TranslationsBirdSectionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBirdSectionsIdentificationFr identification =
      _TranslationsBirdSectionsIdentificationFr._(_root);
  @override
  late final _TranslationsBirdSectionsKeepingFr keeping =
      _TranslationsBirdSectionsKeepingFr._(_root);
  @override
  late final _TranslationsBirdSectionsStatusFr status =
      _TranslationsBirdSectionsStatusFr._(_root);
  @override
  late final _TranslationsBirdSectionsSaleFr sale =
      _TranslationsBirdSectionsSaleFr._(_root);
  @override
  late final _TranslationsBirdSectionsPurchaseFr purchase =
      _TranslationsBirdSectionsPurchaseFr._(_root);
  @override
  late final _TranslationsBirdSectionsHealthFr health =
      _TranslationsBirdSectionsHealthFr._(_root);
  @override
  late final _TranslationsBirdSectionsLifeFr life =
      _TranslationsBirdSectionsLifeFr._(_root);
  @override
  late final _TranslationsBirdSectionsNotesFr notes =
      _TranslationsBirdSectionsNotesFr._(_root);
  @override
  late final _TranslationsBirdSectionsPhotosFr photos =
      _TranslationsBirdSectionsPhotosFr._(_root);
  @override
  late final _TranslationsBirdSectionsParentFr parent =
      _TranslationsBirdSectionsParentFr._(_root);
  @override
  late final _TranslationsBirdSectionsBreederFr breeder =
      _TranslationsBirdSectionsBreederFr._(_root);
  @override
  late final _TranslationsBirdSectionsChildrenFr children =
      _TranslationsBirdSectionsChildrenFr._(_root);
}

// Path: bird.profile
class _TranslationsBirdProfileFr extends TranslationsBirdProfileDe {
  _TranslationsBirdProfileFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Couvées';
  @override
  String in_brood({required Object Day}) => 'En couvée · jour ${Day}';
  @override
  String get deceased => 'Décédé';
  @override
  String get edit => 'Modifier';
  @override
  late final _TranslationsBirdProfileActionsFr actions =
      _TranslationsBirdProfileActionsFr._(_root);
  @override
  late final _TranslationsBirdProfileCardsFr cards =
      _TranslationsBirdProfileCardsFr._(_root);
  @override
  late final _TranslationsBirdProfileRowsFr rows =
      _TranslationsBirdProfileRowsFr._(_root);
  @override
  String get no_notes => 'Pas encore de notes.';
  @override
  String get no_offspring => 'Pas encore de descendants.';
  @override
  String offspring_show_all({required Object Count}) => 'Afficher les ${Count}';
  @override
  String get offspring_show_less => 'Afficher moins';
  @override
  String get no_bookings => 'Aucune opération pour cet oiseau.';
  @override
  String get timeline_empty => 'Pas encore de données pour l\'historique.';
  @override
  late final _TranslationsBirdProfileEventsFr events =
      _TranslationsBirdProfileEventsFr._(_root);
  @override
  String get external => 'Ancêtre issu d’un passeport';
  @override
  String external_from({required Object Breeder}) =>
      'Ancêtre issu d’un passeport · éleveur ${Breeder}';
}

// Path: bird.create
class _TranslationsBirdCreateFr extends TranslationsBirdCreateDe {
  _TranslationsBirdCreateFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get origin_question => 'D\'où vient l\'oiseau ?';
  @override
  late final _TranslationsBirdCreateOriginFr origin =
      _TranslationsBirdCreateOriginFr._(_root);
  @override
  String get egg_question => 'De quel œuf ?';
  @override
  String eggs_open({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} sans oiseau',
        other: '${Count} sans oiseau',
      );
  @override
  String get egg_search => 'Bague des parents ou cage';
  @override
  String get egg_taken =>
      'Parents, espèce, date d\'éclosion et éleveur sont repris de la couvée.';
  @override
  String get pick_parents => 'Absent ? Choisir les parents soi-même';
  @override
  String get pick_egg => 'Choisir quand même un œuf';
  @override
  String get no_eggs =>
      'Aucun œuf éclos sans oiseau. Choisis les parents toi-même.';
  @override
  String get no_match => 'Aucune couvée ne correspond à la recherche.';
  @override
  String hatched_on({required Object Date}) => 'éclos le ${Date}';
  @override
  String fledged_on({required Object Date}) => 'envolé le ${Date}';
  @override
  String get details => 'À propos de l\'oiseau';
}

// Path: bird.owner
class _TranslationsBirdOwnerFr extends TranslationsBirdOwnerDe {
  _TranslationsBirdOwnerFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get belongs_to_other => 'Appartient à quelqu\'un d\'autre';
  @override
  String get hidden_hint =>
      'Cet oiseau appartient à quelqu\'un d\'autre. La liste des oiseaux le masque tant que vous n\'y modifiez pas le filtre « Propriétaire ».';
}

// Path: pair_detail.kpi
class _TranslationsPairDetailKpiFr extends TranslationsPairDetailKpiDe {
  _TranslationsPairDetailKpiFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Nichées';
  @override
  String get eggs => 'Œufs';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolés';
}

// Path: brood.kpi
class _TranslationsBroodKpiFr extends TranslationsBroodKpiDe {
  _TranslationsBroodKpiFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get eggs => 'Œufs';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolés';
}

// Path: egg.status
class _TranslationsEggStatusFr extends TranslationsEggStatusDe {
  _TranslationsEggStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Pondu';
  @override
  String get fertilized => 'Fécondé';
  @override
  String get unfertilized => 'Non fécondé';
  @override
  String get hatched => 'Éclos';
  @override
  String get dead => 'Mort';
  @override
  String get fledged => 'Envolé';
  @override
  String get in_stock => 'En cheptel';
  @override
  String get unknown => 'Inconnu';
}

// Path: egg.action
class _TranslationsEggActionFr extends TranslationsEggActionDe {
  _TranslationsEggActionFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get set_ringnumber => 'Saisir un nouveau numéro de bague';
}

// Path: egg.lifecycle
class _TranslationsEggLifecycleFr extends TranslationsEggLifecycleDe {
  _TranslationsEggLifecycleFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Number}) => 'Œuf ${Number}';
  @override
  String get section_cycle => 'Cycle de vie';
  @override
  String get section_details => 'Détails';
  @override
  String get set_date => 'Définir la date';
  @override
  String get confirm_delete => 'Supprimer l\'œuf ?';
}

// Path: common.sale_status
class _TranslationsCommonSaleStatusFr extends TranslationsCommonSaleStatusDe {
  _TranslationsCommonSaleStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Statut d\'achat/vente';
  @override
  String get not_for_sale => 'Pas à vendre';
  @override
  String get listed => 'Proposé à la vente';
  @override
  String get reserved => 'Réservé';
  @override
  String get sold => 'Vendu';
  @override
  String get not_for_sale_info =>
      'Cet oiseau n\'est pas à vendre actuellement.';
  @override
  String get listed_info => 'Cet oiseau est proposé à la vente.';
  @override
  String get reserved_info => 'Cet oiseau est réservé.';
  @override
  String get sold_info => 'Cet oiseau a été vendu.';
}

// Path: common.sex
class _TranslationsCommonSexFr extends TranslationsCommonSexDe {
  _TranslationsCommonSexFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sexe';
  @override
  String get male => 'Mâle';
  @override
  String get female => 'Femelle';
  @override
  String get unknown => 'Inconnu';
}

// Path: common.sell
class _TranslationsCommonSellFr extends TranslationsCommonSellDe {
  _TranslationsCommonSellFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Année de vente';
  @override
  String get bird => 'Vendre l\'oiseau';
  @override
  late final _TranslationsCommonSellPriceFr price =
      _TranslationsCommonSellPriceFr._(_root);
}

// Path: common.bought
class _TranslationsCommonBoughtFr extends TranslationsCommonBoughtDe {
  _TranslationsCommonBoughtFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Année d\'achat';
  @override
  String get from => 'Acheté à';
  @override
  String get at => 'Acheté le';
  @override
  String get price => 'Prix d\'achat';
}

// Path: common.sorting
class _TranslationsCommonSortingFr extends TranslationsCommonSortingDe {
  _TranslationsCommonSortingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tri';
  @override
  String get updated => 'Dernière mise à jour';
  @override
  String get age => 'Âge';
  @override
  String get ringnumber => 'Numéro de bague';
}

// Path: common.sold
class _TranslationsCommonSoldFr extends TranslationsCommonSoldDe {
  _TranslationsCommonSoldFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get to => 'Vendu à';
  @override
  String get at => 'Vendu le';
}

// Path: common.unit
class _TranslationsCommonUnitFr extends TranslationsCommonUnitDe {
  _TranslationsCommonUnitFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get m => 'm';
  @override
  String get cm => 'cm';
}

// Path: common.hint
class _TranslationsCommonHintFr extends TranslationsCommonHintDe {
  _TranslationsCommonHintFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get select => 'Choisir';
  @override
  String get text => 'Saisir';
}

// Path: common.search_in
class _TranslationsCommonSearchInFr extends TranslationsCommonSearchInDe {
  _TranslationsCommonSearchInFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Rechercher des oiseaux';
  @override
  String get pairs => 'Rechercher des couples';
  @override
  String get contacts => 'Rechercher des contacts';
  @override
  String get bookings => 'Rechercher des écritures';
  @override
  String get cages => 'Rechercher des cages';
  @override
  String get species => 'Rechercher des espèces';
  @override
  String get colors => 'Rechercher des couleurs';
  @override
  String get categories => 'Rechercher des catégories';
}

// Path: common.picker
class _TranslationsCommonPickerFr extends TranslationsCommonPickerDe {
  _TranslationsCommonPickerFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Aucune entrée pour le moment';
  @override
  String get no_match => 'Aucun résultat';
  @override
  String create({required Object Name}) => 'Créer « ${Name} »';
  @override
  String get name => 'Nom';
  @override
  String get save => 'Créer';
}

// Path: common.filter
class _TranslationsCommonFilterFr extends TranslationsCommonFilterDe {
  _TranslationsCommonFilterFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Filtres';
  @override
  String active({required Object Count}) => 'Filtres, actifs : ${Count}';
  @override
  String remove({required Object Name}) => 'Retirer le filtre « ${Name} »';
  @override
  String get all => 'Tous';
  @override
  String get none => 'Aucun';
  @override
  String get no_options => 'Aucune entrée trouvée.';
  @override
  String column({required Object Name, required Object Value}) =>
      'Filtrer par ${Name} : ${Value}';
}

// Path: common.legal
class _TranslationsCommonLegalFr extends TranslationsCommonLegalDe {
  _TranslationsCommonLegalFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get imprint => 'Mentions légales';
  @override
  String get privacy => 'Confidentialité';
}

// Path: auth.validators
class _TranslationsAuthValidatorsFr extends TranslationsAuthValidatorsDe {
  _TranslationsAuthValidatorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get email => 'Veuillez saisir une adresse e-mail valide';
  @override
  String get email_format => 'Veuillez saisir une adresse e-mail valide';
  @override
  String get password => 'Veuillez saisir un mot de passe';
  @override
  String get password_length =>
      'Le mot de passe doit comporter au moins 6 caractères';
  @override
  String get first_name => 'Veuillez saisir votre prénom';
  @override
  String get first_name_length =>
      'Le prénom doit comporter au moins 3 caractères';
  @override
  String get last_name => 'Veuillez saisir votre nom';
}

// Path: csv_import.birds
class _TranslationsCsvImportBirdsFr extends TranslationsCsvImportBirdsDe {
  _TranslationsCsvImportBirdsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oiseaux';
  @override
  String get description =>
      'Importez des oiseaux avec espèce,\ncouleur et volière';
  @override
  String get import_title => 'Importer des oiseaux depuis un CSV';
  @override
  String get import_description =>
      'Choisissez un fichier CSV contenant vos données d\'oiseaux.\nLes espèces, couleurs et volières sont créées automatiquement si elles n\'existent pas encore. Le séparateur attendu dans le fichier CSV est le point-virgule (;). Le format de date doit être yyyy-MM-dd, dd.MM.yyyy ou dd/MM/yyyy.';
  @override
  String import_button({required Object Count}) => 'Importer ${Count} oiseaux';
  @override
  String get item_name => 'oiseaux';
}

// Path: csv_import.contacts
class _TranslationsCsvImportContactsFr extends TranslationsCsvImportContactsDe {
  _TranslationsCsvImportContactsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contacts';
  @override
  String get description =>
      'Importez des coordonnées\nd\'éleveurs ou d\'acheteurs';
  @override
  String get import_title => 'Importer des contacts depuis un CSV';
  @override
  String get import_description =>
      'Choisissez un fichier CSV contenant vos coordonnées. Le séparateur attendu dans le fichier CSV est le point-virgule (;).';
  @override
  String import_button({required Object Count}) => 'Importer ${Count} contacts';
  @override
  String get item_name => 'contacts';
}

// Path: csv_import.columns
class _TranslationsCsvImportColumnsFr extends TranslationsCsvImportColumnsDe {
  _TranslationsCsvImportColumnsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Colonnes prises en charge :';
  @override
  String get date_formats =>
      'Formats de date : yyyy-MM-dd, dd.MM.yyyy, dd/MM/yyyy';
  @override
  String get bird_columns =>
      '• ringnumber / ring / ringnummer - Numéro de bague (obligatoire)\n• species / art / vogelart - Espèce\n• color / farbe / colour - Couleur\n• cage / voliere / käfig - Volière\n• sex / geschlecht - Sexe (male/female/männlich/weiblich)\n• born_at / geboren / geburtsdatum - Date de naissance\n• father / vater - Numéro de bague du père\n• mother / mutter - Numéro de bague de la mère\n• notes / notizen / bemerkungen - Notes';
  @override
  String get contact_columns =>
      '• firstname / vorname - Prénom\n• name / nachname / lastname - Nom (au moins le prénom ou le nom est requis)\n• number / nummer / kundennummer - Numéro de contact\n• phone / telefon / mobil - Numéro de téléphone\n• email / e-mail / mail - Adresse e-mail\n• address / adresse / strasse - Rue\n• city / stadt / ort - Ville\n• postalcode / plz / zip - Code postal\n• country / land - Pays\n• website / homepage / url - Site web';
}

// Path: csv_import.preview
class _TranslationsCsvImportPreviewFr extends TranslationsCsvImportPreviewDe {
  _TranslationsCsvImportPreviewFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String valid({required Object Count}) => '${Count} valides';
  @override
  String invalid({required Object Count}) => '${Count} non valides';
}

// Path: csv_import.table
class _TranslationsCsvImportTableFr extends TranslationsCsvImportTableDe {
  _TranslationsCsvImportTableFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get row => '#';
  @override
  String get ring_number => 'Numéro de bague';
  @override
  String get species => 'Espèce';
  @override
  String get color => 'Couleur';
  @override
  String get cage => 'Volière';
  @override
  String get sex => 'Sexe';
  @override
  String get birth_date => 'Naissance';
  @override
  String get death_date => 'Décès';
  @override
  String get father => 'Père';
  @override
  String get mother => 'Mère';
  @override
  String get breeder => 'Éleveur';
  @override
  String get owner => 'Propriétaire';
  @override
  String get status => 'Statut';
  @override
  String get number => 'Numéro';
  @override
  String get first_name => 'Prénom';
  @override
  String get last_name => 'Nom';
  @override
  String get phone => 'Téléphone';
  @override
  String get cell_phone => 'Mobile';
  @override
  String get email => 'E-mail';
  @override
  String get city => 'Ville';
}

// Path: csv_import.status
class _TranslationsCsvImportStatusFr extends TranslationsCsvImportStatusDe {
  _TranslationsCsvImportStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get error => 'Erreur';
  @override
  String get missing_ring_number => 'Numéro de bague manquant';
  @override
  String get missing_name => 'Nom manquant';
  @override
  String get no_ring_number => 'Aucun numéro de bague';
}

// Path: csv_import.summary
class _TranslationsCsvImportSummaryFr extends TranslationsCsvImportSummaryDe {
  _TranslationsCsvImportSummaryFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get successful => 'Importés avec succès';
  @override
  String get failed => 'Échoués';
  @override
  String get skipped_duplicates => 'Ignorés (doublons)';
  @override
  String get skipped_invalid => 'Ignorés (non valides)';
  @override
  String get species_created => 'Nouvelles espèces créées';
  @override
  String get colors_created => 'Nouvelles couleurs créées';
  @override
  String get cages_created => 'Nouvelles volières créées';
  @override
  String get failed_imports => 'Imports échoués';
  @override
  String get skipped_entries => 'Entrées ignorées (doublons)';
}

// Path: csv_import.errors
class _TranslationsCsvImportErrorsFr extends TranslationsCsvImportErrorsDe {
  _TranslationsCsvImportErrorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get select_csv_file => 'Veuillez choisir un fichier CSV';
  @override
  String get not_csv_file =>
      'Le fichier sélectionné n\'est pas un fichier CSV.';
  @override
  String get could_not_read_file => 'Le fichier n\'a pas pu être lu';
  @override
  String get error_reading_file => 'Erreur lors de la lecture du fichier';
  @override
  String get ring_number_exists => 'Numéro de bague déjà existant';
  @override
  String get could_not_create_bird => 'L\'oiseau n\'a pas pu être créé';
  @override
  String contact_number_exists({required Object Number}) =>
      'Le numéro de contact « ${Number} » existe déjà';
  @override
  String get could_not_create_contact => 'Le contact n\'a pas pu être créé';
}

// Path: menu.sections
class _TranslationsMenuSectionsFr extends TranslationsMenuSectionsDe {
  _TranslationsMenuSectionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get main => 'Sections principales';
  @override
  String get insights => 'Analyse';
  @override
  String get data => 'Données de référence';
  @override
  String get settings => 'Paramètres';
}

// Path: menu.birds
class _TranslationsMenuBirdsFr extends TranslationsMenuBirdsDe {
  _TranslationsMenuBirdsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Oiseaux';
  @override
  String get description => 'Gérez vos oiseaux';
}

// Path: menu.contacts
class _TranslationsMenuContactsFr extends TranslationsMenuContactsDe {
  _TranslationsMenuContactsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contacts';
  @override
  String get description => 'Gérez vos contacts';
}

// Path: menu.breedings
class _TranslationsMenuBreedingsFr extends TranslationsMenuBreedingsDe {
  _TranslationsMenuBreedingsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Élevages';
  @override
  String get description => 'Couples actifs et passés';
  @override
  String get short => 'Élevage';
}

// Path: menu.resources
class _TranslationsMenuResourcesFr extends TranslationsMenuResourcesDe {
  _TranslationsMenuResourcesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ressources';
  @override
  String get description => 'Couleurs, espèces, volières';
}

// Path: menu.finances
class _TranslationsMenuFinancesFr extends TranslationsMenuFinancesDe {
  _TranslationsMenuFinancesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Finances';
  @override
  String get description => 'Livre de caisse';
}

// Path: menu.csv_import
class _TranslationsMenuCsvImportFr extends TranslationsMenuCsvImportDe {
  _TranslationsMenuCsvImportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Import CSV';
  @override
  String get description => 'Importez des données depuis un CSV';
}

// Path: menu.account
class _TranslationsMenuAccountFr extends TranslationsMenuAccountDe {
  _TranslationsMenuAccountFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compte';
  @override
  String get description => 'Votre compte';
}

// Path: menu.species
class _TranslationsMenuSpeciesFr extends TranslationsMenuSpeciesDe {
  _TranslationsMenuSpeciesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Espèces';
  @override
  String get description => 'Gérer les espèces d\'oiseaux';
}

// Path: menu.cages
class _TranslationsMenuCagesFr extends TranslationsMenuCagesDe {
  _TranslationsMenuCagesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Volières';
  @override
  String get description => 'Volières et cages';
}

// Path: menu.colors
class _TranslationsMenuColorsFr extends TranslationsMenuColorsDe {
  _TranslationsMenuColorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Couleurs';
  @override
  String get description => 'Variétés de couleur';
}

// Path: menu.finance_categories
class _TranslationsMenuFinanceCategoriesFr
    extends TranslationsMenuFinanceCategoriesDe {
  _TranslationsMenuFinanceCategoriesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Catégories financières';
  @override
  String get description => 'Catégories de recettes et de dépenses';
}

// Path: menu.home
class _TranslationsMenuHomeFr extends TranslationsMenuHomeDe {
  _TranslationsMenuHomeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aujourd\'hui';
  @override
  String get description => 'Aperçu du cheptel et des couvées';
}

// Path: menu.dashboard
class _TranslationsMenuDashboardFr extends TranslationsMenuDashboardDe {
  _TranslationsMenuDashboardFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Analyse';
  @override
  String get description => 'Élevage, effectif et finances au fil des ans';
}

// Path: menu.more
class _TranslationsMenuMoreFr extends TranslationsMenuMoreDe {
  _TranslationsMenuMoreFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Plus';
  @override
  String get description => 'Contacts, données de base et réglages';
}

// Path: menu.detail_pane
class _TranslationsMenuDetailPaneFr extends TranslationsMenuDetailPaneDe {
  _TranslationsMenuDetailPaneFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aucune sélection';
  @override
  String get message =>
      'Sélectionnez une entrée à gauche pour voir ses détails.';
}

// Path: menu.passport_import
class _TranslationsMenuPassportImportFr
    extends TranslationsMenuPassportImportDe {
  _TranslationsMenuPassportImportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importer un passeport d’oiseau';
  @override
  String get description => 'Reprendre un oiseau d’un autre éleveur';
  @override
  String get short => 'Passeport';
}

// Path: menu.trash
class _TranslationsMenuTrashFr extends TranslationsMenuTrashDe {
  _TranslationsMenuTrashFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Corbeille';
  @override
  String get description => 'Restaurer les éléments supprimés pendant 30 jours';
}

// Path: menu.rail
class _TranslationsMenuRailFr extends TranslationsMenuRailDe {
  _TranslationsMenuRailFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get extend => 'Développer la navigation';
  @override
  String get collapse => 'Réduire la navigation';
}

// Path: dialog.discard_changes
class _TranslationsDialogDiscardChangesFr
    extends TranslationsDialogDiscardChangesDe {
  _TranslationsDialogDiscardChangesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Abandonner les modifications ?';
  @override
  String get content => 'Vos modifications seront abandonnées, êtes-vous sûr ?';
}

// Path: dialog.delete_entry
class _TranslationsDialogDeleteEntryFr extends TranslationsDialogDeleteEntryDe {
  _TranslationsDialogDeleteEntryFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get content => 'Voulez-vous vraiment supprimer cette entrée ?';
}

// Path: export.events
class _TranslationsExportEventsFr extends TranslationsExportEventsDe {
  _TranslationsExportEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String succeeded({required Object FileName}) => '« ${FileName} » créé.';
  @override
  String failed({required Object Error}) => 'Échec de l\'export : ${Error}';
}

// Path: export.format
class _TranslationsExportFormatFr extends TranslationsExportFormatDe {
  _TranslationsExportFormatFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Format';
  @override
  late final _TranslationsExportFormatCsvFr csv =
      _TranslationsExportFormatCsvFr._(_root);
  @override
  late final _TranslationsExportFormatPdfFr pdf =
      _TranslationsExportFormatPdfFr._(_root);
}

// Path: export.preset
class _TranslationsExportPresetFr extends TranslationsExportPresetDe {
  _TranslationsExportPresetFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Étendue';
}

// Path: export.pdf
class _TranslationsExportPdfFr extends TranslationsExportPdfDe {
  _TranslationsExportPdfFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String page({required Object Page, required Object Total}) =>
      'Page ${Page} sur ${Total}';
}

// Path: export.header
class _TranslationsExportHeaderFr extends TranslationsExportHeaderDe {
  _TranslationsExportHeaderFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'En-tête PDF';
  @override
  String get subtitle => 'En-tête des PDF exportés';
  @override
  String get list_empty =>
      'Aucun en-tête créé pour le moment. Sans profil, l\'export utilise le nom de la liste et les données de votre profil.';
  @override
  String get add => 'Créer un en-tête';
  @override
  String get new_name => 'Nouvel en-tête';
  @override
  String get none => 'Sans en-tête';
  @override
  String get default_badge => 'Par défaut';
  @override
  String get set_default => 'Utiliser par défaut';
  @override
  String get delete_title => 'Supprimer l\'en-tête ?';
  @override
  String delete_content({required Object Name}) =>
      '« ${Name} » sera supprimé définitivement.';
  @override
  String get deleted => 'En-tête supprimé.';
  @override
  String get saved => 'En-tête enregistré.';
  @override
  String get name_label => 'Nom du profil';
  @override
  String get name_hint => 'par ex. association ou vente';
  @override
  String get section_layout => 'Disposition';
  @override
  String get section_logo => 'Logo';
  @override
  String get section_text => 'Textes';
  @override
  String get section_meta => 'Indications';
  @override
  String get section_footer => 'Pied de page';
  @override
  late final _TranslationsExportHeaderLayoutFr layout =
      _TranslationsExportHeaderLayoutFr._(_root);
  @override
  late final _TranslationsExportHeaderLogoSizeFr logo_size =
      _TranslationsExportHeaderLogoSizeFr._(_root);
  @override
  String get logo_pick => 'Choisir un logo';
  @override
  String get logo_replace => 'Remplacer le logo';
  @override
  String get logo_remove => 'Supprimer le logo';
  @override
  String get title_label => 'Ligne de titre';
  @override
  String get subtitle_label => 'Sous-titre';
  @override
  String get footer_label => 'Texte du pied de page';
  @override
  String get address_show => 'Afficher le bloc d\'adresse';
  @override
  String get address_override_label => 'Bloc d\'adresse personnalisé';
  @override
  String get address_override_hint =>
      'Laisser vide pour utiliser l\'adresse de votre profil';
  @override
  String get address_from_profile => 'Reprendre du profil';
  @override
  String get show_date => 'Afficher la date';
  @override
  String get show_count => 'Afficher le nombre';
  @override
  String get show_filter => 'Afficher les filtres actifs';
  @override
  String get show_breeder_number => 'Afficher le numéro d\'éleveur';
  @override
  String get show_divider => 'Afficher la ligne de séparation';
  @override
  String get show_page_numbers => 'Afficher les numéros de page';
  @override
  String get placeholders_hint =>
      'Appuyez sur un espace réservé pour l\'insérer';
  @override
  String get preview_title => 'Aperçu';
  @override
  String get preview_list => 'Inventaire';
  @override
  String get preview_filter => 'Espèce : Perruche ondulée';
  @override
  String get preview_browser_hint =>
      'L\'aperçu s\'ouvre au format PDF dans un nouvel onglet.';
  @override
  String get preview_open => 'Ouvrir l\'aperçu';
  @override
  String get preview_failed => 'Impossible de créer l\'aperçu.';
}

// Path: export.summary
class _TranslationsExportSummaryFr extends TranslationsExportSummaryDe {
  _TranslationsExportSummaryFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Oiseaux';
  @override
  String get pairs => 'Couples';
  @override
  String get hatch_rate => 'Taux d\'éclosion';
  @override
  String get income => 'Recettes';
  @override
  String get expense => 'Dépenses';
  @override
  String get net => 'Solde';
}

// Path: export.lists
class _TranslationsExportListsFr extends TranslationsExportListsDe {
  _TranslationsExportListsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Inventaire';
  @override
  String get breeding_pairs => 'Couples reproducteurs';
  @override
  String get finances => 'Livre de caisse';
}

// Path: export.file_names
class _TranslationsExportFileNamesFr extends TranslationsExportFileNamesDe {
  _TranslationsExportFileNamesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'inventaire';
  @override
  String get breeding_pairs => 'couples_elevage';
  @override
  String get finances => 'livre_caisse';
}

// Path: export.presets
class _TranslationsExportPresetsFr extends TranslationsExportPresetsDe {
  _TranslationsExportPresetsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportPresetsBirdsFr birds =
      _TranslationsExportPresetsBirdsFr._(_root);
  @override
  late final _TranslationsExportPresetsBreedingPairsFr breeding_pairs =
      _TranslationsExportPresetsBreedingPairsFr._(_root);
  @override
  late final _TranslationsExportPresetsFinancesFr finances =
      _TranslationsExportPresetsFinancesFr._(_root);
}

// Path: export.columns
class _TranslationsExportColumnsFr extends TranslationsExportColumnsDe {
  _TranslationsExportColumnsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportColumnsBirdFr bird =
      _TranslationsExportColumnsBirdFr._(_root);
  @override
  late final _TranslationsExportColumnsBreedingPairFr breeding_pair =
      _TranslationsExportColumnsBreedingPairFr._(_root);
  @override
  late final _TranslationsExportColumnsFinanceFr finance =
      _TranslationsExportColumnsFinanceFr._(_root);
}

// Path: documents.cage_cards
class _TranslationsDocumentsCageCardsFr
    extends TranslationsDocumentsCageCardsDe {
  _TranslationsDocumentsCageCardsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fiches de cage';
  @override
  String get file_name => 'fiches_de_cage';
  @override
  String get print => 'Imprimer les fiches de cage';
  @override
  String get print_one => 'Imprimer la fiche de cage';
  @override
  String get pair => 'Couple reproducteur';
  @override
  String brood_since({required Object Date}) => 'Couvée depuis le ${Date}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} œuf',
        other: '${Count} œufs',
      );
  @override
  String places({required Object Occupied, required Object Capacity}) =>
      '${Occupied} sur ${Capacity} places';
  @override
  String get birds => 'Oiseaux';
  @override
  String get empty => 'Vide pour l\'instant';
  @override
  String more({required Object Count}) => '+ ${Count} autres';
  @override
  String get notes => 'Notes';
}

// Path: documents.types
class _TranslationsDocumentsTypesFr extends TranslationsDocumentsTypesDe {
  _TranslationsDocumentsTypesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDocumentsTypesProfileFr profile =
      _TranslationsDocumentsTypesProfileFr._(_root);
  @override
  late final _TranslationsDocumentsTypesPedigreeFr pedigree =
      _TranslationsDocumentsTypesPedigreeFr._(_root);
  @override
  late final _TranslationsDocumentsTypesSaleReceiptFr sale_receipt =
      _TranslationsDocumentsTypesSaleReceiptFr._(_root);
}

// Path: documents.profile
class _TranslationsDocumentsProfileFr extends TranslationsDocumentsProfileDe {
  _TranslationsDocumentsProfileFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section_general => 'Général';
  @override
  String get section_lifecycle => 'Dates de vie';
  @override
  String get section_origin => 'Origine et élevage';
  @override
  String get section_commerce => 'Achat et vente';
  @override
  String get section_notes => 'Notes';
}

// Path: documents.pedigree
class _TranslationsDocumentsPedigreeFr extends TranslationsDocumentsPedigreeDe {
  _TranslationsDocumentsPedigreeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get statement =>
      'Nous certifions par la présente que l\'ascendance de l\'oiseau mentionné ci-dessus est indiquée correctement en toute bonne foi.';
  @override
  String get breeder => 'Éleveur';
  @override
  String get breeder_number => 'Numéro d\'éleveur';
  @override
  String get signature => 'Lieu, date, signature de l\'éleveur';
}

// Path: documents.receipt
class _TranslationsDocumentsReceiptFr extends TranslationsDocumentsReceiptDe {
  _TranslationsDocumentsReceiptFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get seller => 'Partie cédante';
  @override
  String get buyer => 'Partie preneuse';
  @override
  String get bird_data => 'Informations sur l\'oiseau';
  @override
  String get price => 'Prix';
  @override
  String get date => 'Date de la cession';
  @override
  String get statement =>
      'L\'oiseau décrit ci-dessus est cédé à la partie preneuse au prix indiqué. L\'oiseau est en bonne santé au moment de la cession.';
  @override
  String get signature_seller => 'Lieu, date, signature de la partie cédante';
  @override
  String get signature_buyer => 'Lieu, date, signature de la partie preneuse';
}

// Path: home.tasks
class _TranslationsHomeTasksFr extends TranslationsHomeTasksDe {
  _TranslationsHomeTasksFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'À faire aujourd\'hui';
}

// Path: home.stats
class _TranslationsHomeStatsFr extends TranslationsHomeStatsDe {
  _TranslationsHomeStatsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Oiseaux au cheptel';
  @override
  String get pairs => 'Couples actifs';
  @override
  String get eggs => 'Œufs en incubation';
  @override
  String get month_net => 'Solde du mois';
  @override
  String for_sale({required Object Count}) => '${Count} en vente';
}

// Path: home.actions
class _TranslationsHomeActionsFr extends TranslationsHomeActionsDe {
  _TranslationsHomeActionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get add_bird => 'Ajouter un oiseau';
  @override
  String get add_booking => 'Ajouter une écriture';
}

// Path: home.hatches
class _TranslationsHomeHatchesFr extends TranslationsHomeHatchesDe {
  _TranslationsHomeHatchesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Éclosions prévues';
  @override
  String egg({required Object Number}) => 'Œuf ${Number}';
  @override
  String of_clutch({required Object Count}) => 'sur ${Count}';
  @override
  String get today => 'aujourd\'hui';
  @override
  String in_days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'dans ${Count} jour',
        other: 'dans ${Count} jours',
      );
  @override
  String overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} jour de retard',
        other: '${Count} jours de retard',
      );
  @override
  String get calendar => 'Calendrier';
  @override
  String get tomorrow => 'demain';
}

// Path: home.broods
class _TranslationsHomeBroodsFr extends TranslationsHomeBroodsDe {
  _TranslationsHomeBroodsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Couvées en cours';
  @override
  String day({required Object Day}) => 'Jour ${Day}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} œuf',
        other: '${Count} œufs',
      );
  @override
  String progress({required Object Day, required Object Total}) =>
      'Jour ${Day} sur ${Total}';
  @override
  String hatch_overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'Éclosion en retard de ${Count} jour',
        other: 'Éclosion en retard de ${Count} jours',
      );
  @override
  String rearing({required Object Day, required Object Total}) =>
      'Oisillons · jour ${Day} sur ${Total}';
  @override
  String rearing_day({required Object Day}) => 'Oisillons · jour ${Day}';
  @override
  String get finished => 'Tous les œufs sont traités – terminer la couvée ?';
  @override
  String chicks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} poussin',
        other: '${Count} poussins',
      );
}

// Path: home.empty
class _TranslationsHomeEmptyFr extends TranslationsHomeEmptyDe {
  _TranslationsHomeEmptyFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aucune couvée en cours';
  @override
  String get body =>
      'Lancez une couvée pour un couple : vous verrez ici quand les poussins doivent éclore.';
  @override
  String get action => 'Voir les élevages';
}

// Path: home.hero
class _TranslationsHomeHeroFr extends TranslationsHomeHeroDe {
  _TranslationsHomeHeroFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String hatches_week({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} poussin cette semaine',
        other: '${Count} poussins cette semaine',
      );
  @override
  String tasks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: '${Count} tâche au nid',
        other: '${Count} tâches au nid',
      );
}

// Path: calendar.empty
class _TranslationsCalendarEmptyFr extends TranslationsCalendarEmptyDe {
  _TranslationsCalendarEmptyFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aucune date';
  @override
  String get body =>
      'Dès que des œufs sont saisis et que l\'espèce a une durée d\'incubation et d\'envol, les dates d\'éclosion et d\'envol apparaissent ici.';
}

// Path: reminders.kind
class _TranslationsRemindersKindFr extends TranslationsRemindersKindDe {
  _TranslationsRemindersKindFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get candling => 'Mirage';
  @override
  String get hatch => 'Éclosion prévue';
  @override
  String get ringing => 'Baguage';
  @override
  String get fledge => 'Envol prévu';
}

// Path: reminders.settings
class _TranslationsRemindersSettingsFr extends TranslationsRemindersSettingsDe {
  _TranslationsRemindersSettingsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Rappels';
  @override
  String get enabled_title => 'Rappels d\'élevage';
  @override
  String get enabled_subtitle =>
      'Une notification le matin quand quelque chose est prévu au nid';
  @override
  String get time => 'Heure';
  @override
  String candling_day({required Object Day}) =>
      'Au ${Day}e jour après la ponte';
  @override
  String ringing_day({required Object Day}) =>
      'Au ${Day}e jour après l\'éclosion';
  @override
  String get hatch_hint => 'Selon la durée d\'incubation de l\'espèce';
  @override
  String get fledge_hint => 'Selon la durée au nid de l\'espèce';
  @override
  String get earlier => 'Un jour plus tôt';
  @override
  String get later => 'Un jour plus tard';
  @override
  String get permission_denied =>
      'Les notifications sont bloquées pour l\'app. Autorise-les dans les réglages du système.';
}

// Path: stats.kpi
class _TranslationsStatsKpiFr extends TranslationsStatsKpiDe {
  _TranslationsStatsKpiFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get clutches => 'Pontes';
  @override
  String get laid => 'Œufs';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolés';
}

// Path: stats.rate
class _TranslationsStatsRateFr extends TranslationsStatsRateDe {
  _TranslationsStatsRateFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get fertility => 'Fécondité';
  @override
  String get hatch => 'Éclosion';
  @override
  String get rearing => 'Élevage';
}

// Path: stats.empty
class _TranslationsStatsEmptyFr extends TranslationsStatsEmptyDe {
  _TranslationsStatsEmptyFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pas encore de ponte';
  @override
  String get body =>
      'Dès que des nichées avec des œufs sont saisies, tu vois ici la réussite de tes couples.';
}

// Path: dashboard.column
class _TranslationsDashboardColumnFr extends TranslationsDashboardColumnDe {
  _TranslationsDashboardColumnFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Année';
  @override
  String get bred => 'Élevés';
  @override
  String get bought => 'Achetés';
  @override
  String get sold => 'Vendus';
  @override
  String get died => 'Morts';
  @override
  String get stock => 'Effectif';
  @override
  String get income => 'Recettes';
  @override
  String get expense => 'Dépenses';
  @override
  String get balance => 'Solde';
}

// Path: dashboard.empty
class _TranslationsDashboardEmptyFr extends TranslationsDashboardEmptyDe {
  _TranslationsDashboardEmptyFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Rien à analyser pour l\'instant';
  @override
  String get body =>
      'Dès que des oiseaux, des couvées ou des écritures sont saisis, tu verras ici comment ton élevage évolue au fil des ans.';
}

// Path: health.kind
class _TranslationsHealthKindFr extends TranslationsHealthKindDe {
  _TranslationsHealthKindFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get weight => 'Poids';
  @override
  String get medication => 'Médicament';
  @override
  String get vaccination => 'Vaccin';
  @override
  String get illness => 'Maladie';
  @override
  String get care => 'Soins';
}

// Path: health.field
class _TranslationsHealthFieldFr extends TranslationsHealthFieldDe {
  _TranslationsHealthFieldFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Date';
  @override
  String get weight => 'Poids';
  @override
  String get weight_missing => 'Saisis un poids.';
  @override
  String get name_medication => 'Médicament';
  @override
  String get name_vaccination => 'Vaccin';
  @override
  String get name_illness => 'Diagnostic';
  @override
  String get name_care => 'Soin';
  @override
  String get name_missing => 'Champ obligatoire.';
  @override
  String get dose => 'Dose';
  @override
  String get dose_hint => 'p. ex. 2 gouttes dans l\'eau';
  @override
  String get ends_at => 'Traitement jusqu\'au';
  @override
  String get single_dose => 'Dose unique';
}

// Path: health.card
class _TranslationsHealthCardFr extends TranslationsHealthCardDe {
  _TranslationsHealthCardFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get none =>
      'Rien de saisi pour le moment. Touche + pour noter poids, médicaments, vaccins, maladies ou soins.';
  @override
  String get weight => 'Poids';
  @override
  String get vaccination => 'Dernier vaccin';
  @override
  String get history => 'Historique';
}

// Path: health.empty
class _TranslationsHealthEmptyFr extends TranslationsHealthEmptyDe {
  _TranslationsHealthEmptyFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pas encore d’entrée';
  @override
  String get body =>
      'Note le poids, les médicaments, les vaccins, les maladies et les soins pour suivre l\'état de ton oiseau.';
}

// Path: passport.sheet
class _TranslationsPassportSheetFr extends TranslationsPassportSheetDe {
  _TranslationsPassportSheetFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Céder l’oiseau';
  @override
  String get subtitle =>
      'Crée un fichier passeport à transmettre par messagerie, e-mail ou AirDrop.';
  @override
  String get contents => 'Contenu';
  @override
  String get lifecycle => 'Historique (éclosion, envol, décès)';
  @override
  String get brood => 'Date de ponte';
  @override
  String get health => 'Données de santé';
  @override
  String get images => 'Photos';
  @override
  String get notes => 'Notes';
  @override
  String get notes_hint => 'Souvent privées, donc désactivées par défaut.';
  @override
  String get ancestors => 'Ancêtres';
  @override
  String get generations => 'Générations';
  @override
  String get detail_basic => 'Données de base';
  @override
  String get detail_full => 'Complet';
  @override
  String get detail_hint =>
      'Données de base : bague, espèce, couleur, sexe, année d’éclosion, éleveur.';
  @override
  String get sale => 'Vente';
  @override
  String get price => 'Prix (facultatif)';
  @override
  String get mark_sold => 'Marquer comme vendu';
  @override
  String get book_income => 'Enregistrer comme recette';
  @override
  String get category => 'Catégorie';
  @override
  String get action => 'Créer le passeport';
  @override
  String get delivery_file => 'En fichier';
  @override
  String get delivery_link => 'Par lien et QR code';
  @override
  String get link_hint =>
      'L’acheteur a besoin d’un compte gratuit. L’oiseau est marqué vendu et comptabilisé seulement quand il accepte.';
  @override
  String get action_link => 'Créer le lien';
  @override
  String get recipient => 'Destinataire';
  @override
  String get recipient_anyone => 'Toute personne ayant le code ou le code QR';
  @override
  String get direct_hint =>
      'Le transfert apparaît directement dans l\'app du destinataire. L\'oiseau n\'est marqué vendu et comptabilisé qu\'après son acceptation.';
  @override
  String get action_direct => 'Envoyer le transfert';
}

// Path: passport.export
class _TranslationsPassportExportFr extends TranslationsPassportExportDe {
  _TranslationsPassportExportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get shared => 'Passeport partagé';
  @override
  String get failed => 'Le passeport n’a pas pu être créé.';
  @override
  String income_title({required Object Ring}) => 'Vente ${Ring}';
}

// Path: passport.import
class _TranslationsPassportImportFr extends TranslationsPassportImportDe {
  _TranslationsPassportImportFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importer un passeport d’oiseau';
  @override
  String get intro =>
      'Choisissez un fichier passeport (.bbpass.zip) reçu d’un autre éleveur. Avant l’import, vous voyez ce qui sera repris.';
  @override
  String get pick => 'Choisir un fichier';
  @override
  String get not_a_passport => 'Ce fichier n’est pas un passeport d’oiseau.';
  @override
  String get newer_format =>
      'Ce passeport provient d’une version plus récente de l’app. Veuillez mettre l’app à jour.';
  @override
  String get damaged => 'Le passeport est endommagé.';
  @override
  String get failed => 'L’import a échoué. Rien n’a été repris.';
  @override
  String get already_imported => 'Cet oiseau est déjà dans vos données.';
  @override
  String get takes_over =>
      'Cet oiseau était enregistré comme ancêtre et rejoint maintenant votre élevage.';
  @override
  String from({required Object Name}) => 'De ${Name}';
  @override
  String get contents => 'Contenu';
  @override
  String ancestors({required Object Count}) => 'Ancêtres : ${Count}';
  @override
  String images({required Object Count}) => 'Photos : ${Count}';
  @override
  String health({required Object Count}) => 'Entrées de santé : ${Count}';
  @override
  String known({required Object Count}) =>
      'Déjà présents et réutilisés : ${Count} ancêtres';
  @override
  String get matches => 'Correspondances possibles';
  @override
  String match({required Object Ring}) =>
      '${Ring} existe déjà dans vos données. Relier ?';
  @override
  String new_species({required Object Name}) => 'Nouvelle espèce : ${Name}';
  @override
  String new_color({required Object Name}) => 'Nouvelle couleur : ${Name}';
  @override
  String get seller => 'Vendeur';
  @override
  String get seller_new => 'Créer un nouveau contact';
  @override
  String get seller_none => 'Ne pas enregistrer';
  @override
  String get price => 'Prix';
  @override
  String get book_expense => 'Enregistrer comme dépense';
  @override
  String expense_title({required Object Ring}) => 'Achat ${Ring}';
  @override
  String get no_category =>
      'Créez d’abord une catégorie de dépenses pour enregistrer l’achat.';
  @override
  String get confirm => 'Importer';
  @override
  String done({required Object Ring}) => '${Ring} a été repris.';
}

// Path: trash.kinds
class _TranslationsTrashKindsFr extends TranslationsTrashKindsDe {
  _TranslationsTrashKindsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Oiseau';
  @override
  String get breeding_pair => 'Couple reproducteur';
  @override
  String get brood => 'Couvée';
  @override
  String get contact => 'Contact';
}

// Path: transfer.share
class _TranslationsTransferShareFr extends TranslationsTransferShareDe {
  _TranslationsTransferShareFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Transfert prêt';
  @override
  String get code_label => 'Code de transfert';
  @override
  String valid_until({required Object Date}) => 'Valable jusqu’au ${Date}';
  @override
  String get instructions =>
      'L’acheteur ouvre « Accepter un transfert » dans Birdbreeder et saisit le code.';
  @override
  String get copy => 'Copier le code';
  @override
  String get copied => 'Copié';
  @override
  String get share => 'Partager';
  @override
  String share_text({required Object Code}) =>
      'Je vous transfère un oiseau dans Birdbreeder. Ouvrez « Accepter un transfert » et saisissez ce code : ${Code}';
  @override
  String share_text_link({required Object Link, required Object Code}) =>
      'Je vous transfère un oiseau dans Birdbreeder : ${Link} (code ${Code})';
  @override
  String get done => 'Terminé';
}

// Path: transfer.list
class _TranslationsTransferListFr extends TranslationsTransferListDe {
  _TranslationsTransferListFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mes transferts';
  @override
  String get tab_outgoing => 'Cédés';
  @override
  String get tab_received => 'Reçus';
  @override
  String get empty_outgoing => 'Aucun transfert ouvert';
  @override
  String get empty_received => 'Aucun transfert accepté pour l’instant';
  @override
  String status_open({required Object Date}) => 'Ouvert jusqu’au ${Date}';
  @override
  String status_accepted({required Object Date}) => 'Accepté le ${Date}';
  @override
  String get show_code => 'Afficher le code';
  @override
  String get revoke => 'Retirer';
  @override
  String get revoke_title => 'Retirer le transfert ?';
  @override
  String get revoke_body => 'Le code ne fonctionnera plus.';
  @override
  String get revoked => 'Transfert retiré';
  @override
  String get import_again => 'Importer';
  @override
  String reconciled({required Object Count}) =>
      'Transferts acceptés pris en compte : ${Count}';
  @override
  String get unknown_bird => 'Oiseau';
  @override
  String tab_received_new({required Object Count}) =>
      'Reçus (${Count} nouveaux)';
  @override
  String to({required Object Name}) => 'à ${Name}';
  @override
  String from({required Object Name}) => 'de ${Name}';
  @override
  String get accept => 'Accepter';
}

// Path: transfer.accept
class _TranslationsTransferAcceptFr extends TranslationsTransferAcceptDe {
  _TranslationsTransferAcceptFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Accepter un transfert';
  @override
  String get code => 'Code de transfert';
  @override
  String get code_hint => 'p. ex. ABCDE-FGHJK';
  @override
  String get code_invalid => 'Le code comporte 10 caractères';
  @override
  String get share_profile =>
      'Envoyer mon nom et mon numéro d’éleveur au vendeur';
  @override
  String get action => 'Accepter et importer';
  @override
  String get scan => 'Scanner le code QR';
  @override
  String get sign_in_hint =>
      'Connecte-toi avec ton compte pour accepter le transfert. Sans compte, tu peux télécharger l’oiseau sous forme de fichier sur la page du transfert.';
  @override
  String get sign_in => 'Se connecter';
}

// Path: transfer.events
class _TranslationsTransferEventsFr extends TranslationsTransferEventsDe {
  _TranslationsTransferEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Transfert créé';
  @override
  String get failed => 'Le transfert n’a pas pu être créé';
  @override
  String get created_direct =>
      'Transfert envoyé. Il apparaît directement dans l\'app du destinataire.';
}

// Path: transfer.errors
class _TranslationsTransferErrorsFr extends TranslationsTransferErrorsDe {
  _TranslationsTransferErrorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get rate_limited => 'Trop de tentatives. Veuillez réessayer plus tard';
  @override
  String get too_many_open =>
      'Vous avez déjà 50 transferts ouverts. Retirez-en d’abord un';
  @override
  String get unknown_code => 'Ce code n’existe pas';
  @override
  String get own_transfer => 'C’est votre propre transfert';
  @override
  String get not_open =>
      'Ce transfert a expiré, a été retiré ou a déjà été accepté';
  @override
  String get not_signed_in => 'Veuillez vous reconnecter';
  @override
  String get network =>
      'Le serveur est injoignable. Vérifiez votre connexion internet';
  @override
  String get unknown => 'Cela n’a pas fonctionné. Veuillez réessayer';
  @override
  String get not_linked => 'Ce contact n\'est lié à aucun compte de l\'app';
}

// Path: transfer.scan
class _TranslationsTransferScanFr extends TranslationsTransferScanDe {
  _TranslationsTransferScanFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Scanner le code QR';
  @override
  String get hint => 'Dirige la caméra vers le code QR du transfert.';
  @override
  String get not_a_transfer => 'Ce n’est pas un code de transfert.';
  @override
  String get no_camera =>
      'Pas d’accès à la caméra. Autorise-le dans les réglages ou saisis le code.';
}

// Path: transfer.link
class _TranslationsTransferLinkFr extends TranslationsTransferLinkDe {
  _TranslationsTransferLinkFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get no_account =>
      'Les transferts par code nécessitent un compte en ligne. Télécharge l’oiseau sous forme de fichier sur la page du transfert.';
}

// Path: bestands.errors
class _TranslationsBestandsErrorsFr extends TranslationsBestandsErrorsDe {
  _TranslationsBestandsErrorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get unknown_code => 'Ce code n\'existe pas.';
  @override
  String get not_open => 'Ce code a déjà été utilisé ou a expiré.';
  @override
  String get own => 'Ce code concerne votre propre cheptel.';
  @override
  String get not_owner => 'Seul le propriétaire peut le faire.';
  @override
  String get rate_limited => 'Trop de tentatives. Patientez un instant.';
  @override
  String get network => 'Pas de connexion au serveur.';
  @override
  String get unknown => 'Cela n\'a pas fonctionné. Veuillez réessayer.';
}

// Path: demo_data.species
class _TranslationsDemoDataSpeciesFr extends TranslationsDemoDataSpeciesDe {
  _TranslationsDemoDataSpeciesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get canary => 'Canari';
  @override
  String get zebra_finch => 'Diamant mandarin';
  @override
  String get budgerigar => 'Perruche ondulée';
}

// Path: demo_data.colors
class _TranslationsDemoDataColorsFr extends TranslationsDemoDataColorsDe {
  _TranslationsDemoDataColorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get yellow => 'Jaune';
  @override
  String get intense_red => 'Rouge intensif';
  @override
  String get green => 'Vert';
  @override
  String get grey => 'Gris';
  @override
  String get white => 'Blanc';
  @override
  String get sky_blue => 'Bleu ciel';
}

// Path: demo_data.cages
class _TranslationsDemoDataCagesFr extends TranslationsDemoDataCagesDe {
  _TranslationsDemoDataCagesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String breeding_box({required Object Name}) => 'Box d’élevage ${Name}';
  @override
  String get flight_aviary => 'Volière de vol';
  @override
  String get young_aviary => 'Volière des jeunes';
  @override
  String get quarantine => 'Quarantaine';
}

// Path: demo_data.rooms
class _TranslationsDemoDataRoomsFr extends TranslationsDemoDataRoomsDe {
  _TranslationsDemoDataRoomsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get breeding_room => 'Salle d’élevage';
  @override
  String get bird_room => 'Pièce aux oiseaux';
  @override
  String get basement => 'Cave';
}

// Path: demo_data.death
class _TranslationsDemoDataDeathFr extends TranslationsDemoDataDeathDe {
  _TranslationsDemoDataDeathFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get cause => 'Infection respiratoire';
  @override
  String get note => 'Mort après une courte maladie.';
}

// Path: demo_data.categories
class _TranslationsDemoDataCategoriesFr
    extends TranslationsDemoDataCategoriesDe {
  _TranslationsDemoDataCategoriesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get feed => 'Alimentation et accessoires';
  @override
  String get vet => 'Vétérinaire';
  @override
  String get purchases => 'Achat d’oiseaux';
  @override
  String get sales => 'Vente d’oiseaux';
}

// Path: demo_data.bookings
class _TranslationsDemoDataBookingsFr extends TranslationsDemoDataBookingsDe {
  _TranslationsDemoDataBookingsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get canary_feed => 'Graines pour canaris 5 kg';
  @override
  String get egg_feed => 'Pâtée aux œufs et graines germées';
  @override
  String get nest_material => 'Matériel de nidification et nids';
  @override
  String get checkup => 'Contrôle sanitaire de l’élevage';
  @override
  String get budgerigar_hen => 'Perruche ondulée femelle';
  @override
  String get canary_hen_sale => 'Vente d’une femelle canari';
  @override
  String get zebra_finch_pair => 'Couple de diamants mandarins';
  @override
  String get budgerigar_cock => 'Perruche ondulée mâle';
}

// Path: demo_data.health
class _TranslationsDemoDataHealthFr extends TranslationsDemoDataHealthDe {
  _TranslationsDemoDataHealthFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get deworming => 'Vermifugation';
  @override
  String get deworming_dose => '1 goutte dans la nuque';
  @override
  String get pox_vaccination => 'Vaccin contre la variole';
  @override
  String get cold => 'Léger rhume';
  @override
  String get cold_note => 'Rétabli après trois jours sous la lampe chauffante.';
  @override
  String get claws => 'Griffes coupées';
}

// Path: finances.categories.filters
class _TranslationsFinancesCategoriesFiltersFr
    extends TranslationsFinancesCategoriesFiltersDe {
  _TranslationsFinancesCategoriesFiltersFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Toutes';
  @override
  String get income => 'Recettes';
  @override
  String get expense => 'Dépenses';
}

// Path: finances.categories.groups
class _TranslationsFinancesCategoriesGroupsFr
    extends TranslationsFinancesCategoriesGroupsDe {
  _TranslationsFinancesCategoriesGroupsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Recettes';
  @override
  String get expense => 'Dépenses';
}

// Path: finances.categories.kind_singular
class _TranslationsFinancesCategoriesKindSingularFr
    extends TranslationsFinancesCategoriesKindSingularDe {
  _TranslationsFinancesCategoriesKindSingularFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Recette';
  @override
  String get expense => 'Dépense';
}

// Path: finances.categories.pill
class _TranslationsFinancesCategoriesPillFr
    extends TranslationsFinancesCategoriesPillDe {
  _TranslationsFinancesCategoriesPillFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get income => '↑ RECETTE';
  @override
  String get expense => '↓ DÉPENSE';
}

// Path: finances.categories.detail
class _TranslationsFinancesCategoriesDetailFr
    extends TranslationsFinancesCategoriesDetailDe {
  _TranslationsFinancesCategoriesDetailFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get bookings_label => 'Opérations';
  @override
  String get six_months => '6 mois';
  @override
  String get avg_per_month => 'Ø par mois';
  @override
  String get recent_bookings => 'Dernières opérations';
  @override
  String get no_bookings => 'Aucune opération';
  @override
  String get last_six_months_label => '6 derniers mois';
  @override
  String get course_six_months => 'Évolution · 6 mois';
}

// Path: finances.categories.months_short
class _TranslationsFinancesCategoriesMonthsShortFr
    extends TranslationsFinancesCategoriesMonthsShortDe {
  _TranslationsFinancesCategoriesMonthsShortFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get dec => 'déc';
  @override
  String get jan => 'janv';
  @override
  String get feb => 'févr';
  @override
  String get mar => 'mars';
  @override
  String get apr => 'avr';
  @override
  String get may => 'mai';
}

// Path: account.online.events
class _TranslationsAccountOnlineEventsFr
    extends TranslationsAccountOnlineEventsDe {
  _TranslationsAccountOnlineEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get signed_in => 'Connecté';
  @override
  String get signed_out => 'Déconnecté';
  @override
  String get deleted => 'Votre compte a été supprimé';
  @override
  String confirmation_sent({required Object Email}) =>
      'Nous avons envoyé un e-mail de confirmation à ${Email}';
  @override
  String get password_reset_sent => 'Nous avons envoyé le code';
  @override
  String get password_changed => 'Ton nouveau mot de passe est enregistré';
}

// Path: account.online.errors
class _TranslationsAccountOnlineErrorsFr
    extends TranslationsAccountOnlineErrorsDe {
  _TranslationsAccountOnlineErrorsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get invalid_credentials => 'Adresse e-mail ou mot de passe incorrect';
  @override
  String get email_not_confirmed =>
      'Veuillez d’abord confirmer votre adresse e-mail';
  @override
  String get email_taken => 'Un compte existe déjà pour cette adresse e-mail';
  @override
  String get weak_password => 'Le mot de passe est trop faible';
  @override
  String get invalid_email => 'L’adresse e-mail n’est pas valide';
  @override
  String get rate_limited => 'Trop de tentatives. Veuillez réessayer plus tard';
  @override
  String get network =>
      'Le serveur est injoignable. Vérifiez votre connexion internet';
  @override
  String get not_signed_in => 'Veuillez vous reconnecter';
  @override
  String get unknown => 'Cela n’a pas fonctionné. Veuillez réessayer';
  @override
  String get invalid_code => 'Le code est incorrect ou a expiré';
}

// Path: account.online.sync
class _TranslationsAccountOnlineSyncFr extends TranslationsAccountOnlineSyncDe {
  _TranslationsAccountOnlineSyncFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Synchronisation';
  @override
  String get not_linked => 'Pas encore activée sur cet appareil';
  @override
  String get syncing => 'Synchronisation …';
  @override
  String get up_to_date => 'À jour';
  @override
  String synced_at({required Object Time}) => 'À jour · ${Time}';
  @override
  String failed({required Object Time}) =>
      'Serveur injoignable, nouvel essai à ${Time}';
  @override
  String get sign_in_required => 'Veuillez vous reconnecter';
  @override
  String get sync_now => 'Synchroniser maintenant';
  @override
  String get turn_on => 'Activer';
  @override
  String get outdated =>
      'Cette version de l\'app n\'est plus prise en charge. Mets l\'app à jour ; tes modifications sont conservées.';
  @override
  String get outdated_web =>
      'Une nouvelle version est nécessaire : recharge la page. Tes modifications sont conservées.';
  @override
  String get update => 'Mettre à jour';
  @override
  String get gone =>
      'Ta collection n\'existe plus sur le serveur. Tes données sont restées sur cet appareil ; active la synchronisation pour les envoyer à nouveau.';
  @override
  String get resync_required =>
      'Cet appareil est resté trop longtemps hors ligne. Recharge la collection depuis le serveur pour qu\'il se synchronise de nouveau. Une sauvegarde est faite avant.';
  @override
  String get reload => 'Recharger';
}

// Path: account.online.link
class _TranslationsAccountOnlineLinkFr extends TranslationsAccountOnlineLinkDe {
  _TranslationsAccountOnlineLinkFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Activer la synchronisation';
  @override
  String upload_body({required Object Birds, required Object Records}) =>
      'Votre élevage avec ${Birds} oiseaux actifs et ${Records} entrées sera relié à votre compte et envoyé. Ensuite, vous le verrez sur tous vos appareils.';
  @override
  String adopt_body({required Object Records}) =>
      'Cet appareil contient ${Records} entrées, par exemple issues d\'une sauvegarde, et votre compte possède déjà un élevage. La fusion ajoute les entrées d\'ici à l\'élevage de votre compte. Vous voyez d\'abord ce qui change.';
  @override
  String get discard_local => 'Abandonner les données d\'ici';
  @override
  String get discard_title => 'Abandonner les données de cet appareil ?';
  @override
  String discard_body({required Object Records}) =>
      'Les ${Records} entrées de cet appareil sont remplacées par l\'élevage de votre compte.';
  @override
  String get adopt_body_empty =>
      'Votre compte possède déjà un élevage. Il sera chargé sur cet appareil.';
  @override
  String get backup_note =>
      'Une sauvegarde des données de cet appareil est d\'abord créée automatiquement.';
  @override
  String get no_backup_warning =>
      'Il n\'y a pas de sauvegarde dans le navigateur. Les données de ce navigateur seront perdues.';
  @override
  String get confirm_upload => 'Envoyer et activer';
  @override
  String get confirm_adopt => 'Charger l\'élevage';
  @override
  String over_limit({required Object Birds, required Object Limit}) =>
      'Votre élevage compte ${Birds} oiseaux actifs ; votre formule en inclut ${Limit}. Tout est synchronisé et reste modifiable ; pour ajouter de nouveaux oiseaux actifs, il faut une formule supérieure.';
  @override
  String uploading({required Object Sent, required Object Total}) =>
      'Envoi … ${Sent} sur ${Total}';
  @override
  String get adopting => 'Chargement de l\'élevage …';
  @override
  String get done => 'La synchronisation est activée.';
  @override
  String get done_pending =>
      'La synchronisation est activée. Le reste est envoyé en arrière-plan dès que la connexion revient.';
  @override
  String get failed =>
      'Cela n\'a pas fonctionné. Vérifiez votre connexion internet et réessayez.';
  @override
  String get retry => 'Réessayer';
  @override
  String get close => 'Terminé';
  @override
  String get merge_offer => 'Fusionner …';
  @override
  String merge_differing({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one:
            'Pour 1 d’entre eux, des informations diffèrent. La version de votre compte est conservée.',
        other:
            'Pour ${N} d’entre eux, des informations diffèrent. La version de votre compte est conservée.',
      );
  @override
  String get confirm_merge => 'Fusionner';
  @override
  String get merging => 'Fusion en cours …';
  @override
  String get back => 'Retour';
  @override
  String merge_added({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one:
            '1 enregistrement de cet appareil est ajouté à l’élevage de votre compte.',
        other:
            '${N} enregistrements de cet appareil sont ajoutés à l’élevage de votre compte.',
      );
  @override
  String merge_matched({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        n,
        one:
            '1 enregistrement y figure déjà, par exemple un oiseau avec le même numéro de bague ou une espèce du même nom.',
        other:
            '${N} enregistrements y figurent déjà, par exemple des oiseaux avec le même numéro de bague ou des espèces du même nom.',
      );
  @override
  String get merge_no_backup =>
      'Il n’y a pas de sauvegarde dans le navigateur. Les informations divergentes de cet appareil sont perdues.';
  @override
  String get overwrite_body =>
      'Les données de cet appareil sont une autre version de votre élevage, par exemple issue d\'une sauvegarde. Quelle version faut-il retenir ? Les entrées qui n\'existent que dans votre compte sont conservées dans les deux cas.';
  @override
  String get confirm_overwrite => 'Version de cet appareil';
  @override
  String get keep_account => 'Version du compte';
}

// Path: account.online.plan
class _TranslationsAccountOnlinePlanFr extends TranslationsAccountOnlinePlanDe {
  _TranslationsAccountOnlinePlanFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Plan}) => 'Formule : ${Plan}';
  @override
  String active_of({required Object Count, required Object Max}) =>
      '${Count} sur ${Max} oiseaux actifs';
  @override
  String active_unlimited({required Object Count}) => '${Count} oiseaux actifs';
  @override
  String get limit_reached =>
      'Limite atteinte : vous pourrez ajouter de nouveaux oiseaux actifs avec une formule supérieure, ou après avoir vendu ou retiré des oiseaux. Tout le reste fonctionne comme d’habitude.';
  @override
  late final _TranslationsAccountOnlinePlanNamesFr names =
      _TranslationsAccountOnlinePlanNamesFr._(_root);
  @override
  String bird_blocked({required Object Limit}) =>
      'Votre formule autorise ${Limit} oiseaux actifs. Vendez ou retirez des oiseaux ou changez de formule pour en ajouter.';
}

// Path: account.online.duplicates
class _TranslationsAccountOnlineDuplicatesFr
    extends TranslationsAccountOnlineDuplicatesDe {
  _TranslationsAccountOnlineDuplicatesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Doublons possibles';
  @override
  String get none => 'Aucun doublon trouvé.';
  @override
  String get intro =>
      'Ces entrées ont été créées séparément sur deux appareils et se ressemblent. Choisissez celle à conserver. Toutes les références lui sont rattachées, les autres vont à la corbeille.';
  @override
  String created({required Object Date}) => 'Créée le ${Date}';
  @override
  String get keep => 'Conserver';
  @override
  String get confirm_title => 'Fusionner ?';
  @override
  String confirm_body({required Object Count}) =>
      '${Count} autres entrées sont fusionnées dans celle-ci et placées dans la corbeille.';
  @override
  String get merge => 'Fusionner';
  @override
  String row_title({required Object Count}) => 'Doublons possibles : ${Count}';
  @override
  String get row_subtitle =>
      'Vérifier les entrées créées deux fois avant la synchronisation';
  @override
  late final _TranslationsAccountOnlineDuplicatesKindsFr kinds =
      _TranslationsAccountOnlineDuplicatesKindsFr._(_root);
}

// Path: account.online.reset
class _TranslationsAccountOnlineResetFr
    extends TranslationsAccountOnlineResetDe {
  _TranslationsAccountOnlineResetFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Définir un nouveau mot de passe';
  @override
  String get intro =>
      'Saisis l’adresse e-mail de ton compte. Nous t’enverrons un code pour définir un nouveau mot de passe.';
  @override
  String get request => 'Demander un code';
  @override
  String sent({required Object Email}) =>
      'S’il existe un compte pour ${Email}, un e-mail avec un code est en route. Regarde aussi dans les courriers indésirables.';
  @override
  String get code => 'Code reçu par e-mail';
  @override
  String get code_missing => 'Saisis le code reçu par e-mail';
  @override
  String get new_password => 'Nouveau mot de passe';
  @override
  String get submit => 'Enregistrer le mot de passe';
  @override
  String get resend => 'Demander un nouveau code';
}

// Path: backup.cloud.choose_folder_dialog
class _TranslationsBackupCloudChooseFolderDialogFr
    extends TranslationsBackupCloudChooseFolderDialogDe {
  _TranslationsBackupCloudChooseFolderDialogFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Choisir un dossier cloud ?';
  @override
  String get content =>
      'Pour que les sauvegardes automatiques puissent être enregistrées, choisissez maintenant un dossier dans votre cloud (par ex. Google Drive).';
  @override
  String get confirm => 'Choisir un dossier';
}

// Path: backup.cloud.sync_after_change_dialog
class _TranslationsBackupCloudSyncAfterChangeDialogFr
    extends TranslationsBackupCloudSyncAfterChangeDialogDe {
  _TranslationsBackupCloudSyncAfterChangeDialogFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Synchroniser maintenant ?';
  @override
  String get content =>
      'Le dossier cloud a été modifié. Vos données actuelles doivent-elles y être sauvegardées maintenant ?';
  @override
  String get confirm => 'Synchroniser';
}

// Path: backup.cloud.interval
class _TranslationsBackupCloudIntervalFr
    extends TranslationsBackupCloudIntervalDe {
  _TranslationsBackupCloudIntervalFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Intervalle de sauvegarde automatique';
  @override
  String get sub =>
      'Fréquence de sauvegarde automatique au démarrage de l\'application';
  @override
  String get sheet_title => 'Choisir un intervalle';
  @override
  String get every_launch => 'À chaque démarrage';
  @override
  String get daily => 'Quotidien';
  @override
  String get weekly => 'Hebdomadaire';
  @override
  String get off => 'Manuel';
}

// Path: backup.cloud.status
class _TranslationsBackupCloudStatusFr extends TranslationsBackupCloudStatusDe {
  _TranslationsBackupCloudStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get synced_today => 'Dernière synchronisation : aujourd\'hui';
  @override
  String synced_days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(
        count,
        one: 'Dernière synchronisation : il y a 1 jour',
        other: 'Dernière synchronisation : il y a ${Count} jours',
      );
  @override
  String get never => 'Pas encore synchronisé';
  @override
  String get unavailable_icloud => 'Non connecté à iCloud';
  @override
  String get unavailable_folder =>
      'Aucun accès au dossier – veuillez le choisir à nouveau';
}

// Path: backup.cloud.events
class _TranslationsBackupCloudEventsFr extends TranslationsBackupCloudEventsDe {
  _TranslationsBackupCloudEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String location_chosen({required Object Name}) =>
      'Dossier cloud défini : ${Name}';
  @override
  String get location_failed => 'Aucun dossier choisi';
  @override
  String get sync_succeeded => 'Sauvegardé dans le cloud';
  @override
  String sync_failed({required Object Error}) =>
      'Échec de la synchronisation cloud : ${Error}';
  @override
  String get unavailable_icloud => 'Non connecté à iCloud';
  @override
  String get unavailable_folder =>
      'Aucun accès au dossier cloud. Veuillez le choisir à nouveau.';
}

// Path: contacts.fields.title
class _TranslationsContactsFieldsTitleFr
    extends TranslationsContactsFieldsTitleDe {
  _TranslationsContactsFieldsTitleFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Civilité';
  @override
  String get none => 'Aucune';
  @override
  String get mr => 'M.';
  @override
  String get ms => 'Mme';
}

// Path: contacts.fields.app_user
class _TranslationsContactsFieldsAppUserFr
    extends TranslationsContactsFieldsAppUserDe {
  _TranslationsContactsFieldsAppUserFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Ce contact, c\'est moi';
  @override
  String get sub_title =>
      'Marque le contact comme utilisateur de l\'application.';
}

// Path: breeding_pairs.stats.abbr
class _TranslationsBreedingPairsStatsAbbrFr
    extends TranslationsBreedingPairsStatsAbbrDe {
  _TranslationsBreedingPairsStatsAbbrFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'PD';
  @override
  String get fertilized => 'FÉ';
  @override
  String get hatched => 'ÉC';
  @override
  String get fledged => 'EN';
}

// Path: breeding_pairs.stats.label
class _TranslationsBreedingPairsStatsLabelFr
    extends TranslationsBreedingPairsStatsLabelDe {
  _TranslationsBreedingPairsStatsLabelFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Œufs pondus';
  @override
  String get fertilized => 'Fécondés';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolés';
}

// Path: breeding_pairs.stats.legend
class _TranslationsBreedingPairsStatsLegendFr
    extends TranslationsBreedingPairsStatsLegendDe {
  _TranslationsBreedingPairsStatsLegendFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Légende';
}

// Path: resources.sort.by
class _TranslationsResourcesSortByFr extends TranslationsResourcesSortByDe {
  _TranslationsResourcesSortByFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nom';
  @override
  String get created => 'Créé le';
  @override
  String get capacity => 'Capacité';
  @override
  String get kind => 'Type';
  @override
  String get lat_name => 'Nom lat.';
  @override
  String get hex => 'Code couleur';
  @override
  String get stock => 'Cheptel';
}

// Path: bird.sections.identification
class _TranslationsBirdSectionsIdentificationFr
    extends TranslationsBirdSectionsIdentificationDe {
  _TranslationsBirdSectionsIdentificationFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Identification';
  @override
  String get sub_title => 'Informations permettant d\'identifier l\'oiseau';
}

// Path: bird.sections.keeping
class _TranslationsBirdSectionsKeepingFr
    extends TranslationsBirdSectionsKeepingDe {
  _TranslationsBirdSectionsKeepingFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hébergement';
  @override
  String get sub_title => 'Informations sur l\'hébergement de l\'oiseau';
}

// Path: bird.sections.status
class _TranslationsBirdSectionsStatusFr
    extends TranslationsBirdSectionsStatusDe {
  _TranslationsBirdSectionsStatusFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Statut';
  @override
  String get sub_title => 'Informations sur le statut de l\'oiseau';
}

// Path: bird.sections.sale
class _TranslationsBirdSectionsSaleFr extends TranslationsBirdSectionsSaleDe {
  _TranslationsBirdSectionsSaleFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Vente';
  @override
  String get sub_title => 'Informations sur la vente de l\'oiseau';
}

// Path: bird.sections.purchase
class _TranslationsBirdSectionsPurchaseFr
    extends TranslationsBirdSectionsPurchaseDe {
  _TranslationsBirdSectionsPurchaseFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Achat';
  @override
  String get sub_title => 'Informations sur l\'achat de l\'oiseau';
}

// Path: bird.sections.health
class _TranslationsBirdSectionsHealthFr
    extends TranslationsBirdSectionsHealthDe {
  _TranslationsBirdSectionsHealthFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Santé';
  @override
  String get sub_title => 'Informations sur la santé de l\'oiseau';
}

// Path: bird.sections.life
class _TranslationsBirdSectionsLifeFr extends TranslationsBirdSectionsLifeDe {
  _TranslationsBirdSectionsLifeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Étape de vie';
  @override
  String get sub_title => 'Informations sur l\'étape de vie de l\'oiseau';
  @override
  String get unknown_lifecycle_title => 'Données du cycle de vie inconnues ?';
  @override
  String get unknown_lifecycle_sub_title =>
      'Activez cette option si les données du cycle de vie ne sont pas connues.';
  @override
  String get unknown_lifecycle_description =>
      'Si une date de naissance existe, l\'oiseau est considéré comme adulte. Si une date de décès existe, l\'oiseau est considéré comme décédé.';
}

// Path: bird.sections.notes
class _TranslationsBirdSectionsNotesFr extends TranslationsBirdSectionsNotesDe {
  _TranslationsBirdSectionsNotesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Notes';
  @override
  String get sub_title => 'Informations sur les notes de l\'oiseau';
}

// Path: bird.sections.photos
class _TranslationsBirdSectionsPhotosFr
    extends TranslationsBirdSectionsPhotosDe {
  _TranslationsBirdSectionsPhotosFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Photos';
  @override
  String get sub_title => 'Gérer les photos de cet oiseau';
  @override
  String get add_camera => 'Appareil photo';
  @override
  String get add_gallery => 'Galerie';
  @override
  String get save_first =>
      'Enregistrez d\'abord l\'oiseau pour ajouter des photos.';
  @override
  String get empty => 'Aucune photo pour le moment';
  @override
  String get delete_title => 'Supprimer la photo ?';
  @override
  String get delete_confirm => 'Supprimer';
  @override
  String get manage => 'Gérer les photos';
  @override
  String get capture => 'Prendre une photo';
  @override
  String get capture_sub => 'ou choisir dans la galerie · plusieurs possibles';
  @override
  String get section_label => 'Photos de cet oiseau';
  @override
  String get add_tile => 'Ajouter';
  @override
  String get cover_badge => 'Couverture';
  @override
  String get set_cover => 'Définir comme photo de couverture';
  @override
  String get remove => 'Supprimer';
  @override
  String get source_camera => 'Appareil photo';
  @override
  String get source_gallery => 'Galerie';
  @override
  String get hint =>
      'Appuyez sur une photo pour l\'afficher en grand. Maintenez une photo enfoncée et faites-la glisser à un autre endroit – la première photo est la photo de couverture et apparaît dans les listes ainsi que sur la page de détail de l\'oiseau.';
  @override
  String get done => 'Terminé';
  @override
  String count_preview_one({required Object Count}) => '${Count} photo';
  @override
  String count_preview_other({required Object Count}) => '${Count} photos';
  @override
  String get loading => 'Chargement de la photo';
  @override
  String get local_only =>
      'Uniquement sur cet appareil – votre formule synchronise moins de photos par oiseau';
}

// Path: bird.sections.parent
class _TranslationsBirdSectionsParentFr
    extends TranslationsBirdSectionsParentDe {
  _TranslationsBirdSectionsParentFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Parents';
  @override
  String get sub_title => 'Informations sur les parents de l\'oiseau';
  @override
  String get full_pedigree => 'Voir tout le pedigree';
}

// Path: bird.sections.breeder
class _TranslationsBirdSectionsBreederFr
    extends TranslationsBirdSectionsBreederDe {
  _TranslationsBirdSectionsBreederFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Éleveur';
  @override
  String get sub_title => 'Informations sur l\'éleveur de l\'oiseau';
}

// Path: bird.sections.children
class _TranslationsBirdSectionsChildrenFr
    extends TranslationsBirdSectionsChildrenDe {
  _TranslationsBirdSectionsChildrenFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Descendants';
  @override
  String get sub_title => 'Informations sur les descendants de l\'oiseau';
}

// Path: bird.profile.actions
class _TranslationsBirdProfileActionsFr
    extends TranslationsBirdProfileActionsDe {
  _TranslationsBirdProfileActionsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get move => 'Déplacer';
  @override
  String get photos => 'Photos';
  @override
  String get pedigree => 'Pedigree';
  @override
  String get sell => 'Vendre';
  @override
  String get documents => 'Documents';
}

// Path: bird.profile.cards
class _TranslationsBirdProfileCardsFr extends TranslationsBirdProfileCardsDe {
  _TranslationsBirdProfileCardsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get profile => 'Fiche';
  @override
  String get lineage => 'Ascendance';
  @override
  String get breeding => 'Élevage';
  @override
  String get life => 'Données de vie';
  @override
  String get trade => 'Commerce';
  @override
  String get notes => 'Notes';
  @override
  String get timeline => 'Historique';
}

// Path: bird.profile.rows
class _TranslationsBirdProfileRowsFr extends TranslationsBirdProfileRowsDe {
  _TranslationsBirdProfileRowsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get ring => 'Numéro de bague';
  @override
  String get species => 'Espèce';
  @override
  String get color => 'Couleur';
  @override
  String get sex => 'Sexe';
  @override
  String get owner => 'Propriétaire';
  @override
  String get cage => 'Cage';
  @override
  String get father => 'Père';
  @override
  String get mother => 'Mère';
  @override
  String get grandparents => 'Grands-parents';
  @override
  String grandparents_known({required Object Known}) => '${Known} sur 4 connus';
  @override
  String get breeder => 'Éleveur';
  @override
  String get partner => 'Partenaire actuel';
  @override
  String get offspring => 'Descendants';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolé';
  @override
  String get died => 'Décédé';
  @override
  String get status => 'Statut';
  @override
  String get price => 'Prix';
  @override
  String get bought => 'Acheté';
  @override
  String get sold => 'Vendu';
  @override
  String get bookings => 'Écritures';
}

// Path: bird.profile.events
class _TranslationsBirdProfileEventsFr extends TranslationsBirdProfileEventsDe {
  _TranslationsBirdProfileEventsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Œuf pondu';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolé';
  @override
  String get bought => 'Acheté';
  @override
  String bought_from({required Object Name}) => 'Acheté à ${Name}';
  @override
  String get listed => 'Mis en vente';
  @override
  String get sold => 'Vendu';
  @override
  String sold_to({required Object Name}) => 'Vendu à ${Name}';
  @override
  String get brood => 'Couvée démarrée';
  @override
  String brood_with({required Object Partner}) =>
      'Couvée avec ${Partner} démarrée';
  @override
  String get died => 'Décédé';
}

// Path: bird.create.origin
class _TranslationsBirdCreateOriginFr extends TranslationsBirdCreateOriginDe {
  _TranslationsBirdCreateOriginFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get own => 'Élevé';
  @override
  String get bought => 'Acheté';
  @override
  String get other => 'Autre';
}

// Path: common.sell.price
class _TranslationsCommonSellPriceFr extends TranslationsCommonSellPriceDe {
  _TranslationsCommonSellPriceFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get kFinal => 'Prix de vente réel';
  @override
  String get asking => 'Prix de vente souhaité';
}

// Path: export.format.csv
class _TranslationsExportFormatCsvFr extends TranslationsExportFormatCsvDe {
  _TranslationsExportFormatCsvFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'CSV';
  @override
  String get description => 'Pour Excel et les tableurs';
}

// Path: export.format.pdf
class _TranslationsExportFormatPdfFr extends TranslationsExportFormatPdfDe {
  _TranslationsExportFormatPdfFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'PDF';
  @override
  String get description => 'Pour imprimer et transmettre';
}

// Path: export.header.layout
class _TranslationsExportHeaderLayoutFr
    extends TranslationsExportHeaderLayoutDe {
  _TranslationsExportHeaderLayoutFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get logo_left => 'Logo à gauche';
  @override
  String get centered => 'Centré';
  @override
  String get address_left_logo_right => 'Adresse à gauche, logo à droite';
}

// Path: export.header.logo_size
class _TranslationsExportHeaderLogoSizeFr
    extends TranslationsExportHeaderLogoSizeDe {
  _TranslationsExportHeaderLogoSizeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Taille';
  @override
  String get small => 'Petit';
  @override
  String get medium => 'Moyen';
  @override
  String get large => 'Grand';
}

// Path: export.presets.birds
class _TranslationsExportPresetsBirdsFr
    extends TranslationsExportPresetsBirdsDe {
  _TranslationsExportPresetsBirdsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Aperçu';
  @override
  String get sale => 'Liste de vente';
  @override
  String get full => 'Complet';
}

// Path: export.presets.breeding_pairs
class _TranslationsExportPresetsBreedingPairsFr
    extends TranslationsExportPresetsBreedingPairsDe {
  _TranslationsExportPresetsBreedingPairsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Aperçu';
  @override
  String get full => 'Complet';
}

// Path: export.presets.finances
class _TranslationsExportPresetsFinancesFr
    extends TranslationsExportPresetsFinancesDe {
  _TranslationsExportPresetsFinancesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get bookings => 'Opérations';
  @override
  String get full => 'Complet';
}

// Path: export.columns.bird
class _TranslationsExportColumnsBirdFr extends TranslationsExportColumnsBirdDe {
  _TranslationsExportColumnsBirdFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get ring_number => 'Numéro de bague';
  @override
  String get species => 'Espèce';
  @override
  String get color => 'Couleur';
  @override
  String get cage => 'Volière';
  @override
  String get sex => 'Sexe';
  @override
  String get laid_at => 'Pondu le';
  @override
  String get hatched_at => 'Éclos le';
  @override
  String get fledged_at => 'Envolé le';
  @override
  String get born_at => 'Né le';
  @override
  String get died_at => 'Décédé le';
  @override
  String get father => 'Père';
  @override
  String get mother => 'Mère';
  @override
  String get breeder => 'Éleveur';
  @override
  String get breeder_number => 'Numéro d\'éleveur';
  @override
  String get owner => 'Propriétaire';
  @override
  String get owner_number => 'Numéro du propriétaire';
  @override
  String get bought_at => 'Acheté le';
  @override
  String get bought_price => 'Prix d\'achat';
  @override
  String get bought_from => 'Acheté à';
  @override
  String get sale_status => 'Statut de vente';
  @override
  String get asking_price => 'Prix demandé';
  @override
  String get final_price => 'Prix final';
  @override
  String get sold_at => 'Vendu le';
  @override
  String get sold_to => 'Vendu à';
  @override
  String get notes => 'Notes';
}

// Path: export.columns.breeding_pair
class _TranslationsExportColumnsBreedingPairFr
    extends TranslationsExportColumnsBreedingPairDe {
  _TranslationsExportColumnsBreedingPairFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get father_ring => 'Père (bague)';
  @override
  String get father_species => 'Père (espèce)';
  @override
  String get mother_ring => 'Mère (bague)';
  @override
  String get mother_species => 'Mère (espèce)';
  @override
  String get cage => 'Volière';
  @override
  String get status => 'Statut';
  @override
  String get start => 'Début';
  @override
  String get end => 'Fin';
  @override
  String get broods => 'Nichées';
  @override
  String get laid => 'Pondus';
  @override
  String get fertilized => 'Fécondés';
  @override
  String get hatched => 'Éclos';
  @override
  String get fledged => 'Envolés';
  @override
  String get notes => 'Notes';
}

// Path: export.columns.finance
class _TranslationsExportColumnsFinanceFr
    extends TranslationsExportColumnsFinanceDe {
  _TranslationsExportColumnsFinanceFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Date';
  @override
  String get title => 'Titre';
  @override
  String get category => 'Catégorie';
  @override
  String get kind => 'Type';
  @override
  String get amount => 'Montant';
  @override
  String get bird => 'Oiseau';
  @override
  String get notes => 'Notes';
}

// Path: documents.types.profile
class _TranslationsDocumentsTypesProfileFr
    extends TranslationsDocumentsTypesProfileDe {
  _TranslationsDocumentsTypesProfileFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Fiche signalétique';
  @override
  String get description => 'Toutes les données de base sur une page';
  @override
  String get file_name => 'fiche';
}

// Path: documents.types.pedigree
class _TranslationsDocumentsTypesPedigreeFr
    extends TranslationsDocumentsTypesPedigreeDe {
  _TranslationsDocumentsTypesPedigreeFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Certificat d\'origine';
  @override
  String get description => 'Arbre généalogique sur trois générations';
  @override
  String get file_name => 'certificat_origine';
}

// Path: documents.types.sale_receipt
class _TranslationsDocumentsTypesSaleReceiptFr
    extends TranslationsDocumentsTypesSaleReceiptDe {
  _TranslationsDocumentsTypesSaleReceiptFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Attestation de cession';
  @override
  String get description => 'Justificatif de vente ou de cession';
  @override
  String get file_name => 'attestation_cession';
}

// Path: account.online.plan.names
class _TranslationsAccountOnlinePlanNamesFr
    extends TranslationsAccountOnlinePlanNamesDe {
  _TranslationsAccountOnlinePlanNamesFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get free => 'Gratuit';
  @override
  String get s => 'Formule S';
  @override
  String get m => 'Formule M';
  @override
  String get l => 'Formule L';
  @override
  String get internal => 'Interne';
}

// Path: account.online.duplicates.kinds
class _TranslationsAccountOnlineDuplicatesKindsFr
    extends TranslationsAccountOnlineDuplicatesKindsDe {
  _TranslationsAccountOnlineDuplicatesKindsFr._(TranslationsFr root)
      : this._root = root,
        super.internal(root);

  final TranslationsFr _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Oiseau';
  @override
  String get contact => 'Contact';
  @override
  String get species => 'Espèce';
  @override
  String get color => 'Couleur';
}
