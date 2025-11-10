import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exams = [
      Exam(subjectName: 'Математика 1', dateTime: DateTime(2025, 1, 15, 10, 0), rooms: ['A1', 'A2']),
      Exam(subjectName: 'Програмирање', dateTime: DateTime(2025, 1, 18, 9, 0), rooms: ['B3']),
      Exam(subjectName: 'Бази на податоци', dateTime: DateTime(2025, 1, 22, 11, 0), rooms: ['C1']),
      Exam(subjectName: 'Оперативни системи', dateTime: DateTime(2025, 1, 25, 13, 0), rooms: ['B2']),
      Exam(subjectName: 'Алгоритми и структури на податоци', dateTime: DateTime(2025, 2, 1, 9, 30), rooms: ['C3']),
      Exam(subjectName: 'Компјутерски мрежи', dateTime: DateTime(2025, 2, 4, 10, 0), rooms: ['A4']),
      Exam(subjectName: 'Интернет технологии', dateTime: DateTime(2025, 2, 8, 12, 0), rooms: ['Lab 2']),
      Exam(subjectName: 'Софтверско инженерство', dateTime: DateTime(2025, 2, 12, 9, 0), rooms: ['B1']),
      Exam(subjectName: 'Вештачка интелигенција', dateTime: DateTime(2025, 2, 18, 10, 0), rooms: ['A5']),
      Exam(subjectName: 'Машинско учење', dateTime: DateTime(2025, 2, 25, 11, 30), rooms: ['Lab 1']),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3F51B5), Color(0xFF81D4FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  'Распоред за испити - 223251',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: exams.length,
                  itemBuilder: (context, index) => ExamCard(exam: exams[index]),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF448AFF), Color(0xFF82B1FF)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.school, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      'Вкупно испити: ${exams.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}