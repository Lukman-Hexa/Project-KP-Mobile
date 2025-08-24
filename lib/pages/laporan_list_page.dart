import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/laporan.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';

class LaporanListPage extends StatefulWidget {
  const LaporanListPage({Key? key}) : super(key: key);

  @override
  _LaporanListPageState createState() => _LaporanListPageState();
}

class _LaporanListPageState extends State<LaporanListPage> {
  final ApiService apiService = ApiService();
  late Future<List<Laporan>> futureLaporans;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureLaporans = apiService.fetchPublicLaporans();
  }

  void _searchLaporans(String searchTerm) {
    setState(() {
      futureLaporans = apiService.fetchPublicLaporans(searchTerm: searchTerm);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( // AppBar ditambahkan kembali untuk tombol kembali
        title: const Text('Daftar Laporan', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF00796b),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari laporan...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _searchLaporans(_searchController.text),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
              onSubmitted: _searchLaporans,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Laporan>>(
              future: futureLaporans,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final laporans = snapshot.data!;
                  return ListView.builder(
                    itemCount: laporans.length,
                    itemBuilder: (context, index) {
                      final laporan = laporans[index];
                      return LaporanCard(laporan: laporan);
                    },
                  );
                } else {
                  return const Center(child: Text('Tidak ada laporan.'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LaporanCard extends StatefulWidget {
  final Laporan laporan;
  const LaporanCard({Key? key, required this.laporan}) : super(key: key);

  @override
  _LaporanCardState createState() => _LaporanCardState();
}

class _LaporanCardState extends State<LaporanCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.laporan.judulLaporan,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: widget.laporan.statusLaporan == 'selesai'
                          ? const Color(0xFF28a745)
                          : const Color(0xFF0079c1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.laporan.statusLaporan,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              if (_isExpanded)
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.laporan.deskripsiPengaduan,
                          textAlign: TextAlign.justify),
                      const SizedBox(height: 10),
                      _buildDetailItem('Tanggal', DateFormat('dd/MM/yyyy').format(DateTime.parse(widget.laporan.tanggal))),
                      _buildDetailItem('Lokasi Kejadian', widget.laporan.lokasiKejadian),
                      _buildDetailItem('Kecamatan', widget.laporan.kecamatan.namaKecamatan),
                      _buildDetailItem('Kelurahan', widget.laporan.kelurahan.namaKelurahan),
                      _buildDetailItem('Kategori', widget.laporan.jenisMasalah),
                      if (widget.laporan.dokumen.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        const Text('Nama Lampiran',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 5),
                        ...widget.laporan.dokumen.map((dokumen) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(dokumen.namaDokumen),
                              TextButton(
                                onPressed: () => launchUrl(
                                    Uri.parse(
                                        'http://your-laravel-app-url/storage/dokumen/${Uri.encodeComponent(dokumen.pathFile.split('/').last)}')),
                                child: const Text('Lihat File'),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: Text(': $value')),
        ],
      ),
    );
  }
}