# 📱 Contact Keeper

Aplikasi **Contact Keeper** adalah aplikasi sederhana berbasis **Flutter** untuk menyimpan dan mengelola data kontak pribadi.  
Setiap kontak berisi informasi **nama**, **nomor telepon**, **alamat**, dan **tanggal lahir**, serta menampilkan **umur** yang dihitung otomatis dari tanggal lahir.

---

## 🧾 Fitur Utama
✅ Menampilkan daftar kontak dalam bentuk *ListView*  
✅ Menambah kontak baru melalui form input  
✅ Mengedit data kontak yang sudah ada  
✅ Menghapus kontak dengan dialog konfirmasi  
✅ Menghitung dan menampilkan umur secara otomatis  

---

## 🛠️ Teknologi yang Digunakan
- **Flutter** (Stable 3.9.0)  
- **Riverpod** (v3.0.3) – state management  
- **UUID** (v4.5.2) – untuk membuat ID unik  
- **Material Design 3** – tampilan modern dan clean  

---

## 🧩 Struktur Folder
```
lib/
├── main.dart
├── models/
│   └── contact.dart
├── providers/
│   └── contact_provider.dart
├── pages/
│   ├── contact_list_page.dart
│   └── contact_form_page.dart
└── widgets/
    └── contact_item.dart
```

---

## 🚀 Cara Menjalankan Proyek

### 1️⃣ Clone repository
```bash
git clone https://github.com/<username>/contact_keeper.git
cd contact_keeper
```

### 2️⃣ Install dependency
```bash
flutter pub get
```

### 3️⃣ Jalankan aplikasi
```bash
flutter run
```

---

## ⚙️ Dependency yang Digunakan
Tambahkan pada `pubspec.yaml`:
```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^3.0.3
  uuid: ^4.5.2
```

---

## 💡 Konsep Utama

Aplikasi ini menggunakan **Riverpod Notifier** untuk mengelola state daftar kontak secara reaktif.  
Data kontak disimpan dalam memori menggunakan `NotifierProvider<ContactNotifier, List<Contact>>`.  

Contoh singkat:
```dart
final contactListProvider = NotifierProvider<ContactNotifier, List<Contact>>(() {
  return ContactNotifier();
});

class ContactNotifier extends Notifier<List<Contact>> {
  final _uuid = const Uuid();

  @override
  List<Contact> build() => [];

  void addContact(Contact contact) {
    final newContact = contact.copyWith(id: _uuid.v4());
    state = [...state, newContact];
  }
}
```


## 📄 Lisensi
Proyek ini bersifat **open-source** dan dapat dikembangkan kembali untuk keperluan pembelajaran.
