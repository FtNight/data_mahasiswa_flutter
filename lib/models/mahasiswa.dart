class Mahasiswa {
  final int? id; // null saat data baru, diisi otomatis oleh SQLite
  final String nim;
  final String nama;
  final String prodi;
  final String? email;

  const Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.prodi,
    this.email,
  });

  // Objek -> Map, dipakai saat INSERT dan UPDATE
  Map<String, dynamic> toMap() {
    return {'id': id, 'nim': nim, 'nama': nama, 'prodi': prodi, 'email': email};
  }

  // Map -> Objek, dipakai saat SELECT
  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'] as int?,
      nim: map['nim'] as String,
      nama: map['nama'] as String,
      prodi: map['prodi'] as String,
      email: map['email'] as String?,
    );
  }
}
