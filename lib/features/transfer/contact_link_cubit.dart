import 'package:birdbreeder/services/transfer/transfer_service.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_link_cubit.freezed.dart';

/// Whether a contact is linked to an app account (issue #134).
@freezed
abstract class ContactLinkState with _$ContactLinkState {
  /// Creates the state; [linked] is null until the server answered.
  const factory ContactLinkState({
    bool? linked,
    @Default(false) bool busy,
  }) = _ContactLinkState;
}

/// One-off results for the UI.
@freezed
sealed class ContactLinkEvent with _$ContactLinkEvent {
  /// The contact was linked; the account shares [name] and [breederNumber].
  const factory ContactLinkEvent.linked({
    required String name,
    String? breederNumber,
  }) = ContactLinkLinked;

  /// The link was removed.
  const factory ContactLinkEvent.unlinked() = ContactLinkUnlinked;

  /// A call failed with [error].
  const factory ContactLinkEvent.failed(TransferError error) =
      ContactLinkFailed;
}

/// Links one contact to an app account by contact code, or removes the link.
class ContactLinkCubit extends Cubit<ContactLinkState>
    with BlocPresentationMixin<ContactLinkState, ContactLinkEvent> {
  /// Creates the cubit for the contact [contactId].
  ContactLinkCubit(this._service, this.contactId)
      : super(const ContactLinkState());

  final TransferService _service;

  /// The contact this cubit links.
  final String contactId;

  /// Asks the server whether the contact is linked.
  Future<void> load() => _run(() async {
        final links = await _service.linkedContacts();
        emit(state.copyWith(linked: links.contains(contactId)));
      });

  /// Links the contact to the account with contact [code].
  Future<void> link(String code) => _run(() async {
        final profile = await _service.linkContact(contactId, code);
        emit(state.copyWith(linked: true));
        emitPresentation(
          ContactLinkEvent.linked(
            name: profile.name,
            breederNumber: profile.breederNumber,
          ),
        );
      });

  /// Removes the link.
  Future<void> unlink() => _run(() async {
        await _service.unlinkContact(contactId);
        emit(state.copyWith(linked: false));
        emitPresentation(const ContactLinkEvent.unlinked());
      });

  Future<void> _run(Future<void> Function() call) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    try {
      await call();
    } on TransferException catch (error) {
      emitPresentation(ContactLinkEvent.failed(error.error));
    } finally {
      if (!isClosed) emit(state.copyWith(busy: false));
    }
  }
}

/// The signed-in account's own contact code.
@freezed
abstract class ContactCodeState with _$ContactCodeState {
  /// Creates the state; neither [code] nor [error] while loading.
  const factory ContactCodeState({String? code, TransferError? error}) =
      _ContactCodeState;
}

/// Loads the own contact code, sharing [profile] with whoever enters it.
class ContactCodeCubit extends Cubit<ContactCodeState> {
  /// Creates the cubit.
  ContactCodeCubit(this._service, this.profile)
      : super(const ContactCodeState());

  final TransferService _service;

  /// Name and breeder number breeders see after entering the code.
  final BuyerProfile profile;

  /// Fetches the code, creating it on first use.
  Future<void> load() async {
    emit(const ContactCodeState());
    try {
      emit(ContactCodeState(code: await _service.myContactCode(profile)));
    } on TransferException catch (error) {
      emit(ContactCodeState(error: error.error));
    }
  }
}
