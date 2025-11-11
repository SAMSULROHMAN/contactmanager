class Contact {
  String id;
  String name;
  String phone;
  String address;
  DateTime birthDate;

  Contact({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.birthDate,
  });

  int get age {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month || 
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }
}
