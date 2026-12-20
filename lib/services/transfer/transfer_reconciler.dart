import 'dart:developer' as developer;

import 'package:async/async.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_importer.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';

/// The seller's own choices for a transfer, kept in its `options.seller`.
///
/// The buyer's app ignores them; only the seller's app reads them back once
/// the transfer is accepted (B-38a).
typedef SellerActions = ({
  bool markSold,
  String? incomeCategoryId,
  String incomeTitle,
});

/// Stores [actions] in the transfer options.
Map<String, dynamic> sellerActionsJson(SellerActions actions) => {
      'mark_sold': actions.markSold,
      'income_category_id': actions.incomeCategoryId,
      'income_title': actions.incomeTitle,
    };

SellerActions _sellerActions(Map<String, dynamic> options) {
  final json = options['seller'];
  final map = json is Map ? json : const <String, dynamic>{};
  return (
    markSold: map['mark_sold'] != false,
    incomeCategoryId: map['income_category_id'] as String?,
    incomeTitle: map['income_title'] as String? ?? '',
  );
}

/// Applies accepted transfers to the seller's local data (B-38a, B-38c).
///
/// For each accepted transfer the seller has not handled yet: the bird is
/// marked sold with date and price, the buyer becomes a contact if they shared
/// their details, the income is booked if the seller chose to, and the server
/// is told. Each step checks what is already there, so an interrupted run
/// repeats without doubling anything.
class TransferReconciler {
  /// Creates the reconciler.
  TransferReconciler({
    required this.transfers,
    required this.birds,
    required this.contacts,
    required this.finances,
  });

  /// The server.
  final TransferService transfers;

  /// Local birds.
  final ICrudRepository<Bird> birds;

  /// Local contacts.
  final ICrudRepository<Contact> contacts;

  /// Local bookings.
  final ICrudRepository<Finance> finances;

  Future<int>? _running;

  /// Handles all pending acceptances and returns how many were handled.
  ///
  /// A call while a run is in progress joins it instead of starting another,
  /// so the start-up trigger and "My transfers" cannot book twice.
  Future<int> run() =>
      _running ??= _runOnce().whenComplete(() => _running = null);

  Future<int> _runOnce() async {
    final pending = (await transfers.outgoing()).where(
      (t) => t.status == TransferStatus.accepted && t.sellerAckAt == null,
    );
    var handled = 0;
    for (final transfer in pending) {
      try {
        await _apply(transfer);
        await transfers.acknowledge(transfer.id);
        handled++;
      } on Object catch (error, stackTrace) {
        developer.log(
          'Could not apply accepted transfer ${transfer.id}',
          name: 'birdbreeder.transfer',
          level: 900,
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return handled;
  }

  Future<void> _apply(ServerTransfer transfer) async {
    final bird = (await birds.getById(transfer.birdId)).asValue?.value;
    // The seller may have deleted the bird meanwhile; still acknowledge.
    if (bird == null) return;
    final actions = _sellerActions(transfer.options);
    final buyerId = await _directContact(transfer.toContact) ??
        await _buyerContact(transfer.buyerProfile);
    if (buyerId != null && transfer.toContact == null) {
      await _link(buyerId, transfer.id);
    }
    final soldAt = transfer.acceptedAt ?? DateTime.now();
    final updated = switch (bird.saleStatus) {
      SaleStatus.sold => bird.copyWith(soldToId: bird.soldToId ?? buyerId),
      _ when actions.markSold => bird.copyWith(
          saleStatus: SaleStatus.sold,
          soldAt: bird.soldAt ?? soldAt,
          finalPrice: transfer.price ?? bird.finalPrice,
          soldToId: buyerId ?? bird.soldToId,
        ),
      _ => bird,
    };
    if (updated != bird) _value(await birds.update(bird.id, updated));
    await _bookIncome(transfer, actions, soldAt);
  }

  /// The linked contact a direct transfer went to, if it still exists.
  Future<String?> _directContact(String? id) async =>
      id == null ? null : (await contacts.getById(id)).asValue?.value.id;

  /// Links the buyer contact to the buyer's account, so the next transfer
  /// can go there directly (issue #134). A failure only costs that comfort.
  Future<void> _link(String contactId, String transferId) async {
    try {
      await transfers.linkContactFromTransfer(contactId, transferId);
    } on TransferException catch (error) {
      developer.log(
        'Could not link the buyer contact of transfer $transferId',
        name: 'birdbreeder.transfer',
        level: 900,
        error: error,
      );
    }
  }

  Future<String?> _buyerContact(Map<String, dynamic>? profile) async {
    final name = (profile?['name'] as String?)?.trim() ?? '';
    if (name.isEmpty) return null;
    final buyer = PassportSeller(
      name: name,
      breederNumber: profile?['breeder_number'] as String?,
    );
    final all = _value(await contacts.getAll());
    final match = PassportImportPlan.matchBreeder(buyer, all);
    if (match != null) return match.id;
    return _value(await contacts.create(PassportImporter.contactFor(buyer))).id;
  }

  Future<void> _bookIncome(
    ServerTransfer transfer,
    SellerActions actions,
    DateTime date,
  ) async {
    final category = actions.incomeCategoryId;
    final amount = transfer.price;
    if (category == null || amount == null) return;
    final booked = _value(await finances.getAll()).any(
      (f) =>
          f.birdId == transfer.birdId &&
          f.categoryId == category &&
          f.amount == amount,
    );
    if (booked) return;
    _value(
      await finances.create(
        Finance(
          id: '',
          categoryId: category,
          amount: amount,
          title: actions.incomeTitle,
          birdId: transfer.birdId,
          date: date,
        ),
      ),
    );
  }

  static T _value<T>(Result<T> result) => switch (result) {
        ValueResult(:final value) => value,
        ErrorResult(:final error) => throw StateError('$error'),
        _ => throw StateError('unexpected result'),
      };
}
