import 'package:material_ui/material_ui.dart';

import '../models/student_model.dart';
import '../widgets/card_widget.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<StudentModel> students = [
    StudentModel(fname: 'Vishnu', lname: 'Sharma', city: 'Kathmandu'),
    StudentModel(fname: 'Navaraj', lname: 'Pantha', city: 'Pokhara'),
    StudentModel(fname: 'Ganesh', lname: 'Adhikari', city: 'Chitwan'),
    StudentModel(fname: 'Sita', lname: 'Karki', city: 'Butwal'),
  ];

  void deleteWithAlert(int index) {
    final student = students[index];

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Delete ${student.fname} ${student.lname}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                students.removeAt(index);
              });
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Deleted ${student.fname} ${student.lname}'),
                ),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details'), centerTitle: true),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: students.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) => CardWidget(
          student: students[index],
          onDelete: () => deleteWithAlert(index),
        ),
      ),
    );
  }
}
