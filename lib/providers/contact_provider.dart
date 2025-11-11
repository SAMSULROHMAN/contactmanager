import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/contact.dart';

// ✅ Gunakan "NotifierProvider" (bukan StateNotifierProvider lagi di v3)
final contactListProvider = NotifierProvider<ContactNotifier, List<Contact>>(() {
  return ContactNotifier();
});

class ContactNotifier extends Notifier<List<Contact>> {
  final _uuid = const Uuid();

  @override
  List<Contact> build() => [];

  void addContact(Contact contact) {
    final newContact = Contact(
      id: _uuid.v4(),
      name: contact.name,
      phone: contact.phone,
      address: contact.address,
      birthDate: contact.birthDate,
    );
    state = [...state, newContact];
  }

  void updateContact(Contact updated) {
    state = [
      for (final c in state)
        if (c.id == updated.id) updated else c
    ];
  }

  void deleteContact(String id) {
    state = state.where((c) => c.id != id).toList();
  }
}
