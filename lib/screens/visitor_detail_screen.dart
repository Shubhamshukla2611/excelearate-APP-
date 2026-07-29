import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/visitor.dart';
import '../services/visitor_service.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class VisitorDetailScreen extends StatelessWidget {
  final String visitorId;

  const VisitorDetailScreen({super.key, required this.visitorId});

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<VisitorService>();
    final visitor = service.getById(visitorId);

    if (visitor == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Visitor Details')),
        body: const Center(child: Text('Visitor not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Visitor Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: Text(
                        visitor.name[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(visitor.name,
                        style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    StatusBadge(status: visitor.status),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 6),
                child: Column(
                  children: [
                    _infoRow(Icons.badge_outlined, 'Visitor ID', visitor.id),
                    const Divider(height: 1),
                    _infoRow(Icons.phone_outlined, 'Phone', visitor.phone),
                    const Divider(height: 1),
                    _infoRow(Icons.info_outline, 'Purpose of Visit',
                        visitor.purpose),
                    const Divider(height: 1),
                    _infoRow(Icons.apartment_outlined, 'Department',
                        visitor.department),
                    const Divider(height: 1),
                    _infoRow(
                        Icons.person_pin_outlined, 'Host', visitor.hostName),
                    const Divider(height: 1),
                    _infoRow(
                      Icons.calendar_today_outlined,
                      'Visit Date & Time',
                      DateFormat('dd MMM yyyy, hh:mm a')
                          .format(visitor.visitDate),
                    ),
                  ],
                ),
              ),
            ),
            if (visitor.status == VisitorStatus.pending) ...[
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        service.updateStatus(
                            visitor.id, VisitorStatus.rejected);
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.close, color: Colors.red),
                      label: const Text('Reject',
                          style: TextStyle(color: Colors.red)),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                        side: const BorderSide(color: Colors.red),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        service.updateStatus(
                            visitor.id, VisitorStatus.approved);
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.check),
                      label: const Text('Approve'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.statusApproved,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
