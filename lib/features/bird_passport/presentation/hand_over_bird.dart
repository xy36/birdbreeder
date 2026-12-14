import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_builder.dart';
import 'package:birdbreeder/features/bird_passport/presentation/passport_export_sheet.dart';
import 'package:birdbreeder/features/export/data/export_file_writer.dart';
import 'package:birdbreeder/features/export/domain/export_file_name.dart';
import 'package:birdbreeder/features/transfer/transfer_texts.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';

/// Whether this device can hand over by link: a server and a signed-in
/// account.
bool get canHandOverByLink =>
    s1.isRegistered<TransferService>() &&
    s1.isRegistered<AccountService>() &&
    s1<AccountService>().current != null;

/// Hands [bird] over as a passport file or by link (decisions B-30 to B-39a).
///
/// Asks for the contents. As a file: shares it and, once it left the app,
/// marks the bird as sold and books the income if the seller chose to. By
/// link: uploads the package and shows the code; marking and booking wait
/// until the buyer accepts (B-38a).
Future<void> handOverBird(BuildContext context, Bird bird) async {
  final cubit = context.read<BirdBreederCubit>();
  final currency = context.read<CurrencyCubit>().state;
  final router = context.router;
  final t = context.tr;
  final snackbar = s1.get<SnackbarService>();

  final choice = await showPassportExportSheet(
    context,
    bird,
    linkAvailable: canHandOverByLink,
  );
  if (choice == null) return;

  try {
    final now = DateTime.now();
    final price = choice.price;
    final passport = await PassportBuilder(
      cubit.state.birdBreederResources,
    ).build(
      bird: bird,
      options: choice.options,
      now: now,
      loadOriginal: _original,
      loadThumbnail: _thumbnail,
      price: price == null
          ? null
          : PassportPrice(amount: price, currency: currency),
    );
    final package = PassportCodec.encode(passport);
    if (choice.byLink) {
      final transfer = await s1<TransferService>().create(
        birdId: bird.id,
        package: package,
        preview: _preview(passport),
        options: {
          'passport': choice.options.toJson(),
          'seller': sellerActionsJson(
            (
              markSold: choice.markSold,
              incomeCategoryId: choice.incomeCategoryId,
              incomeTitle:
                  t.passport.export.income_title(Ring: bird.ringNumber ?? ''),
            ),
          ),
        },
        price: price,
        currency: price == null ? null : currency,
        previewPhoto: await _previewPhoto(passport),
      );
      await snackbar.showSuccess(t.transfer.events.created);
      await router.push(TransferShareRoute(transfer: transfer));
      return;
    }
    final file = await createShareableFile(
      package,
      name: '${_fileStem(bird, now)}$passportFileExtension',
      mimeType: 'application/zip',
    );
    final shared = ExportFileWriter.wasShared(
      await ExportFileWriter.share(file),
    );
    if (!shared) return;

    if (choice.markSold) {
      await cubit.updateBird(
        bird.copyWith(
          saleStatus: SaleStatus.sold,
          soldAt: bird.soldAt ?? now,
          finalPrice: price ?? bird.finalPrice,
        ),
      );
    }
    final category = choice.incomeCategoryId;
    if (category != null && price != null) {
      await cubit.addFinances(
        Finance(
          id: '',
          categoryId: category,
          amount: price,
          title: t.passport.export.income_title(Ring: bird.ringNumber ?? ''),
          birdId: bird.id,
          date: now,
        ),
      );
    }
    await snackbar.showSuccess(t.passport.export.shared);
  } on TransferException catch (e) {
    snackbar.showError(transferErrorText(t, e.error));
  } on Object catch (e, s) {
    developer.log(
      'Bird passport export failed',
      name: 'birdbreeder.passport',
      level: 1000,
      error: e,
      stackTrace: s,
    );
    snackbar.showError(t.passport.export.failed);
  }
}

/// What the public page and "My transfers" show before the package is opened.
Map<String, dynamic> _preview(BirdPassport passport) {
  final bird = passport.bird;
  return {
    'ring_number': bird.ringNumber,
    'species': bird.speciesName,
    'color': bird.colorName,
    'sex': bird.sex.name,
    'hatch_year': bird.hatchedAt?.year,
    'seller': passport.manifest.seller?.name,
    'ancestors': passport.ancestors.length,
  };
}

/// The small preview of the bird's first photo, if the passport carries one.
Future<Uint8List?> _previewPhoto(BirdPassport passport) async {
  final hash = passport.bird.images.firstOrNull;
  if (hash == null) return null;
  final bytes = await _thumbnail(hash);
  return bytes == null ? null : Uint8List.fromList(bytes);
}

String _fileStem(Bird bird, DateTime now) {
  final ring = bird.ringNumber?.trim() ?? '';
  final base = ring.isEmpty ? 'vogelpass' : 'vogelpass_$ring';
  return ExportFileName.suggest(
    ExportFileName.sanitize(base, fallback: 'vogelpass'),
    now: now,
  );
}

/// Photo bytes from the image store; photos are missing on the web.
Future<List<int>?> _original(String hash) async {
  try {
    return await (await ImageStore.get(hash))?.readAsBytes();
  } on Object {
    return null;
  }
}

Future<List<int>?> _thumbnail(String hash) async {
  try {
    return await (await ImageStore.thumbnail(hash))?.readAsBytes();
  } on Object {
    return null;
  }
}
