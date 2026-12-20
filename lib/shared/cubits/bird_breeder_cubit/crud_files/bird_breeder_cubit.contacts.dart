part of '../bird_breeder_cubit.dart';

extension BirdBreederCubitContactsX on BirdBreederCubit {
  Future<List<Contact>> fetchContacts() async {
    final res = await _contactsRepository.getAll();

    return res.asValue?.value ?? const [];
  }

  Future<void> reloadContacts() async {
    push(loading());

    final contacts = await fetchContacts();

    emitLoaded(contacts: contacts);
  }

  Future<Contact?> addContact(Contact contact) async {
    push(loading());

    final result = await _contactsRepository.create(contact);

    push(loaded());

    if (result.isError) {
      presentAddFailed();
      return null;
    }

    final created = result.asValue!.value;
    _addContactToState(created);

    if (created.isAppUser) {
      await _demoteOtherAppUsers(created.id);
    }

    return created;
  }

  Future<Contact?> updateContact(Contact contact) async {
    push(loading());

    final result = await _contactsRepository.update(contact.id, contact);

    push(loaded());

    if (result.isError) {
      presentUpdateFailed();
      return null;
    }

    final updated = result.asValue!.value;
    _updateContactInState(updated);

    if (updated.isAppUser) {
      await _demoteOtherAppUsers(updated.id);
    }

    return updated;
  }

  /// Ensures only one contact is flagged as the app user.
  ///
  /// Clears `isAppUser` on every contact except [keepId], persisting each change
  /// and updating the in-memory state.
  Future<void> _demoteOtherAppUsers(String keepId) async {
    final others = state.birdBreederResources.contacts
        .where((c) => c.isAppUser && c.id != keepId)
        .toList();

    for (final contact in others) {
      final demoted = contact.copyWith(isAppUser: false);
      final result = await _contactsRepository.update(contact.id, demoted);
      if (result.isValue) {
        _updateContactInState(result.asValue!.value);
      }
    }
  }

  /// Moves [contact] into the trash.
  Future<void> deleteContact(Contact contact) async {
    final moved = await _moveToTrash(
      TrashKind.contact,
      contact.id,
      _contactsRepository,
    );
    if (moved) _removeContactFromState(contact.id);
  }

  void _addContactToState(Contact contact) {
    final updated =
        _withAdded(state.birdBreederResources.contacts, contact, (e) => e.id);
    _emitUpdatedContacts(updated);
  }

  void _updateContactInState(Contact updatedContact) {
    final updated = state.birdBreederResources.contacts
        .map((c) => c.id == updatedContact.id ? updatedContact : c)
        .toList();

    _emitUpdatedContacts(updated);
  }

  void _removeContactFromState(String id) {
    final updated =
        state.birdBreederResources.contacts.where((c) => c.id != id).toList();

    _emitUpdatedContacts(updated);
  }

  void _emitUpdatedContacts(List<Contact> contacts) {
    emitLoaded(contacts: contacts);
  }

  // Getter
  List<Contact> get contacts => state.birdBreederResources.contacts;
}
