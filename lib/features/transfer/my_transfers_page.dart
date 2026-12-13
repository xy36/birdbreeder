import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/transfer/transfer_texts.dart';
import 'package:birdbreeder/features/transfer/transfers_cubit.dart';
import 'package:birdbreeder/features/transfer/transfers_listener.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_reconciler.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';

/// Creates a [TransfersCubit] wired to the server and the local data.
TransfersCubit createTransfersCubit() {
  final service = s1<TransferService>();
  return TransfersCubit(
    service,
    reconciler: TransferReconciler(
      transfers: service,
      birds: s1<ICrudRepository<Bird>>(),
      contacts: s1<ICrudRepository<Contact>>(),
      finances: s1<ICrudRepository<Finance>>(),
    ),
  );
}

/// The seller's open and accepted transfers and the buyer's received ones.
@RoutePage()
class MyTransfersPage extends StatelessWidget {
  /// Creates the page.
  const MyTransfersPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => createTransfersCubit()..load(),
        child: TransfersListener(child: const MyTransfersView()),
      );
}

/// The two lists, separate from [MyTransfersPage] so tests can provide the
/// cubit.
class MyTransfersView extends StatelessWidget {
  /// Creates the view.
  const MyTransfersView({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.transfer.list;
    final state = context.watch<TransfersCubit>().state;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(tr.title),
          bottom: TabBar(
            tabs: [Tab(text: tr.tab_outgoing), Tab(text: tr.tab_received)],
          ),
        ),
        body: state.loading && state.outgoing.isEmpty && state.received.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
                children: [
                  _TransferList(
                    transfers: state.outgoing,
                    empty: tr.empty_outgoing,
                    outgoing: true,
                  ),
                  _TransferList(
                    transfers: state.received,
                    empty: tr.empty_received,
                    outgoing: false,
                  ),
                ],
              ),
      ),
    );
  }
}

class _TransferList extends StatelessWidget {
  const _TransferList({
    required this.transfers,
    required this.empty,
    required this.outgoing,
  });

  final List<ServerTransfer> transfers;
  final String empty;
  final bool outgoing;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TransfersCubit>();
    if (transfers.isEmpty) {
      return RefreshIndicator(
        onRefresh: cubit.load,
        child: ListView(
          children: [
            const SizedBox(height: 80),
            EmptyState(icon: AppIcons.transfers, title: empty),
          ],
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: cubit.load,
      child: ListView.builder(
        itemCount: transfers.length,
        itemBuilder: (context, index) => _TransferTile(
          transfer: transfers[index],
          outgoing: outgoing,
        ),
      ),
    );
  }
}

class _TransferTile extends StatelessWidget {
  const _TransferTile({required this.transfer, required this.outgoing});

  final ServerTransfer transfer;
  final bool outgoing;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.transfer.list;
    final busy = context.select((TransfersCubit c) => c.state.busy);
    final open = transfer.status == TransferStatus.open;
    final status = open
        ? tr.status_open(
            Date: context.formatDate(transfer.expiresAt.toLocal()),
          )
        : tr.status_accepted(
            Date: context.formatDate(transfer.acceptedAt?.toLocal()),
          );
    return ListTile(
      leading: Icon(open ? AppIcons.transfers : AppIcons.transferAccept),
      title: Text(transferTitle(transfer.preview, tr.unknown_bird)),
      subtitle: Text(status),
      trailing: outgoing
          ? (open
              ? Wrap(
                  children: [
                    IconButton(
                      tooltip: tr.show_code,
                      icon: const Icon(AppIcons.share),
                      onPressed: () => context.router
                          .push(TransferShareRoute(transfer: transfer)),
                    ),
                    IconButton(
                      tooltip: tr.revoke,
                      icon: const Icon(AppIcons.deleteOutline),
                      onPressed: busy ? null : () => _confirmRevoke(context),
                    ),
                  ],
                )
              : null)
          : TextButton(
              onPressed: busy
                  ? null
                  : () => context.read<TransfersCubit>().importAgain(transfer),
              child: Text(tr.import_again),
            ),
    );
  }

  Future<void> _confirmRevoke(BuildContext context) async {
    final tr = context.tr;
    final cubit = context.read<TransfersCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.transfer.list.revoke_title),
        content: Text(tr.transfer.list.revoke_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(tr.transfer.list.revoke),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.revoke(transfer.id);
  }
}
