import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'pages/contact_list_page.dart';

void main() {
  runApp(const ProviderScope(child: ContactKeeperApp()));
}

class ContactKeeperApp extends StatelessWidget {
  const ContactKeeperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact Keeper',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const ContactListPage(),
    );
  }
}
