import 'dart:developer' as developer;

import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_importer.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'passport_import_cubit.freezed.dart';
part 'passport_import_state.dart';

/// Reads a passport file, previews it and imports it.
class PassportImportCubit extends Cubit<PassportImportState>
    with BlocPresentationMixin<PassportImportState, PassportImportEvent> {
  /// Creates the cubit.
  ///
  /// [pickFile] returns the chosen file's bytes, or null when cancelled.
  /// [resources] and [ownContactId] read the buyer's current records.
  PassportImportCubit({
    required this.pickFile,
    required this.resources,
    required this.ownContactId,
    required this.importer,
    this.hasRoom,
  }) : super(const PassportImportState.idle());

  /// Lets the buyer choose a file.
  final Future<List<int>?> Function() pickFile;

  /// The buyer's records.
  final BirdBreederResources Function() resources;

  /// The buyer's own contact, who becomes the owner.
  final String? Function() ownContactId;

  /// Whether the plan has room for one more own bird (B-96); it does by
  /// default.
  final bool Function()? hasRoom;

  /// Writes the import.
  final PassportImporter importer;

  /// Asks for a file and shows its preview.
  Future<void> choose() async {
    final bytes = await pickFile();
    if (bytes == null) return;
    await open(bytes);
  }

  /// Shows the preview of the passport in [bytes].
  Future<void> open(List<int> bytes) async {
    emit(const PassportImportState.reading());
    try {
      final plan = PassportImportPlan.of(
        PassportCodec.decode(bytes),
        resources(),
      );
      emit(
        PassportImportState.preview(
          plan: plan,
          choices: PassportImportChoices(
            seller: switch (plan.seller) {
              final contact? => ExistingSellerContact(contact.id),
              null => const NewSellerContact(),
            },
            linked: plan.suggested.keys.toSet(),
          ),
        ),
      );
    } on PassportFormatException catch (e) {
      developer.log('Passport not readable: $e', name: 'birdbreeder.passport');
      emit(PassportImportState.problem(e.problem));
    }
  }

  void _update(PassportImportChoices Function(PassportImportChoices) change) {
    if (state case final PassportImportPreview preview) {
      emit(preview.copyWith(choices: change(preview.choices)));
    }
  }

  /// Links or unlinks a suggested match.
  void setLinked(String originId, {required bool linked}) => _update(
        (c) => _copy(
          c,
          linked: linked
              ? {...c.linked, originId}
              : ({...c.linked}..remove(originId)),
        ),
      );

  /// Records the seller as [seller].
  void setSeller(SellerChoice seller) =>
      _update((c) => _copy(c, seller: seller));

  /// Books the price in [categoryId], or nothing for null.
  void setExpense(String? categoryId, {String title = ''}) => _update(
        (c) => PassportImportChoices(
          seller: c.seller,
          linked: c.linked,
          expenseCategoryId: categoryId,
          expenseTitle: title,
        ),
      );

  /// Imports with the current choices.
  Future<void> confirm() async {
    final preview = state;
    if (preview is! PassportImportPreview || preview.importing) return;
    if (preview.plan.isAlreadyImported) return;
    if (!(hasRoom?.call() ?? true)) {
      emitPresentation(const PassportImportEvent.limitReached());
      return;
    }
    emit(preview.copyWith(importing: true));
    try {
      final bird = await importer.run(
        preview.plan,
        preview.choices,
        ownContactId: ownContactId(),
      );
      emit(const PassportImportState.idle());
      emitPresentation(PassportImportEvent.imported(bird));
    } on Object catch (e, s) {
      developer.log(
        'Passport import failed',
        name: 'birdbreeder.passport',
        level: 1000,
        error: e,
        stackTrace: s,
      );
      emit(preview.copyWith(importing: false));
      emitPresentation(const PassportImportEvent.failed());
    }
  }

  /// Back to choosing a file.
  void reset() => emit(const PassportImportState.idle());

  static PassportImportChoices _copy(
    PassportImportChoices choices, {
    Set<String>? linked,
    SellerChoice? seller,
  }) =>
      PassportImportChoices(
        seller: seller ?? choices.seller,
        linked: linked ?? choices.linked,
        expenseCategoryId: choices.expenseCategoryId,
        expenseTitle: choices.expenseTitle,
      );
}
