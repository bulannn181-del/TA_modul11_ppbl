import '../config/supabase.dart';
import '../models/report.dart';

class ReportService {
  final supabase = SupabaseConfig.client;

  // Menampilkan laporan milik pengguna yang sedang login
  Future<List<Report>> getReports() async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('Silakan login terlebih dahulu');
    }

    final response = await supabase
        .from('reports')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return (response as List).map((item) => Report.fromMap(item)).toList();
  }

  // Menambahkan laporan
  Future<void> addReport(Report report) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('Silakan login terlebih dahulu');
    }

    await supabase.from('reports').insert({
      ...report.toMap(),
      'user_id': user.id,
    });
  }

  // Mengubah laporan milik pengguna
  Future<void> updateReport(Report report) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('Silakan login terlebih dahulu');
    }

    await supabase
        .from('reports')
        .update(report.toMap())
        .eq('id', report.id!)
        .eq('user_id', user.id);
  }

  // Menghapus laporan milik pengguna
  Future<void> deleteReport(int id) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      throw Exception('Silakan login terlebih dahulu');
    }

    await supabase.from('reports').delete().eq('id', id).eq('user_id', user.id);
  }
}
