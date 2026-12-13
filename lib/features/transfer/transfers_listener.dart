import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/transfer/transfer_texts.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:bloc_presentation/bloc_presentation.dart';

/// Shows transfer results and opens the import preview for a package.
class TransfersListener
    extends BlocPresentationListener<TransfersCubit, TransfersEvent> {
  /// Creates the listener.
  TransfersListener({super.key, super.child})
      : super(
          listener: (context, event) {
            final tr = context.tr;
            switch (event) {
              case TransfersFailed(:final error):
                context.snackError(transferErrorText(tr, error));
              case TransfersRevoked():
                context.snackSuccess(tr.transfer.list.revoked);
              case TransfersReconciled(:final count):
                context.snackSuccess(
                  tr.transfer.list.reconciled(Count: count),
                );
              case TransfersOpenImport(:final package):
                context.router.push(PassportImportRoute(package: package));
            }
          },
        );
}
