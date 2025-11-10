import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_details_screen.dart';
import 'package:intl/intl.dart';


class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final dateFormatted = DateFormat('dd.MM.yyyy').format(exam.dateTime);
    final timeFormatted = DateFormat('HH:mm').format(exam.dateTime);
    final isPast = exam.dateTime.isBefore(DateTime.now());

    // Assign color based on subject index or name hash for variety
    final colors = [
      Colors.pinkAccent,
      Colors.orangeAccent,
      Colors.teal,
      Colors.deepPurpleAccent,
      Colors.indigoAccent,
      Colors.greenAccent,
      Colors.cyan,
      Colors.redAccent,
      Colors.amber,
      Colors.lightBlueAccent,
    ];
    final color = colors[exam.subjectName.hashCode % colors.length];

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.85), color.withOpacity(0.55)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          leading: Icon(
            isPast ? Icons.check_circle : Icons.schedule,
            color: Colors.white,
            size: 36,
          ),
          title: Text(
            exam.subjectName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              Text(
                '$dateFormatted  •  $timeFormatted',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              Text(
                'Простории: ${exam.rooms.join(', ')}',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        ),
      ),
    );
  }
}