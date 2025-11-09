class StatusCountModel {
  final String status;
  final int count;

  StatusCountModel({required this.status, required this.count});

  factory StatusCountModel.fromJson(Map<String, dynamic> jsonData) {
    return StatusCountModel(
      status: jsonData['_id'],
      count: jsonData['sum'],
    );
  }
}
