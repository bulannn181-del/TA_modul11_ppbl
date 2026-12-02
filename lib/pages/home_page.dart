import 'package:flutter/material.dart';
import '../services/report_service.dart';
import '../models/report.dart';
import 'report_form_page.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onAdd;

  const HomePage({super.key, required this.onAdd});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final service = ReportService();

  late Future<List<Report>> reports;

  @override
  void initState() {
    super.initState();
    reports = service.getReports();
  }

  void refreshData() {
    setState(() {
      reports = service.getReports();
    });
  }

  Future<void> openForm() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ReportFormPage()),
    );
    refreshData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SmartReport',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => refreshData(),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF087F8C),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, Warga!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Bantu ciptakan kota yang lebih baik dengan melaporkan kerusakan fasilitas publik.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Ringkasan Laporan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            FutureBuilder<List<Report>>(
              future: reports,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Text('Gagal memuat laporan');
                }

                final data = snapshot.data ?? [];

                final menunggu = data
                    .where((r) => r.status == 'Menunggu')
                    .length;

                final diproses = data
                    .where((r) => r.status == 'Diproses')
                    .length;

                final selesai = data.where((r) => r.status == 'Selesai').length;

                return Column(
                  children: [
                    Row(
                      children: [
                        _statCard('Total', data.length, Colors.blue),
                        const SizedBox(width: 10),
                        _statCard('Menunggu', menunggu, Colors.orange),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _statCard('Diproses', diproses, Colors.purple),
                        const SizedBox(width: 10),
                        _statCard('Selesai', selesai, Colors.green),
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 25),
            const Text(
              'Laporkan Kerusakan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Temukan fasilitas publik yang rusak? Segera buat laporan agar dapat ditindaklanjuti.',
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: openForm,
              icon: const Icon(Icons.add),
              label: const Text('Buat Laporan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF087F8C),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                color: color,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
