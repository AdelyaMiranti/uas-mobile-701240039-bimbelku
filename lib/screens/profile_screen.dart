import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String nama = 'Del';
  String email = 'del@bimbelku.com';
  String telepon = '0812-3456-7890';
  String kelas = 'Kelas 12 - IPA';

  void editProfil() {
    final namaC = TextEditingController(text: nama);
    final emailC = TextEditingController(text: email);
    final telpC = TextEditingController(text: telepon);
    final kelasC = TextEditingController(text: kelas);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Profil'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: namaC, decoration: const InputDecoration(labelText: 'Nama')),
              TextField(controller: emailC, decoration: const InputDecoration(labelText: 'Email')),
              TextField(controller: telpC, decoration: const InputDecoration(labelText: 'Telepon')),
              TextField(controller: kelasC, decoration: const InputDecoration(labelText: 'Kelas')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A00D6)),
            onPressed: () {
              setState(() {
                nama = namaC.text;
                email = emailC.text;
                telepon = telpC.text;
                kelas = kelasC.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil berhasil diubah!')));
            },
            child: const Text('Simpan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF6),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
                  const Text('Profil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const CircleAvatar(radius: 50, backgroundColor: Color(0xFF5A00D6), child: Icon(Icons.person, size: 60, color: Colors.white)),
            const SizedBox(height: 12),
            Text(nama, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Pelajar BimbelKu', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                child: Column(
                  children: [
                    _row(Icons.person_outline, 'Nama', nama),
                    _row(Icons.email_outlined, 'Email', email),
                    _row(Icons.phone_outlined, 'Telepon', telepon),
                    _row(Icons.school_outlined, 'Kelas', kelas),
                    const Spacer(),
                    SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A00D6), padding: const EdgeInsets.symmetric(vertical: 14)), onPressed: editProfil, child: const Text('Edit Profil', style: TextStyle(color: Colors.white)))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(children: [Icon(icon, size: 28), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)), Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))]))]),
    );
  }
}