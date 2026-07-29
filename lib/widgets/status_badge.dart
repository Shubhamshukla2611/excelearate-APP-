import 'package:flutter/material.dart';
import '../models/visitor.dart';
import '../theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final VisitorStatus status;

  const StatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case VisitorStatus.approved:
        return AppColors.statusApproved;
      case VisitorStatus.pending:
        return AppColors.statusPending;
      case VisitorStatus.rejected:
        return AppColors.statusRejected;
    }
  }

  String get _label {
    switch (status) {
      case VisitorStatus.approved:
        return 'Approved';
      case VisitorStatus.pending:
        return 'Pending';
      case VisitorStatus.rejected:
        return 'Rejected';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withOpacity(0.4)),
      ),
      child: Text(
        _label,
        style: TextStyle(
          color: _color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
