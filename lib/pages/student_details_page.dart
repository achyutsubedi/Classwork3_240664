import 'package:material_ui/material_ui.dart';

class Student {
  final String name;
  final String id;
  final String course;
  const Student(this.name, this.id, this.course);
}

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  // Sample data
  final List<Student> _students = [
    const Student('Aarav Basnet', 'ST-001', 'Computer Science'),
    const Student('Mayalu Thapa', 'ST-002', 'Information Technology'),
    const Student('Unish Rai', 'ST-003', 'Software Engineering'),
  ];

  /// Shows an AlertDialog; deletes the student only if "Delete" is pressed.
  Future<void> _confirmDelete(int index) async {
    final student = _students[index];
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Are you sure you want to delete ${student.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _students.removeAt(index));
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${student.name} deleted')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Student details')),
      body: _students.isEmpty
          ? const Center(child: Text('No students'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _students.length,
              itemBuilder: (context, i) {
                final s = _students[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: scheme.primaryContainer,
                      child: Text(s.name[0]),
                    ),
                    title: Text(s.name),
                    subtitle: Text('${s.id} · ${s.course}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _confirmDelete(i),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
