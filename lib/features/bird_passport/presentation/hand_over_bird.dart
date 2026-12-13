import 'dart:developer' as developer;

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_builder.dart';
import 'package:birdbreeder/features/bird_passport/presentation/passport_export_sheet.dart';
import 'package:birdbreeder/features/export/data/export_file_writer.dart';
import 'package:birdbreeder/features/export/domain/export_file_name.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/cubits/currency_cubit/currency_cubit.dart';

/// Hands [bird] over as a passport file (decisions B-30 to B-36).
///
/// Asks for the contents, shares the file and, once it left the app, marks
/// the bird as sold and books the income if the seller chose to.
Future<void> handOverBird(BuildContext context, Bird bird) async {
  final cubit = context.read<BirdBreederCubit>();
  final currency = context.read<CurrencyCubit>().state;
  final t = context.tr;
  final snackbar = s1.get<SnackbarService>();

  final choice = await showPassportExportSheet(context, bird);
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
    final file = await createShareableFile(
      PassportCodec.encode(passport),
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
