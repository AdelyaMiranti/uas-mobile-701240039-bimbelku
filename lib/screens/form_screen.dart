import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/jadwal.dart';
import '../providers/jadwal_provider.dart';

class FormScreen extends StatefulWidget {
  final Jadwal? jadwalEdit;
  const FormScreen({super.key, this.jadwalEdit});
  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  String hari = 'Senin';
  bool pengingat = true;
  late TextEditingController jamC;
  late TextEditingController jamSelesaiC;
  late TextEditingController mapelC;
  late TextEditingController tempatC;
  late TextEditingController pengajarC;
  late TextEditingController materiC;

  @override
  void initState() {
    super.initState();
    final j = widget.jadwalEdit;
    hari = j?.hari ?? 'Senin';
    pengingat = (j?.pengingatMenit ?? 30) > 0;
    jamC = TextEditingController(text: j?.jamMulai ?? '15:00');
    jamSelesaiC = TextEditingController(text: j?.jamSelesai ?? '16:30');
    mapelC = TextEditingController(text: j?.mataPelajaran ?? '');
    tempatC = TextEditingController(text: j?.ruangan ?? '');
    pengajarC = TextEditingController(text: j?.pengajar ?? '');
    materiC = TextEditingController(text: j?.materi ?? '');
  }

  void simpan() async {
    if (!_formKey.currentState!.validate()) return;
    final j = Jadwal(
      id: widget.jadwalEdit?.id,
      hari: hari,
      jamMulai: jamC.text,
      jamSelesai: jamSelesaiC.text,
      mataPelajaran: mapelC.text,
      ruangan: tempatC.text,
      pengajar: pengajarC.text,
      materi: materiC.text,
      pengingatMenit: pengingat ? 30 : 0,
    );
    final provider = Provider.of<JadwalProvider>(context, listen: false);
    if (widget.jadwalEdit == null) {
      await provider.tambahJadwal(j);
    } else {
      await provider.ubahJadwal(j);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(widget.jadwalEdit == null ? 'Jadwal berhasil disimpan!' : 'Jadwal berhasil diubah!')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.jadwalEdit != null;
    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)), Text(isEdit ? 'Edit Jadwal Bimbel' : 'Tambah Jadwal Bimbel', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
              const SizedBox(height: 12),
              _label('Hari'),
              Container(padding: const EdgeInsets.symmetric(horizontal: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: DropdownButton<String>(value: hari, isExpanded: true, underline: const SizedBox(), items: ['Senin','Selasa','Rabu','Kamis','Jumat','Sabtu'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => hari = v!))),
              _label('Jam Mulai'), _field(jamC, 'Contoh: 15:00'),
              _label('Jam Selesai'), _field(jamSelesaiC, 'Contoh: 16:30'),
              _label('Mata Pelajaran'), _field(mapelC, 'Contoh: Matematika'),
              _label('Ruangan'), _field(tempatC, 'Contoh: Ruangan A'),
              _label('Pengajar'), _field(pengajarC, 'Contoh: Kak Budi'),
              _label('Materi (Opsional)'), _field(materiC, 'Masukkan materi...', wajib: false),
              _label('Pengingat'),
              Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: Row(children: [const Expanded(child: Text('30 menit sebelum')), Switch(value: pengingat, onChanged: (v) => setState(() => pengingat = v))])),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5A00D6), padding: const EdgeInsets.symmetric(vertical: 14)), onPressed: simpan, child: Text(isEdit ? 'Simpan Perubahan' : 'Simpan Jadwal', style: const TextStyle(color: Colors.white, fontSize: 16)))),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(bottom: 6, top: 12), child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)));
  Widget _field(TextEditingController c, String hint, {bool wajib = true}) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: TextFormField(controller: c, decoration: InputDecoration(border: InputBorder.none, hintText: hint), validator: wajib ? (v) { if (v == null || v.trim().isEmpty) return 'Wajib diisi!'; return null; } : null));
}