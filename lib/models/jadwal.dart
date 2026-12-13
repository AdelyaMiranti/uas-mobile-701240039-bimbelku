import 'dart:convert';

class Jadwal {
  int? id;
  String hari;
  String jamMulai;
  String jamSelesai;
  String mataPelajaran;
  String ruangan;
  String pengajar;
  String materi;
  int pengingatMenit;

  Jadwal({
    this.id,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.mataPelajaran,
    required this.ruangan,
    required this.pengajar,
    required this.materi,
    required this.pengingatMenit,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'hari': hari,
      'jamMulai': jamMulai,
      'jamSelesai': jamSelesai,
      'mataPelajaran': mataPelajaran,
      'ruangan': ruangan,
      'pengajar': pengajar,
      'materi': materi,
      'pengingatMenit': pengingatMenit,
    };
  }

  factory Jadwal.fromMap(Map<String, dynamic> map) {
    return Jadwal(
      id: map['id'],
      hari: map['hari'],
      jamMulai: map['jamMulai'],
      jamSelesai: map['jamSelesai'],
      mataPelajaran: map['mataPelajaran'],
      ruangan: map['ruangan'],
      pengajar: map['pengajar'],
      materi: map['materi'],
      pengingatMenit: map['pengingatMenit'],
    );
  }

  String toJson() => json.encode(toMap());
  factory Jadwal.fromJson(String source) => Jadwal.fromMap(json.decode(source));
}