enum VisitorStatus { pending, approved, rejected }

class Visitor {
  final String id;
  final String name;
  final String phone;
  final String purpose;
  final String hostName;
  final String department;
  final DateTime visitDate;
  final VisitorStatus status;

  Visitor({
    required this.id,
    required this.name,
    required this.phone,
    required this.purpose,
    required this.hostName,
    required this.department,
    required this.visitDate,
    required this.status,
  });

  Visitor copyWith({VisitorStatus? status}) {
    return Visitor(
      id: id,
      name: name,
      phone: phone,
      purpose: purpose,
      hostName: hostName,
      department: department,
      visitDate: visitDate,
      status: status ?? this.status,
    );
  }
}
