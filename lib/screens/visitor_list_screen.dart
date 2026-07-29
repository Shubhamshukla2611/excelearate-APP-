import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/visitor.dart';
import '../services/visitor_service.dart';
import '../theme/app_theme.dart';
import '../widgets/visitor_card.dart';
import 'visitor_detail_screen.dart';
import 'visitor_form_screen.dart';

class VisitorListScreen extends StatefulWidget {
  const VisitorListScreen({super.key});

  @override
  State<VisitorListScreen> createState() => _VisitorListScreenState();
}

class _VisitorListScreenState extends State<VisitorListScreen> {
  VisitorStatus? _filter;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VisitorService>().fetchVisitors();
    });
  }

  Widget _filterChip(String label, VisitorStatus? value) {
    final selected = _filter == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _filter = value),
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        backgroundColor: Colors.white,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<VisitorService>();
    final visitors = _filter == null
        ? service.visitors
        : service.visitors.where((v) => v.status == _filter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Visitor Requests')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const VisitorFormScreen()),
          );
        },
        backgroundColor: AppColors.accent,
        icon: const Icon(Icons.add),
        label: const Text('New Entry'),
      ),
      body: RefreshIndicator(
        onRefresh: () => service.fetchVisitors(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _filterChip('All', null),
                    _filterChip('Pending', VisitorStatus.pending),
                    _filterChip('Approved', VisitorStatus.approved),
                    _filterChip('Rejected', VisitorStatus.rejected),
                  ],
                ),
              ),
            ),
            Expanded(
              child: service.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : visitors.isEmpty
                      ? const Center(child: Text('No visitor records found'))
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                          itemCount: visitors.length,
                          itemBuilder: (context, index) {
                            final visitor = visitors[index];
                            return VisitorCard(
                              visitor: visitor,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => VisitorDetailScreen(
                                        visitorId: visitor.id),
                                  ),
                                );
                              },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
