import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/contact_provider.dart';
import 'contact_form_page.dart';
import '../widgets/contact_item.dart';

class ContactListPage extends ConsumerWidget {
  const ContactListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contacts = ref.watch(contactListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Contact Keeper')),
      body: contacts.isEmpty
          ? const Center(child: Text('Belum ada kontak'))
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return ContactItem(contact: contact);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const ContactFormPage()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
