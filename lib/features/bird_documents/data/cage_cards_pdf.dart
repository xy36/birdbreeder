import 'dart:typed_data';

import 'package:birdbreeder/features/bird_documents/data/pdf_doc_widgets.dart';
import 'package:birdbreeder/features/bird_documents/domain/cage_card.dart';
import 'package:birdbreeder/features/export/data/pdf_fonts.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Prints cage cards, four to an A4 page, with dashed lines to cut along.
///
/// A card is a quarter page, A6 upright, so it fits the common card holders
/// on cage fronts. Everything on it is formatted beforehand; this only lays
/// the text out.
class CageCardsPdf {
  const CageCardsPdf._();

  static const int _perPage = 4;

  /// Builds the document for [cards].
  ///
  /// [footer] names the breeder at the foot of every card; [printedOn] is
  /// the date shown beside it.
  static Future<Uint8List> build({
    required List<CageCard> cards,
    required Translations t,
    required PdfFonts fonts,
    required String printedOn,
    String? footer,
  }) async {
    final document = pw.Document(theme: fonts.theme);
    for (var start = 0; start < cards.length; start += _perPage) {
      final page = cards.skip(start).take(_perPage).toList();
      document.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.zero,
          build: (_) => _sheet(
            [
              for (final card in page)
                _Card(
                  card: card,
                  t: t,
                  footer: footer,
                  printedOn: printedOn,
                ),
            ],
          ),
        ),
      );
    }
    return document.save();
  }

  /// Two by two cards over the cut lines.
  static pw.Widget _sheet(List<pw.Widget> cards) {
    pw.Widget cell(int index) => pw.Expanded(
          child: index < cards.length ? cards[index] : pw.SizedBox(),
        );
    return pw.Stack(
      children: [
        pw.Column(
          children: [
            for (final row in [0, 2])
              pw.Expanded(
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                  children: [cell(row), cell(row + 1)],
                ),
              ),
          ],
        ),
        pw.Positioned.fill(child: pw.CustomPaint(painter: _cutLines)),
      ],
    );
  }

  /// Dashed lines through the middle of the page, both ways.
  static void _cutLines(PdfGraphics canvas, PdfPoint size) {
    canvas
      ..setStrokeColor(PdfColors.grey400)
      ..setLineWidth(0.5)
      ..setLineDashPattern([4, 3])
      ..moveTo(size.x / 2, 0)
      ..lineTo(size.x / 2, size.y)
      ..moveTo(0, size.y / 2)
      ..lineTo(size.x, size.y / 2)
      ..strokePath();
  }
}

/// One quarter-page card: cage, pair and brood, the birds, room for notes.
class _Card extends pw.StatelessWidget {
  _Card({
    required this.card,
    required this.t,
    required this.printedOn,
    this.footer,
  });

  final CageCard card;
  final Translations t;
  final String printedOn;
  final String? footer;

  /// More birds than this make way for a "more" line.
  int get _maxBirds => card.pair == null ? 12 : 9;

  @override
  pw.Widget build(pw.Context context) {
    final tr = t.documents.cage_cards;
    final shown = card.birds.take(_maxBirds).toList();
    final hidden = card.birds.length - shown.length;
    return pw.Padding(
      padding: const pw.EdgeInsets.fromLTRB(26, 24, 26, 18),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _head(),
          if (card.pair case final pair?) ...[
            PdfDocWidgets.sectionHeader(tr.pair),
            pw.Padding(
              padding: const pw.EdgeInsets.fromLTRB(6, 3, 6, 0),
              child: pw.Text(
                pair,
                style: pw.TextStyle(
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            if (card.brood case final brood?)
              pw.Padding(
                padding: const pw.EdgeInsets.fromLTRB(6, 2, 6, 0),
                child: pw.Text(brood, style: const pw.TextStyle(fontSize: 9)),
              ),
          ],
          PdfDocWidgets.sectionHeader(
            '${tr.birds} (${card.birds.length})',
          ),
          if (card.birds.isEmpty)
            _muted(tr.empty)
          else ...[
            for (final bird in shown) _BirdLine(bird: bird),
            if (hidden > 0) _muted(tr.more(Count: hidden)),
          ],
          pw.Spacer(),
          PdfDocWidgets.sectionHeader(tr.notes),
          for (var i = 0; i < 3; i++)
            pw.Container(
              height: 16,
              decoration: const pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: PdfDocWidgets.border),
                ),
              ),
            ),
          pw.SizedBox(height: 6),
          pw.Row(
            children: [
              pw.Expanded(
                child: pw.Text(
                  footer ?? '',
                  maxLines: 1,
                  style: const pw.TextStyle(
                    fontSize: 7,
                    color: PdfDocWidgets.muted,
                  ),
                ),
              ),
              pw.Text(
                printedOn,
                style: const pw.TextStyle(
                  fontSize: 7,
                  color: PdfDocWidgets.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Cage name in large type, its type and place below, the occupancy
  /// opposite.
  pw.Widget _head() => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 4),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    card.name,
                    maxLines: 2,
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfDocWidgets.accent,
                    ),
                  ),
                  if (card.subtitle case final sub? when sub.isNotEmpty)
                    pw.Text(
                      sub,
                      style: const pw.TextStyle(
                        fontSize: 9,
                        color: PdfDocWidgets.muted,
                      ),
                    ),
                ],
              ),
            ),
            if (card.occupancy case final occupancy?)
              pw.Text(occupancy, style: const pw.TextStyle(fontSize: 9)),
          ],
        ),
      );

  pw.Widget _muted(String text) => pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(6, 3, 6, 0),
        child: pw.Text(
          text,
          style: const pw.TextStyle(fontSize: 9, color: PdfDocWidgets.muted),
        ),
      );
}

/// Ring in bold, then the sex and the details in a lighter voice.
class _BirdLine extends pw.StatelessWidget {
  _BirdLine({required this.bird});

  final CageCardBird bird;

  @override
  pw.Widget build(pw.Context context) => pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            bottom: pw.BorderSide(color: PdfDocWidgets.border, width: 0.5),
          ),
        ),
        child: pw.Row(
          children: [
            pw.SizedBox(
              width: 86,
              child: pw.Text(
                bird.ring,
                maxLines: 1,
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(
              width: 38,
              child: pw.Text(
                bird.sex ?? '',
                style: const pw.TextStyle(fontSize: 9),
              ),
            ),
            pw.Expanded(
              child: pw.Text(
                bird.details,
                maxLines: 1,
                style: const pw.TextStyle(
                  fontSize: 8,
                  color: PdfDocWidgets.muted,
                ),
              ),
            ),
          ],
        ),
      );
}
