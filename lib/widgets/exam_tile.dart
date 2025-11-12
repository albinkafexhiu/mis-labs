import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../data/exams.dart';

class ExamTile extends StatelessWidget {
  final Exam exam;
  final VoidCallback? onTap;

  const ExamTile({super.key, required this.exam, this.onTap});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);
    final accent = isPast
        ? Colors.grey.shade400
        : Theme.of(context).colorScheme.primary;

    return Card(
      elevation: 1.5,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            // Left accent bar
            Container(width: 4, height: 84, color: accent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.course,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formatDateTime(exam.dateTime),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isPast ? Colors.grey.shade600 : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${exam.classroom} • ${exam.professor}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (exam.notes.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        exam.notes,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.chevron_right, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
