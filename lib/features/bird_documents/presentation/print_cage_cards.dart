import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/bird_documents/data/cage_cards_pdf.dart';
import 'package:birdbreeder/features/bird_documents/domain/cage_card.dart';
import 'package:birdbreeder/features/export/data/pdf_fonts.dart';
import 'package:birdbreeder/features/export/domain/export_file_name.dart';
import 'package:birdbreeder/features/export/domain/export_value_format.dart';
import 'package:birdbreeder/features/export/presentation/cubit/export_cubit.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';

/// Prints the cards of [cages] and hands the PDF to the share sheet, where
/// it can be printed, saved or sent.
///
/// One cage is named in the file; several get the plain document name.
Future<void> printCageCards(BuildContext context, List<Cage> cages) async {
  if (cages.isEmpty) return;
  final t = context.tr;
  final resources = context.read<BirdBreederCubit>().state.birdBreederResources;
  final breeder = resources.contacts.appUser;
  final stem = t.documents.cage_cards.file_name;
  final single = cages.length == 1 ? cages.single.name?.trim() : null;
  final base = single == null || single.isEmpty ? stem : '${stem}_$single';
  await context.read<ExportCubit>().exportDocument(
        fileName: ExportFileName.suggest(
          ExportFileName.sanitize(base, fallback: stem),
        ),
        buildBytes: () async => CageCardsPdf.build(
          cards: cageCards(cages: cages, resources: resources, t: t),
          t: t,
          fonts: await PdfFonts.load(),
          printedOn: ExportValueFormat.date(DateTime.now())!,
          footer: breeder == null
              ? null
              : [breeder.fullName, breeder.number]
                  .whereType<String>()
                  .where((s) => s.trim().isNotEmpty)
                  .join(' · '),
        ),
      );
}
