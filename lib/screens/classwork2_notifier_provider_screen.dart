import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Student {
  final String name;
  final String gender;
  final String department;

  Student({required this.name, required this.gender, required this.department});
}

class StudentNotifier extends Notifier<List<Student>> {
  @override
  List<Student> build() => [];

  void addStudent(Student student) {
    state = [...state, student];
  }
}

final studentNotifierProvider =
    NotifierProvider<StudentNotifier, List<Student>>(StudentNotifier.new);

class Classwork2NotifierProviderScreen extends ConsumerStatefulWidget {
  const Classwork2NotifierProviderScreen({super.key});

  @override
  ConsumerState<Classwork2NotifierProviderScreen> createState() =>
      _Classwork2NotifierProviderScreenState();
}

class _Classwork2NotifierProviderScreenState
    extends ConsumerState<Classwork2NotifierProviderScreen> {
  final nameController = TextEditingController();

  String? selectedGender;
  String? selectedDepartment;

  void addStudent() {
    if (nameController.text.isEmpty ||
        selectedGender == null ||
        selectedDepartment == null) {
      return;
    }

    ref
        .read(studentNotifierProvider.notifier)
        .addStudent(
          Student(
            name: nameController.text,
            gender: selectedGender!,
            department: selectedDepartment!,
          ),
        );

    nameController.clear();
    selectedGender = null;
    selectedDepartment = null;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final students = ref.watch(studentNotifierProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple.shade800,
              Colors.deepPurple.shade400,
              Colors.purple.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // AppBar
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Classwork 2 - Notifier',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),

              // Name
              _textField(
                controller: nameController,
                label: 'Full Name',
                icon: Icons.person,
              ),

              const SizedBox(height: 16),

              // Gender
              _dropdown(
                label: 'Gender',
                icon: Icons.wc,
                value: selectedGender,
                items: const ['Male', 'Female', 'Other'],
                onChanged: (v) => setState(() => selectedGender = v),
              ),

              const SizedBox(height: 16),

              // Department
              _dropdown(
                label: 'Department',
                icon: Icons.business,
                value: selectedDepartment,
                items: const ['IT', 'CS', 'EC', 'ME', 'CE'],
                onChanged: (v) => setState(() => selectedDepartment = v),
              ),

              const SizedBox(height: 24),

              // Add Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: addStudent,
                    icon: const Icon(Icons.person_add),
                    label: const Text('Add Student'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Result
              Expanded(
                child: students.isEmpty
                    ? const Center(
                        child: Text(
                          'No Data',
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        itemCount: students.length,
                        itemBuilder: (_, index) {
                          final s = students[index];
                          return Card(
                            color: Colors.white.withValues(alpha: 0.15),
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            child: ListTile(
                              title: Text(
                                s.name,
                                style: const TextStyle(color: Colors.white),
                              ),
                              subtitle: Text(
                                '${s.gender} • ${s.department}',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: _decoration(label, icon),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required IconData icon,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: DropdownButtonFormField<String>(
        value: value,
        dropdownColor: Colors.deepPurple.shade700,
        style: const TextStyle(color: Colors.white),
        decoration: _decoration(label, icon),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      prefixIcon: Icon(icon, color: Colors.white70),
    );
  }
}
