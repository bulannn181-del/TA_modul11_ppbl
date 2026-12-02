class Report {
  final int? id;
  final String? userId;
  final String title;
  final String category;
  final String location;
  final String description;
  final DateTime reportDate;
  final String status;

  Report({
    this.id,
    this.userId,
    required this.title,
    required this.category,
    required this.location,
    required this.description,
    required this.reportDate,
    this.status = 'Menunggu',
  });

  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'],
      userId: map['user_id'],
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      reportDate: DateTime.parse(map['report_date']),
      status: map['status'] ?? 'Menunggu',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'location': location,
      'description': description,
      'report_date':
          '${reportDate.year}-${reportDate.month.toString().padLeft(2, '0')}-${reportDate.day.toString().padLeft(2, '0')}',
      'status': status,
    };
  }
}
