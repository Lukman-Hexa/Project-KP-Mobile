class Laporan {
  final int id;
  final String kodeLaporan;
  final String judulLaporan;
  final String statusLaporan;
  final String lokasiKejadian;
  final String tanggal;
  final String deskripsiPengaduan;
  final Kecamatan kecamatan;
  final Kelurahan kelurahan;
  final List<DokumenLaporan> dokumen;
  final String jenisMasalah;

  Laporan({
    required this.id,
    required this.kodeLaporan,
    required this.judulLaporan,
    required this.statusLaporan,
    required this.lokasiKejadian,
    required this.tanggal,
    required this.deskripsiPengaduan,
    required this.kecamatan,
    required this.kelurahan,
    required this.dokumen,
    required this.jenisMasalah,
  });

  factory Laporan.fromJson(Map<String, dynamic> json) {
    // Dapatkan daftar dokumen, dan jika null, gunakan array kosong
    final List<dynamic>? dokumenJson = json['dokumen'];
    final List<DokumenLaporan> dokumen = dokumenJson != null 
        ? List<DokumenLaporan>.from(dokumenJson.map((x) => DokumenLaporan.fromJson(x)))
        : [];

    return Laporan(
      id: json['id'],
      kodeLaporan: json['kode_laporan'],
      judulLaporan: json['judul_laporan'],
      statusLaporan: json['status_laporan'],
      lokasiKejadian: json['lokasi_kejadian'],
      tanggal: json['tanggal'],
      deskripsiPengaduan: json['deskripsi_pengaduan'],
      kecamatan: Kecamatan.fromJson(json['kecamatan']),
      kelurahan: Kelurahan.fromJson(json['kelurahan']),
      dokumen: dokumen, // Gunakan daftar dokumen yang sudah diperiksa null
      jenisMasalah: json['jenis_masalah'],
    );
  }
}

class Kecamatan {
  final int id;
  final String namaKecamatan;

  Kecamatan({required this.id, required this.namaKecamatan});

  factory Kecamatan.fromJson(Map<String, dynamic> json) {
    return Kecamatan(
      id: json['id'],
      namaKecamatan: json['nama_kecamatan'],
    );
  }
}

class Kelurahan {
  final int id;
  final String namaKelurahan;

  Kelurahan({required this.id, required this.namaKelurahan});

  factory Kelurahan.fromJson(Map<String, dynamic> json) {
    return Kelurahan(
      id: json['id'],
      namaKelurahan: json['nama_kelurahan'],
    );
  }
}

class DokumenLaporan {
  final int id;
  final String namaDokumen;
  final String pathFile;

  DokumenLaporan({
    required this.id,
    required this.namaDokumen,
    required this.pathFile,
  });

  factory DokumenLaporan.fromJson(Map<String, dynamic> json) {
    return DokumenLaporan(
      id: json['id'],
      namaDokumen: json['nama_dokumen'],
      pathFile: json['path_file'],
    );
  }
}