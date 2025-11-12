import 'package:flutter/material.dart';
import '../data/exams.dart';
import '../widgets/exam_tile.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 211515'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: demoExams.length,
        itemBuilder: (context, index) {
          final exam = demoExams[index];
          return ExamTile(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
              );
            },
          );
        },
      ),
    );
  }
}
