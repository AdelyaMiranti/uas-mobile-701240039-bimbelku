import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/jadwal_provider.dart';
import 'detail_screen.dart';
import 'home_screen.dart';
import 'form_screen.dart';
import 'profile_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});
  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  String hariDipilih = 'Senin';
  final hariList = ['Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu'];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JadwalProvider>(context);
    final data = provider.filterHari(hariDipilih);

    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF6),
      body: SafeArea(child: Column(children: [
        Expanded(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
          Row(children: [IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)), const Text('Daftar Semua Jadwal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 12),
          TextField(decoration: InputDecoration(hintText: 'Cari mata pelajaran, pengajar, ruangan...', suffixIcon: const Icon(Icons.search, color: Color(0xFF5A00D6)), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none))),
          const SizedBox(height: 12),
          SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: hariList.map((h) {
            bool active = h == hariDipilih;
            return GestureDetector(onTap: () => setState(() => hariDipilih = h), child: Container(margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), decoration: BoxDecoration(color: active ? const Color(0xFF5A00D6) : Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.black26)), child: Text(h, style: TextStyle(color: active ? Colors.white : Colors.black))));
          }).toList())),
          const SizedBox(height: 12),
          Expanded(child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: hariDipilih == 'Minggu'
            ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('🏖️', style: TextStyle(fontSize: 50)), SizedBox(height: 10), Text('Hari Minggu Libur!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text('Tidak ada jadwal bimbel')]))
            : data.isEmpty ? const Center(child: Text('Belum ada jadwal'))
            : ListView.separated(itemCount: data.length, separatorBuilder: (_, __) => const SizedBox(height: 24), itemBuilder: (_, i) {
                final j = data[i];
                return GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(jadwal: j))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${i + 1}.  ${j.hari} • ${j.jamMulai}'),
                  Text(j.mataPelajaran, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('${j.ruangan} • ${j.pengajar}'),
                ]));
              }))),
        ]))),
        Container(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12), decoration: const BoxDecoration(color: Color(0xFFD6D9F5), borderRadius: BorderRadius.vertical(top: Radius.circular(16))), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          GestureDetector(onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen())), child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: const Color(0xFF5A00D6), borderRadius: BorderRadius.circular(10)), child: const Text('Beranda', style: TextStyle(color: Colors.white)))),
          const Text('Jadwal'),
          GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormScreen())), child: const Text('Tambah')),
          GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())), child: const Text('Profil')),
        ])),
      ])),
    );
  }
}