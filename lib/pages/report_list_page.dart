import 'package:flutter/material.dart';
import '../models/report.dart';
import '../services/report_service.dart';
import '../utils/helpers.dart';
import 'report_form_page.dart';

class ReportListPage extends StatefulWidget {
  const ReportListPage({super.key});

  @override
  State<ReportListPage> createState() => _ReportListPageState();
}

class _ReportListPageState extends State<ReportListPage> {
  final service = ReportService();
  late Future<List<Report>> reports;

  @override
  void initState() {
    super.initState();
    refreshData();
  }

  void refreshData() {
    reports = service.getReports();
  }

  Future<void> editReport(Report report) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ReportFormPage(report: report)),
    );

    if (mounted) {
      setState(refreshData);
    }
  }

  Future<void> deleteReport(Report report) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Laporan?'),
        content: const Text('Apakah kamu yakin ingin menghapus laporan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await service.deleteReport(report.id!);

      if (!mounted) return;

      setState(refreshData);
      AppHelpers.showMessage(context, 'Laporan berhasil dihapus');
    } catch (e) {
      if (mounted) {
        AppHelpers.showMessage(context, 'Gagal menghapus laporan: $e');
      }
    }
  }

  Future<void> addReport() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ReportFormPage()),
    );

    if (mounted) {
      setState(refreshData);
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Diproses':
        return Colors.orange;
      case 'Selesai':
        return Colors.green;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Laporan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addReport,
        backgroundColor: const Color(0xFF087F8C),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Report>>(
        future: reports,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Gagal mengambil data: ${snapshot.error}'),
            );
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.assignment_outlined, size: 70, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('Belum ada laporan'),
                  Text('Tekan tombol + untuk membuat laporan'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final report = data[index];

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              report.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                editReport(report);
                              } else if (value == 'delete') {
                                deleteReport(report);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(value: 'edit', child: Text('Edit')),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Hapus'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('Kategori: ${report.category}'),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 17,
                            color: Colors.grey,
                          ),
                          Expanded(child: Text(report.location)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(report.description),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(
                            label: Text(
                              report.status,
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: statusColor(report.status),
                          ),
                          Text(
                            AppHelpers.formatDate(report.reportDate),
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
