import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/jadwal.dart';
import '../providers/jadwal_provider.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  final Jadwal jadwal;
  const DetailScreen({super.key, required this.jadwal});

  void hapus(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Jadwal?'),
        content: Text('Yakin mau hapus ${jadwal.mataPelajaran} hari ${jadwal.hari}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await Provider.of<JadwalProvider>(context, listen: false).hapusJadwal(jadwal.id);
              if (!context.mounted) return;
              Navigator.pop(context); // tutup dialog
              Navigator.pop(context); // balik ke list
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Jadwal berhasil dihapus!')));
            },
            child: const Text('Ya, Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9DB4FF),
      body: SafeArea(child: Column(children: [
        Row(children: [IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)), const Text('Detail Jadwal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
        const SizedBox(height: 20),
        const Icon(Icons.book, size: 80, color: Color(0xFF5A00D6)),
        Text(jadwal.mataPelajaran, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        Text('${jadwal.hari} • ${jadwal.jamMulai} - ${jadwal.jamSelesai}'),
        const SizedBox(height: 30),
        Expanded(child: Container(padding: const EdgeInsets.all(20), decoration: const BoxDecoration(color: Color(0xFFE8EAF6), borderRadius: BorderRadius.vertical(top: Radius.circular(24))), child: Column(children: [
          _row(Icons.calendar_month, jadwal.hari),
          _row(Icons.access_time, '${jadwal.jamMulai} - ${jadwal.jamSelesai}'),
          _row(Icons.location_on_outlined, jadwal.ruangan),
          _row(Icons.person_outline, jadwal.pengajar),
          _row(Icons.book_outlined, jadwal.materi.isEmpty ? '-' : jadwal.materi),
          _row(Icons.notifications_none, '${jadwal.pengingatMenit} menit sebelum'),
          const Spacer(),
          Row(children: [
            Expanded(child: OutlinedButton(style: OutlinedButton.styleFrom(foregroundColor: Colors.red), onPressed: () => hapus(context), child: const Text('Hapus'))),
            const SizedBox(width: 12),
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A00D6)), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormScreen(jadwalEdit: jadwal))), child: const Text('Edit', style: TextStyle(color: Colors.white)))),
          ]),
        ]))),
      ])),
    );
  }
  Widget _row(IconData i, String t) => Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Row(children: [Icon(i, size: 28), const SizedBox(width: 12), Expanded(child: Text(t, style: const TextStyle(fontSize: 16)))]));
}