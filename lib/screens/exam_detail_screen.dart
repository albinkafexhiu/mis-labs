import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../data/exams.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.course, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _row(context, 'Датум и време', formatDateTime(exam.dateTime)),
            const SizedBox(height: 10),
            _row(context, 'Училница', exam.classroom),
            const SizedBox(height: 10),
            _row(context, 'Професор', exam.professor),
            if (exam.notes.isNotEmpty) ...[
              const SizedBox(height: 10),
              _row(context, 'Забелешка', exam.notes),
            ],
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Назад'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: null,
                    child: Text(isPast ? 'Испитот е завршен' : 'Нареден испит'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value) {
    final labelStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w600,
      color: Colors.black87,
    );
    final valueStyle = Theme.of(context).textTheme.bodyMedium;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 140, child: Text('$label:', style: labelStyle)),
        Expanded(child: Text(value, style: valueStyle)),
      ],
    );
  }
}
