import 'package:flutter/material.dart';
import '../models/jadwal.dart';
import '../services/database_helper.dart';

class JadwalProvider extends ChangeNotifier {
  List<Jadwal> _list = [];
  bool isLoading = false;
  String? errorMessage;

  List<Jadwal> get list => _list;

  Future<void> loadJadwal() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      _list = await DatabaseHelper.instance.getAllJadwal();

      if (_list.isEmpty) {
        await _isiDataAwal();
        _list = await DatabaseHelper.instance.getAllJadwal();
      }
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = 'Gagal memuat data: $e';
      notifyListeners();
    }
  }

  Future<void> _isiDataAwal() async {
    final awal = [
      Jadwal(hari: 'Senin', jamMulai: '14.00', jamSelesai: '15.30', mataPelajaran: 'Fisika', ruangan: 'Ruangan C', pengajar: 'Kak Andi', materi: 'Gerak Lurus', pengingatMenit: 30),
      Jadwal(hari: 'Selasa', jamMulai: '16.00', jamSelesai: '17.30', mataPelajaran: 'Kimia', ruangan: 'Ruangan D', pengajar: 'Kak Rina', materi: 'Asam Basa', pengingatMenit: 30),
      Jadwal(hari: 'Rabu', jamMulai: '15.30', jamSelesai: '17.00', mataPelajaran: 'IPS', ruangan: 'Ruangan B', pengajar: 'Kak Joko', materi: 'Sejarah Indonesia', pengingatMenit: 30),
      Jadwal(hari: 'Kamis', jamMulai: '15.00', jamSelesai: '16.30', mataPelajaran: 'Matematika', ruangan: 'Ruangan A', pengajar: 'Kak Budi', materi: 'Aljabar', pengingatMenit: 30),
      Jadwal(hari: 'Jumat', jamMulai: '13.00', jamSelesai: '14.30', mataPelajaran: 'Bahasa Inggris', ruangan: 'Ruangan A', pengajar: 'Kak Sari', materi: 'Tenses', pengingatMenit: 30),
      Jadwal(hari: 'Sabtu', jamMulai: '09.00', jamSelesai: '10.30', mataPelajaran: 'Bahasa Indonesia', ruangan: 'Ruangan B', pengajar: 'Kak Dewi', materi: 'Teks Eksposisi', pengingatMenit: 30),
    ];
    for (var j in awal) {
      await DatabaseHelper.instance.insertJadwal(j);
    }
  }

  List<Jadwal> jadwalHariIni(String hari) => _list.where((j) => j.hari.toLowerCase() == hari.toLowerCase()).toList();
  List<Jadwal> filterHari(String hari) => _list.where((j) => j.hari.toLowerCase() == hari.toLowerCase()).toList();

  Future<void> tambahJadwal(Jadwal j) async {
    await DatabaseHelper.instance.insertJadwal(j);
    await loadJadwal();
  }

  Future<void> ubahJadwal(Jadwal j) async {
    await DatabaseHelper.instance.updateJadwal(j);
    await loadJadwal();
  }

  Future<void> hapusJadwal(int? id) async {
    if (id == null) return;
    await DatabaseHelper.instance.deleteJadwal(id);
    await loadJadwal();
  }
}