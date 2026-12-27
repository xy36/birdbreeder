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
class TranslationsEs extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEs(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.es,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <es>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final TranslationsEs _root = this; // ignore: unused_field

  @override
  TranslationsEs $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsEs(meta: meta ?? this.$meta);

  // Translations
  @override
  late final _TranslationsAppEs app = _TranslationsAppEs._(_root);
  @override
  late final _TranslationsOnboardingEs onboarding =
      _TranslationsOnboardingEs._(_root);
  @override
  late final _TranslationsFinancesEs finances =
      _TranslationsFinancesEs._(_root);
  @override
  late final _TranslationsAccountEs account = _TranslationsAccountEs._(_root);
  @override
  late final _TranslationsBackupEs backup = _TranslationsBackupEs._(_root);
  @override
  late final _TranslationsBreedingsEs breedings =
      _TranslationsBreedingsEs._(_root);
  @override
  late final _TranslationsColorsEs colors = _TranslationsColorsEs._(_root);
  @override
  late final _TranslationsCagesEs cages = _TranslationsCagesEs._(_root);
  @override
  late final _TranslationsSpeciesEs species = _TranslationsSpeciesEs._(_root);
  @override
  late final _TranslationsContactsEs contacts =
      _TranslationsContactsEs._(_root);
  @override
  late final _TranslationsBreedingPlannerEs breeding_planner =
      _TranslationsBreedingPlannerEs._(_root);
  @override
  late final _TranslationsBreedingPairsEs breeding_pairs =
      _TranslationsBreedingPairsEs._(_root);
  @override
  late final _TranslationsResourcesEs resources =
      _TranslationsResourcesEs._(_root);
  @override
  late final _TranslationsBirdsEs birds = _TranslationsBirdsEs._(_root);
  @override
  late final _TranslationsPedigreeEs pedigree =
      _TranslationsPedigreeEs._(_root);
  @override
  late final _TranslationsInbreedingEs inbreeding =
      _TranslationsInbreedingEs._(_root);
  @override
  late final _TranslationsBirdEs bird = _TranslationsBirdEs._(_root);
  @override
  late final _TranslationsPairDetailEs pair_detail =
      _TranslationsPairDetailEs._(_root);
  @override
  late final _TranslationsBroodEs brood = _TranslationsBroodEs._(_root);
  @override
  late final _TranslationsEggEs egg = _TranslationsEggEs._(_root);
  @override
  late final _TranslationsCommonEs common = _TranslationsCommonEs._(_root);
  @override
  late final _TranslationsAuthEs auth = _TranslationsAuthEs._(_root);
  @override
  late final _TranslationsCsvImportEs csv_import =
      _TranslationsCsvImportEs._(_root);
  @override
  late final _TranslationsMenuEs menu = _TranslationsMenuEs._(_root);
  @override
  late final _TranslationsErrorEs error = _TranslationsErrorEs._(_root);
  @override
  late final _TranslationsDialogEs dialog = _TranslationsDialogEs._(_root);
  @override
  late final _TranslationsPopUpMenuEs pop_up_menu =
      _TranslationsPopUpMenuEs._(_root);
  @override
  late final _TranslationsExportEs export = _TranslationsExportEs._(_root);
  @override
  late final _TranslationsDocumentsEs documents =
      _TranslationsDocumentsEs._(_root);
  @override
  late final _TranslationsSnackbarsEs snackbars =
      _TranslationsSnackbarsEs._(_root);
  @override
  late final _TranslationsHomeEs home = _TranslationsHomeEs._(_root);
  @override
  late final _TranslationsCalendarEs calendar =
      _TranslationsCalendarEs._(_root);
  @override
  late final _TranslationsRemindersEs reminders =
      _TranslationsRemindersEs._(_root);
  @override
  late final _TranslationsStatsEs stats = _TranslationsStatsEs._(_root);
  @override
  late final _TranslationsDashboardEs dashboard =
      _TranslationsDashboardEs._(_root);
  @override
  late final _TranslationsHealthEs health = _TranslationsHealthEs._(_root);
  @override
  late final _TranslationsPassportEs passport =
      _TranslationsPassportEs._(_root);
  @override
  late final _TranslationsTrashEs trash = _TranslationsTrashEs._(_root);
  @override
  late final _TranslationsTransferEs transfer =
      _TranslationsTransferEs._(_root);
  @override
  late final _TranslationsWebUpdateEs web_update =
      _TranslationsWebUpdateEs._(_root);
  @override
  late final _TranslationsWebTabsEs web_tabs = _TranslationsWebTabsEs._(_root);
  @override
  late final _TranslationsBestandsEs bestands =
      _TranslationsBestandsEs._(_root);
  @override
  late final _TranslationsGateEs gate = _TranslationsGateEs._(_root);
  @override
  late final _TranslationsForeignBirdsEs foreign_birds =
      _TranslationsForeignBirdsEs._(_root);
  @override
  late final _TranslationsDemoDataEs demo_data =
      _TranslationsDemoDataEs._(_root);
}

// Path: app
class _TranslationsAppEs extends TranslationsAppDe {
  _TranslationsAppEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Birdbreeder';
}

// Path: onboarding
class _TranslationsOnboardingEs extends TranslationsOnboardingDe {
  _TranslationsOnboardingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Configurar perfil';
  @override
  String get subtitle =>
      'Crea tu propio perfil. Se usa como usuario de la aplicación, por ejemplo para marcar tus propios pájaros.';
  @override
  String get first_name => 'Nombre';
  @override
  String get last_name => 'Apellidos';
  @override
  String get last_name_required => 'Introduce unos apellidos.';
  @override
  String get breeder_number => 'Número de criador';
  @override
  String get breeder_number_required => 'Introduce un número de criador.';
  @override
  String get save => 'Guardar perfil';
  @override
  String get or => 'o';
  @override
  String get restore_backup => 'Restaurar copia de seguridad';
}

// Path: finances
class _TranslationsFinancesEs extends TranslationsFinancesDe {
  _TranslationsFinancesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Finanzas';
  @override
  String get overview => 'Resumen';
  @override
  late final _TranslationsFinancesCategoriesEs categories =
      _TranslationsFinancesCategoriesEs._(_root);
  @override
  String get delete => '¿Eliminar el apunte?';
  @override
  late final _TranslationsFinancesAddEs add =
      _TranslationsFinancesAddEs._(_root);
  @override
  late final _TranslationsFinancesKindEs kind =
      _TranslationsFinancesKindEs._(_root);
  @override
  late final _TranslationsFinancesSummaryEs summary =
      _TranslationsFinancesSummaryEs._(_root);
  @override
  late final _TranslationsFinancesViewEs view =
      _TranslationsFinancesViewEs._(_root);
  @override
  late final _TranslationsFinancesScopeEs scope =
      _TranslationsFinancesScopeEs._(_root);
  @override
  late final _TranslationsFinancesFilterEs filter =
      _TranslationsFinancesFilterEs._(_root);
  @override
  late final _TranslationsFinancesSortingEs sorting =
      _TranslationsFinancesSortingEs._(_root);
  @override
  late final _TranslationsFinancesPriceBookingEs price_booking =
      _TranslationsFinancesPriceBookingEs._(_root);
}

// Path: account
class _TranslationsAccountEs extends TranslationsAccountDe {
  _TranslationsAccountEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cuenta';
  @override
  String get logout => 'Cerrar sesión';
  @override
  String get switch_to_local => 'Cambiar a modo local';
  @override
  late final _TranslationsAccountSwitchToLocalDialogEs switch_to_local_dialog =
      _TranslationsAccountSwitchToLocalDialogEs._(_root);
  @override
  late final _TranslationsAccountLocalModeEs local_mode =
      _TranslationsAccountLocalModeEs._(_root);
  @override
  late final _TranslationsAccountAppearanceEs appearance =
      _TranslationsAccountAppearanceEs._(_root);
  @override
  late final _TranslationsAccountLanguageEs language =
      _TranslationsAccountLanguageEs._(_root);
  @override
  late final _TranslationsAccountCurrencyEs currency =
      _TranslationsAccountCurrencyEs._(_root);
  @override
  late final _TranslationsAccountProfileEs profile =
      _TranslationsAccountProfileEs._(_root);
  @override
  late final _TranslationsAccountUserEs user =
      _TranslationsAccountUserEs._(_root);
  @override
  late final _TranslationsAccountEventsEs events =
      _TranslationsAccountEventsEs._(_root);
  @override
  late final _TranslationsAccountDemoEs demo =
      _TranslationsAccountDemoEs._(_root);
  @override
  late final _TranslationsAccountOnlineEs online =
      _TranslationsAccountOnlineEs._(_root);
  @override
  late final _TranslationsAccountBrowserDataEs browser_data =
      _TranslationsAccountBrowserDataEs._(_root);
  @override
  late final _TranslationsAccountPriceBookingEs price_booking =
      _TranslationsAccountPriceBookingEs._(_root);
  @override
  late final _TranslationsAccountInstallEs install =
      _TranslationsAccountInstallEs._(_root);
}

// Path: backup
class _TranslationsBackupEs extends TranslationsBackupDe {
  _TranslationsBackupEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Copia de seguridad';
  @override
  String get page_title => 'Copias de seguridad';
  @override
  String get empty => 'Todavía no hay copias de seguridad.';
  @override
  String get loading => 'Cargando…';
  @override
  String get no_backup_yet => 'Todavía no hay copia de seguridad';
  @override
  String last_backup({required Object Date}) =>
      'Última copia de seguridad: ${Date}';
  @override
  late final _TranslationsBackupExternalEs external =
      _TranslationsBackupExternalEs._(_root);
  @override
  late final _TranslationsBackupActionsEs actions =
      _TranslationsBackupActionsEs._(_root);
  @override
  String get manual_section => 'Copia de seguridad manual';
  @override
  String get last_backup_label => 'Última copia de seguridad';
  @override
  String get no_backup_size => 'Todavía no hay copia';
  @override
  String get create_hint =>
      'Abre el cuadro de compartir – elige Drive, Archivos, correo o similar. Las fotos están incluidas.';
  @override
  String get restore_hint =>
      'Por ejemplo tras cambiar de dispositivo – restaura un estado anterior.';
  @override
  late final _TranslationsBackupRestoreSheetEs restore_sheet =
      _TranslationsBackupRestoreSheetEs._(_root);
  @override
  late final _TranslationsBackupMenuEs menu =
      _TranslationsBackupMenuEs._(_root);
  @override
  late final _TranslationsBackupDeleteDialogEs delete_dialog =
      _TranslationsBackupDeleteDialogEs._(_root);
  @override
  late final _TranslationsBackupRestoreDialogEs restore_dialog =
      _TranslationsBackupRestoreDialogEs._(_root);
  @override
  late final _TranslationsBackupReminderEs reminder =
      _TranslationsBackupReminderEs._(_root);
  @override
  late final _TranslationsBackupEventsEs events =
      _TranslationsBackupEventsEs._(_root);
  @override
  late final _TranslationsBackupCloudEs cloud =
      _TranslationsBackupCloudEs._(_root);
  @override
  late final _TranslationsBackupBrowserEs browser =
      _TranslationsBackupBrowserEs._(_root);
}

// Path: breedings
class _TranslationsBreedingsEs extends TranslationsBreedingsDe {
  _TranslationsBreedingsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Crías';
}

// Path: colors
class _TranslationsColorsEs extends TranslationsColorsDe {
  _TranslationsColorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Colores';
  @override
  String get add => 'Añadir color';
  @override
  String get edit => 'Editar color';
  @override
  String get select => 'Seleccionar color';
  @override
  String get pick => 'Seleccionar color';
  @override
  String get delete => '¿Eliminar el color?';
  @override
  String get color => 'Color';
  @override
  String get list_title => 'Variedades de color';
  @override
  String get value_label => 'Valor de color';
  @override
  String get genetics_section => 'Genética (opcional)';
  @override
  String get inheritance_label => 'Herencia';
  @override
  String get inheritance_hint => 'p. ej. autosómica dominante';
  @override
  String get birds_with_color => 'Pájaros con este color';
  @override
  String get no_birds_with_color => 'No hay pájaros con este color';
  @override
  String get empty => 'Sin colores';
  @override
  String get detail_title => 'Color';
  @override
  late final _TranslationsColorsStatsEs stats =
      _TranslationsColorsStatsEs._(_root);
  @override
  String get add_new => 'Nuevo color';
}

// Path: cages
class _TranslationsCagesEs extends TranslationsCagesDe {
  _TranslationsCagesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pajareras';
  @override
  String get add => 'Añadir pajarera';
  @override
  String get edit => 'Editar pajarera';
  @override
  String get select => 'Seleccionar pajarera';
  @override
  String get delete => '¿Eliminar la pajarera?';
  @override
  String get name => 'Nombre de la pajarera';
  @override
  String get description => 'Descripción';
  @override
  String get height => 'Altura';
  @override
  String get width => 'Anchura';
  @override
  String get depth => 'Profundidad';
  @override
  String get list_title => 'Jaulas';
  @override
  String get detail_title => 'Pajarera';
  @override
  late final _TranslationsCagesSectionEs section =
      _TranslationsCagesSectionEs._(_root);
  @override
  late final _TranslationsCagesFieldEs field =
      _TranslationsCagesFieldEs._(_root);
  @override
  late final _TranslationsCagesUnitsEs units =
      _TranslationsCagesUnitsEs._(_root);
  @override
  String get occupancy => 'Ocupación';
  @override
  String get occupied_label => 'Ocupadas';
  @override
  String get free_label => 'Libres';
  @override
  String get birds_count_label => 'Pájaros';
  @override
  String capacity_hint({required Object Occupied}) =>
      'Actualmente ocupadas: ${Occupied}. No es posible bajar de ${Occupied}.';
  @override
  String get capacity_missing_hint =>
      'Capacidad no definida — introduce un valor';
  @override
  String get empty_badge => 'VACÍA';
  @override
  String places_occupied(
          {required Object Occupied, required Object Capacity}) =>
      '${Occupied}/${Capacity} plazas ocupadas';
  @override
  String get empty_filter => 'No hay jaulas para este filtro';
  @override
  late final _TranslationsCagesFiltersEs filters =
      _TranslationsCagesFiltersEs._(_root);
  @override
  late final _TranslationsCagesTypesEs types =
      _TranslationsCagesTypesEs._(_root);
  @override
  String brood_day({required Object Day}) => 'Cría · día ${Day}';
  @override
  String get add_new => 'Nueva pajarera';
  @override
  String get no_location => 'Sin ubicación';
}

// Path: species
class _TranslationsSpeciesEs extends TranslationsSpeciesDe {
  _TranslationsSpeciesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Especies';
  @override
  String get add => 'Añadir especie';
  @override
  String get edit => 'Editar especie';
  @override
  String get select => 'Seleccionar especie';
  @override
  String get delete => '¿Eliminar la especie?';
  @override
  String get name => 'Nombre de la especie';
  @override
  String get latin_name => 'Nombre latino';
  @override
  String get detail_title => 'Especie';
  @override
  late final _TranslationsSpeciesSectionEs section =
      _TranslationsSpeciesSectionEs._(_root);
  @override
  String get incubation => 'Incubación';
  @override
  String get fledge => 'Vuelo';
  @override
  String get days_short => 'd';
  @override
  String lifecycle_total({required Object Days}) => '${Days}d en total';
  @override
  String get lifecycle_hint =>
      'Se usa automáticamente para las previsiones de eclosión y vuelo.';
  @override
  String lifecycle_label_total({required Object Total}) =>
      '${Total} DÍAS EN TOTAL';
  @override
  String get chick_until_fledge => 'Pollo hasta el vuelo';
  @override
  String hatch_label({required Object Day}) => 'Eclosión · D${Day}';
  @override
  String fledge_label({required Object Day}) => 'Vuelo · D${Day}';
  @override
  String get latin_hint_example => 'p. ej. Melopsittacus undulatus';
  @override
  String get latin_hint =>
      'Nombre latino de la especie para una identificación precisa.';
  @override
  String get endangered => 'Especie amenazada';
  @override
  String get endangered_hint =>
      'Marca especies protegidas o consideradas amenazadas.';
  @override
  String get endangered_not => 'Especie no amenazada';
  @override
  String get reportable => 'Sujeta a declaración';
  @override
  String get reportable_hint =>
      'La tenencia de esta especie debe declararse a las autoridades.';
  @override
  String get reportable_not => 'Sin obligación de declarar';
  @override
  String get suggestions => 'Sugerencias';
  @override
  String get incubation_found => 'Periodo de incubación aplicado';
  @override
  String get incubation_missing =>
      'No se encontró el periodo de incubación: introdúcelo tú mismo.';
  @override
  String get scientific_name => 'Nombre científico';
  @override
  String get empty => 'Sin especies';
  @override
  String get birds_in_stock => 'Pájaros en plantel';
  @override
  String get no_birds => 'Sin pájaros';
  @override
  late final _TranslationsSpeciesStatsEs stats =
      _TranslationsSpeciesStatsEs._(_root);
  @override
  String stock_summary({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} ave en el plantel',
        other: '${Count} aves en el plantel',
      );
  @override
  String get already_added => 'Ya añadida';
  @override
  String get duplicate_warning => 'Ya existe una especie con este nombre.';
  @override
  String get image_remove => 'Quitar imagen';
  @override
  String get add_new => 'Nueva especie';
}

// Path: contacts
class _TranslationsContactsEs extends TranslationsContactsDe {
  _TranslationsContactsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Count}) => 'Contactos (${Count})';
  @override
  String get edit => 'Editar contacto';
  @override
  String get create => 'Crear contacto';
  @override
  String get deleted => 'Contacto eliminado';
  @override
  String get saved => 'Contacto guardado';
  @override
  late final _TranslationsContactsFieldsEs fields =
      _TranslationsContactsFieldsEs._(_root);
  @override
  String get empty_list_information =>
      'Todavía no hay contactos. Puedes añadir contactos o importarlos desde un archivo CSV.';
  @override
  String get import_button_text => 'Importar contactos';
  @override
  String get add_contact_button_text => 'Añadir contacto';
  @override
  String get delete => '¿Eliminar el contacto?';
  @override
  String get add => '¿Añadir el contacto?';
  @override
  String get select => 'Seleccionar contacto';
  @override
  late final _TranslationsContactsSectionsEs sections =
      _TranslationsContactsSectionsEs._(_root);
  @override
  late final _TranslationsContactsActionButtonEs action_button =
      _TranslationsContactsActionButtonEs._(_root);
  @override
  late final _TranslationsContactsOverviewEs overview =
      _TranslationsContactsOverviewEs._(_root);
  @override
  late final _TranslationsContactsCardEs card =
      _TranslationsContactsCardEs._(_root);
  @override
  late final _TranslationsContactsDetailEs detail =
      _TranslationsContactsDetailEs._(_root);
  @override
  late final _TranslationsContactsAccountEs account =
      _TranslationsContactsAccountEs._(_root);
  @override
  String get add_new => 'Nuevo contacto';
  @override
  late final _TranslationsContactsPhotoEs photo =
      _TranslationsContactsPhotoEs._(_root);
}

// Path: breeding_planner
class _TranslationsBreedingPlannerEs extends TranslationsBreedingPlannerDe {
  _TranslationsBreedingPlannerEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Plan de cría';
  @override
  String get open => 'Plan de cría';
  @override
  String get males => 'Machos';
  @override
  String get females => 'Hembras';
  @override
  String get planned_pairs => 'Parejas planificadas';
  @override
  String get hint =>
      'Arrastra un macho y una hembra a una pareja o tócalos. El coeficiente de consanguinidad aparece al instante, también en cada ave para la pareja elegida.';
  @override
  String get new_pair => 'Nueva pareja';
  @override
  String pair_number({required Object Number}) => 'Pareja ${Number}';
  @override
  String get drop_male => 'Arrastra o toca un macho';
  @override
  String get drop_female => 'Arrastra o toca una hembra';
  @override
  String get clear => 'Quitar';
  @override
  String get discard => 'Descartar';
  @override
  String get create => 'Crear pareja';
  @override
  String get created => 'Pareja creada';
  @override
  String get mixed_species => 'El macho y la hembra son de especies distintas.';
  @override
  String get in_pair => 'en pareja';
  @override
  String get planned => 'planificado';
  @override
  String get all_species => 'Todas las especies';
  @override
  String get no_candidates => 'No hay aves adecuadas en el plantel';
  @override
  String inbreeding({required Object Value}) => 'Consanguinidad ${Value}';
}

// Path: breeding_pairs
class _TranslationsBreedingPairsEs extends TranslationsBreedingPairsDe {
  _TranslationsBreedingPairsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pareja de cría';
  @override
  String get add => 'Añadir pareja';
  @override
  String get edit => 'Editar pareja';
  @override
  String get delete => '¿Eliminar la pareja?';
  @override
  late final _TranslationsBreedingPairsStatusEs status =
      _TranslationsBreedingPairsStatusEs._(_root);
  @override
  String get start_date => 'Fecha de inicio';
  @override
  String get end_date => 'Fecha de fin';
  @override
  String get notes => 'Notas';
  @override
  late final _TranslationsBreedingPairsYearFilterEs year_filter =
      _TranslationsBreedingPairsYearFilterEs._(_root);
  @override
  late final _TranslationsBreedingPairsFilterEs filter =
      _TranslationsBreedingPairsFilterEs._(_root);
  @override
  String get pair_one => 'Pareja';
  @override
  String get pair_other => 'Parejas';
  @override
  String cages_count({required Object Count}) => '${Count} jaulas';
  @override
  String active_broods_one({required Object Count}) => '${Count} nidada activa';
  @override
  String active_broods_other({required Object Count}) =>
      '${Count} nidadas activas';
  @override
  String broods_total_one({required Object Count}) => '${Count} nidada';
  @override
  String broods_total_other({required Object Count}) => '${Count} nidadas';
  @override
  late final _TranslationsBreedingPairsBroodStatusEs brood_status =
      _TranslationsBreedingPairsBroodStatusEs._(_root);
  @override
  String get finished_tag => 'FINALIZADA';
  @override
  String get no_cage => 'Sin jaula';
  @override
  String since({required Object Date}) => 'desde el ${Date}';
  @override
  String until({required Object Date}) => 'hasta el ${Date}';
  @override
  String empty_for_year({required Object Year}) => 'No hay parejas en ${Year}.';
  @override
  String get empty => 'No hay parejas de cría.';
  @override
  String get search_hint => 'Buscar anilla, jaula …';
  @override
  late final _TranslationsBreedingPairsSortByEs sort_by =
      _TranslationsBreedingPairsSortByEs._(_root);
  @override
  late final _TranslationsBreedingPairsStatsEs stats =
      _TranslationsBreedingPairsStatsEs._(_root);
  @override
  String get empty_message =>
      'Una pareja une macho y hembra. Debajo registras nidadas y huevos.';
  @override
  String get empty_filtered_message => 'Ninguna pareja coincide con el filtro.';
}

// Path: resources
class _TranslationsResourcesEs extends TranslationsResourcesDe {
  _TranslationsResourcesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recursos';
  @override
  String usage_count({required num count, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        zero: 'No se usa en ningún pájaro',
        one: 'Se usa en un pájaro',
        other: 'Se usa en ${N} pájaros',
      );
  @override
  late final _TranslationsResourcesSectionEs section =
      _TranslationsResourcesSectionEs._(_root);
  @override
  late final _TranslationsResourcesActionsEs actions =
      _TranslationsResourcesActionsEs._(_root);
  @override
  late final _TranslationsResourcesColorPickerEs color_picker =
      _TranslationsResourcesColorPickerEs._(_root);
  @override
  late final _TranslationsResourcesFieldEs field =
      _TranslationsResourcesFieldEs._(_root);
  @override
  late final _TranslationsResourcesDeleteEs delete =
      _TranslationsResourcesDeleteEs._(_root);
  @override
  late final _TranslationsResourcesSortEs sort =
      _TranslationsResourcesSortEs._(_root);
}

// Path: birds
class _TranslationsBirdsEs extends TranslationsBirdsDe {
  _TranslationsBirdsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pájaros';
  @override
  late final _TranslationsBirdsOverviewEs overview =
      _TranslationsBirdsOverviewEs._(_root);
  @override
  late final _TranslationsBirdsTableEs table =
      _TranslationsBirdsTableEs._(_root);
  @override
  late final _TranslationsBirdsFilterEs filter =
      _TranslationsBirdsFilterEs._(_root);
  @override
  late final _TranslationsBirdsAgeEs age = _TranslationsBirdsAgeEs._(_root);
  @override
  late final _TranslationsBirdsSelectionEs selection =
      _TranslationsBirdsSelectionEs._(_root);
  @override
  late final _TranslationsBirdsCompareEs compare =
      _TranslationsBirdsCompareEs._(_root);
}

// Path: pedigree
class _TranslationsPedigreeEs extends TranslationsPedigreeDe {
  _TranslationsPedigreeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pedigrí';
  @override
  String get subtitle => 'Árbol genealógico';
  @override
  String get col_bird => 'Pájaro';
  @override
  String get col_parents => 'Padres';
  @override
  String get col_grandparents => 'Abuelos';
  @override
  String get col_greatgrandparents => 'Bisabuelos';
  @override
  String get col_ancestors => 'Antepasados';
  @override
  String get section_ancestors => 'Ascendientes';
  @override
  String get section_descendants => 'Descendientes';
  @override
  String get no_descendants => 'No hay descendientes registrados';
  @override
  String get unknown => 'Desconocido';
  @override
  String get assign_parent => 'Asignar progenitor';
  @override
  String get add_father => 'Añadir padre';
  @override
  String get add_mother => 'Añadir madre';
  @override
  String get common_ancestor => 'Antepasado común (consanguinidad)';
  @override
  String get sold => 'Vendido';
  @override
  String get not_own => 'No en propiedad';
  @override
  String get deceased => 'Fallecido';
  @override
  String get share => 'Compartir';
  @override
  String share_filename({required Object Ring}) => 'pedigri_${Ring}';
  @override
  String get depth => 'Profundidad';
  @override
  String get depth_all => 'Todas';
  @override
  String get inbreeding_explainer =>
      'Estos pájaros están emparentados tanto por la línea paterna como por la materna.';
  @override
  String get via_father => 'por el padre';
  @override
  String get via_mother => 'por la madre';
  @override
  late final _TranslationsPedigreeStatsEs stats =
      _TranslationsPedigreeStatsEs._(_root);
  @override
  String get swipe_hint => 'Desliza para ver mejor';
  @override
  String get external => 'Antepasado externo';
  @override
  String external_from({required Object Breeder}) =>
      'Antepasado externo · criador ${Breeder}';
  @override
  String get zoom_in => 'Acercar';
  @override
  String get zoom_out => 'Alejar';
  @override
  String get fit => 'Ajustar a la pantalla';
  @override
  String get center_here => 'Centrar aquí';
  @override
  String get open_profile => 'Abrir perfil';
  @override
  String get details => 'Detalles';
  @override
  String get trail => 'Aves vistas hasta ahora';
}

// Path: inbreeding
class _TranslationsInbreedingEs extends TranslationsInbreedingDe {
  _TranslationsInbreedingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get coefficient => 'Coeficiente de consanguinidad';
  @override
  String get coefficient_short => 'F';
  @override
  String get severity_none => 'Sin consanguinidad';
  @override
  String get severity_low => 'Baja';
  @override
  String get severity_elevated => 'Elevada';
  @override
  String get severity_high => 'Alta';
  @override
  String get common_ancestors_one => '1 antepasado común';
  @override
  String common_ancestors_other({required Object Count}) =>
      '${Count} antepasados comunes';
  @override
  String get path_contribution => 'Contribución';
  @override
  String banner_label({required Object Percent}) =>
      'Coeficiente de consanguinidad: ${Percent}';
  @override
  String get pair_warning_title => 'Aviso de consanguinidad';
  @override
  String pair_warning_body(
          {required Object Percent, required Object Severity}) =>
      'El emparejamiento de estos pájaros da un coeficiente de consanguinidad de ${Percent} (${Severity}). ¿Crear de todos modos?';
  @override
  String get proceed_anyway => 'Crear de todos modos';
  @override
  String picker_hint({required Object Partner}) =>
      'Resaltado: consanguinidad de la descendencia con ${Partner}';
}

// Path: bird
class _TranslationsBirdEs extends TranslationsBirdDe {
  _TranslationsBirdEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pájaro';
  @override
  String get edit => 'Editar pájaro';
  @override
  String get deleted => 'Pájaro eliminado';
  @override
  String get saved => 'Pájaro guardado';
  @override
  String get delete => '¿Eliminar el pájaro?';
  @override
  String get duplicate => 'Duplicar pájaro';
  @override
  String get add => 'Añadir pájaro';
  @override
  String get select_color_label => 'Seleccionar color';
  @override
  String get select_species_label => 'Seleccionar especie';
  @override
  String get select_cage_label => 'Seleccionar pajarera';
  @override
  String get select_owner_label => 'Seleccionar propietario';
  @override
  String get select_sold_to_label => 'Seleccionar comprador';
  @override
  String get select_bought_from_label => 'Seleccionar vendedor';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Creado el ${DateTimeDate} a las ${Time}';
  @override
  late final _TranslationsBirdTabsEs tabs = _TranslationsBirdTabsEs._(_root);
  @override
  late final _TranslationsBirdSummaryEs summary =
      _TranslationsBirdSummaryEs._(_root);
  @override
  late final _TranslationsBirdSectionsEs sections =
      _TranslationsBirdSectionsEs._(_root);
  @override
  String get more_after_save =>
      'Fotos, padres, estado y venta se añaden después de crear el ave.';
  @override
  late final _TranslationsBirdProfileEs profile =
      _TranslationsBirdProfileEs._(_root);
  @override
  late final _TranslationsBirdCreateEs create =
      _TranslationsBirdCreateEs._(_root);
  @override
  late final _TranslationsBirdOwnerEs owner = _TranslationsBirdOwnerEs._(_root);
}

// Path: pair_detail
class _TranslationsPairDetailEs extends TranslationsPairDetailDe {
  _TranslationsPairDetailEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get father_label => 'PADRE';
  @override
  String get mother_label => 'MADRE';
  @override
  String get current_brood => 'Nidada actual';
  @override
  String get history => 'Historial';
  @override
  String history_count_one({required Object Count}) => '${Count} nidada';
  @override
  String history_count_other({required Object Count}) => '${Count} nidadas';
  @override
  String get brood_short => 'NIDADA';
  @override
  String day({required Object Day}) => 'Día ${Day}';
  @override
  String start_label({required Object Date}) => 'Inicio: ${Date}';
  @override
  String get no_current_brood => 'No hay nidada activa';
  @override
  late final _TranslationsPairDetailKpiEs kpi =
      _TranslationsPairDetailKpiEs._(_root);
  @override
  String get new_brood => 'Nueva nidada';
  @override
  String since({required Object Date}) => 'desde el ${Date}';
  @override
  String get empty_hint =>
      'Añade la primera nidada cuando la pareja ponga los primeros huevos.';
}

// Path: brood
class _TranslationsBroodEs extends TranslationsBroodDe {
  _TranslationsBroodEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Puesta';
  @override
  String get overview => 'Resumen de nidadas';
  @override
  String get latest => 'Última nidada';
  @override
  String get add => 'Añadir puesta';
  @override
  String get delete => '¿Eliminar la puesta?';
  @override
  String get edit => 'Editar puesta';
  @override
  String get empty => 'Todavía no se ha añadido ninguna puesta';
  @override
  String since({required Object Date}) => 'Desde el ${Date}';
  @override
  String eggs_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        zero: 'Sin huevos',
        one: '1 huevo',
        other: '${Count} huevos',
      );
  @override
  late final _TranslationsBroodKpiEs kpi = _TranslationsBroodKpiEs._(_root);
  @override
  String hatched_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        zero: 'Ninguno eclosionado',
        one: '1 eclosionado',
        other: '${Count} eclosionados',
      );
  @override
  String fledged_count({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        zero: 'Ninguno volado',
        one: '1 volantón',
        other: '${Count} volantones',
      );
  @override
  String get notes => 'Notas (opcional)';
  @override
  String created_information(
          {required Object DateTimeDate, required Object Time}) =>
      'Creado el ${DateTimeDate} a las ${Time}';
}

// Path: egg
class _TranslationsEggEs extends TranslationsEggDe {
  _TranslationsEggEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Huevo';
  @override
  String get add => 'Añadir huevo';
  @override
  late final _TranslationsEggStatusEs status =
      _TranslationsEggStatusEs._(_root);
  @override
  late final _TranslationsEggActionEs action =
      _TranslationsEggActionEs._(_root);
  @override
  String get pick_laid_date => 'Elegir fecha de puesta';
  @override
  String get pick_fledged_date => 'Elegir fecha de vuelo';
  @override
  String get pick_hatched_date => 'Elegir fecha de eclosión';
  @override
  String get pick_fertilized_date => 'Elegir fecha de fecundación';
  @override
  String get pick_unfertilized_date => 'Elegir fecha de no fecundación';
  @override
  String get pick_died_date => 'Elegir fecha de muerte';
  @override
  String get in_stock => 'En plantel';
  @override
  late final _TranslationsEggLifecycleEs lifecycle =
      _TranslationsEggLifecycleEs._(_root);
}

// Path: common
class _TranslationsCommonEs extends TranslationsCommonDe {
  _TranslationsCommonEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsCommonSaleStatusEs sale_status =
      _TranslationsCommonSaleStatusEs._(_root);
  @override
  String get all_label => 'Todos';
  @override
  String get more_label => 'Más';
  @override
  String get less_label => 'Menos';
  @override
  String get search => 'Buscar';
  @override
  String get search_hint => 'Buscar ...';
  @override
  String countbird({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        zero: 'Sin pájaros',
        one: '1 pájaro',
        other: '${Count} pájaros',
      );
  @override
  String get optional => 'Opcional';
  @override
  String get apply => 'Aplicar';
  @override
  String get reset => 'Restablecer';
  @override
  String get add => 'Añadir';
  @override
  String get close => 'Cerrar';
  @override
  String get cancel => 'Cancelar';
  @override
  String get ok => 'Ok';
  @override
  late final _TranslationsCommonSexEs sex = _TranslationsCommonSexEs._(_root);
  @override
  late final _TranslationsCommonSellEs sell =
      _TranslationsCommonSellEs._(_root);
  @override
  late final _TranslationsCommonBoughtEs bought =
      _TranslationsCommonBoughtEs._(_root);
  @override
  String eggs_short({required num n}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: 'Huevo',
        other: 'Huevos',
      );
  @override
  String get laid_short => 'pue.';
  @override
  String get fertilzed_short => 'fec.';
  @override
  String get hatched_short => 'ecl.';
  @override
  String get fledged_short => 'vol.';
  @override
  String get died_short => 'mue.';
  @override
  late final _TranslationsCommonSortingEs sorting =
      _TranslationsCommonSortingEs._(_root);
  @override
  String get something_went_wrong => 'Vaya, algo ha salido mal.';
  @override
  String get save => 'Guardar';
  @override
  String get general => 'General';
  @override
  String get ringnumber => 'Número de anilla';
  @override
  String get notes => 'Notas';
  @override
  String get clutches => 'Puestas';
  @override
  String get laid => 'Puesto';
  @override
  String get fertilzed => 'Fecundado';
  @override
  String get hatched => 'Eclosionado';
  @override
  String get fledged => 'Volantón';
  @override
  String get origin => 'Procedencia';
  @override
  String get species => 'Especie';
  @override
  String get color => 'Color';
  @override
  String get cage => 'Pajarera';
  @override
  String get owner => 'Propietario';
  @override
  late final _TranslationsCommonSoldEs sold =
      _TranslationsCommonSoldEs._(_root);
  @override
  String get gender => 'Sexo';
  @override
  String get died_at => 'Fecha de muerte';
  @override
  String get born_at => 'Fecha de nacimiento';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get partner => 'Pareja';
  @override
  String get is_for_sale => 'En venta';
  @override
  String get yes => 'Sí';
  @override
  String get no => 'No';
  @override
  late final _TranslationsCommonUnitEs unit =
      _TranslationsCommonUnitEs._(_root);
  @override
  String get email => 'Correo electrónico';
  @override
  String get password => 'Contraseña';
  @override
  late final _TranslationsCommonHintEs hint =
      _TranslationsCommonHintEs._(_root);
  @override
  String get required => 'Este campo debe rellenarse';
  @override
  late final _TranslationsCommonSearchInEs search_in =
      _TranslationsCommonSearchInEs._(_root);
  @override
  late final _TranslationsCommonPickerEs picker =
      _TranslationsCommonPickerEs._(_root);
  @override
  late final _TranslationsCommonFilterEs filter =
      _TranslationsCommonFilterEs._(_root);
  @override
  String get device => 'Dispositivo';
  @override
  late final _TranslationsCommonLegalEs legal =
      _TranslationsCommonLegalEs._(_root);
}

// Path: auth
class _TranslationsAuthEs extends TranslationsAuthDe {
  _TranslationsAuthEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in => 'Iniciar sesión';
  @override
  String get sign_up => 'Registrarse';
  @override
  String get confirm_password => 'Confirmar contraseña';
  @override
  String get passwords_do_not_match => 'Las contraseñas no coinciden';
  @override
  String get create_account => 'Crear cuenta';
  @override
  String get first_name => 'Nombre';
  @override
  String get last_name => 'Apellidos';
  @override
  String get sign_in_text =>
      'Inicia sesión para continuar. Si todavía no tienes cuenta, puedes crear una. Cambia simplemente a la pestaña «Crear cuenta».';
  @override
  String get sign_up_text =>
      'Crea una cuenta para continuar. Si ya tienes cuenta, puedes iniciar sesión sin más. Cambia simplemente a la pestaña «Iniciar sesión».';
  @override
  late final _TranslationsAuthValidatorsEs validators =
      _TranslationsAuthValidatorsEs._(_root);
}

// Path: csv_import
class _TranslationsCsvImportEs extends TranslationsCsvImportDe {
  _TranslationsCsvImportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importación CSV';
  @override
  String get select_type => 'Elige qué quieres importar:';
  @override
  String get back => 'Atrás';
  @override
  String get select_file => 'Seleccionar archivo CSV';
  @override
  String get cancel => 'Cancelar';
  @override
  String get new_import => 'Nueva importación';
  @override
  String get retry => 'Reintentar';
  @override
  String reading({required Object FileName}) => 'Leyendo «${FileName}»...';
  @override
  String importing({required Object ItemName}) => 'Importando ${ItemName}...';
  @override
  String progress({required Object Current, required Object Total}) =>
      '${Current} de ${Total}';
  @override
  String get completed => 'Importación finalizada';
  @override
  late final _TranslationsCsvImportBirdsEs birds =
      _TranslationsCsvImportBirdsEs._(_root);
  @override
  late final _TranslationsCsvImportContactsEs contacts =
      _TranslationsCsvImportContactsEs._(_root);
  @override
  late final _TranslationsCsvImportColumnsEs columns =
      _TranslationsCsvImportColumnsEs._(_root);
  @override
  late final _TranslationsCsvImportPreviewEs preview =
      _TranslationsCsvImportPreviewEs._(_root);
  @override
  late final _TranslationsCsvImportTableEs table =
      _TranslationsCsvImportTableEs._(_root);
  @override
  late final _TranslationsCsvImportStatusEs status =
      _TranslationsCsvImportStatusEs._(_root);
  @override
  late final _TranslationsCsvImportSummaryEs summary =
      _TranslationsCsvImportSummaryEs._(_root);
  @override
  late final _TranslationsCsvImportErrorsEs errors =
      _TranslationsCsvImportErrorsEs._(_root);
}

// Path: menu
class _TranslationsMenuEs extends TranslationsMenuDe {
  _TranslationsMenuEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsMenuSectionsEs sections =
      _TranslationsMenuSectionsEs._(_root);
  @override
  late final _TranslationsMenuBirdsEs birds = _TranslationsMenuBirdsEs._(_root);
  @override
  late final _TranslationsMenuContactsEs contacts =
      _TranslationsMenuContactsEs._(_root);
  @override
  late final _TranslationsMenuBreedingsEs breedings =
      _TranslationsMenuBreedingsEs._(_root);
  @override
  late final _TranslationsMenuResourcesEs resources =
      _TranslationsMenuResourcesEs._(_root);
  @override
  late final _TranslationsMenuFinancesEs finances =
      _TranslationsMenuFinancesEs._(_root);
  @override
  late final _TranslationsMenuCsvImportEs csv_import =
      _TranslationsMenuCsvImportEs._(_root);
  @override
  late final _TranslationsMenuAccountEs account =
      _TranslationsMenuAccountEs._(_root);
  @override
  late final _TranslationsMenuSpeciesEs species =
      _TranslationsMenuSpeciesEs._(_root);
  @override
  late final _TranslationsMenuCagesEs cages = _TranslationsMenuCagesEs._(_root);
  @override
  late final _TranslationsMenuColorsEs colors =
      _TranslationsMenuColorsEs._(_root);
  @override
  late final _TranslationsMenuFinanceCategoriesEs finance_categories =
      _TranslationsMenuFinanceCategoriesEs._(_root);
  @override
  String get add_bird => 'Añadir pájaro';
  @override
  late final _TranslationsMenuHomeEs home = _TranslationsMenuHomeEs._(_root);
  @override
  late final _TranslationsMenuDashboardEs dashboard =
      _TranslationsMenuDashboardEs._(_root);
  @override
  late final _TranslationsMenuMoreEs more = _TranslationsMenuMoreEs._(_root);
  @override
  late final _TranslationsMenuDetailPaneEs detail_pane =
      _TranslationsMenuDetailPaneEs._(_root);
  @override
  late final _TranslationsMenuPassportImportEs passport_import =
      _TranslationsMenuPassportImportEs._(_root);
  @override
  late final _TranslationsMenuTrashEs trash = _TranslationsMenuTrashEs._(_root);
  @override
  late final _TranslationsMenuRailEs rail = _TranslationsMenuRailEs._(_root);
}

// Path: error
class _TranslationsErrorEs extends TranslationsErrorDe {
  _TranslationsErrorEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get message => 'Lo sentimos, se ha producido un error';
}

// Path: dialog
class _TranslationsDialogEs extends TranslationsDialogDe {
  _TranslationsDialogEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDialogDiscardChangesEs discard_changes =
      _TranslationsDialogDiscardChangesEs._(_root);
  @override
  late final _TranslationsDialogDeleteEntryEs delete_entry =
      _TranslationsDialogDeleteEntryEs._(_root);
}

// Path: pop_up_menu
class _TranslationsPopUpMenuEs extends TranslationsPopUpMenuDe {
  _TranslationsPopUpMenuEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get open => 'Abrir';
  @override
  String get edit => 'Editar';
  @override
  String get show => 'Mostrar';
  @override
  String get pedigree => 'Pedigrí';
  @override
  String get documents => 'Documentos';
  @override
  String get set_ringnumber => 'Establecer número de anilla';
  @override
  String get set_color => 'Establecer color';
  @override
  String get add_to_stock => 'Incorporar al plantel';
  @override
  String get duplicate => 'Duplicar';
  @override
  String get delete => 'Eliminar';
  @override
  String get hand_over => 'Entregar';
}

// Path: export
class _TranslationsExportEs extends TranslationsExportDe {
  _TranslationsExportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Exportar';
  @override
  String get action => 'Exportar';
  @override
  String get scope_hint =>
      'Se exporta exactamente la lista que se muestra ahora.';
  @override
  String get file_name_label => 'Nombre del archivo';
  @override
  String get empty => 'No hay nada que exportar.';
  @override
  late final _TranslationsExportEventsEs events =
      _TranslationsExportEventsEs._(_root);
  @override
  String get row_count_one => '1 entrada';
  @override
  String row_count_other({required Object Count}) => '${Count} entradas';
  @override
  late final _TranslationsExportFormatEs format =
      _TranslationsExportFormatEs._(_root);
  @override
  late final _TranslationsExportPresetEs preset =
      _TranslationsExportPresetEs._(_root);
  @override
  late final _TranslationsExportPdfEs pdf = _TranslationsExportPdfEs._(_root);
  @override
  late final _TranslationsExportHeaderEs header =
      _TranslationsExportHeaderEs._(_root);
  @override
  String get profile_label => 'Membrete';
  @override
  late final _TranslationsExportSummaryEs summary =
      _TranslationsExportSummaryEs._(_root);
  @override
  late final _TranslationsExportListsEs lists =
      _TranslationsExportListsEs._(_root);
  @override
  late final _TranslationsExportFileNamesEs file_names =
      _TranslationsExportFileNamesEs._(_root);
  @override
  late final _TranslationsExportPresetsEs presets =
      _TranslationsExportPresetsEs._(_root);
  @override
  late final _TranslationsExportColumnsEs columns =
      _TranslationsExportColumnsEs._(_root);
}

// Path: documents
class _TranslationsDocumentsEs extends TranslationsDocumentsDe {
  _TranslationsDocumentsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Crear documento';
  @override
  String get action => 'Crear';
  @override
  late final _TranslationsDocumentsCageCardsEs cage_cards =
      _TranslationsDocumentsCageCardsEs._(_root);
  @override
  String get type_label => 'Documento';
  @override
  late final _TranslationsDocumentsTypesEs types =
      _TranslationsDocumentsTypesEs._(_root);
  @override
  late final _TranslationsDocumentsProfileEs profile =
      _TranslationsDocumentsProfileEs._(_root);
  @override
  late final _TranslationsDocumentsPedigreeEs pedigree =
      _TranslationsDocumentsPedigreeEs._(_root);
  @override
  late final _TranslationsDocumentsReceiptEs receipt =
      _TranslationsDocumentsReceiptEs._(_root);
}

// Path: snackbars
class _TranslationsSnackbarsEs extends TranslationsSnackbarsDe {
  _TranslationsSnackbarsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get sign_in_failed =>
      'No se ha podido iniciar sesión, comprueba tus credenciales y tu conexión a Internet.';
  @override
  String get sign_up_failed =>
      'No se ha podido completar el registro, comprueba tus datos y tu conexión a Internet.';
  @override
  String get sign_up_success =>
      'Registro correcto, se iniciará tu sesión automáticamente.';
}

// Path: home
class _TranslationsHomeEs extends TranslationsHomeDe {
  _TranslationsHomeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String greeting({required Object Name}) => 'Hola, ${Name}';
  @override
  String get greeting_anonymous => 'Hola';
  @override
  late final _TranslationsHomeTasksEs tasks = _TranslationsHomeTasksEs._(_root);
  @override
  late final _TranslationsHomeStatsEs stats = _TranslationsHomeStatsEs._(_root);
  @override
  late final _TranslationsHomeActionsEs actions =
      _TranslationsHomeActionsEs._(_root);
  @override
  late final _TranslationsHomeHatchesEs hatches =
      _TranslationsHomeHatchesEs._(_root);
  @override
  late final _TranslationsHomeBroodsEs broods =
      _TranslationsHomeBroodsEs._(_root);
  @override
  late final _TranslationsHomeEmptyEs empty = _TranslationsHomeEmptyEs._(_root);
  @override
  late final _TranslationsHomeHeroEs hero = _TranslationsHomeHeroEs._(_root);
}

// Path: calendar
class _TranslationsCalendarEs extends TranslationsCalendarDe {
  _TranslationsCalendarEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Calendario de cría';
  @override
  String get hatch => 'Eclosión prevista';
  @override
  String get fledge => 'Salida del nido prevista';
  @override
  String get today => 'Hoy';
  @override
  String get tomorrow => 'Mañana';
  @override
  String get overdue => 'Atrasado';
  @override
  String get set_status => 'Cambiar estado';
  @override
  String get show_all => 'Todas las fechas';
  @override
  String get day_empty => 'No hay nada previsto este día.';
  @override
  late final _TranslationsCalendarEmptyEs empty =
      _TranslationsCalendarEmptyEs._(_root);
}

// Path: reminders
class _TranslationsRemindersEs extends TranslationsRemindersDe {
  _TranslationsRemindersEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get channel_name => 'Recordatorios de cría';
  @override
  String get channel_description =>
      'Avisos diarios sobre ovoscopia, eclosión, anillado y salida del nido';
  @override
  String title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'Hoy hay ${Count} tarea en el nido',
        other: 'Hoy hay ${Count} tareas en el nido',
      );
  @override
  String line(
          {required Object Task, required Object Pair, required Object Eggs}) =>
      '${Task}: ${Pair} · ${Eggs}';
  @override
  String bestand_header({required Object Name}) => '${Name}:';
  @override
  String eggs({required num count, required Object Numbers}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'huevo ${Numbers}',
        other: 'huevos ${Numbers}',
      );
  @override
  late final _TranslationsRemindersKindEs kind =
      _TranslationsRemindersKindEs._(_root);
  @override
  late final _TranslationsRemindersSettingsEs settings =
      _TranslationsRemindersSettingsEs._(_root);
}

// Path: stats
class _TranslationsStatsEs extends TranslationsStatsDe {
  _TranslationsStatsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Estadística de cría';
  @override
  String get open => 'Abrir estadística de cría';
  @override
  late final _TranslationsStatsKpiEs kpi = _TranslationsStatsKpiEs._(_root);
  @override
  late final _TranslationsStatsRateEs rate = _TranslationsStatsRateEs._(_root);
  @override
  String get pairs => 'Parejas';
  @override
  String get seasons => 'Temporadas';
  @override
  String per_clutch({required Object Value}) => '${Value} crías por puesta';
  @override
  String clutches({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} puesta',
        other: '${Count} puestas',
      );
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} huevo',
        other: '${Count} huevos',
      );
  @override
  String fledged({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} volantón',
        other: '${Count} volantones',
      );
  @override
  String get explainer =>
      'Las tasas solo cuentan huevos cuyo resultado se conoce. Los huevos aún en incubación y los pollos aún en el nido cuentan cuando se sabe cómo terminan. Un huevo eclosionado cuenta como fértil y un pollo pasado al plantel como volantón, aunque no se haya anotado la fecha.';
  @override
  late final _TranslationsStatsEmptyEs empty =
      _TranslationsStatsEmptyEs._(_root);
}

// Path: dashboard
class _TranslationsDashboardEs extends TranslationsDashboardDe {
  _TranslationsDashboardEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Análisis';
  @override
  String get open => 'Abrir el análisis por años';
  @override
  String get breeding => 'Éxito de cría';
  @override
  String get breeding_chart => 'Crías volantonas por año';
  @override
  String get stock => 'Evolución de la población';
  @override
  String get stock_chart => 'Población a fin de año';
  @override
  String get stock_note =>
      'Población a 31 de diciembre; en el año en curso, la de hoy. Las aves compradas cuentan desde la compra, las propias desde la eclosión.';
  @override
  String get money => 'Finanzas';
  @override
  String get money_chart => 'Saldo por año';
  @override
  String chart_years({required Object Count}) =>
      'Gráfico: los últimos ${Count} años';
  @override
  String get no_rows => 'Nada registrado en estos años.';
  @override
  late final _TranslationsDashboardColumnEs column =
      _TranslationsDashboardColumnEs._(_root);
  @override
  late final _TranslationsDashboardEmptyEs empty =
      _TranslationsDashboardEmptyEs._(_root);
}

// Path: health
class _TranslationsHealthEs extends TranslationsHealthDe {
  _TranslationsHealthEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Salud';
  @override
  String get add => 'Añadir registro';
  @override
  String get new_entry => 'Nuevo registro';
  @override
  String get edit_entry => 'Editar registro';
  @override
  String get delete_title => 'Eliminar registro';
  @override
  String get all => 'Todos';
  @override
  String get active_course => 'Tratamiento en curso';
  @override
  String get chart_title => 'Evolución del peso';
  @override
  String chart_semantics(
          {required Object Count, required Object From, required Object To}) =>
      'Evolución del peso de ${Count} pesajes, de ${From} a ${To}';
  @override
  String grams({required Object Value}) => '${Value} g';
  @override
  String change({required Object Value}) => '${Value} g desde el último pesaje';
  @override
  String until({required Object Date}) => 'hasta ${Date}';
  @override
  String get unit_grams => 'g';
  @override
  String entries({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} registro',
        other: '${Count} registros',
      );
  @override
  late final _TranslationsHealthKindEs kind =
      _TranslationsHealthKindEs._(_root);
  @override
  late final _TranslationsHealthFieldEs field =
      _TranslationsHealthFieldEs._(_root);
  @override
  late final _TranslationsHealthCardEs card =
      _TranslationsHealthCardEs._(_root);
  @override
  late final _TranslationsHealthEmptyEs empty =
      _TranslationsHealthEmptyEs._(_root);
  @override
  String get death_cause => 'Causa de la muerte';
  @override
  String get death_cause_hint =>
      'p. ej. retención de huevo, infección, desconocida';
}

// Path: passport
class _TranslationsPassportEs extends TranslationsPassportDe {
  _TranslationsPassportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsPassportSheetEs sheet =
      _TranslationsPassportSheetEs._(_root);
  @override
  late final _TranslationsPassportExportEs export =
      _TranslationsPassportExportEs._(_root);
  @override
  late final _TranslationsPassportImportEs import =
      _TranslationsPassportImportEs._(_root);
}

// Path: trash
class _TranslationsTrashEs extends TranslationsTrashDe {
  _TranslationsTrashEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Papelera';
  @override
  String get hint =>
      'Las aves, parejas, nidadas y contactos eliminados permanecen aquí 30 días. Al restaurar también vuelve lo que se eliminó con ellos.';
  @override
  String get empty_title => 'La papelera está vacía';
  @override
  String get empty_message =>
      'Lo que eliminas llega primero aquí y se puede restaurar durante 30 días.';
  @override
  String get unnamed => 'Sin nombre';
  @override
  String get restore => 'Restaurar';
  @override
  String get restored => 'Restaurado';
  @override
  String get purge => 'Eliminar definitivamente';
  @override
  String get purge_title => '¿Eliminar definitivamente?';
  @override
  String get purge_message =>
      'La entrada y todo lo eliminado con ella se borrará para siempre. Esto no se puede deshacer.';
  @override
  String dependents({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '1 entrada relacionada',
        other: '${Count} entradas relacionadas',
      );
  @override
  String days_left({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'queda 1 día',
        other: 'quedan ${Count} días',
      );
  @override
  late final _TranslationsTrashKindsEs kinds =
      _TranslationsTrashKindsEs._(_root);
  @override
  String get delete_hint =>
      'La entrada pasa a la papelera y se puede restaurar durante 30 días.';
}

// Path: transfer
class _TranslationsTransferEs extends TranslationsTransferDe {
  _TranslationsTransferEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsTransferShareEs share =
      _TranslationsTransferShareEs._(_root);
  @override
  late final _TranslationsTransferListEs list =
      _TranslationsTransferListEs._(_root);
  @override
  late final _TranslationsTransferAcceptEs accept =
      _TranslationsTransferAcceptEs._(_root);
  @override
  late final _TranslationsTransferEventsEs events =
      _TranslationsTransferEventsEs._(_root);
  @override
  late final _TranslationsTransferErrorsEs errors =
      _TranslationsTransferErrorsEs._(_root);
  @override
  late final _TranslationsTransferScanEs scan =
      _TranslationsTransferScanEs._(_root);
  @override
  late final _TranslationsTransferLinkEs link =
      _TranslationsTransferLinkEs._(_root);
}

// Path: web_update
class _TranslationsWebUpdateEs extends TranslationsWebUpdateDe {
  _TranslationsWebUpdateEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get available => 'Hay una nueva versión disponible.';
  @override
  String get reload => 'Volver a cargar';
}

// Path: web_tabs
class _TranslationsWebTabsEs extends TranslationsWebTabsDe {
  _TranslationsWebTabsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get in_use_title => 'BirdBreeder ya está abierto';
  @override
  String get in_use_body =>
      'La app ya se está ejecutando en otra pestaña o ventana. Para que los cambios no se solapen, solo está activa en una pestaña a la vez.';
  @override
  String get yielded_title => 'Abierto en otra pestaña';
  @override
  String get yielded_body =>
      'BirdBreeder se está usando ahora en otra pestaña. Aquí la app está en pausa.';
  @override
  String get use_here => 'Usar aquí';
}

// Path: bestands
class _TranslationsBestandsEs extends TranslationsBestandsDe {
  _TranslationsBestandsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Plantel compartido';
  @override
  String get intro =>
      'Comparte tu plantel con familia o amigos criadores. Cada plantel tiene sus propios datos; cambias entre ellos y el tuyo no se modifica.';
  @override
  String get own => 'Mi plantel';
  @override
  String of_owner({required Object Name}) => 'Plantel de ${Name}';
  @override
  String get someone => 'Desconocido';
  @override
  String get shown => 'mostrado';
  @override
  String get open => 'Abrir';
  @override
  String get join => 'Unirse con código';
  @override
  String get join_body =>
      'Introduce el código de invitación que te dio el propietario.';
  @override
  String get join_action => 'Unirse';
  @override
  String get code_label => 'Código de invitación';
  @override
  String get leave => 'Salir';
  @override
  String get leave_title => '¿Salir de este plantel?';
  @override
  String get leave_body =>
      'Los datos de este plantel se eliminan de este dispositivo. El propietario los conserva y puede invitarte de nuevo.';
  @override
  String get left => 'Has salido del plantel.';
  @override
  String get members_title => 'Miembros de mi plantel';
  @override
  String get sync_first =>
      'Activa primero la sincronización para que tu plantel esté en el servidor. Después podrás invitar a otros.';
  @override
  String get sync_first_shared =>
      'Cambia a tu propio plantel y activa allí la sincronización. Después podrás invitar a otros.';
  @override
  String get role_owner => 'Propietario';
  @override
  String get role_member => 'Miembro';
  @override
  String get you => 'tú';
  @override
  String get remove => 'Quitar';
  @override
  String remove_title({required Object Name}) => '¿Quitar a ${Name}?';
  @override
  String get remove_body =>
      'El miembro dejará de ver tu plantel. Puedes invitarlo de nuevo más tarde.';
  @override
  String get removed => 'Miembro quitado.';
  @override
  String get invite => 'Crear código de invitación';
  @override
  String invite_hint({required Object Date}) =>
      'Da este código a la persona que debe unirse. Vale hasta el ${Date} y solo una vez.';
  @override
  String get copy => 'Copiar';
  @override
  String get copied => 'Código copiado.';
  @override
  String get revoke => 'Retirar';
  @override
  late final _TranslationsBestandsErrorsEs errors =
      _TranslationsBestandsErrorsEs._(_root);
  @override
  String members_count({required num n, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: '1 miembro',
        other: '${Count} miembros',
      );
}

// Path: gate
class _TranslationsGateEs extends TranslationsGateDe {
  _TranslationsGateEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Tu criadero, en todos tus dispositivos';
  @override
  String get subtitle =>
      'Con una cuenta gratuita tus datos están guardados y son los mismos en el móvil, la tableta y el navegador. Una vez iniciada la sesión, puedes seguir trabajando sin internet.';
  @override
  String get register => 'Crear una cuenta gratuita';
  @override
  String get sign_in => 'Ya tengo una cuenta';
  @override
  String get demo => 'Echar un vistazo primero (demo)';
  @override
  String get demo_breeder => 'Criador de demo';
  @override
  String get demo_banner =>
      'Demo con datos de ejemplo. Lo que introduzcas no se conserva.';
  @override
  String get demo_leave => 'Salir de la demo';
  @override
  String get backup_hint =>
      '¿Tienes una copia de seguridad? Inicia sesión y restáurala después.';
  @override
  String get linking_title => 'Conectar tu criadero';
  @override
  String get later => 'Más tarde';
  @override
  String get foreign_title => 'Datos de otra cuenta';
  @override
  String get foreign_body =>
      'Este dispositivo contiene los datos de otra cuenta. Inicia sesión con esa cuenta para seguir con ellos. O elimina los datos de este dispositivo y continúa con la cuenta actual. Los cambios aún no sincronizados se perderán.';
  @override
  String get foreign_sign_out => 'Iniciar sesión con la otra cuenta';
  @override
  String get foreign_remove => 'Eliminar datos y continuar';
  @override
  String grace_banner({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one:
            'Birdbreeder necesita ahora una cuenta gratuita. Puedes seguir trabajando sin ella 1 día más.',
        other:
            'Birdbreeder necesita ahora una cuenta gratuita. Puedes seguir trabajando sin ella ${Count} días más.',
      );
  @override
  String get grace_register => 'Crear cuenta';
  @override
  String get locked_banner =>
      'Sin una cuenta solo puedes ver y exportar tus datos.';
  @override
  String get locked_refused =>
      'No se ha guardado. Crea una cuenta gratuita para seguir trabajando.';
}

// Path: foreign_birds
class _TranslationsForeignBirdsEs extends TranslationsForeignBirdsDe {
  _TranslationsForeignBirdsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Marcar como vendidos';
  @override
  String get intro =>
      'Estos pájaros pertenecen a otro contacto. Si los vendiste, la app registra al propietario actual como comprador. Dejan de contar en tu plantel y salen de su pajarera. Los pedigríes no cambian.';
  @override
  String get bred_title => 'Criados por ti';
  @override
  String get bred_hint =>
      'Probablemente vendidos, por eso ya están seleccionados';
  @override
  String get others_title => 'Otro criador o desconocido';
  @override
  String get others_hint =>
      'También pueden ser ancestros ajenos o pájaros prestados. Selecciona solo los que vendiste.';
  @override
  String buyer({required Object Name}) => 'Comprador: ${Name}';
  @override
  String get choose => 'Seleccionar pájaros';
  @override
  String action({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'Marcar ${Count} pájaro como vendido',
        other: 'Marcar ${Count} pájaros como vendidos',
      );
  @override
  String confirm_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '¿Marcar ${Count} pájaro como vendido?',
        other: '¿Marcar ${Count} pájaros como vendidos?',
      );
  @override
  String get confirm_body =>
      'El propietario actual pasa a ser el comprador. La fecha de venta queda vacía; puedes añadirla en el pájaro.';
  @override
  String get backup_note => 'Antes, la app crea una copia de seguridad.';
  @override
  String get confirm => 'Marcar como vendidos';
  @override
  String get backup_failed =>
      'La copia de seguridad ha fallado. No se ha cambiado nada.';
  @override
  String get none => 'Ningún pájaro pertenece a otro contacto.';
  @override
  String done({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} pájaro está registrado como vendido',
        other: '${Count} pájaros están registrados como vendidos',
      );
  @override
  String get done_hint => 'Verás la venta en el comprador, en «Contactos».';
  @override
  String get undo => 'Deshacer';
  @override
  String get finish => 'Listo';
  @override
  String offer_title({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} pájaro pertenece a otro contacto',
        other: '${Count} pájaros pertenecen a otro contacto',
      );
  @override
  String get offer_body => '¿Vendido? Entonces registra la venta.';
  @override
  String get offer_hide_hint => 'Lo encontrarás de nuevo en «Cuenta».';
  @override
  String get offer_action => 'Ver';
  @override
  String get offer_hide => 'Ocultar';
}

// Path: demo_data
class _TranslationsDemoDataEs extends TranslationsDemoDataDe {
  _TranslationsDemoDataEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get country => 'Alemania';
  @override
  String get pet_shop => 'Tienda de animales';
  @override
  late final _TranslationsDemoDataSpeciesEs species =
      _TranslationsDemoDataSpeciesEs._(_root);
  @override
  late final _TranslationsDemoDataColorsEs colors =
      _TranslationsDemoDataColorsEs._(_root);
  @override
  late final _TranslationsDemoDataCagesEs cages =
      _TranslationsDemoDataCagesEs._(_root);
  @override
  late final _TranslationsDemoDataRoomsEs rooms =
      _TranslationsDemoDataRoomsEs._(_root);
  @override
  late final _TranslationsDemoDataDeathEs death =
      _TranslationsDemoDataDeathEs._(_root);
  @override
  late final _TranslationsDemoDataCategoriesEs categories =
      _TranslationsDemoDataCategoriesEs._(_root);
  @override
  late final _TranslationsDemoDataBookingsEs bookings =
      _TranslationsDemoDataBookingsEs._(_root);
  @override
  late final _TranslationsDemoDataHealthEs health =
      _TranslationsDemoDataHealthEs._(_root);
}

// Path: finances.categories
class _TranslationsFinancesCategoriesEs
    extends TranslationsFinancesCategoriesDe {
  _TranslationsFinancesCategoriesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Categorías';
  @override
  String get category => 'Categoría';
  @override
  String get add => 'Añadir categoría';
  @override
  String get edit => 'Editar categoría';
  @override
  String get select => 'Seleccionar categoría';
  @override
  String get delete => '¿Eliminar la categoría?';
  @override
  String get name => 'Nombre de la categoría';
  @override
  String get color => 'Color de la categoría';
  @override
  String get description => 'Descripción';
  @override
  String get list_title => 'Categorías';
  @override
  String get designation => 'Denominación';
  @override
  String get bookings => 'Movimientos';
  @override
  late final _TranslationsFinancesCategoriesFiltersEs filters =
      _TranslationsFinancesCategoriesFiltersEs._(_root);
  @override
  late final _TranslationsFinancesCategoriesGroupsEs groups =
      _TranslationsFinancesCategoriesGroupsEs._(_root);
  @override
  late final _TranslationsFinancesCategoriesKindSingularEs kind_singular =
      _TranslationsFinancesCategoriesKindSingularEs._(_root);
  @override
  late final _TranslationsFinancesCategoriesPillEs pill =
      _TranslationsFinancesCategoriesPillEs._(_root);
  @override
  String get empty => 'Sin categorías';
  @override
  String type_lock_hint({required Object Usage}) =>
      'El tipo no se puede cambiar después de crearla — ${Usage} movimientos vinculados.';
  @override
  String get type_lock_default =>
      'Determina el signo de cálculo de los movimientos.';
  @override
  String get detail_title => 'Categoría financiera';
  @override
  late final _TranslationsFinancesCategoriesDetailEs detail =
      _TranslationsFinancesCategoriesDetailEs._(_root);
  @override
  late final _TranslationsFinancesCategoriesMonthsShortEs months_short =
      _TranslationsFinancesCategoriesMonthsShortEs._(_root);
  @override
  String get add_new => 'Nueva categoría';
}

// Path: finances.add
class _TranslationsFinancesAddEs extends TranslationsFinancesAddDe {
  _TranslationsFinancesAddEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Añadir apunte';
  @override
  String get title => 'Concepto';
  @override
  String get date => 'Fecha';
  @override
  String get category => 'Seleccionar categoría';
  @override
  String get amount => 'Introducir importe';
  @override
  String get amount_invalid => 'Introduce un importe válido';
  @override
  String new_category_kind({required Object Name}) =>
      '¿«${Name}» es un ingreso o un gasto?';
  @override
  String get notes => 'Descripción';
  @override
  String get bird => 'Pájaro relacionado';
}

// Path: finances.kind
class _TranslationsFinancesKindEs extends TranslationsFinancesKindDe {
  _TranslationsFinancesKindEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tipo';
  @override
  String get income => 'Ingresos';
  @override
  String get expense => 'Gastos';
}

// Path: finances.summary
class _TranslationsFinancesSummaryEs extends TranslationsFinancesSummaryDe {
  _TranslationsFinancesSummaryEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get net => 'Saldo';
  @override
  String get net_label => 'NETO';
  @override
  String get today => 'HOY';
  @override
  String get income_label => 'INGRESOS';
  @override
  String get expense_label => 'GASTOS';
}

// Path: finances.view
class _TranslationsFinancesViewEs extends TranslationsFinancesViewDe {
  _TranslationsFinancesViewEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Todos';
  @override
  String get today => 'Hoy';
  @override
  String get yesterday => 'Ayer';
  @override
  String get search_hint => 'Buscar movimiento …';
  @override
  String get empty => 'Sin movimientos en el periodo';
  @override
  String get categories_filter_title => 'Filtrar por categoría';
  @override
  String get all_categories => 'Todas las categorías';
  @override
  String get empty_message =>
      'Registra ingresos y gastos, por ejemplo comida, veterinario o ventas.';
  @override
  String show_results({required Object Count}) =>
      'Mostrar ${Count} movimientos';
  @override
  String filtered_of({required Object Total}) => 'de ${Total} movimientos';
  @override
  String get empty_filtered => 'Ningún movimiento coincide con el filtro.';
}

// Path: finances.scope
class _TranslationsFinancesScopeEs extends TranslationsFinancesScopeDe {
  _TranslationsFinancesScopeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get month => 'Mes';
  @override
  String get year => 'Año';
  @override
  String get all => 'Todos';
  @override
  String get custom => 'Periodo';
  @override
  String get current_year => 'ESTE AÑO';
  @override
  String get from_short => 'Desde';
  @override
  String get to_short => 'Hasta';
  @override
  String get pick_date => 'Elegir fecha';
  @override
  String get previous => 'Período anterior';
  @override
  String get next => 'Período siguiente';
}

// Path: finances.filter
class _TranslationsFinancesFilterEs extends TranslationsFinancesFilterDe {
  _TranslationsFinancesFilterEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Pájaro';
  @override
  String get date_range => 'Periodo';
  @override
  String get from => 'Desde';
  @override
  String get to => 'Hasta';
  @override
  String get all_years => 'Todos';
}

// Path: finances.sorting
class _TranslationsFinancesSortingEs extends TranslationsFinancesSortingDe {
  _TranslationsFinancesSortingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get date_desc => 'Fecha (nuevo → antiguo)';
  @override
  String get date_asc => 'Fecha (antiguo → nuevo)';
  @override
  String get amount_desc => 'Importe (alto → bajo)';
  @override
  String get amount_asc => 'Importe (bajo → alto)';
}

// Path: finances.price_booking
class _TranslationsFinancesPriceBookingEs
    extends TranslationsFinancesPriceBookingDe {
  _TranslationsFinancesPriceBookingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get book_expense => '¿Registrar la compra como gasto?';
  @override
  String get book_income => '¿Registrar la venta como ingreso?';
  @override
  String get already_booked => 'Ya registrado para este pájaro:';
  @override
  String get stop_asking => 'No volver a preguntar';
  @override
  String get stop_asking_hint => 'Puedes volver a activarlo en Cuenta.';
  @override
  String get skip => 'No registrar';
  @override
  String get book => 'Registrar';
  @override
  String get adjust_title => '¿Ajustar el movimiento?';
  @override
  String adjust_body(
          {required Object Title, required Object Old, required Object New}) =>
      '«${Title}» está registrado con ${Old}. El nuevo precio es ${New}.';
  @override
  String get adjust_keep => 'Dejar así';
  @override
  String get adjust => 'Ajustar';
  @override
  String get delete_title => '¿Eliminar el movimiento?';
  @override
  String delete_body({required Object Title, required Object Amount}) =>
      'La venta se ha anulado. «${Title}» por ${Amount} sigue en las finanzas.';
  @override
  String get delete_keep => 'Conservar';
  @override
  String get delete => 'Eliminar';
}

// Path: account.switch_to_local_dialog
class _TranslationsAccountSwitchToLocalDialogEs
    extends TranslationsAccountSwitchToLocalDialogDe {
  _TranslationsAccountSwitchToLocalDialogEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cambiar a modo local';
  @override
  String get content =>
      'Todos tus datos se copiarán del servidor a la base de datos local. Después, la aplicación se reiniciará en modo local.\n\n¿Quieres continuar?';
  @override
  String get confirm => 'Cambiar';
}

// Path: account.local_mode
class _TranslationsAccountLocalModeEs extends TranslationsAccountLocalModeDe {
  _TranslationsAccountLocalModeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Modo local';
  @override
  String get description =>
      'Todos los datos se guardan localmente en este dispositivo.';
}

// Path: account.appearance
class _TranslationsAccountAppearanceEs extends TranslationsAccountAppearanceDe {
  _TranslationsAccountAppearanceEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Apariencia';
  @override
  String get system => 'Sistema';
  @override
  String get light => 'Claro';
  @override
  String get dark => 'Oscuro';
}

// Path: account.language
class _TranslationsAccountLanguageEs extends TranslationsAccountLanguageDe {
  _TranslationsAccountLanguageEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Idioma';
  @override
  String get system => 'Idioma del sistema';
  @override
  String get sheet_title => 'Elegir idioma';
}

// Path: account.currency
class _TranslationsAccountCurrencyEs extends TranslationsAccountCurrencyDe {
  _TranslationsAccountCurrencyEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Moneda';
  @override
  String get sheet_title => 'Elegir moneda';
  @override
  String get hint => 'Los importes solo se reetiquetan, no se convierten.';
}

// Path: account.profile
class _TranslationsAccountProfileEs extends TranslationsAccountProfileDe {
  _TranslationsAccountProfileEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String breeder_number({required Object Value}) =>
      'Número de criador ${Value}';
  @override
  String get no_contact => 'No hay contacto de perfil configurado';
  @override
  String get edit => 'Editar perfil';
}

// Path: account.user
class _TranslationsAccountUserEs extends TranslationsAccountUserDe {
  _TranslationsAccountUserEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String email({required Object Value}) => 'Correo: ${Value}';
  @override
  String first_name({required Object Value}) => 'Nombre: ${Value}';
  @override
  String last_name({required Object Value}) => 'Apellidos: ${Value}';
}

// Path: account.events
class _TranslationsAccountEventsEs extends TranslationsAccountEventsDe {
  _TranslationsAccountEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String switch_failed({required Object Error}) =>
      'El cambio ha fallado: ${Error}';
  @override
  String switched_to_local({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '1 entrada transferida. Modo local activo.',
        other: '${Count} entradas transferidas. Modo local activo.',
      );
}

// Path: account.demo
class _TranslationsAccountDemoEs extends TranslationsAccountDemoDe {
  _TranslationsAccountDemoEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Desarrollo';
  @override
  String get title => 'Cargar datos de demostración';
  @override
  String get subtitle =>
      'Crea un plantel de ejemplo completo: aves de tres generaciones, parejas, crías en curso, jaulas, contactos y movimientos.';
  @override
  String get confirm_title => '¿Cargar datos de demostración?';
  @override
  String get confirm_body =>
      'Se añadirán unas 20 aves con crías, jaulas, contactos y movimientos. Los datos existentes no se modifican.';
  @override
  String get confirm_action => 'Cargar';
  @override
  String get done => 'Datos de demostración cargados';
  @override
  String get failed => 'No se pudieron cargar todos los datos de demostración.';
}

// Path: account.online
class _TranslationsAccountOnlineEs extends TranslationsAccountOnlineDe {
  _TranslationsAccountOnlineEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Cuenta en línea';
  @override
  String get sign_in_title => 'Iniciar sesión o registrarse';
  @override
  String get sign_in_subtitle =>
      'Para que tus datos estén guardados y sean iguales en todos los dispositivos.';
  @override
  String signed_in_as({required Object Email}) =>
      'Sesión iniciada como ${Email}';
  @override
  String get email_unconfirmed => 'Correo electrónico aún sin confirmar';
  @override
  String get resend_confirmation => 'Reenviar correo de confirmación';
  @override
  String get sign_out => 'Cerrar sesión';
  @override
  String get sign_out_title => '¿Cerrar sesión?';
  @override
  String get sign_out_body =>
      'Se cerrará la sesión en este dispositivo. Tus datos en el dispositivo no cambian.';
  @override
  String get delete => 'Eliminar cuenta';
  @override
  String get delete_title => '¿Eliminar la cuenta definitivamente?';
  @override
  String get delete_body =>
      'Tu cuenta y todos los datos se eliminarán, en el servidor y en este dispositivo, incluidas las entregas abiertas. No se puede deshacer. Exporta antes tus datos si quieres conservarlos. Una suscripción en el App Store o en Google Play se cancela allí.';
  @override
  String get delete_confirm => 'Eliminar definitivamente';
  @override
  String get export => 'Exportar datos';
  @override
  String get export_subtitle =>
      'Todos los datos con fotos como archivo de copia';
  @override
  String get page_title => 'Cuenta en línea';
  @override
  String get tab_sign_in => 'Iniciar sesión';
  @override
  String get tab_register => 'Registrarse';
  @override
  String get email => 'Correo electrónico';
  @override
  String get password => 'Contraseña';
  @override
  String get password_repeat => 'Repetir contraseña';
  @override
  String get password_too_short => 'Al menos 8 caracteres';
  @override
  String get passwords_differ => 'Las contraseñas no coinciden';
  @override
  String get email_invalid => 'Introduce un correo electrónico válido';
  @override
  String get forgot_password => '¿Olvidaste la contraseña?';
  @override
  String get continue_with_google => 'Continuar con Google';
  @override
  String get or_with_email => 'o con correo electrónico';
  @override
  String get submit_sign_in => 'Iniciar sesión';
  @override
  String get submit_register => 'Crear cuenta';
  @override
  String get register_hint =>
      'La cuenta es gratuita. Tus datos se sincronizan automáticamente.';
  @override
  late final _TranslationsAccountOnlineEventsEs events =
      _TranslationsAccountOnlineEventsEs._(_root);
  @override
  late final _TranslationsAccountOnlineErrorsEs errors =
      _TranslationsAccountOnlineErrorsEs._(_root);
  @override
  String get my_transfers => 'Mis transferencias';
  @override
  String get accept_transfer => 'Aceptar transferencia';
  @override
  late final _TranslationsAccountOnlineSyncEs sync =
      _TranslationsAccountOnlineSyncEs._(_root);
  @override
  late final _TranslationsAccountOnlineLinkEs link =
      _TranslationsAccountOnlineLinkEs._(_root);
  @override
  late final _TranslationsAccountOnlinePlanEs plan =
      _TranslationsAccountOnlinePlanEs._(_root);
  @override
  late final _TranslationsAccountOnlineDuplicatesEs duplicates =
      _TranslationsAccountOnlineDuplicatesEs._(_root);
  @override
  String get contact_code => 'Mi código de contacto';
  @override
  String get contact_code_subtitle =>
      'Para que otros criadores te entreguen aves directamente';
  @override
  String get bestands => 'Plantel compartido';
  @override
  String get bestands_own => 'Mostrado: tu propio plantel';
  @override
  String get bestands_shared => 'Mostrado: un plantel compartido';
  @override
  String get switch_first_title => 'Cambia primero a tu plantel';
  @override
  String get switch_first_body =>
      'Estás viendo un plantel compartido. Cambia a tu propio plantel antes de cerrar sesión.';
  @override
  String get switch_first_delete_body =>
      'Estás viendo un plantel compartido. Cambia a tu propio plantel antes de eliminar tu cuenta.';
  @override
  String get switch_first_action => 'A mi plantel';
  @override
  String get sign_out_linked_body =>
      'La app sincroniza una última vez y después elimina los datos de este dispositivo. En tu cuenta se conserva todo.';
  @override
  String get sign_out_loss_title => 'No todo está guardado';
  @override
  String sign_out_loss_body(
          {required Object Changes, required Object Photos}) =>
      'Aún no están en tu cuenta: ${Changes} cambios, ${Photos} fotos. Se perderán si cierras la sesión ahora. Comprueba tu conexión a internet o exporta antes tus datos.';
  @override
  String get sign_out_anyway => 'Cerrar sesión de todos modos';
  @override
  late final _TranslationsAccountOnlineResetEs reset =
      _TranslationsAccountOnlineResetEs._(_root);
  @override
  String confirm_first({required Object Email}) =>
      'Abre el enlace del correo enviado a ${Email} y después podrás iniciar sesión.';
  @override
  String get change_password => 'Cambiar contraseña';
}

// Path: account.browser_data
class _TranslationsAccountBrowserDataEs
    extends TranslationsAccountBrowserDataDe {
  _TranslationsAccountBrowserDataEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Este navegador';
  @override
  String get title => 'Restablecer datos locales';
  @override
  String get subtitle => 'Elimina datos, fotos y ajustes de este navegador';
  @override
  String get confirm_title => '¿Restablecer datos locales?';
  @override
  String get confirm_body =>
      'Se eliminarán todos los datos, fotos y ajustes de este navegador y se cerrará tu sesión. Lo que esté sincronizado con tu cuenta permanece en el servidor y vuelve al iniciar sesión. Los cambios no sincronizados se perderán: descarga antes una copia de seguridad.';
  @override
  String get confirm_action => 'Restablecer';
}

// Path: account.price_booking
class _TranslationsAccountPriceBookingEs
    extends TranslationsAccountPriceBookingDe {
  _TranslationsAccountPriceBookingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Registrar precios';
  @override
  String get subtitle => 'Preguntar al guardar un precio de compra o venta';
}

// Path: account.install
class _TranslationsAccountInstallEs extends TranslationsAccountInstallDe {
  _TranslationsAccountInstallEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Instalar la app';
  @override
  String get subtitle =>
      'Abre Birdbreeder desde su propio icono, sin barra de direcciones';
  @override
  List<String> get steps_ios => [
        'Toca «Compartir». Si no ves el icono, abre primero el menú «…».',
        'Elige «Añadir a pantalla de inicio».',
        'Confirma con «Añadir».',
      ];
  @override
  List<String> get steps_mac => [
        'Abre el menú «Archivo» en Safari.',
        'Elige «Añadir al Dock».',
        'Confirma con «Añadir».',
      ];
  @override
  List<String> get steps_android => [
        'Abre el menú del navegador.',
        'Elige «Instalar aplicación» o «Añadir a pantalla de inicio».',
        'Confirma la instalación.',
      ];
  @override
  List<String> get steps_desktop => [
        'Haz clic en el icono de instalación a la derecha de la barra de direcciones.',
        'Si falta, busca «instalar» en el menú del navegador.',
      ];
  @override
  String get other_browser =>
      'Este navegador no puede instalar Birdbreeder. Abre la página en Chrome o Edge e inténtalo allí de nuevo.';
  @override
  String get note_sign_in =>
      'La app instalada se inicia sin tus datos. Inicia sesión en ella una vez y llegarán desde tu cuenta.';
  @override
  String get note_installed =>
      '¿Ya está instalada? Encontrarás Birdbreeder entre tus aplicaciones.';
}

// Path: backup.external
class _TranslationsBackupExternalEs extends TranslationsBackupExternalDe {
  _TranslationsBackupExternalEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get never => 'Nunca guardada externamente';
  @override
  String get today => 'Última copia externa: hoy';
  @override
  String days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'Última copia externa: hace 1 día',
        other: 'Última copia externa: hace ${Count} días',
      );
}

// Path: backup.actions
class _TranslationsBackupActionsEs extends TranslationsBackupActionsDe {
  _TranslationsBackupActionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get share_latest => 'Compartir última copia';
  @override
  String get create_now => 'Crear copia ahora';
  @override
  String get create_and_save => 'Crear y guardar copia';
  @override
  String get restore => 'Restaurar copia de seguridad';
  @override
  String get manage => 'Gestionar todas las copias…';
  @override
  String get kNew => 'Nueva';
}

// Path: backup.restore_sheet
class _TranslationsBackupRestoreSheetEs
    extends TranslationsBackupRestoreSheetDe {
  _TranslationsBackupRestoreSheetEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Seleccionar copia de seguridad';
  @override
  String get available => 'Copias disponibles';
  @override
  String get kind_cloud => 'NUBE';
  @override
  String get kind_local => 'DISPOSITIVO';
  @override
  String get pick_file_title => 'Elegir archivo del dispositivo';
  @override
  String get pick_file_sub => 'Seleccionar manualmente una copia .zip';
  @override
  String get empty => 'No se han encontrado copias';
  @override
  String get choose_folder_first => 'Elige primero una carpeta en la nube';
  @override
  String get confirm_title => '¿Restaurar la copia de seguridad?';
  @override
  String warning({required Object Name}) =>
      'Tus datos actuales en este dispositivo se sustituirán por este estado. Los cambios posteriores a «${Name}» se perderán.';
  @override
  String get confirm_button => 'Sí, sustituir y restaurar';
  @override
  String get restoring => 'Restaurando …';
  @override
  String get back => 'Atrás';
}

// Path: backup.menu
class _TranslationsBackupMenuEs extends TranslationsBackupMenuDe {
  _TranslationsBackupMenuEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get share => 'Compartir';
  @override
  String get restore => 'Restaurar';
  @override
  String get delete => 'Eliminar';
}

// Path: backup.delete_dialog
class _TranslationsBackupDeleteDialogEs
    extends TranslationsBackupDeleteDialogDe {
  _TranslationsBackupDeleteDialogEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => '¿Eliminar la copia de seguridad?';
  @override
  String get confirm => 'Eliminar';
}

// Path: backup.restore_dialog
class _TranslationsBackupRestoreDialogEs
    extends TranslationsBackupRestoreDialogDe {
  _TranslationsBackupRestoreDialogEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Restaurar copia de seguridad';
  @override
  String get content_picked =>
      'Los datos locales actuales se sobrescribirán con la copia seleccionada. ¿Continuar?';
  @override
  String content_named({required Object Name}) =>
      'Los datos locales actuales se sobrescribirán con la copia\n"${Name}".\n\n¿Continuar?';
  @override
  String get confirm => 'Restaurar';
}

// Path: backup.reminder
class _TranslationsBackupReminderEs extends TranslationsBackupReminderDe {
  _TranslationsBackupReminderEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Poner a salvo la copia';
  @override
  String get never =>
      'Todavía no has guardado ninguna copia de seguridad externa.';
  @override
  String age({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'Tu última copia externa es de hace 1 día.',
        other: 'Tu última copia externa es de hace ${Count} días.',
      );
  @override
  String get body =>
      'Guárdala ahora en un lugar seguro (iCloud, Drive, correo) para que tus datos no se pierdan si extravías el dispositivo.';
  @override
  String get snooze => 'Recordar más tarde';
  @override
  String get already_saved => 'Ya guardada';
  @override
  String get share_now => 'Compartir ahora';
  @override
  String get cloud_hint =>
      'También puedes activar la copia de seguridad automática en la nube: así cada copia se sube a tu nube sin que tengas que hacer nada.';
  @override
  String get setup_cloud => 'Configurar la nube';
}

// Path: backup.events
class _TranslationsBackupEventsEs extends TranslationsBackupEventsDe {
  _TranslationsBackupEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Copia de seguridad creada';
  @override
  String create_failed({required Object Error}) =>
      'La copia ha fallado: ${Error}';
  @override
  String share_failed({required Object Error}) =>
      'No se ha podido compartir: ${Error}';
  @override
  String delete_failed({required Object Error}) =>
      'No se ha podido eliminar: ${Error}';
  @override
  String restore_failed({required Object Error}) =>
      'No se ha podido restaurar: ${Error}';
  @override
  String get created_without_photos =>
      'Copia creada, pero sin fotos: juntas superan los 100 MB. Descárgalas con «Descargar fotos».';
  @override
  String photos_downloaded({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: 'Fotos descargadas en 1 archivo',
        other: 'Fotos descargadas en ${N} archivos',
      );
  @override
  String get no_photos => 'Todavía no hay fotos.';
  @override
  String photos_imported({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: '1 foto restaurada',
        other: '${N} fotos restauradas',
      );
}

// Path: backup.cloud
class _TranslationsBackupCloudEs extends TranslationsBackupCloudDe {
  _TranslationsBackupCloudEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section_title => 'Copia en la nube';
  @override
  String get enable => 'Guardar automáticamente en la nube';
  @override
  String get choose_location => 'Elegir carpeta en la nube…';
  @override
  String get location_none => 'No se ha elegido carpeta en la nube';
  @override
  String location_set({required Object Name}) => 'Destino: ${Name}';
  @override
  String get sync_now => 'Sincronizar ahora';
  @override
  String get auto_title => 'Copia automática en la nube';
  @override
  String get auto_on => 'Activa · guarda tus datos automáticamente';
  @override
  String get auto_off => 'Desactivada';
  @override
  String get folder_label => 'Carpeta en la nube';
  @override
  String get change => 'Cambiar';
  @override
  late final _TranslationsBackupCloudChooseFolderDialogEs choose_folder_dialog =
      _TranslationsBackupCloudChooseFolderDialogEs._(_root);
  @override
  late final _TranslationsBackupCloudSyncAfterChangeDialogEs
      sync_after_change_dialog =
      _TranslationsBackupCloudSyncAfterChangeDialogEs._(_root);
  @override
  String get last_sync_label => 'Última sincronización';
  @override
  String get syncing => 'Sincronizando …';
  @override
  String get syncing_hint => 'Tus fotos y datos se están subiendo a la nube.';
  @override
  String get settings => 'Ajustes de sincronización';
  @override
  late final _TranslationsBackupCloudIntervalEs interval =
      _TranslationsBackupCloudIntervalEs._(_root);
  @override
  late final _TranslationsBackupCloudStatusEs status =
      _TranslationsBackupCloudStatusEs._(_root);
  @override
  late final _TranslationsBackupCloudEventsEs events =
      _TranslationsBackupCloudEventsEs._(_root);
}

// Path: backup.browser
class _TranslationsBackupBrowserEs extends TranslationsBackupBrowserDe {
  _TranslationsBackupBrowserEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get download => 'Descargar copia de seguridad';
  @override
  String get download_hint =>
      'Guarda tus datos, fotos incluidas, en tus descargas. Si las fotos superan juntas los 100 MB, las descargas por separado.';
  @override
  String get photos_download => 'Descargar fotos';
  @override
  String get photos_download_hint =>
      'Todas las fotos como archivos de imagen, con el número de anilla como nombre. Por encima de 100 MB se reparten en varios archivos zip.';
  @override
  String get photos_import => 'Restaurar fotos';
  @override
  String get photos_import_hint =>
      'Elige uno o varios archivos de fotos. Cada foto encuentra su ave por sí sola.';
}

// Path: colors.stats
class _TranslationsColorsStatsEs extends TranslationsColorsStatsDe {
  _TranslationsColorsStatsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Pájaros';
  @override
  String get male_roosters => 'Machos';
  @override
  String get female_hens => 'Hembras';
}

// Path: cages.section
class _TranslationsCagesSectionEs extends TranslationsCagesSectionDe {
  _TranslationsCagesSectionEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get basics => 'Datos básicos';
  @override
  String get capacity => 'Capacidad y ocupación';
}

// Path: cages.field
class _TranslationsCagesFieldEs extends TranslationsCagesFieldDe {
  _TranslationsCagesFieldEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get type => 'Tipo';
  @override
  String get location => 'Ubicación';
  @override
  String get max_capacity => 'Plazas máximas';
}

// Path: cages.units
class _TranslationsCagesUnitsEs extends TranslationsCagesUnitsDe {
  _TranslationsCagesUnitsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'pájaros';
}

// Path: cages.filters
class _TranslationsCagesFiltersEs extends TranslationsCagesFiltersDe {
  _TranslationsCagesFiltersEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Vacía';
  @override
  String get breeding => 'Cría en curso';
  @override
  String show_results({required Object Count}) => 'Mostrar ${Count} jaulas';
  @override
  String filtered_of({required Object Total}) => 'de ${Total} jaulas';
  @override
  String get occupied => 'Ocupada';
}

// Path: cages.types
class _TranslationsCagesTypesEs extends TranslationsCagesTypesDe {
  _TranslationsCagesTypesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get aviary => 'Pajarera';
  @override
  String get breeding_box => 'Jaula de cría';
  @override
  String get quarantine => 'Cuarentena';
}

// Path: species.section
class _TranslationsSpeciesSectionEs extends TranslationsSpeciesSectionDe {
  _TranslationsSpeciesSectionEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identidad';
  @override
  String get lifecycle => 'Ciclo de vida';
  @override
  String get icon => 'Icono';
  @override
  String get notes => 'Notas';
}

// Path: species.stats
class _TranslationsSpeciesStatsEs extends TranslationsSpeciesStatsDe {
  _TranslationsSpeciesStatsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get stock => 'En plantel';
  @override
  String get male_roosters => 'Machos';
  @override
  String get female_hens => 'Hembras';
}

// Path: contacts.fields
class _TranslationsContactsFieldsEs extends TranslationsContactsFieldsDe {
  _TranslationsContactsFieldsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get first_name => 'Nombre';
  @override
  String get last_name => 'Apellidos';
  @override
  late final _TranslationsContactsFieldsTitleEs title =
      _TranslationsContactsFieldsTitleEs._(_root);
  @override
  late final _TranslationsContactsFieldsAppUserEs app_user =
      _TranslationsContactsFieldsAppUserEs._(_root);
  @override
  String get email => 'Correo electrónico';
  @override
  String get number => 'Número de criador';
  @override
  String get phone => 'Número de teléfono';
  @override
  String get cell_phone_number => 'Número de móvil';
  @override
  String get address => 'Dirección';
  @override
  String get city => 'Ciudad';
  @override
  String get country => 'País';
  @override
  String get postal => 'Código postal';
  @override
  String get website => 'Sitio web';
}

// Path: contacts.sections
class _TranslationsContactsSectionsEs extends TranslationsContactsSectionsDe {
  _TranslationsContactsSectionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get personal => 'Datos personales';
  @override
  String get app_user => 'Usuario de la aplicación';
  @override
  String get breeder => 'Datos del criador';
  @override
  String get contact => 'Datos de contacto';
  @override
  String get address => 'Dirección';
  @override
  String get meta => 'Metadatos';
}

// Path: contacts.action_button
class _TranslationsContactsActionButtonEs
    extends TranslationsContactsActionButtonDe {
  _TranslationsContactsActionButtonEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get open_website_tooltipp => 'Abrir sitio web';
  @override
  String get send_email_tooltipp => 'Escribir correo';
  @override
  String get call_tooltipp => 'Llamar';
}

// Path: contacts.overview
class _TranslationsContactsOverviewEs extends TranslationsContactsOverviewDe {
  _TranslationsContactsOverviewEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get total_label => 'Contactos';
  @override
  String bought_chip({required Object Count}) => '${Count} comprados';
  @override
  String sold_chip({required Object Count}) => '${Count} vendidos';
  @override
  String get all_contacts => 'Todos los contactos';
  @override
  String get search_hint => 'Buscar nombre, ciudad …';
  @override
  String activity_sold({required Object Ring}) => 'Vendido ${Ring}';
  @override
  String activity_bought({required Object Ring}) => 'Comprado ${Ring}';
}

// Path: contacts.card
class _TranslationsContactsCardEs extends TranslationsContactsCardDe {
  _TranslationsContactsCardEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get call => 'Llamar';
  @override
  String get email => 'Correo';
  @override
  String get details => 'Detalles';
}

// Path: contacts.detail
class _TranslationsContactsDetailEs extends TranslationsContactsDetailDe {
  _TranslationsContactsDetailEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contacto';
  @override
  String get bought => 'Comprado';
  @override
  String get sold => 'Vendido';
  @override
  String get balance => 'Saldo';
  @override
  String get contact_data => 'Datos de contacto';
  @override
  String get no_contact_data => 'No hay datos de contacto guardados';
  @override
  String get linked_birds => 'Pájaros vinculados';
  @override
  String get role_sold => 'VENDIDO';
  @override
  String get role_bought => 'COMPRADO';
  @override
  String get location => 'Ubicación';
  @override
  String get edit => 'Editar';
}

// Path: contacts.account
class _TranslationsContactsAccountEs extends TranslationsContactsAccountDe {
  _TranslationsContactsAccountEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cuenta de la app';
  @override
  String get linked => 'Vinculado a una cuenta de la app';
  @override
  String get linked_hint =>
      'Las transferencias a este contacto llegan directamente a su app.';
  @override
  String get not_linked => 'No vinculado';
  @override
  String get not_linked_hint =>
      'Vincúlalo con el código de contacto del criador para entregarle aves directamente en su app.';
  @override
  String get link => 'Vincular';
  @override
  String get unlink => 'Desvincular';
  @override
  String get link_title => 'Vincular a una cuenta de la app';
  @override
  String get link_body =>
      'Pide al criador su código de contacto. Lo encuentra en Cuenta → Mi código de contacto.';
  @override
  String get code_label => 'Código de contacto';
  @override
  String get linked_done => 'Contacto vinculado';
  @override
  String get unlinked_done => 'Vínculo eliminado';
  @override
  String get unlink_title => '¿Eliminar el vínculo?';
  @override
  String get unlink_body =>
      'Las transferencias a este contacto volverán a hacerse con código o código QR.';
  @override
  String get my_code => 'Mi código de contacto';
  @override
  String get my_code_hint =>
      'Da este código a los criadores de los que recibes aves. Verán tu nombre y tu número de criador y podrán entregarte aves directamente en la app.';
  @override
  String get copy => 'Copiar código';
  @override
  String get copied => 'Código copiado';
}

// Path: contacts.photo
class _TranslationsContactsPhotoEs extends TranslationsContactsPhotoDe {
  _TranslationsContactsPhotoEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get add => 'Añadir foto';
  @override
  String get change => 'Cambiar foto';
  @override
  String get remove => 'Quitar foto';
  @override
  String get view => 'Ver foto a tamaño completo';
  @override
  String get failed => 'No se pudo añadir la foto';
}

// Path: breeding_pairs.status
class _TranslationsBreedingPairsStatusEs
    extends TranslationsBreedingPairsStatusDe {
  _TranslationsBreedingPairsStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Estado';
  @override
  String get active => 'Activa';
  @override
  String get paused => 'En pausa';
  @override
  String get finished => 'Finalizada';
}

// Path: breeding_pairs.year_filter
class _TranslationsBreedingPairsYearFilterEs
    extends TranslationsBreedingPairsYearFilterDe {
  _TranslationsBreedingPairsYearFilterEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'AÑO';
  @override
  String get all => 'Todos';
}

// Path: breeding_pairs.filter
class _TranslationsBreedingPairsFilterEs
    extends TranslationsBreedingPairsFilterDe {
  _TranslationsBreedingPairsFilterEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => 'Mostrar ${Count} parejas';
  @override
  String filtered_of({required Object Total}) => 'de ${Total} parejas';
}

// Path: breeding_pairs.brood_status
class _TranslationsBreedingPairsBroodStatusEs
    extends TranslationsBreedingPairsBroodStatusDe {
  _TranslationsBreedingPairsBroodStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get active => 'activa';
  @override
  String get inactive => 'en pausa';
  @override
  String get completed => 'finalizada';
}

// Path: breeding_pairs.sort_by
class _TranslationsBreedingPairsSortByEs
    extends TranslationsBreedingPairsSortByDe {
  _TranslationsBreedingPairsSortByEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get cage => 'Pajarera';
  @override
  String get updated => 'Última modificación';
  @override
  String get created => 'Creada';
}

// Path: breeding_pairs.stats
class _TranslationsBreedingPairsStatsEs
    extends TranslationsBreedingPairsStatsDe {
  _TranslationsBreedingPairsStatsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBreedingPairsStatsAbbrEs abbr =
      _TranslationsBreedingPairsStatsAbbrEs._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLabelEs label =
      _TranslationsBreedingPairsStatsLabelEs._(_root);
  @override
  late final _TranslationsBreedingPairsStatsLegendEs legend =
      _TranslationsBreedingPairsStatsLegendEs._(_root);
}

// Path: resources.section
class _TranslationsResourcesSectionEs extends TranslationsResourcesSectionDe {
  _TranslationsResourcesSectionEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get identity => 'Identidad';
  @override
  String get basics => 'Datos básicos';
  @override
  String get lifecycle => 'Ciclo de vida';
  @override
  String get icon => 'Icono';
  @override
  String get notes => 'Notas';
  @override
  String get color => 'Color';
}

// Path: resources.actions
class _TranslationsResourcesActionsEs extends TranslationsResourcesActionsDe {
  _TranslationsResourcesActionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get edit => 'Editar';
}

// Path: resources.color_picker
class _TranslationsResourcesColorPickerEs
    extends TranslationsResourcesColorPickerDe {
  _TranslationsResourcesColorPickerEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Elegir color';
}

// Path: resources.field
class _TranslationsResourcesFieldEs extends TranslationsResourcesFieldDe {
  _TranslationsResourcesFieldEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nombre';
  @override
  String get required => 'Campo obligatorio';
}

// Path: resources.delete
class _TranslationsResourcesDeleteEs extends TranslationsResourcesDeleteDe {
  _TranslationsResourcesDeleteEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String with_usage({required Object Usage}) =>
      'Se desharán ${Usage} vínculos. ¿Continuar de todos modos?';
}

// Path: resources.sort
class _TranslationsResourcesSortEs extends TranslationsResourcesSortDe {
  _TranslationsResourcesSortEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Ordenar';
  @override
  late final _TranslationsResourcesSortByEs by =
      _TranslationsResourcesSortByEs._(_root);
  @override
  String get asc => 'Ascendente';
  @override
  String get desc => 'Descendente';
}

// Path: birds.overview
class _TranslationsBirdsOverviewEs extends TranslationsBirdsOverviewDe {
  _TranslationsBirdsOverviewEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String subtitle({required Object Birds, required Object Cages}) =>
      '${Birds} pájaros · ${Cages} jaulas';
  @override
  String for_sale({required Object Count}) => '${Count} en venta';
  @override
  String get group_by_cage => 'Agrupar: jaula';
  @override
  String get no_cage => 'Sin jaula';
  @override
  String get birds_label => 'Pájaros';
  @override
  String get sale_badge => 'En venta';
  @override
  String get empty => 'No se han encontrado pájaros';
  @override
  String get view_grouped => 'Agrupar por pajarera';
  @override
  String get view_list => 'Mostrar como lista';
  @override
  String get view_table => 'Mostrar como tabla';
  @override
  String get empty_none_title => 'Aún no hay aves';
  @override
  String get empty_none_message =>
      'Añade tu primera ave. Fotos, padres y venta se pueden completar en cualquier momento.';
  @override
  String get empty_filtered_message =>
      'Ningún ave coincide con el filtro o la búsqueda.';
  @override
  String get reset_filter => 'Restablecer filtro';
  @override
  String filtered_of({required Object Total}) => 'de ${Total} pájaros';
}

// Path: birds.table
class _TranslationsBirdsTableEs extends TranslationsBirdsTableDe {
  _TranslationsBirdsTableEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get status => 'Estado';
  @override
  String get select_all => 'Seleccionar todo';
  @override
  String select_bird({required Object Ring}) => 'Seleccionar ${Ring}';
}

// Path: birds.filter
class _TranslationsBirdsFilterEs extends TranslationsBirdsFilterDe {
  _TranslationsBirdsFilterEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String show_results({required Object Count}) => 'Mostrar ${Count} pájaros';
  @override
  String get sort_title => 'Ordenar';
  @override
  String get more_title => 'Más';
  @override
  String get show_deceased => 'Mostrar fallecidos';
  @override
  String get endangered_only => 'Solo especies amenazadas';
  @override
  String get reportable_only => 'Solo especies declarables';
  @override
  String get show_external => 'Mostrar antepasados externos';
  @override
  String get my_birds => 'Mis pájaros';
}

// Path: birds.age
class _TranslationsBirdsAgeEs extends TranslationsBirdsAgeDe {
  _TranslationsBirdsAgeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} día',
        other: '${Count} días',
      );
  @override
  String months({required Object Count}) => '${Count} m';
  @override
  String years({required Object Count}) => '${Count} a';
  @override
  String years_months({required Object Years, required Object Months}) =>
      '${Years} a ${Months} m';
}

// Path: birds.selection
class _TranslationsBirdsSelectionEs extends TranslationsBirdsSelectionDe {
  _TranslationsBirdsSelectionEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String count({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: '1 seleccionado',
        other: '${N} seleccionados',
      );
  @override
  String get move_to_cage => 'A jaula';
  @override
  String get pick_cage => 'Elegir jaula';
  @override
  String get export => 'Exportar';
  @override
  String get delete => 'Eliminar';
  @override
  String get clear => 'Quitar selección';
  @override
  String delete_title({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: '¿Eliminar 1 ave?',
        other: '¿Eliminar ${N} aves?',
      );
  @override
  String get delete_body =>
      'Las aves pasan a la papelera con sus fotos y registros de salud, y se pueden restaurar allí durante 30 días.';
  @override
  String moved({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: '1 ave trasladada',
        other: '${N} aves trasladadas',
      );
  @override
  String deleted({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one: '1 ave eliminada',
        other: '${N} aves eliminadas',
      );
  @override
  String get compare => 'Comparar';
}

// Path: birds.compare
class _TranslationsBirdsCompareEs extends TranslationsBirdsCompareDe {
  _TranslationsBirdsCompareEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object N}) => 'Comparación (${N})';
}

// Path: pedigree.stats
class _TranslationsPedigreeStatsEs extends TranslationsPedigreeStatsDe {
  _TranslationsPedigreeStatsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get generations => 'Generaciones';
  @override
  String get ancestors => 'Ascendientes';
  @override
  String get descendants => 'Descendientes';
  @override
  String get inbreeding => 'Consanguinidad';
  @override
  String get no_inbreeding => 'Sin consanguinidad';
}

// Path: bird.tabs
class _TranslationsBirdTabsEs extends TranslationsBirdTabsDe {
  _TranslationsBirdTabsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get general => 'General';
  @override
  String get state_and_life => 'Estado';
  @override
  String get breeding => 'Cría';
  @override
  String get purchase_and_sale => 'Finanzas';
}

// Path: bird.summary
class _TranslationsBirdSummaryEs extends TranslationsBirdSummaryDe {
  _TranslationsBirdSummaryEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get sex => 'Sexo';
  @override
  String get age => 'Edad';
  @override
  String get cage => 'Jaula';
  @override
  String get offspring => 'Descendientes';
  @override
  String get unknown => '—';
}

// Path: bird.sections
class _TranslationsBirdSectionsEs extends TranslationsBirdSectionsDe {
  _TranslationsBirdSectionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsBirdSectionsIdentificationEs identification =
      _TranslationsBirdSectionsIdentificationEs._(_root);
  @override
  late final _TranslationsBirdSectionsKeepingEs keeping =
      _TranslationsBirdSectionsKeepingEs._(_root);
  @override
  late final _TranslationsBirdSectionsStatusEs status =
      _TranslationsBirdSectionsStatusEs._(_root);
  @override
  late final _TranslationsBirdSectionsSaleEs sale =
      _TranslationsBirdSectionsSaleEs._(_root);
  @override
  late final _TranslationsBirdSectionsPurchaseEs purchase =
      _TranslationsBirdSectionsPurchaseEs._(_root);
  @override
  late final _TranslationsBirdSectionsHealthEs health =
      _TranslationsBirdSectionsHealthEs._(_root);
  @override
  late final _TranslationsBirdSectionsLifeEs life =
      _TranslationsBirdSectionsLifeEs._(_root);
  @override
  late final _TranslationsBirdSectionsNotesEs notes =
      _TranslationsBirdSectionsNotesEs._(_root);
  @override
  late final _TranslationsBirdSectionsPhotosEs photos =
      _TranslationsBirdSectionsPhotosEs._(_root);
  @override
  late final _TranslationsBirdSectionsParentEs parent =
      _TranslationsBirdSectionsParentEs._(_root);
  @override
  late final _TranslationsBirdSectionsBreederEs breeder =
      _TranslationsBirdSectionsBreederEs._(_root);
  @override
  late final _TranslationsBirdSectionsChildrenEs children =
      _TranslationsBirdSectionsChildrenEs._(_root);
}

// Path: bird.profile
class _TranslationsBirdProfileEs extends TranslationsBirdProfileDe {
  _TranslationsBirdProfileEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Crías';
  @override
  String in_brood({required Object Day}) => 'En cría · día ${Day}';
  @override
  String get deceased => 'Fallecido';
  @override
  String get edit => 'Editar';
  @override
  late final _TranslationsBirdProfileActionsEs actions =
      _TranslationsBirdProfileActionsEs._(_root);
  @override
  late final _TranslationsBirdProfileCardsEs cards =
      _TranslationsBirdProfileCardsEs._(_root);
  @override
  late final _TranslationsBirdProfileRowsEs rows =
      _TranslationsBirdProfileRowsEs._(_root);
  @override
  String get no_notes => 'Aún no hay notas.';
  @override
  String get no_offspring => 'Aún no hay descendencia.';
  @override
  String offspring_show_all({required Object Count}) => 'Mostrar los ${Count}';
  @override
  String get offspring_show_less => 'Mostrar menos';
  @override
  String get no_bookings => 'No hay movimientos de esta ave.';
  @override
  String get timeline_empty => 'Aún no hay datos para el historial.';
  @override
  late final _TranslationsBirdProfileEventsEs events =
      _TranslationsBirdProfileEventsEs._(_root);
  @override
  String get external => 'Antepasado de un pasaporte';
  @override
  String external_from({required Object Breeder}) =>
      'Antepasado de un pasaporte · criador ${Breeder}';
}

// Path: bird.create
class _TranslationsBirdCreateEs extends TranslationsBirdCreateDe {
  _TranslationsBirdCreateEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get origin_question => '¿De dónde viene el ave?';
  @override
  late final _TranslationsBirdCreateOriginEs origin =
      _TranslationsBirdCreateOriginEs._(_root);
  @override
  String get egg_question => '¿De qué huevo?';
  @override
  String eggs_open({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} sin ave',
        other: '${Count} sin ave',
      );
  @override
  String get egg_search => 'Anilla de los padres o jaula';
  @override
  String get egg_taken =>
      'Padres, especie, fecha de eclosión y criador se toman de la cría.';
  @override
  String get pick_parents => '¿No está? Elige los padres tú mismo';
  @override
  String get pick_egg => 'Elegir de un huevo';
  @override
  String get no_eggs =>
      'No hay huevos eclosionados sin ave. Elige los padres tú mismo.';
  @override
  String get no_match => 'Ninguna cría coincide con la búsqueda.';
  @override
  String hatched_on({required Object Date}) => 'eclosionado ${Date}';
  @override
  String fledged_on({required Object Date}) => 'salió del nido ${Date}';
  @override
  String get details => 'Datos del ave';
}

// Path: bird.owner
class _TranslationsBirdOwnerEs extends TranslationsBirdOwnerDe {
  _TranslationsBirdOwnerEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get belongs_to_other => 'Pertenece a otra persona';
  @override
  String get hidden_hint =>
      'Este pájaro pertenece a otra persona. La lista de pájaros lo oculta hasta que cambies allí el filtro «Propietario».';
}

// Path: pair_detail.kpi
class _TranslationsPairDetailKpiEs extends TranslationsPairDetailKpiDe {
  _TranslationsPairDetailKpiEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get broods => 'Nidadas';
  @override
  String get eggs => 'Huevos';
  @override
  String get hatched => 'Eclosionados';
  @override
  String get fledged => 'Volant.';
}

// Path: brood.kpi
class _TranslationsBroodKpiEs extends TranslationsBroodKpiDe {
  _TranslationsBroodKpiEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get eggs => 'Huevos';
  @override
  String get hatched => 'Eclosionados';
  @override
  String get fledged => 'Volantones';
}

// Path: egg.status
class _TranslationsEggStatusEs extends TranslationsEggStatusDe {
  _TranslationsEggStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Puesto';
  @override
  String get fertilized => 'Fecundado';
  @override
  String get unfertilized => 'No fecundado';
  @override
  String get hatched => 'Eclosionado';
  @override
  String get dead => 'Muerto';
  @override
  String get fledged => 'Volantón';
  @override
  String get in_stock => 'En plantel';
  @override
  String get unknown => 'Desconocido';
}

// Path: egg.action
class _TranslationsEggActionEs extends TranslationsEggActionDe {
  _TranslationsEggActionEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get set_ringnumber => 'Introducir nuevo número de anilla';
}

// Path: egg.lifecycle
class _TranslationsEggLifecycleEs extends TranslationsEggLifecycleDe {
  _TranslationsEggLifecycleEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Number}) => 'Huevo ${Number}';
  @override
  String get section_cycle => 'Ciclo de vida';
  @override
  String get section_details => 'Detalles';
  @override
  String get set_date => 'Establecer fecha';
  @override
  String get confirm_delete => '¿Eliminar el huevo?';
}

// Path: common.sale_status
class _TranslationsCommonSaleStatusEs extends TranslationsCommonSaleStatusDe {
  _TranslationsCommonSaleStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Estado de compra/venta';
  @override
  String get not_for_sale => 'No está en venta';
  @override
  String get listed => 'Ofrecido en venta';
  @override
  String get reserved => 'Reservado';
  @override
  String get sold => 'Vendido';
  @override
  String get not_for_sale_info =>
      'Este pájaro no está a la venta en este momento.';
  @override
  String get listed_info => 'Este pájaro está a la venta.';
  @override
  String get reserved_info => 'Este pájaro está reservado.';
  @override
  String get sold_info => 'Este pájaro se ha vendido.';
}

// Path: common.sex
class _TranslationsCommonSexEs extends TranslationsCommonSexDe {
  _TranslationsCommonSexEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sexo';
  @override
  String get male => 'Macho';
  @override
  String get female => 'Hembra';
  @override
  String get unknown => 'Desconocido';
}

// Path: common.sell
class _TranslationsCommonSellEs extends TranslationsCommonSellDe {
  _TranslationsCommonSellEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Año de venta';
  @override
  String get bird => 'Vender pájaro';
  @override
  late final _TranslationsCommonSellPriceEs price =
      _TranslationsCommonSellPriceEs._(_root);
}

// Path: common.bought
class _TranslationsCommonBoughtEs extends TranslationsCommonBoughtDe {
  _TranslationsCommonBoughtEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Año de compra';
  @override
  String get from => 'Comprado a';
  @override
  String get at => 'Comprado el';
  @override
  String get price => 'Precio de compra';
}

// Path: common.sorting
class _TranslationsCommonSortingEs extends TranslationsCommonSortingDe {
  _TranslationsCommonSortingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Orden';
  @override
  String get updated => 'Última actualización';
  @override
  String get age => 'Edad';
  @override
  String get ringnumber => 'Número de anilla';
}

// Path: common.sold
class _TranslationsCommonSoldEs extends TranslationsCommonSoldDe {
  _TranslationsCommonSoldEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get to => 'Vendido a';
  @override
  String get at => 'Vendido el';
}

// Path: common.unit
class _TranslationsCommonUnitEs extends TranslationsCommonUnitDe {
  _TranslationsCommonUnitEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get m => 'm';
  @override
  String get cm => 'cm';
}

// Path: common.hint
class _TranslationsCommonHintEs extends TranslationsCommonHintDe {
  _TranslationsCommonHintEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get select => 'Seleccionar';
  @override
  String get text => 'Introducir';
}

// Path: common.search_in
class _TranslationsCommonSearchInEs extends TranslationsCommonSearchInDe {
  _TranslationsCommonSearchInEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Buscar aves';
  @override
  String get pairs => 'Buscar parejas';
  @override
  String get contacts => 'Buscar contactos';
  @override
  String get bookings => 'Buscar movimientos';
  @override
  String get cages => 'Buscar jaulas';
  @override
  String get species => 'Buscar especies';
  @override
  String get colors => 'Buscar colores';
  @override
  String get categories => 'Buscar categorías';
}

// Path: common.picker
class _TranslationsCommonPickerEs extends TranslationsCommonPickerDe {
  _TranslationsCommonPickerEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get empty => 'Aún no hay entradas';
  @override
  String get no_match => 'No se ha encontrado nada';
  @override
  String create({required Object Name}) => 'Crear «${Name}»';
  @override
  String get name => 'Nombre';
  @override
  String get save => 'Crear';
}

// Path: common.filter
class _TranslationsCommonFilterEs extends TranslationsCommonFilterDe {
  _TranslationsCommonFilterEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Filtros';
  @override
  String active({required Object Count}) => 'Filtros, activos: ${Count}';
  @override
  String remove({required Object Name}) => 'Quitar el filtro «${Name}»';
  @override
  String get all => 'Todos';
  @override
  String get none => 'Ninguno';
  @override
  String get no_options => 'No se encontró ninguna entrada.';
  @override
  String column({required Object Name, required Object Value}) =>
      'Filtrar por ${Name}: ${Value}';
}

// Path: common.legal
class _TranslationsCommonLegalEs extends TranslationsCommonLegalDe {
  _TranslationsCommonLegalEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get imprint => 'Aviso legal';
  @override
  String get privacy => 'Privacidad';
}

// Path: auth.validators
class _TranslationsAuthValidatorsEs extends TranslationsAuthValidatorsDe {
  _TranslationsAuthValidatorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get email => 'Introduce una dirección de correo válida';
  @override
  String get email_format => 'Introduce una dirección de correo válida';
  @override
  String get password => 'Introduce una contraseña';
  @override
  String get password_length =>
      'La contraseña debe tener al menos 6 caracteres';
  @override
  String get first_name => 'Introduce tu nombre';
  @override
  String get first_name_length => 'El nombre debe tener al menos 3 caracteres';
  @override
  String get last_name => 'Introduce tus apellidos';
}

// Path: csv_import.birds
class _TranslationsCsvImportBirdsEs extends TranslationsCsvImportBirdsDe {
  _TranslationsCsvImportBirdsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pájaros';
  @override
  String get description => 'Importa pájaros con especie,\ncolor y pajarera';
  @override
  String get import_title => 'Importar pájaros desde CSV';
  @override
  String get import_description =>
      'Elige un archivo CSV con los datos de tus pájaros.\nLas especies, colores y pajareras se crean automáticamente si todavía no existen. Como separador en el archivo CSV se espera el punto y coma (;). El formato de fecha debe ser yyyy-MM-dd, dd.MM.yyyy o dd/MM/yyyy.';
  @override
  String import_button({required Object Count}) => 'Importar ${Count} pájaros';
  @override
  String get item_name => 'pájaros';
}

// Path: csv_import.contacts
class _TranslationsCsvImportContactsEs extends TranslationsCsvImportContactsDe {
  _TranslationsCsvImportContactsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contactos';
  @override
  String get description =>
      'Importa datos de contacto\ncomo criadores o compradores';
  @override
  String get import_title => 'Importar contactos desde CSV';
  @override
  String get import_description =>
      'Elige un archivo CSV con tus datos de contacto. Como separador en el archivo CSV se espera el punto y coma (;).';
  @override
  String import_button({required Object Count}) =>
      'Importar ${Count} contactos';
  @override
  String get item_name => 'contactos';
}

// Path: csv_import.columns
class _TranslationsCsvImportColumnsEs extends TranslationsCsvImportColumnsDe {
  _TranslationsCsvImportColumnsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Columnas admitidas:';
  @override
  String get date_formats =>
      'Formatos de fecha: yyyy-MM-dd, dd.MM.yyyy, dd/MM/yyyy';
  @override
  String get bird_columns =>
      '• ringnumber / ring / ringnummer - Número de anilla (obligatorio)\n• species / art / vogelart - Especie\n• color / farbe / colour - Color\n• cage / voliere / käfig - Pajarera\n• sex / geschlecht - Sexo (male/female/männlich/weiblich)\n• born_at / geboren / geburtsdatum - Fecha de nacimiento\n• father / vater - Número de anilla del padre\n• mother / mutter - Número de anilla de la madre\n• notes / notizen / bemerkungen - Notas';
  @override
  String get contact_columns =>
      '• firstname / vorname - Nombre\n• name / nachname / lastname - Apellidos (se requiere al menos nombre o apellidos)\n• number / nummer / kundennummer - Número de contacto\n• phone / telefon / mobil - Número de teléfono\n• email / e-mail / mail - Dirección de correo\n• address / adresse / strasse - Calle\n• city / stadt / ort - Ciudad\n• postalcode / plz / zip - Código postal\n• country / land - País\n• website / homepage / url - Sitio web';
}

// Path: csv_import.preview
class _TranslationsCsvImportPreviewEs extends TranslationsCsvImportPreviewDe {
  _TranslationsCsvImportPreviewEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String valid({required Object Count}) => '${Count} válidos';
  @override
  String invalid({required Object Count}) => '${Count} no válidos';
}

// Path: csv_import.table
class _TranslationsCsvImportTableEs extends TranslationsCsvImportTableDe {
  _TranslationsCsvImportTableEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get row => '#';
  @override
  String get ring_number => 'Número de anilla';
  @override
  String get species => 'Especie';
  @override
  String get color => 'Color';
  @override
  String get cage => 'Pajarera';
  @override
  String get sex => 'Sexo';
  @override
  String get birth_date => 'Nacimiento';
  @override
  String get death_date => 'Fallecido';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get breeder => 'Criador';
  @override
  String get owner => 'Propietario';
  @override
  String get status => 'Estado';
  @override
  String get number => 'Número';
  @override
  String get first_name => 'Nombre';
  @override
  String get last_name => 'Apellidos';
  @override
  String get phone => 'Teléfono';
  @override
  String get cell_phone => 'Móvil';
  @override
  String get email => 'Correo';
  @override
  String get city => 'Ciudad';
}

// Path: csv_import.status
class _TranslationsCsvImportStatusEs extends TranslationsCsvImportStatusDe {
  _TranslationsCsvImportStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get error => 'Error';
  @override
  String get missing_ring_number => 'Falta el número de anilla';
  @override
  String get missing_name => 'Falta el nombre';
  @override
  String get no_ring_number => 'Sin número de anilla';
}

// Path: csv_import.summary
class _TranslationsCsvImportSummaryEs extends TranslationsCsvImportSummaryDe {
  _TranslationsCsvImportSummaryEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get successful => 'Importados correctamente';
  @override
  String get failed => 'Fallidos';
  @override
  String get skipped_duplicates => 'Omitidos (duplicados)';
  @override
  String get skipped_invalid => 'Omitidos (no válidos)';
  @override
  String get species_created => 'Nuevas especies creadas';
  @override
  String get colors_created => 'Nuevos colores creados';
  @override
  String get cages_created => 'Nuevas pajareras creadas';
  @override
  String get failed_imports => 'Importaciones fallidas';
  @override
  String get skipped_entries => 'Entradas omitidas (duplicados)';
}

// Path: csv_import.errors
class _TranslationsCsvImportErrorsEs extends TranslationsCsvImportErrorsDe {
  _TranslationsCsvImportErrorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get select_csv_file => 'Elige un archivo CSV';
  @override
  String get not_csv_file => 'El archivo seleccionado no es un archivo CSV.';
  @override
  String get could_not_read_file => 'No se ha podido leer el archivo';
  @override
  String get error_reading_file => 'Error al leer el archivo';
  @override
  String get ring_number_exists => 'El número de anilla ya existe';
  @override
  String get could_not_create_bird => 'No se ha podido crear el pájaro';
  @override
  String contact_number_exists({required Object Number}) =>
      'El número de contacto «${Number}» ya existe';
  @override
  String get could_not_create_contact => 'No se ha podido crear el contacto';
}

// Path: menu.sections
class _TranslationsMenuSectionsEs extends TranslationsMenuSectionsDe {
  _TranslationsMenuSectionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get main => 'Secciones principales';
  @override
  String get insights => 'Análisis';
  @override
  String get data => 'Datos maestros';
  @override
  String get settings => 'Ajustes';
}

// Path: menu.birds
class _TranslationsMenuBirdsEs extends TranslationsMenuBirdsDe {
  _TranslationsMenuBirdsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pájaros';
  @override
  String get description => 'Gestiona tus pájaros';
}

// Path: menu.contacts
class _TranslationsMenuContactsEs extends TranslationsMenuContactsDe {
  _TranslationsMenuContactsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Contactos';
  @override
  String get description => 'Gestiona tus contactos';
}

// Path: menu.breedings
class _TranslationsMenuBreedingsEs extends TranslationsMenuBreedingsDe {
  _TranslationsMenuBreedingsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Crías';
  @override
  String get description => 'Parejas activas y pasadas';
  @override
  String get short => 'Cría';
}

// Path: menu.resources
class _TranslationsMenuResourcesEs extends TranslationsMenuResourcesDe {
  _TranslationsMenuResourcesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Recursos';
  @override
  String get description => 'Colores, especies, pajareras';
}

// Path: menu.finances
class _TranslationsMenuFinancesEs extends TranslationsMenuFinancesDe {
  _TranslationsMenuFinancesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Finanzas';
  @override
  String get description => 'Libro de caja';
}

// Path: menu.csv_import
class _TranslationsMenuCsvImportEs extends TranslationsMenuCsvImportDe {
  _TranslationsMenuCsvImportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importación CSV';
  @override
  String get description => 'Importa datos desde CSV';
}

// Path: menu.account
class _TranslationsMenuAccountEs extends TranslationsMenuAccountDe {
  _TranslationsMenuAccountEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Cuenta';
  @override
  String get description => 'Tu cuenta';
}

// Path: menu.species
class _TranslationsMenuSpeciesEs extends TranslationsMenuSpeciesDe {
  _TranslationsMenuSpeciesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Especies';
  @override
  String get description => 'Gestionar especies de pájaros';
}

// Path: menu.cages
class _TranslationsMenuCagesEs extends TranslationsMenuCagesDe {
  _TranslationsMenuCagesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Pajareras';
  @override
  String get description => 'Pajareras y jaulas';
}

// Path: menu.colors
class _TranslationsMenuColorsEs extends TranslationsMenuColorsDe {
  _TranslationsMenuColorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Colores';
  @override
  String get description => 'Variedades de color';
}

// Path: menu.finance_categories
class _TranslationsMenuFinanceCategoriesEs
    extends TranslationsMenuFinanceCategoriesDe {
  _TranslationsMenuFinanceCategoriesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Categorías financieras';
  @override
  String get description => 'Categorías de ingresos y gastos';
}

// Path: menu.home
class _TranslationsMenuHomeEs extends TranslationsMenuHomeDe {
  _TranslationsMenuHomeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Hoy';
  @override
  String get description => 'Resumen de aves y nidadas';
}

// Path: menu.dashboard
class _TranslationsMenuDashboardEs extends TranslationsMenuDashboardDe {
  _TranslationsMenuDashboardEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Análisis';
  @override
  String get description => 'Cría, población y finanzas a lo largo de los años';
}

// Path: menu.more
class _TranslationsMenuMoreEs extends TranslationsMenuMoreDe {
  _TranslationsMenuMoreEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Más';
  @override
  String get description => 'Contactos, datos maestros y ajustes';
}

// Path: menu.detail_pane
class _TranslationsMenuDetailPaneEs extends TranslationsMenuDetailPaneDe {
  _TranslationsMenuDetailPaneEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nada seleccionado';
  @override
  String get message =>
      'Selecciona una entrada a la izquierda para ver sus detalles.';
}

// Path: menu.passport_import
class _TranslationsMenuPassportImportEs
    extends TranslationsMenuPassportImportDe {
  _TranslationsMenuPassportImportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importar pasaporte de ave';
  @override
  String get description => 'Recibir un ave de otro criador';
  @override
  String get short => 'Pasaporte';
}

// Path: menu.trash
class _TranslationsMenuTrashEs extends TranslationsMenuTrashDe {
  _TranslationsMenuTrashEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Papelera';
  @override
  String get description => 'Restaurar lo eliminado durante 30 días';
}

// Path: menu.rail
class _TranslationsMenuRailEs extends TranslationsMenuRailDe {
  _TranslationsMenuRailEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get extend => 'Ampliar navegación';
  @override
  String get collapse => 'Contraer navegación';
}

// Path: dialog.discard_changes
class _TranslationsDialogDiscardChangesEs
    extends TranslationsDialogDiscardChangesDe {
  _TranslationsDialogDiscardChangesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => '¿Descartar los cambios?';
  @override
  String get content => 'Tus cambios se descartarán, ¿estás seguro?';
}

// Path: dialog.delete_entry
class _TranslationsDialogDeleteEntryEs extends TranslationsDialogDeleteEntryDe {
  _TranslationsDialogDeleteEntryEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get content => '¿Seguro que quieres eliminar esta entrada?';
}

// Path: export.events
class _TranslationsExportEventsEs extends TranslationsExportEventsDe {
  _TranslationsExportEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String succeeded({required Object FileName}) => '«${FileName}» creado.';
  @override
  String failed({required Object Error}) =>
      'La exportación ha fallado: ${Error}';
}

// Path: export.format
class _TranslationsExportFormatEs extends TranslationsExportFormatDe {
  _TranslationsExportFormatEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Formato';
  @override
  late final _TranslationsExportFormatCsvEs csv =
      _TranslationsExportFormatCsvEs._(_root);
  @override
  late final _TranslationsExportFormatPdfEs pdf =
      _TranslationsExportFormatPdfEs._(_root);
}

// Path: export.preset
class _TranslationsExportPresetEs extends TranslationsExportPresetDe {
  _TranslationsExportPresetEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Alcance';
}

// Path: export.pdf
class _TranslationsExportPdfEs extends TranslationsExportPdfDe {
  _TranslationsExportPdfEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String page({required Object Page, required Object Total}) =>
      'Página ${Page} de ${Total}';
}

// Path: export.header
class _TranslationsExportHeaderEs extends TranslationsExportHeaderDe {
  _TranslationsExportHeaderEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Membrete PDF';
  @override
  String get subtitle => 'Encabezado para los PDF exportados';
  @override
  String get list_empty =>
      'Todavía no has creado ningún membrete. Sin perfil, la exportación usa el nombre de la lista y los datos de tu perfil.';
  @override
  String get add => 'Crear membrete';
  @override
  String get new_name => 'Nuevo membrete';
  @override
  String get none => 'Sin membrete';
  @override
  String get default_badge => 'Predeterminado';
  @override
  String get set_default => 'Usar como predeterminado';
  @override
  String get delete_title => '¿Eliminar el membrete?';
  @override
  String delete_content({required Object Name}) =>
      '«${Name}» se eliminará definitivamente.';
  @override
  String get deleted => 'Membrete eliminado.';
  @override
  String get saved => 'Membrete guardado.';
  @override
  String get name_label => 'Nombre del perfil';
  @override
  String get name_hint => 'p. ej. asociación o venta';
  @override
  String get section_layout => 'Disposición';
  @override
  String get section_logo => 'Logotipo';
  @override
  String get section_text => 'Textos';
  @override
  String get section_meta => 'Indicaciones';
  @override
  String get section_footer => 'Pie de página';
  @override
  late final _TranslationsExportHeaderLayoutEs layout =
      _TranslationsExportHeaderLayoutEs._(_root);
  @override
  late final _TranslationsExportHeaderLogoSizeEs logo_size =
      _TranslationsExportHeaderLogoSizeEs._(_root);
  @override
  String get logo_pick => 'Elegir logotipo';
  @override
  String get logo_replace => 'Sustituir logotipo';
  @override
  String get logo_remove => 'Quitar logotipo';
  @override
  String get title_label => 'Línea de título';
  @override
  String get subtitle_label => 'Subtítulo';
  @override
  String get footer_label => 'Texto del pie de página';
  @override
  String get address_show => 'Mostrar bloque de dirección';
  @override
  String get address_override_label => 'Bloque de dirección propio';
  @override
  String get address_override_hint =>
      'Déjalo vacío para usar la dirección de tu perfil';
  @override
  String get address_from_profile => 'Tomar del perfil';
  @override
  String get show_date => 'Mostrar fecha';
  @override
  String get show_count => 'Mostrar cantidad';
  @override
  String get show_filter => 'Mostrar filtros activos';
  @override
  String get show_breeder_number => 'Mostrar número de criador';
  @override
  String get show_divider => 'Mostrar línea divisoria';
  @override
  String get show_page_numbers => 'Mostrar números de página';
  @override
  String get placeholders_hint => 'Toca un marcador para insertarlo';
  @override
  String get preview_title => 'Vista previa';
  @override
  String get preview_list => 'Inventario';
  @override
  String get preview_filter => 'Especie: Periquito común';
  @override
  String get preview_browser_hint =>
      'La vista previa se abre como PDF en una pestaña nueva.';
  @override
  String get preview_open => 'Abrir vista previa';
  @override
  String get preview_failed => 'No se pudo crear la vista previa.';
}

// Path: export.summary
class _TranslationsExportSummaryEs extends TranslationsExportSummaryDe {
  _TranslationsExportSummaryEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Pájaros';
  @override
  String get pairs => 'Parejas';
  @override
  String get hatch_rate => 'Tasa de eclosión';
  @override
  String get income => 'Ingresos';
  @override
  String get expense => 'Gastos';
  @override
  String get net => 'Saldo';
}

// Path: export.lists
class _TranslationsExportListsEs extends TranslationsExportListsDe {
  _TranslationsExportListsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Inventario';
  @override
  String get breeding_pairs => 'Parejas de cría';
  @override
  String get finances => 'Libro de caja';
}

// Path: export.file_names
class _TranslationsExportFileNamesEs extends TranslationsExportFileNamesDe {
  _TranslationsExportFileNamesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'inventario';
  @override
  String get breeding_pairs => 'parejas_cria';
  @override
  String get finances => 'libro_caja';
}

// Path: export.presets
class _TranslationsExportPresetsEs extends TranslationsExportPresetsDe {
  _TranslationsExportPresetsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportPresetsBirdsEs birds =
      _TranslationsExportPresetsBirdsEs._(_root);
  @override
  late final _TranslationsExportPresetsBreedingPairsEs breeding_pairs =
      _TranslationsExportPresetsBreedingPairsEs._(_root);
  @override
  late final _TranslationsExportPresetsFinancesEs finances =
      _TranslationsExportPresetsFinancesEs._(_root);
}

// Path: export.columns
class _TranslationsExportColumnsEs extends TranslationsExportColumnsDe {
  _TranslationsExportColumnsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsExportColumnsBirdEs bird =
      _TranslationsExportColumnsBirdEs._(_root);
  @override
  late final _TranslationsExportColumnsBreedingPairEs breeding_pair =
      _TranslationsExportColumnsBreedingPairEs._(_root);
  @override
  late final _TranslationsExportColumnsFinanceEs finance =
      _TranslationsExportColumnsFinanceEs._(_root);
}

// Path: documents.cage_cards
class _TranslationsDocumentsCageCardsEs
    extends TranslationsDocumentsCageCardsDe {
  _TranslationsDocumentsCageCardsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fichas de jaula';
  @override
  String get file_name => 'fichas_de_jaula';
  @override
  String get print => 'Imprimir fichas de jaula';
  @override
  String get print_one => 'Imprimir ficha de jaula';
  @override
  String get pair => 'Pareja de cría';
  @override
  String brood_since({required Object Date}) => 'Nidada desde el ${Date}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} huevo',
        other: '${Count} huevos',
      );
  @override
  String places({required Object Occupied, required Object Capacity}) =>
      '${Occupied} de ${Capacity} plazas';
  @override
  String get birds => 'Aves';
  @override
  String get empty => 'Vacía por ahora';
  @override
  String more({required Object Count}) => '+ ${Count} más';
  @override
  String get notes => 'Notas';
}

// Path: documents.types
class _TranslationsDocumentsTypesEs extends TranslationsDocumentsTypesDe {
  _TranslationsDocumentsTypesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  late final _TranslationsDocumentsTypesProfileEs profile =
      _TranslationsDocumentsTypesProfileEs._(_root);
  @override
  late final _TranslationsDocumentsTypesPedigreeEs pedigree =
      _TranslationsDocumentsTypesPedigreeEs._(_root);
  @override
  late final _TranslationsDocumentsTypesSaleReceiptEs sale_receipt =
      _TranslationsDocumentsTypesSaleReceiptEs._(_root);
}

// Path: documents.profile
class _TranslationsDocumentsProfileEs extends TranslationsDocumentsProfileDe {
  _TranslationsDocumentsProfileEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section_general => 'General';
  @override
  String get section_lifecycle => 'Datos vitales';
  @override
  String get section_origin => 'Origen y cría';
  @override
  String get section_commerce => 'Compra y venta';
  @override
  String get section_notes => 'Notas';
}

// Path: documents.pedigree
class _TranslationsDocumentsPedigreeEs extends TranslationsDocumentsPedigreeDe {
  _TranslationsDocumentsPedigreeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get statement =>
      'Por la presente se confirma que la ascendencia del ave arriba indicada se refleja correctamente según nuestro leal saber y entender.';
  @override
  String get breeder => 'Criador';
  @override
  String get breeder_number => 'Número de criador';
  @override
  String get signature => 'Lugar, fecha y firma del criador';
}

// Path: documents.receipt
class _TranslationsDocumentsReceiptEs extends TranslationsDocumentsReceiptDe {
  _TranslationsDocumentsReceiptEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get seller => 'Parte cedente';
  @override
  String get buyer => 'Parte receptora';
  @override
  String get bird_data => 'Datos del ave';
  @override
  String get price => 'Precio';
  @override
  String get date => 'Fecha de la cesión';
  @override
  String get statement =>
      'El ave descrita arriba se cede a la parte receptora por el precio indicado. El ave se encuentra en buen estado de salud en el momento de la cesión.';
  @override
  String get signature_seller => 'Lugar, fecha y firma de la parte cedente';
  @override
  String get signature_buyer => 'Lugar, fecha y firma de la parte receptora';
}

// Path: home.tasks
class _TranslationsHomeTasksEs extends TranslationsHomeTasksDe {
  _TranslationsHomeTasksEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Para hoy';
}

// Path: home.stats
class _TranslationsHomeStatsEs extends TranslationsHomeStatsDe {
  _TranslationsHomeStatsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get birds => 'Aves en el plantel';
  @override
  String get pairs => 'Parejas activas';
  @override
  String get eggs => 'Huevos en incubación';
  @override
  String get month_net => 'Saldo de este mes';
  @override
  String for_sale({required Object Count}) => '${Count} en venta';
}

// Path: home.actions
class _TranslationsHomeActionsEs extends TranslationsHomeActionsDe {
  _TranslationsHomeActionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get add_bird => 'Añadir ave';
  @override
  String get add_booking => 'Añadir apunte';
}

// Path: home.hatches
class _TranslationsHomeHatchesEs extends TranslationsHomeHatchesDe {
  _TranslationsHomeHatchesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Eclosión prevista';
  @override
  String egg({required Object Number}) => 'Huevo ${Number}';
  @override
  String of_clutch({required Object Count}) => 'de ${Count}';
  @override
  String get today => 'hoy';
  @override
  String in_days({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'en ${Count} día',
        other: 'en ${Count} días',
      );
  @override
  String overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} día de retraso',
        other: '${Count} días de retraso',
      );
  @override
  String get calendar => 'Calendario';
  @override
  String get tomorrow => 'mañana';
}

// Path: home.broods
class _TranslationsHomeBroodsEs extends TranslationsHomeBroodsDe {
  _TranslationsHomeBroodsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Nidadas en curso';
  @override
  String day({required Object Day}) => 'Día ${Day}';
  @override
  String eggs({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} huevo',
        other: '${Count} huevos',
      );
  @override
  String progress({required Object Day, required Object Total}) =>
      'Día ${Day} de ${Total}';
  @override
  String hatch_overdue({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'Eclosión con ${Count} día de retraso',
        other: 'Eclosión con ${Count} días de retraso',
      );
  @override
  String rearing({required Object Day, required Object Total}) =>
      'Pichones · día ${Day} de ${Total}';
  @override
  String rearing_day({required Object Day}) => 'Pichones · día ${Day}';
  @override
  String get finished => 'Todos los huevos resueltos: ¿terminar la nidada?';
  @override
  String chicks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} polluelo',
        other: '${Count} polluelos',
      );
}

// Path: home.empty
class _TranslationsHomeEmptyEs extends TranslationsHomeEmptyDe {
  _TranslationsHomeEmptyEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'No hay ninguna nidada en curso';
  @override
  String get body =>
      'Inicia una nidada en una pareja y verás aquí cuándo nacen los pollos.';
  @override
  String get action => 'Ir a las crías';
}

// Path: home.hero
class _TranslationsHomeHeroEs extends TranslationsHomeHeroDe {
  _TranslationsHomeHeroEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String hatches_week({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} polluelo esta semana',
        other: '${Count} polluelos esta semana',
      );
  @override
  String tasks({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: '${Count} tarea en el nido',
        other: '${Count} tareas en el nido',
      );
}

// Path: calendar.empty
class _TranslationsCalendarEmptyEs extends TranslationsCalendarEmptyDe {
  _TranslationsCalendarEmptyEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sin fechas';
  @override
  String get body =>
      'Cuando haya huevos registrados y la especie tenga periodos de incubación y de nido, aquí aparecerán las fechas de eclosión y de salida del nido.';
}

// Path: reminders.kind
class _TranslationsRemindersKindEs extends TranslationsRemindersKindDe {
  _TranslationsRemindersKindEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get candling => 'Ovoscopia';
  @override
  String get hatch => 'Eclosión prevista';
  @override
  String get ringing => 'Anillado';
  @override
  String get fledge => 'Salida del nido prevista';
}

// Path: reminders.settings
class _TranslationsRemindersSettingsEs extends TranslationsRemindersSettingsDe {
  _TranslationsRemindersSettingsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get section => 'Recordatorios';
  @override
  String get enabled_title => 'Recordatorios de cría';
  @override
  String get enabled_subtitle =>
      'Una notificación por la mañana cuando hay algo pendiente en el nido';
  @override
  String get time => 'Hora';
  @override
  String candling_day({required Object Day}) => 'El día ${Day} tras la puesta';
  @override
  String ringing_day({required Object Day}) => 'El día ${Day} tras la eclosión';
  @override
  String get hatch_hint => 'Según el periodo de incubación de la especie';
  @override
  String get fledge_hint => 'Según el periodo en el nido de la especie';
  @override
  String get earlier => 'Un día antes';
  @override
  String get later => 'Un día después';
  @override
  String get permission_denied =>
      'Las notificaciones están bloqueadas para la app. Permítelas en los ajustes del sistema.';
}

// Path: stats.kpi
class _TranslationsStatsKpiEs extends TranslationsStatsKpiDe {
  _TranslationsStatsKpiEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get clutches => 'Puestas';
  @override
  String get laid => 'Huevos';
  @override
  String get hatched => 'Eclosionados';
  @override
  String get fledged => 'Volantones';
}

// Path: stats.rate
class _TranslationsStatsRateEs extends TranslationsStatsRateDe {
  _TranslationsStatsRateEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get fertility => 'Fertilidad';
  @override
  String get hatch => 'Eclosión';
  @override
  String get rearing => 'Crianza';
}

// Path: stats.empty
class _TranslationsStatsEmptyEs extends TranslationsStatsEmptyDe {
  _TranslationsStatsEmptyEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aún no hay puestas';
  @override
  String get body =>
      'En cuanto registres crías con huevos, verás aquí el éxito de tus parejas.';
}

// Path: dashboard.column
class _TranslationsDashboardColumnEs extends TranslationsDashboardColumnDe {
  _TranslationsDashboardColumnEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get year => 'Año';
  @override
  String get bred => 'Cría propia';
  @override
  String get bought => 'Compradas';
  @override
  String get sold => 'Vendidas';
  @override
  String get died => 'Muertas';
  @override
  String get stock => 'Población';
  @override
  String get income => 'Ingresos';
  @override
  String get expense => 'Gastos';
  @override
  String get balance => 'Saldo';
}

// Path: dashboard.empty
class _TranslationsDashboardEmptyEs extends TranslationsDashboardEmptyDe {
  _TranslationsDashboardEmptyEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aún no hay nada que analizar';
  @override
  String get body =>
      'En cuanto registres aves, nidadas o movimientos, verás aquí cómo evoluciona tu cría a lo largo de los años.';
}

// Path: health.kind
class _TranslationsHealthKindEs extends TranslationsHealthKindDe {
  _TranslationsHealthKindEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get weight => 'Peso';
  @override
  String get medication => 'Medicamento';
  @override
  String get vaccination => 'Vacuna';
  @override
  String get illness => 'Enfermedad';
  @override
  String get care => 'Cuidado';
}

// Path: health.field
class _TranslationsHealthFieldEs extends TranslationsHealthFieldDe {
  _TranslationsHealthFieldEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Fecha';
  @override
  String get weight => 'Peso';
  @override
  String get weight_missing => 'Introduce un peso.';
  @override
  String get name_medication => 'Medicamento';
  @override
  String get name_vaccination => 'Vacuna';
  @override
  String get name_illness => 'Diagnóstico';
  @override
  String get name_care => 'Medida';
  @override
  String get name_missing => 'Rellena este campo.';
  @override
  String get dose => 'Dosis';
  @override
  String get dose_hint => 'p. ej. 2 gotas en el agua';
  @override
  String get ends_at => 'Tratamiento hasta';
  @override
  String get single_dose => 'Dosis única';
}

// Path: health.card
class _TranslationsHealthCardEs extends TranslationsHealthCardDe {
  _TranslationsHealthCardEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get none =>
      'Aún no hay nada registrado. Toca + para anotar peso, medicamentos, vacunas, enfermedades o cuidados.';
  @override
  String get weight => 'Peso';
  @override
  String get vaccination => 'Última vacuna';
  @override
  String get history => 'Historial';
}

// Path: health.empty
class _TranslationsHealthEmptyEs extends TranslationsHealthEmptyDe {
  _TranslationsHealthEmptyEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aún no hay registros';
  @override
  String get body =>
      'Anota peso, medicamentos, vacunas, enfermedades y cuidados para seguir la evolución de tu ave.';
}

// Path: passport.sheet
class _TranslationsPassportSheetEs extends TranslationsPassportSheetDe {
  _TranslationsPassportSheetEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Entregar ave';
  @override
  String get subtitle =>
      'Crea un archivo de pasaporte del ave para enviarlo por mensajería, correo o AirDrop.';
  @override
  String get contents => 'Contenido';
  @override
  String get lifecycle => 'Historial (eclosión, salida del nido, muerte)';
  @override
  String get brood => 'Fecha de puesta';
  @override
  String get health => 'Datos de salud';
  @override
  String get images => 'Fotos';
  @override
  String get notes => 'Notas';
  @override
  String get notes_hint =>
      'Suelen ser privadas, por eso desactivadas por defecto.';
  @override
  String get ancestors => 'Antepasados';
  @override
  String get generations => 'Generaciones';
  @override
  String get detail_basic => 'Datos básicos';
  @override
  String get detail_full => 'Completo';
  @override
  String get detail_hint =>
      'Datos básicos: anilla, especie, color, sexo, año de eclosión, criador.';
  @override
  String get sale => 'Venta';
  @override
  String get price => 'Precio (opcional)';
  @override
  String get mark_sold => 'Marcar como vendido';
  @override
  String get book_income => 'Registrar como ingreso';
  @override
  String get category => 'Categoría';
  @override
  String get action => 'Crear pasaporte';
  @override
  String get delivery_file => 'Como archivo';
  @override
  String get delivery_link => 'Por enlace y código QR';
  @override
  String get link_hint =>
      'El comprador necesita una cuenta gratuita. El ave se marca como vendida y se registra solo cuando acepte.';
  @override
  String get action_link => 'Crear enlace';
  @override
  String get recipient => 'Destinatario';
  @override
  String get recipient_anyone => 'Cualquiera con el código o código QR';
  @override
  String get direct_hint =>
      'La transferencia aparece directamente en la app del destinatario. El ave se marca como vendida y se contabiliza solo cuando la acepta.';
  @override
  String get action_direct => 'Enviar transferencia';
}

// Path: passport.export
class _TranslationsPassportExportEs extends TranslationsPassportExportDe {
  _TranslationsPassportExportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get shared => 'Pasaporte compartido';
  @override
  String get failed => 'No se pudo crear el pasaporte.';
  @override
  String income_title({required Object Ring}) => 'Venta ${Ring}';
}

// Path: passport.import
class _TranslationsPassportImportEs extends TranslationsPassportImportDe {
  _TranslationsPassportImportEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Importar pasaporte de ave';
  @override
  String get intro =>
      'Elige un archivo de pasaporte (.bbpass.zip) que hayas recibido de otro criador. Antes de importar verás qué se incorporará.';
  @override
  String get pick => 'Elegir archivo';
  @override
  String get not_a_passport => 'Este archivo no es un pasaporte de ave.';
  @override
  String get newer_format =>
      'Este pasaporte viene de una versión más reciente de la app. Actualiza la app.';
  @override
  String get damaged => 'El pasaporte está dañado.';
  @override
  String get failed => 'La importación falló. No se incorporó nada.';
  @override
  String get already_imported => 'Esta ave ya está en tus registros.';
  @override
  String get takes_over =>
      'Esta ave estaba guardada como antepasado y ahora pasa a tu plantel.';
  @override
  String from({required Object Name}) => 'De ${Name}';
  @override
  String get contents => 'Contenido';
  @override
  String ancestors({required Object Count}) => 'Antepasados: ${Count}';
  @override
  String images({required Object Count}) => 'Fotos: ${Count}';
  @override
  String health({required Object Count}) => 'Registros de salud: ${Count}';
  @override
  String known({required Object Count}) =>
      'Ya existentes y reutilizados: ${Count} antepasados';
  @override
  String get matches => 'Posibles coincidencias';
  @override
  String match({required Object Ring}) =>
      '${Ring} ya está en tus registros. ¿Vincular?';
  @override
  String new_species({required Object Name}) => 'Especie nueva: ${Name}';
  @override
  String new_color({required Object Name}) => 'Color nuevo: ${Name}';
  @override
  String get seller => 'Vendedor';
  @override
  String get seller_new => 'Crear como contacto nuevo';
  @override
  String get seller_none => 'No guardar';
  @override
  String get price => 'Precio';
  @override
  String get book_expense => 'Registrar como gasto';
  @override
  String expense_title({required Object Ring}) => 'Compra ${Ring}';
  @override
  String get no_category =>
      'Crea primero una categoría de gastos para registrar la compra.';
  @override
  String get confirm => 'Importar';
  @override
  String done({required Object Ring}) => '${Ring} se ha incorporado.';
}

// Path: trash.kinds
class _TranslationsTrashKindsEs extends TranslationsTrashKindsDe {
  _TranslationsTrashKindsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Ave';
  @override
  String get breeding_pair => 'Pareja de cría';
  @override
  String get brood => 'Nidada';
  @override
  String get contact => 'Contacto';
}

// Path: transfer.share
class _TranslationsTransferShareEs extends TranslationsTransferShareDe {
  _TranslationsTransferShareEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Transferencia lista';
  @override
  String get code_label => 'Código de transferencia';
  @override
  String valid_until({required Object Date}) => 'Válido hasta ${Date}';
  @override
  String get instructions =>
      'El comprador abre «Aceptar transferencia» en Birdbreeder e introduce el código.';
  @override
  String get copy => 'Copiar código';
  @override
  String get copied => 'Copiado';
  @override
  String get share => 'Compartir';
  @override
  String share_text({required Object Code}) =>
      'Te transfiero un ave en Birdbreeder. Abre «Aceptar transferencia» e introduce este código: ${Code}';
  @override
  String share_text_link({required Object Link, required Object Code}) =>
      'Te transfiero un ave en Birdbreeder: ${Link} (código ${Code})';
  @override
  String get done => 'Listo';
}

// Path: transfer.list
class _TranslationsTransferListEs extends TranslationsTransferListDe {
  _TranslationsTransferListEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Mis transferencias';
  @override
  String get tab_outgoing => 'Entregadas';
  @override
  String get tab_received => 'Recibidas';
  @override
  String get empty_outgoing => 'No hay transferencias abiertas';
  @override
  String get empty_received => 'Aún no hay transferencias aceptadas';
  @override
  String status_open({required Object Date}) => 'Abierta hasta ${Date}';
  @override
  String status_accepted({required Object Date}) => 'Aceptada el ${Date}';
  @override
  String get show_code => 'Mostrar código';
  @override
  String get revoke => 'Retirar';
  @override
  String get revoke_title => '¿Retirar la transferencia?';
  @override
  String get revoke_body => 'El código dejará de funcionar.';
  @override
  String get revoked => 'Transferencia retirada';
  @override
  String get import_again => 'Importar';
  @override
  String reconciled({required Object Count}) =>
      'Transferencias aceptadas aplicadas: ${Count}';
  @override
  String get unknown_bird => 'Ave';
  @override
  String tab_received_new({required Object Count}) =>
      'Recibidas (${Count} nuevas)';
  @override
  String to({required Object Name}) => 'a ${Name}';
  @override
  String from({required Object Name}) => 'de ${Name}';
  @override
  String get accept => 'Aceptar';
}

// Path: transfer.accept
class _TranslationsTransferAcceptEs extends TranslationsTransferAcceptDe {
  _TranslationsTransferAcceptEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Aceptar transferencia';
  @override
  String get code => 'Código de transferencia';
  @override
  String get code_hint => 'p. ej. ABCDE-FGHJK';
  @override
  String get code_invalid => 'El código tiene 10 caracteres';
  @override
  String get share_profile =>
      'Enviar mi nombre y número de criador al vendedor';
  @override
  String get action => 'Aceptar e importar';
  @override
  String get scan => 'Escanear código QR';
  @override
  String get sign_in_hint =>
      'Inicia sesión con tu cuenta para aceptar la transferencia. Sin cuenta puedes descargar el ave como archivo en la página de la transferencia.';
  @override
  String get sign_in => 'Iniciar sesión';
}

// Path: transfer.events
class _TranslationsTransferEventsEs extends TranslationsTransferEventsDe {
  _TranslationsTransferEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get created => 'Transferencia creada';
  @override
  String get failed => 'No se pudo crear la transferencia';
  @override
  String get created_direct =>
      'Transferencia enviada. Aparece directamente en la app del destinatario.';
}

// Path: transfer.errors
class _TranslationsTransferErrorsEs extends TranslationsTransferErrorsDe {
  _TranslationsTransferErrorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get rate_limited => 'Demasiados intentos. Inténtalo más tarde';
  @override
  String get too_many_open =>
      'Ya tienes 50 transferencias abiertas. Retira una primero';
  @override
  String get unknown_code => 'Este código no existe';
  @override
  String get own_transfer => 'Es tu propia transferencia';
  @override
  String get not_open =>
      'Esta transferencia ha caducado, se ha retirado o ya se ha aceptado';
  @override
  String get not_signed_in => 'Vuelve a iniciar sesión';
  @override
  String get network =>
      'No se puede acceder al servidor. Comprueba tu conexión a internet';
  @override
  String get unknown => 'No ha funcionado. Inténtalo de nuevo';
  @override
  String get not_linked =>
      'Este contacto no está vinculado a ninguna cuenta de la app';
}

// Path: transfer.scan
class _TranslationsTransferScanEs extends TranslationsTransferScanDe {
  _TranslationsTransferScanEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Escanear código QR';
  @override
  String get hint => 'Apunta la cámara al código QR de la transferencia.';
  @override
  String get not_a_transfer => 'Esto no es un código de transferencia.';
  @override
  String get no_camera =>
      'Sin acceso a la cámara. Permítelo en los ajustes o introduce el código.';
}

// Path: transfer.link
class _TranslationsTransferLinkEs extends TranslationsTransferLinkDe {
  _TranslationsTransferLinkEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get no_account =>
      'Las transferencias por código necesitan una cuenta en línea. Descarga el ave como archivo en la página de la transferencia.';
}

// Path: bestands.errors
class _TranslationsBestandsErrorsEs extends TranslationsBestandsErrorsDe {
  _TranslationsBestandsErrorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get unknown_code => 'Este código no existe.';
  @override
  String get not_open => 'El código ya se usó o ha caducado.';
  @override
  String get own => 'Este código es de tu propio plantel.';
  @override
  String get not_owner => 'Solo el propietario puede hacerlo.';
  @override
  String get rate_limited => 'Demasiados intentos. Espera un momento.';
  @override
  String get network => 'Sin conexión con el servidor.';
  @override
  String get unknown => 'No ha funcionado. Inténtalo de nuevo.';
}

// Path: demo_data.species
class _TranslationsDemoDataSpeciesEs extends TranslationsDemoDataSpeciesDe {
  _TranslationsDemoDataSpeciesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get canary => 'Canario';
  @override
  String get zebra_finch => 'Diamante mandarín';
  @override
  String get budgerigar => 'Periquito';
}

// Path: demo_data.colors
class _TranslationsDemoDataColorsEs extends TranslationsDemoDataColorsDe {
  _TranslationsDemoDataColorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get yellow => 'Amarillo';
  @override
  String get intense_red => 'Rojo intenso';
  @override
  String get green => 'Verde';
  @override
  String get grey => 'Gris';
  @override
  String get white => 'Blanco';
  @override
  String get sky_blue => 'Azul celeste';
}

// Path: demo_data.cages
class _TranslationsDemoDataCagesEs extends TranslationsDemoDataCagesDe {
  _TranslationsDemoDataCagesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String breeding_box({required Object Name}) => 'Jaula de cría ${Name}';
  @override
  String get flight_aviary => 'Voladera';
  @override
  String get young_aviary => 'Voladera de jóvenes';
  @override
  String get quarantine => 'Cuarentena';
}

// Path: demo_data.rooms
class _TranslationsDemoDataRoomsEs extends TranslationsDemoDataRoomsDe {
  _TranslationsDemoDataRoomsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get breeding_room => 'Sala de cría';
  @override
  String get bird_room => 'Cuarto de pájaros';
  @override
  String get basement => 'Sótano';
}

// Path: demo_data.death
class _TranslationsDemoDataDeathEs extends TranslationsDemoDataDeathDe {
  _TranslationsDemoDataDeathEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get cause => 'Infección respiratoria';
  @override
  String get note => 'Murió tras una breve enfermedad.';
}

// Path: demo_data.categories
class _TranslationsDemoDataCategoriesEs
    extends TranslationsDemoDataCategoriesDe {
  _TranslationsDemoDataCategoriesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get feed => 'Alimento y accesorios';
  @override
  String get vet => 'Veterinario';
  @override
  String get purchases => 'Compra de pájaros';
  @override
  String get sales => 'Venta de pájaros';
}

// Path: demo_data.bookings
class _TranslationsDemoDataBookingsEs extends TranslationsDemoDataBookingsDe {
  _TranslationsDemoDataBookingsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get canary_feed => 'Alimento para canarios 5 kg';
  @override
  String get egg_feed => 'Pasta de huevo y semillas germinadas';
  @override
  String get nest_material => 'Material y cestas para nidos';
  @override
  String get checkup => 'Revisión de los pájaros';
  @override
  String get budgerigar_hen => 'Periquito hembra';
  @override
  String get canary_hen_sale => 'Venta de una canaria';
  @override
  String get zebra_finch_pair => 'Pareja de diamantes mandarines';
  @override
  String get budgerigar_cock => 'Periquito macho';
}

// Path: demo_data.health
class _TranslationsDemoDataHealthEs extends TranslationsDemoDataHealthDe {
  _TranslationsDemoDataHealthEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get deworming => 'Desparasitación';
  @override
  String get deworming_dose => '1 gota en la nuca';
  @override
  String get pox_vaccination => 'Vacuna contra la viruela';
  @override
  String get cold => 'Resfriado leve';
  @override
  String get cold_note => 'Recuperado tras tres días con lámpara de calor.';
  @override
  String get claws => 'Uñas recortadas';
}

// Path: finances.categories.filters
class _TranslationsFinancesCategoriesFiltersEs
    extends TranslationsFinancesCategoriesFiltersDe {
  _TranslationsFinancesCategoriesFiltersEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get all => 'Todas';
  @override
  String get income => 'Ingresos';
  @override
  String get expense => 'Gastos';
}

// Path: finances.categories.groups
class _TranslationsFinancesCategoriesGroupsEs
    extends TranslationsFinancesCategoriesGroupsDe {
  _TranslationsFinancesCategoriesGroupsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Ingresos';
  @override
  String get expense => 'Gastos';
}

// Path: finances.categories.kind_singular
class _TranslationsFinancesCategoriesKindSingularEs
    extends TranslationsFinancesCategoriesKindSingularDe {
  _TranslationsFinancesCategoriesKindSingularEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get income => 'Ingreso';
  @override
  String get expense => 'Gasto';
}

// Path: finances.categories.pill
class _TranslationsFinancesCategoriesPillEs
    extends TranslationsFinancesCategoriesPillDe {
  _TranslationsFinancesCategoriesPillEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get income => '↑ INGRESO';
  @override
  String get expense => '↓ GASTO';
}

// Path: finances.categories.detail
class _TranslationsFinancesCategoriesDetailEs
    extends TranslationsFinancesCategoriesDetailDe {
  _TranslationsFinancesCategoriesDetailEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get bookings_label => 'Movimientos';
  @override
  String get six_months => '6 meses';
  @override
  String get avg_per_month => 'Ø al mes';
  @override
  String get recent_bookings => 'Últimos movimientos';
  @override
  String get no_bookings => 'Sin movimientos';
  @override
  String get last_six_months_label => 'últimos 6 meses';
  @override
  String get course_six_months => 'Evolución · 6 meses';
}

// Path: finances.categories.months_short
class _TranslationsFinancesCategoriesMonthsShortEs
    extends TranslationsFinancesCategoriesMonthsShortDe {
  _TranslationsFinancesCategoriesMonthsShortEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get dec => 'dic';
  @override
  String get jan => 'ene';
  @override
  String get feb => 'feb';
  @override
  String get mar => 'mar';
  @override
  String get apr => 'abr';
  @override
  String get may => 'may';
}

// Path: account.online.events
class _TranslationsAccountOnlineEventsEs
    extends TranslationsAccountOnlineEventsDe {
  _TranslationsAccountOnlineEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get signed_in => 'Sesión iniciada';
  @override
  String get signed_out => 'Sesión cerrada';
  @override
  String get deleted => 'Tu cuenta se ha eliminado';
  @override
  String confirmation_sent({required Object Email}) =>
      'Te hemos enviado un correo de confirmación a ${Email}';
  @override
  String get password_reset_sent => 'Hemos enviado el código';
  @override
  String get password_changed => 'Tu nueva contraseña se ha guardado';
}

// Path: account.online.errors
class _TranslationsAccountOnlineErrorsEs
    extends TranslationsAccountOnlineErrorsDe {
  _TranslationsAccountOnlineErrorsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get invalid_credentials =>
      'El correo o la contraseña no son correctos';
  @override
  String get email_not_confirmed => 'Confirma primero tu correo electrónico';
  @override
  String get email_taken => 'Ya existe una cuenta con este correo electrónico';
  @override
  String get weak_password => 'La contraseña es demasiado débil';
  @override
  String get invalid_email => 'El correo electrónico no es válido';
  @override
  String get rate_limited => 'Demasiados intentos. Inténtalo más tarde';
  @override
  String get network =>
      'No se puede acceder al servidor. Comprueba tu conexión a internet';
  @override
  String get not_signed_in => 'Vuelve a iniciar sesión';
  @override
  String get unknown => 'No ha funcionado. Inténtalo de nuevo';
  @override
  String get invalid_code => 'El código es incorrecto o ha caducado';
}

// Path: account.online.sync
class _TranslationsAccountOnlineSyncEs extends TranslationsAccountOnlineSyncDe {
  _TranslationsAccountOnlineSyncEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Sincronización';
  @override
  String get not_linked => 'Aún no activada en este dispositivo';
  @override
  String get syncing => 'Sincronizando …';
  @override
  String get up_to_date => 'Al día';
  @override
  String synced_at({required Object Time}) => 'Al día · ${Time}';
  @override
  String failed({required Object Time}) =>
      'Servidor no disponible, nuevo intento a las ${Time}';
  @override
  String get sign_in_required => 'Vuelve a iniciar sesión';
  @override
  String get sync_now => 'Sincronizar ahora';
  @override
  String get turn_on => 'Activar';
  @override
  String get outdated =>
      'Esta versión de la app ya no es compatible. Actualiza la app; tus cambios se conservan.';
  @override
  String get outdated_web =>
      'Se necesita una versión nueva: vuelve a cargar la página. Tus cambios se conservan.';
  @override
  String get update => 'Actualizar';
  @override
  String get gone =>
      'Tu colección ya no existe en el servidor. Tus datos siguen en este dispositivo; activa la sincronización para volver a subirlos.';
  @override
  String get resync_required =>
      'Este dispositivo estuvo demasiado tiempo sin conexión. Vuelve a cargar la colección desde el servidor para que se sincronice de nuevo. Antes se guarda una copia de seguridad.';
  @override
  String get reload => 'Volver a cargar';
}

// Path: account.online.link
class _TranslationsAccountOnlineLinkEs extends TranslationsAccountOnlineLinkDe {
  _TranslationsAccountOnlineLinkEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Activar sincronización';
  @override
  String upload_body({required Object Birds, required Object Records}) =>
      'Tu colección con ${Birds} aves activas y ${Records} entradas se vinculará a tu cuenta y se subirá. Después la verás en todos tus dispositivos.';
  @override
  String adopt_body({required Object Records}) =>
      'En este dispositivo hay ${Records} entradas, por ejemplo de una copia de seguridad, y tu cuenta ya tiene una colección. Al combinar, las entradas de aquí se añaden a la colección de tu cuenta. Antes verás qué cambia.';
  @override
  String get discard_local => 'Descartar los datos de aquí';
  @override
  String get discard_title => '¿Descartar los datos de este dispositivo?';
  @override
  String discard_body({required Object Records}) =>
      'Las ${Records} entradas de este dispositivo se sustituyen por la colección de tu cuenta.';
  @override
  String get adopt_body_empty =>
      'Tu cuenta ya tiene una colección. Se cargará en este dispositivo.';
  @override
  String get backup_note =>
      'Antes se guarda automáticamente una copia de seguridad de los datos de este dispositivo.';
  @override
  String get no_backup_warning =>
      'En el navegador no hay copia de seguridad. Los datos de este navegador se perderán.';
  @override
  String get confirm_upload => 'Subir y activar';
  @override
  String get confirm_adopt => 'Cargar colección';
  @override
  String over_limit({required Object Birds, required Object Limit}) =>
      'Tu colección tiene ${Birds} aves activas; tu plan incluye ${Limit}. Todo se sincroniza y se puede editar; para añadir nuevas aves activas necesitas un plan mayor.';
  @override
  String uploading({required Object Sent, required Object Total}) =>
      'Subiendo … ${Sent} de ${Total}';
  @override
  String get adopting => 'Cargando colección …';
  @override
  String get done => 'La sincronización está activada.';
  @override
  String get done_pending =>
      'La sincronización está activada. El resto se sube en segundo plano cuando vuelva la conexión.';
  @override
  String get failed =>
      'No ha funcionado. Comprueba tu conexión a internet e inténtalo de nuevo.';
  @override
  String get retry => 'Reintentar';
  @override
  String get close => 'Listo';
  @override
  String get merge_offer => 'Combinar …';
  @override
  String merge_differing({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one:
            'En 1 de ellos hay datos distintos. Se mantiene la versión de tu cuenta.',
        other:
            'En ${N} de ellos hay datos distintos. Se mantiene la versión de tu cuenta.',
      );
  @override
  String get confirm_merge => 'Combinar';
  @override
  String get merging => 'Combinando …';
  @override
  String get back => 'Atrás';
  @override
  String merge_added({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one:
            '1 registro de este dispositivo se añade a la colección de tu cuenta.',
        other:
            '${N} registros de este dispositivo se añaden a la colección de tu cuenta.',
      );
  @override
  String merge_matched({required num n, required Object N}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        n,
        one:
            '1 registro ya está allí, por ejemplo un ave con el mismo número de anilla o una especie con el mismo nombre.',
        other:
            '${N} registros ya están allí, por ejemplo aves con el mismo número de anilla o especies con el mismo nombre.',
      );
  @override
  String get merge_no_backup =>
      'En el navegador no hay copia de seguridad. Los datos distintos de este dispositivo se pierden.';
  @override
  String get overwrite_body =>
      'Los datos de este dispositivo son otra versión de tu criadero, por ejemplo de una copia de seguridad. ¿Qué versión debe valer? Las entradas que solo existen en tu cuenta se conservan en ambos casos.';
  @override
  String get confirm_overwrite => 'Versión de este dispositivo';
  @override
  String get keep_account => 'Versión de la cuenta';
}

// Path: account.online.plan
class _TranslationsAccountOnlinePlanEs extends TranslationsAccountOnlinePlanDe {
  _TranslationsAccountOnlinePlanEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String title({required Object Plan}) => 'Plan: ${Plan}';
  @override
  String active_of({required Object Count, required Object Max}) =>
      '${Count} de ${Max} aves activas';
  @override
  String active_unlimited({required Object Count}) => '${Count} aves activas';
  @override
  String get limit_reached =>
      'Límite alcanzado: podrás añadir nuevas aves activas con un plan mayor o después de vender o eliminar aves. Todo lo demás funciona como siempre.';
  @override
  late final _TranslationsAccountOnlinePlanNamesEs names =
      _TranslationsAccountOnlinePlanNamesEs._(_root);
  @override
  String bird_blocked({required Object Limit}) =>
      'Tu plan permite ${Limit} aves activas. Vende o elimina aves o cambia de plan para añadir nuevas.';
}

// Path: account.online.duplicates
class _TranslationsAccountOnlineDuplicatesEs
    extends TranslationsAccountOnlineDuplicatesDe {
  _TranslationsAccountOnlineDuplicatesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Posibles duplicados';
  @override
  String get none => 'No se han encontrado duplicados.';
  @override
  String get intro =>
      'Estas entradas se crearon por separado en dos dispositivos y parecen iguales. Elige la que quieres conservar. Todas las referencias pasan a ella y las demás van a la papelera.';
  @override
  String created({required Object Date}) => 'Creada el ${Date}';
  @override
  String get keep => 'Conservar';
  @override
  String get confirm_title => '¿Fusionar?';
  @override
  String confirm_body({required Object Count}) =>
      '${Count} entradas más se fusionan con esta y se mueven a la papelera.';
  @override
  String get merge => 'Fusionar';
  @override
  String row_title({required Object Count}) => 'Posibles duplicados: ${Count}';
  @override
  String get row_subtitle =>
      'Revisa las entradas creadas dos veces antes de sincronizar';
  @override
  late final _TranslationsAccountOnlineDuplicatesKindsEs kinds =
      _TranslationsAccountOnlineDuplicatesKindsEs._(_root);
}

// Path: account.online.reset
class _TranslationsAccountOnlineResetEs
    extends TranslationsAccountOnlineResetDe {
  _TranslationsAccountOnlineResetEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Establecer una nueva contraseña';
  @override
  String get intro =>
      'Introduce el correo electrónico de tu cuenta. Te enviaremos un código para establecer una nueva contraseña.';
  @override
  String get request => 'Solicitar código';
  @override
  String sent({required Object Email}) =>
      'Si existe una cuenta para ${Email}, hay un correo con un código en camino. Mira también en la carpeta de spam.';
  @override
  String get code => 'Código del correo';
  @override
  String get code_missing => 'Introduce el código del correo';
  @override
  String get new_password => 'Nueva contraseña';
  @override
  String get submit => 'Guardar contraseña';
  @override
  String get resend => 'Solicitar un código nuevo';
}

// Path: backup.cloud.choose_folder_dialog
class _TranslationsBackupCloudChooseFolderDialogEs
    extends TranslationsBackupCloudChooseFolderDialogDe {
  _TranslationsBackupCloudChooseFolderDialogEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => '¿Elegir carpeta en la nube?';
  @override
  String get content =>
      'Para poder guardar copias automáticas, elige ahora una carpeta en tu nube (por ejemplo Google Drive).';
  @override
  String get confirm => 'Elegir carpeta';
}

// Path: backup.cloud.sync_after_change_dialog
class _TranslationsBackupCloudSyncAfterChangeDialogEs
    extends TranslationsBackupCloudSyncAfterChangeDialogDe {
  _TranslationsBackupCloudSyncAfterChangeDialogEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => '¿Sincronizar ahora?';
  @override
  String get content =>
      'La carpeta en la nube ha cambiado. ¿Quieres guardar allí tus datos actuales ahora?';
  @override
  String get confirm => 'Sincronizar';
}

// Path: backup.cloud.interval
class _TranslationsBackupCloudIntervalEs
    extends TranslationsBackupCloudIntervalDe {
  _TranslationsBackupCloudIntervalEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Intervalo de copia automática';
  @override
  String get sub =>
      'Con qué frecuencia se guarda automáticamente al iniciar la aplicación';
  @override
  String get sheet_title => 'Elegir intervalo';
  @override
  String get every_launch => 'En cada inicio';
  @override
  String get daily => 'Diario';
  @override
  String get weekly => 'Semanal';
  @override
  String get off => 'Manual';
}

// Path: backup.cloud.status
class _TranslationsBackupCloudStatusEs extends TranslationsBackupCloudStatusDe {
  _TranslationsBackupCloudStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get synced_today => 'Última sincronización: hoy';
  @override
  String synced_days_ago({required num count, required Object Count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('es'))(
        count,
        one: 'Última sincronización: hace 1 día',
        other: 'Última sincronización: hace ${Count} días',
      );
  @override
  String get never => 'Todavía sin sincronizar';
  @override
  String get unavailable_icloud => 'No has iniciado sesión en iCloud';
  @override
  String get unavailable_folder =>
      'Sin acceso a la carpeta – vuelve a elegirla';
}

// Path: backup.cloud.events
class _TranslationsBackupCloudEventsEs extends TranslationsBackupCloudEventsDe {
  _TranslationsBackupCloudEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String location_chosen({required Object Name}) =>
      'Carpeta en la nube establecida: ${Name}';
  @override
  String get location_failed => 'No se ha elegido ninguna carpeta';
  @override
  String get sync_succeeded => 'Guardado en la nube';
  @override
  String sync_failed({required Object Error}) =>
      'La sincronización con la nube ha fallado: ${Error}';
  @override
  String get unavailable_icloud => 'No has iniciado sesión en iCloud';
  @override
  String get unavailable_folder =>
      'Sin acceso a la carpeta en la nube. Vuelve a elegirla.';
}

// Path: contacts.fields.title
class _TranslationsContactsFieldsTitleEs
    extends TranslationsContactsFieldsTitleDe {
  _TranslationsContactsFieldsTitleEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tratamiento';
  @override
  String get none => 'Ninguno';
  @override
  String get mr => 'Sr.';
  @override
  String get ms => 'Sra.';
}

// Path: contacts.fields.app_user
class _TranslationsContactsFieldsAppUserEs
    extends TranslationsContactsFieldsAppUserDe {
  _TranslationsContactsFieldsAppUserEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Este contacto soy yo';
  @override
  String get sub_title => 'Marca el contacto como usuario de la aplicación.';
}

// Path: breeding_pairs.stats.abbr
class _TranslationsBreedingPairsStatsAbbrEs
    extends TranslationsBreedingPairsStatsAbbrDe {
  _TranslationsBreedingPairsStatsAbbrEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'PU';
  @override
  String get fertilized => 'FE';
  @override
  String get hatched => 'EC';
  @override
  String get fledged => 'VO';
}

// Path: breeding_pairs.stats.label
class _TranslationsBreedingPairsStatsLabelEs
    extends TranslationsBreedingPairsStatsLabelDe {
  _TranslationsBreedingPairsStatsLabelEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Huevos puestos';
  @override
  String get fertilized => 'Fecundados';
  @override
  String get hatched => 'Eclosionados';
  @override
  String get fledged => 'Volantones';
}

// Path: breeding_pairs.stats.legend
class _TranslationsBreedingPairsStatsLegendEs
    extends TranslationsBreedingPairsStatsLegendDe {
  _TranslationsBreedingPairsStatsLegendEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Leyenda';
}

// Path: resources.sort.by
class _TranslationsResourcesSortByEs extends TranslationsResourcesSortByDe {
  _TranslationsResourcesSortByEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Nombre';
  @override
  String get created => 'Creado';
  @override
  String get capacity => 'Capacidad';
  @override
  String get kind => 'Tipo';
  @override
  String get lat_name => 'Nombre lat.';
  @override
  String get hex => 'Código de color';
  @override
  String get stock => 'Plantel';
}

// Path: bird.sections.identification
class _TranslationsBirdSectionsIdentificationEs
    extends TranslationsBirdSectionsIdentificationDe {
  _TranslationsBirdSectionsIdentificationEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Identificación';
  @override
  String get sub_title => 'Datos para identificar al pájaro';
}

// Path: bird.sections.keeping
class _TranslationsBirdSectionsKeepingEs
    extends TranslationsBirdSectionsKeepingDe {
  _TranslationsBirdSectionsKeepingEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Alojamiento';
  @override
  String get sub_title => 'Datos sobre el alojamiento del pájaro';
}

// Path: bird.sections.status
class _TranslationsBirdSectionsStatusEs
    extends TranslationsBirdSectionsStatusDe {
  _TranslationsBirdSectionsStatusEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Estado';
  @override
  String get sub_title => 'Datos sobre el estado del pájaro';
}

// Path: bird.sections.sale
class _TranslationsBirdSectionsSaleEs extends TranslationsBirdSectionsSaleDe {
  _TranslationsBirdSectionsSaleEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Venta';
  @override
  String get sub_title => 'Datos sobre la venta del pájaro';
}

// Path: bird.sections.purchase
class _TranslationsBirdSectionsPurchaseEs
    extends TranslationsBirdSectionsPurchaseDe {
  _TranslationsBirdSectionsPurchaseEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Compra';
  @override
  String get sub_title => 'Datos sobre la compra del pájaro';
}

// Path: bird.sections.health
class _TranslationsBirdSectionsHealthEs
    extends TranslationsBirdSectionsHealthDe {
  _TranslationsBirdSectionsHealthEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Salud';
  @override
  String get sub_title => 'Datos sobre la salud del pájaro';
}

// Path: bird.sections.life
class _TranslationsBirdSectionsLifeEs extends TranslationsBirdSectionsLifeDe {
  _TranslationsBirdSectionsLifeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Etapa vital';
  @override
  String get sub_title => 'Datos sobre la etapa vital del pájaro';
  @override
  String get unknown_lifecycle_title =>
      '¿Datos del ciclo de vida desconocidos?';
  @override
  String get unknown_lifecycle_sub_title =>
      'Activa esta opción si los datos del ciclo de vida no se conocen.';
  @override
  String get unknown_lifecycle_description =>
      'Si hay una fecha de nacimiento, el pájaro se considera adulto. Si hay una fecha de muerte, el pájaro se considera fallecido.';
}

// Path: bird.sections.notes
class _TranslationsBirdSectionsNotesEs extends TranslationsBirdSectionsNotesDe {
  _TranslationsBirdSectionsNotesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Notas';
  @override
  String get sub_title => 'Datos sobre las notas del pájaro';
}

// Path: bird.sections.photos
class _TranslationsBirdSectionsPhotosEs
    extends TranslationsBirdSectionsPhotosDe {
  _TranslationsBirdSectionsPhotosEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Fotos';
  @override
  String get sub_title => 'Gestionar las fotos de este pájaro';
  @override
  String get add_camera => 'Cámara';
  @override
  String get add_gallery => 'Galería';
  @override
  String get save_first => 'Guarda primero el pájaro para añadir fotos.';
  @override
  String get empty => 'Todavía no hay fotos';
  @override
  String get delete_title => '¿Eliminar la foto?';
  @override
  String get delete_confirm => 'Eliminar';
  @override
  String get manage => 'Gestionar fotos';
  @override
  String get capture => 'Hacer foto';
  @override
  String get capture_sub => 'o elegir de la galería · varias posibles';
  @override
  String get section_label => 'Fotos de este pájaro';
  @override
  String get add_tile => 'Añadir';
  @override
  String get cover_badge => 'Portada';
  @override
  String get set_cover => 'Establecer como foto de portada';
  @override
  String get remove => 'Quitar';
  @override
  String get source_camera => 'Cámara';
  @override
  String get source_gallery => 'Galería';
  @override
  String get hint =>
      'Toca una foto para verla en grande. Mantén pulsada una foto y arrástrala a otra posición – la primera foto es la de portada y aparece en las listas y en la página de detalle del pájaro.';
  @override
  String get done => 'Listo';
  @override
  String count_preview_one({required Object Count}) => '${Count} foto';
  @override
  String count_preview_other({required Object Count}) => '${Count} fotos';
  @override
  String get loading => 'Cargando foto';
  @override
  String get local_only =>
      'Solo en este dispositivo: tu plan sincroniza menos fotos por ave';
}

// Path: bird.sections.parent
class _TranslationsBirdSectionsParentEs
    extends TranslationsBirdSectionsParentDe {
  _TranslationsBirdSectionsParentEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Padres';
  @override
  String get sub_title => 'Datos sobre los padres del pájaro';
  @override
  String get full_pedigree => 'Ver el pedigrí completo';
}

// Path: bird.sections.breeder
class _TranslationsBirdSectionsBreederEs
    extends TranslationsBirdSectionsBreederDe {
  _TranslationsBirdSectionsBreederEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Criador';
  @override
  String get sub_title => 'Datos sobre el criador del pájaro';
}

// Path: bird.sections.children
class _TranslationsBirdSectionsChildrenEs
    extends TranslationsBirdSectionsChildrenDe {
  _TranslationsBirdSectionsChildrenEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Descendientes';
  @override
  String get sub_title => 'Datos sobre los descendientes del pájaro';
}

// Path: bird.profile.actions
class _TranslationsBirdProfileActionsEs
    extends TranslationsBirdProfileActionsDe {
  _TranslationsBirdProfileActionsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get move => 'Trasladar';
  @override
  String get photos => 'Fotos';
  @override
  String get pedigree => 'Pedigrí';
  @override
  String get sell => 'Vender';
  @override
  String get documents => 'Documentos';
}

// Path: bird.profile.cards
class _TranslationsBirdProfileCardsEs extends TranslationsBirdProfileCardsDe {
  _TranslationsBirdProfileCardsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get profile => 'Ficha';
  @override
  String get lineage => 'Ascendencia';
  @override
  String get breeding => 'Cría';
  @override
  String get life => 'Datos de vida';
  @override
  String get trade => 'Comercio';
  @override
  String get notes => 'Notas';
  @override
  String get timeline => 'Historial';
}

// Path: bird.profile.rows
class _TranslationsBirdProfileRowsEs extends TranslationsBirdProfileRowsDe {
  _TranslationsBirdProfileRowsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get ring => 'Número de anilla';
  @override
  String get species => 'Especie';
  @override
  String get color => 'Color';
  @override
  String get sex => 'Sexo';
  @override
  String get owner => 'Propietario';
  @override
  String get cage => 'Jaula';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get grandparents => 'Abuelos';
  @override
  String grandparents_known({required Object Known}) =>
      '${Known} de 4 conocidos';
  @override
  String get breeder => 'Criador';
  @override
  String get partner => 'Pareja actual';
  @override
  String get offspring => 'Descendencia';
  @override
  String get hatched => 'Eclosionado';
  @override
  String get fledged => 'Salió del nido';
  @override
  String get died => 'Fallecido';
  @override
  String get status => 'Estado';
  @override
  String get price => 'Precio';
  @override
  String get bought => 'Comprado';
  @override
  String get sold => 'Vendido';
  @override
  String get bookings => 'Movimientos';
}

// Path: bird.profile.events
class _TranslationsBirdProfileEventsEs extends TranslationsBirdProfileEventsDe {
  _TranslationsBirdProfileEventsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get laid => 'Huevo puesto';
  @override
  String get hatched => 'Eclosionado';
  @override
  String get fledged => 'Salió del nido';
  @override
  String get bought => 'Comprado';
  @override
  String bought_from({required Object Name}) => 'Comprado a ${Name}';
  @override
  String get listed => 'Puesto a la venta';
  @override
  String get sold => 'Vendido';
  @override
  String sold_to({required Object Name}) => 'Vendido a ${Name}';
  @override
  String get brood => 'Cría iniciada';
  @override
  String brood_with({required Object Partner}) =>
      'Cría con ${Partner} iniciada';
  @override
  String get died => 'Fallecido';
}

// Path: bird.create.origin
class _TranslationsBirdCreateOriginEs extends TranslationsBirdCreateOriginDe {
  _TranslationsBirdCreateOriginEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get own => 'Cría propia';
  @override
  String get bought => 'Comprada';
  @override
  String get other => 'Otro';
}

// Path: common.sell.price
class _TranslationsCommonSellPriceEs extends TranslationsCommonSellPriceDe {
  _TranslationsCommonSellPriceEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get kFinal => 'Precio de venta real';
  @override
  String get asking => 'Precio de venta deseado';
}

// Path: export.format.csv
class _TranslationsExportFormatCsvEs extends TranslationsExportFormatCsvDe {
  _TranslationsExportFormatCsvEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'CSV';
  @override
  String get description => 'Para Excel y hojas de cálculo';
}

// Path: export.format.pdf
class _TranslationsExportFormatPdfEs extends TranslationsExportFormatPdfDe {
  _TranslationsExportFormatPdfEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'PDF';
  @override
  String get description => 'Para imprimir y compartir';
}

// Path: export.header.layout
class _TranslationsExportHeaderLayoutEs
    extends TranslationsExportHeaderLayoutDe {
  _TranslationsExportHeaderLayoutEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get logo_left => 'Logotipo a la izquierda';
  @override
  String get centered => 'Centrado';
  @override
  String get address_left_logo_right =>
      'Dirección a la izquierda, logotipo a la derecha';
}

// Path: export.header.logo_size
class _TranslationsExportHeaderLogoSizeEs
    extends TranslationsExportHeaderLogoSizeDe {
  _TranslationsExportHeaderLogoSizeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Tamaño';
  @override
  String get small => 'Pequeño';
  @override
  String get medium => 'Mediano';
  @override
  String get large => 'Grande';
}

// Path: export.presets.birds
class _TranslationsExportPresetsBirdsEs
    extends TranslationsExportPresetsBirdsDe {
  _TranslationsExportPresetsBirdsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Resumen';
  @override
  String get sale => 'Lista de venta';
  @override
  String get full => 'Completo';
}

// Path: export.presets.breeding_pairs
class _TranslationsExportPresetsBreedingPairsEs
    extends TranslationsExportPresetsBreedingPairsDe {
  _TranslationsExportPresetsBreedingPairsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get overview => 'Resumen';
  @override
  String get full => 'Completo';
}

// Path: export.presets.finances
class _TranslationsExportPresetsFinancesEs
    extends TranslationsExportPresetsFinancesDe {
  _TranslationsExportPresetsFinancesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get bookings => 'Movimientos';
  @override
  String get full => 'Completo';
}

// Path: export.columns.bird
class _TranslationsExportColumnsBirdEs extends TranslationsExportColumnsBirdDe {
  _TranslationsExportColumnsBirdEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get ring_number => 'Número de anilla';
  @override
  String get species => 'Especie';
  @override
  String get color => 'Color';
  @override
  String get cage => 'Pajarera';
  @override
  String get sex => 'Sexo';
  @override
  String get laid_at => 'Puesto el';
  @override
  String get hatched_at => 'Eclosionado el';
  @override
  String get fledged_at => 'Volado el';
  @override
  String get born_at => 'Nacido el';
  @override
  String get died_at => 'Fallecido el';
  @override
  String get father => 'Padre';
  @override
  String get mother => 'Madre';
  @override
  String get breeder => 'Criador';
  @override
  String get breeder_number => 'Número de criador';
  @override
  String get owner => 'Propietario';
  @override
  String get owner_number => 'Número del propietario';
  @override
  String get bought_at => 'Comprado el';
  @override
  String get bought_price => 'Precio de compra';
  @override
  String get bought_from => 'Comprado a';
  @override
  String get sale_status => 'Estado de venta';
  @override
  String get asking_price => 'Precio solicitado';
  @override
  String get final_price => 'Precio final';
  @override
  String get sold_at => 'Vendido el';
  @override
  String get sold_to => 'Vendido a';
  @override
  String get notes => 'Notas';
}

// Path: export.columns.breeding_pair
class _TranslationsExportColumnsBreedingPairEs
    extends TranslationsExportColumnsBreedingPairDe {
  _TranslationsExportColumnsBreedingPairEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get father_ring => 'Padre (anilla)';
  @override
  String get father_species => 'Padre (especie)';
  @override
  String get mother_ring => 'Madre (anilla)';
  @override
  String get mother_species => 'Madre (especie)';
  @override
  String get cage => 'Pajarera';
  @override
  String get status => 'Estado';
  @override
  String get start => 'Inicio';
  @override
  String get end => 'Fin';
  @override
  String get broods => 'Nidadas';
  @override
  String get laid => 'Puestos';
  @override
  String get fertilized => 'Fecundados';
  @override
  String get hatched => 'Eclosionados';
  @override
  String get fledged => 'Volantones';
  @override
  String get notes => 'Notas';
}

// Path: export.columns.finance
class _TranslationsExportColumnsFinanceEs
    extends TranslationsExportColumnsFinanceDe {
  _TranslationsExportColumnsFinanceEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get date => 'Fecha';
  @override
  String get title => 'Título';
  @override
  String get category => 'Categoría';
  @override
  String get kind => 'Tipo';
  @override
  String get amount => 'Importe';
  @override
  String get bird => 'Pájaro';
  @override
  String get notes => 'Notas';
}

// Path: documents.types.profile
class _TranslationsDocumentsTypesProfileEs
    extends TranslationsDocumentsTypesProfileDe {
  _TranslationsDocumentsTypesProfileEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Ficha';
  @override
  String get description => 'Todos los datos maestros en una página';
  @override
  String get file_name => 'ficha';
}

// Path: documents.types.pedigree
class _TranslationsDocumentsTypesPedigreeEs
    extends TranslationsDocumentsTypesPedigreeDe {
  _TranslationsDocumentsTypesPedigreeEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Certificado de pedigrí';
  @override
  String get description => 'Árbol genealógico de tres generaciones';
  @override
  String get file_name => 'certificado_pedigri';
}

// Path: documents.types.sale_receipt
class _TranslationsDocumentsTypesSaleReceiptEs
    extends TranslationsDocumentsTypesSaleReceiptDe {
  _TranslationsDocumentsTypesSaleReceiptEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get label => 'Recibo de cesión';
  @override
  String get description => 'Recibo de venta o cesión';
  @override
  String get file_name => 'recibo_cesion';
}

// Path: account.online.plan.names
class _TranslationsAccountOnlinePlanNamesEs
    extends TranslationsAccountOnlinePlanNamesDe {
  _TranslationsAccountOnlinePlanNamesEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get free => 'Gratis';
  @override
  String get s => 'Plan S';
  @override
  String get m => 'Plan M';
  @override
  String get l => 'Plan L';
  @override
  String get internal => 'Interno';
}

// Path: account.online.duplicates.kinds
class _TranslationsAccountOnlineDuplicatesKindsEs
    extends TranslationsAccountOnlineDuplicatesKindsDe {
  _TranslationsAccountOnlineDuplicatesKindsEs._(TranslationsEs root)
      : this._root = root,
        super.internal(root);

  final TranslationsEs _root; // ignore: unused_field

  // Translations
  @override
  String get bird => 'Ave';
  @override
  String get contact => 'Contacto';
  @override
  String get species => 'Especie';
  @override
  String get color => 'Color';
}
