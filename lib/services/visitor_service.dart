import 'package:flutter/material.dart';
import '../models/visitor.dart';

/// Provides visitor records to the app.
///
/// This currently serves local mock data with a simulated network delay,
/// structured so it's a straight swap to a real backend later:
/// replace the body of `fetchVisitors` / `submitVisitor` with an
/// http call to something like `/api/visitors`.
class VisitorService extends ChangeNotifier {
  final List<Visitor> _visitors = [
    Visitor(
      id: 'V001',
      name: 'Ankit Sharma',
      phone: '9876543210',
      purpose: 'Official Meeting',
      hostName: 'Insp. R. Verma',
      department: 'Cyber Cell',
      visitDate: DateTime.now().subtract(const Duration(hours: 2)),
      status: VisitorStatus.approved,
    ),
    Visitor(
      id: 'V002',
      name: 'Priya Nair',
      phone: '9123456780',
      purpose: 'Document Submission',
      hostName: 'ACP S. Rathore',
      department: 'Admin',
      visitDate: DateTime.now().subtract(const Duration(hours: 5)),
      status: VisitorStatus.pending,
    ),
    Visitor(
      id: 'V003',
      name: 'Rohit Malhotra',
      phone: '9988776655',
      purpose: 'Vendor Delivery',
      hostName: 'SI K. Yadav',
      department: 'Logistics',
      visitDate: DateTime.now().subtract(const Duration(days: 1)),
      status: VisitorStatus.rejected,
    ),
    Visitor(
      id: 'V004',
      name: 'Sneha Kapoor',
      phone: '9090909090',
      purpose: 'Interview',
      hostName: 'DCP A. Singh',
      department: 'HR',
      visitDate: DateTime.now().subtract(const Duration(days: 2)),
      status: VisitorStatus.approved,
    ),
  ];

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<Visitor> get visitors => List.unmodifiable(_visitors);

  int get pendingCount =>
      _visitors.where((v) => v.status == VisitorStatus.pending).length;
  int get approvedCount =>
      _visitors.where((v) => v.status == VisitorStatus.approved).length;
  int get totalCount => _visitors.length;

  Future<void> fetchVisitors() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 700));
    _isLoading = false;
    notifyListeners();
  }

  Visitor? getById(String id) {
    try {
      return _visitors.firstWhere((v) => v.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> submitVisitor(Visitor visitor) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    _visitors.insert(0, visitor);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateStatus(String id, VisitorStatus status) async {
    final index = _visitors.indexWhere((v) => v.id == id);
    if (index == -1) return;
    _visitors[index] = _visitors[index].copyWith(status: status);
    notifyListeners();
  }
}
