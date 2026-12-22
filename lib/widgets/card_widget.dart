import 'package:material_ui/material_ui.dart';

import '../models/student_model.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.student, required this.onDelete});

  final StudentModel student;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text(student.fname.characters.first)),
        title: Text('${student.fname} ${student.lname}'),
        subtitle: Text(student.city),
        trailing: IconButton(
          tooltip: 'Delete',
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
