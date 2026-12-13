import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/jadwal_provider.dart';
import 'list_screen.dart';
import 'form_screen.dart';
import 'detail_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String getHariIni() {
    final hariList = ['Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu'];
    return hariList[DateTime.now().weekday - 1];
  }

  String getTanggalHariIni() {
    final now = DateTime.now();
    final hariList = ['Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu'];
    final bulanList = ['Jan','Feb','Mar','Apr','Mei','Jun','Jul','Agu','Sep','Okt','Nov','Des'];
    return '${hariList[now.weekday - 1]}, ${now.day} ${bulanList[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JadwalProvider>(context);
    final hariIni = getHariIni();
    final list = provider.jadwalHariIni(hariIni);

    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF6),
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: provider.isLoading
              ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [CircularProgressIndicator(color: Color(0xFF5A00D6)), SizedBox(height: 12), Text('Memuat jadwal...')]))
              : provider.errorMessage != null
                ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.error_outline, size: 60, color: Colors.red), const SizedBox(height: 12), Text(provider.errorMessage!, textAlign: TextAlign.center), const SizedBox(height: 12), ElevatedButton(onPressed: () => provider.loadJadwal(), child: const Text('Coba Lagi'))]))
                : SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('BimbelKu', style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Color(0xFF5A00D6))),
                    const Text('Pengingat Jadwal Bimbel', style: TextStyle(fontSize: 14, color: Colors.black54)),
                    const SizedBox(height: 20),
                    Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFF9DB4FF), borderRadius: BorderRadius.circular(12)), child: Row(children: [const Icon(Icons.calendar_month, color: Color(0xFF5A00D6), size: 32), const SizedBox(width: 10), Text('Jadwal Hari Ini •\n${getTanggalHariIni()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))])),
                    const SizedBox(height: 20),
                    Text('Jadwal Hari $hariIni', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    if (hariIni == 'Minggu')
                      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Column(children: [Text('🏖️', style: TextStyle(fontSize: 50)), SizedBox(height: 10), Text('Hari Ini Libur!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5A00D6))), SizedBox(height: 6), Text('Selamat berlibur!\nTidak ada jadwal bimbel hari ini.\nIstirahat dulu ya!', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.black54))]))
                    else if (list.isEmpty)
                      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Center(child: Text('Belum ada jadwal hari ini\nYuk tambah jadwal baru!', textAlign: TextAlign.center)))
                    else
                      ...list.map((j) => Padding(padding: const EdgeInsets.only(bottom: 12), child: GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(jadwal: j))), child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Container(height: 6, width: 70, decoration: BoxDecoration(color: const Color(0xFF5A00D6), borderRadius: BorderRadius.circular(3))),
                        const SizedBox(height: 10),
                        Text(j.jamMulai, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF5A00D6))),
                        Text(j.mataPelajaran, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Row(children: [Expanded(child: Text('📍 ${j.ruangan} • ${j.pengajar}', style: const TextStyle(fontSize: 13))), Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFD8C8FF), borderRadius: BorderRadius.circular(8)), child: const Text('Segera', style: TextStyle(color: Color(0xFF5A00D6))))]),
                      ]))))),
                  ])),
          ),
          _nav(context),
        ]),
      ),
    );
  }

  Widget _nav(BuildContext context) {
    return Container(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12), decoration: const BoxDecoration(color: Color(0xFFD6D9F5), borderRadius: BorderRadius.vertical(top: Radius.circular(16))), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      _item('Beranda', true, () {}),
      _item('Jadwal', false, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListScreen()))),
      _item('Tambah', false, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormScreen()))),
      _item('Profil', false, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
    ]));
  }
  Widget _item(String l, bool a, VoidCallback t) => GestureDetector(onTap: t, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: a ? const Color(0xFF5A00D6) : Colors.transparent, borderRadius: BorderRadius.circular(10)), child: Text(l, style: TextStyle(color: a ? Colors.white : Colors.black))));
}