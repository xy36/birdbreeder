import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';

/// The message shown for [error].
String transferErrorText(Translations tr, TransferError error) {
  final errors = tr.transfer.errors;
  return switch (error) {
    TransferError.rateLimited => errors.rate_limited,
    TransferError.tooManyOpen => errors.too_many_open,
    TransferError.unknownCode => errors.unknown_code,
    TransferError.ownTransfer => errors.own_transfer,
    TransferError.notOpen => errors.not_open,
    TransferError.notLinked => errors.not_linked,
    TransferError.notSignedIn => errors.not_signed_in,
    TransferError.network => errors.network,
    TransferError.unknown => errors.unknown,
  };
}

/// "DE 123 · Kanarienvogel · 2025" from a transfer's preview.
String transferTitle(Map<String, dynamic> preview, String fallback) {
  final parts = [
    preview['ring_number'],
    preview['species'],
    preview['color'],
    preview['hatch_year'],
  ].whereType<Object>().map((p) => '$p'.trim()).where((p) => p.isNotEmpty);
  return parts.isEmpty ? fallback : parts.join(' · ');
}
