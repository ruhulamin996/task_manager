class StatusCount {
  final String status;
  final int count;

  StatusCount({required this.status, required this.count});

  factory StatusCount.fromJson(Map<String, dynamic> jsonData) {
    return StatusCount(
        status: jsonData['_id'],
        count: jsonData['sum']
    );
  }


}
