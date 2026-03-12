import 'package:flutter/material.dart';

void main() {
  runApp(const CGPACalculatorApp());
}

class CGPACalculatorApp extends StatelessWidget {
  const CGPACalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CGPA Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CGPACalculatorScreen(),
    );
  }
}

class CGPACalculatorScreen extends StatefulWidget {
  const CGPACalculatorScreen({super.key});

  @override
  State<CGPACalculatorScreen> createState() => _CGPACalculatorScreenState();
}

class Course {
  TextEditingController nameController;
  TextEditingController marksController = TextEditingController();
  TextEditingController totalGradeController = TextEditingController();

  Course({String name = ""})
      : nameController = TextEditingController(text: name);

  void dispose() {
    nameController.dispose();
    marksController.dispose();
    totalGradeController.dispose();
  }
}

class _CGPACalculatorScreenState extends State<CGPACalculatorScreen> {
  final List<Course> _courses = [
    Course(name: "Data structure"),
    Course(name: " Applied Physics"),
    Course(name: "Information Technology"),
    Course(name: "calculus"),
  ];

  double _cgpa = 0.0;

  void _addCourse() {
    setState(() {
      _courses.add(Course());
    });
  }

  void _removeCourse(int index) {
    setState(() {
      if (_courses.length > 1) {
        _courses[index].dispose();
        _courses.removeAt(index);
      }
    });
  }

  void _calculateCGPA() {
    double totalWeightedPoints = 0;
    double totalCredits = 0;

    for (var course in _courses) {
      double marks = double.tryParse(course.marksController.text) ?? 0;
      double weight = double.tryParse(course.totalGradeController.text) ?? 0;

      totalWeightedPoints += marks * weight;
      totalCredits += weight;
    }

    setState(() {
      if (totalCredits > 0) {
        _cgpa = totalWeightedPoints / totalCredits;
      } else {
        _cgpa = 0.0;
      }
    });
  }

  @override
  void dispose() {
    for (var course in _courses) {
      course.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CGPA Calculator'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _courses.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _courses[index].nameController,
                                  decoration: const InputDecoration(
                                    labelText: 'Subject Name',
                                    prefixIcon: Icon(Icons.book),
                                    border: UnderlineInputBorder(),
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _removeCourse(index),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _courses[index].marksController,
                                  decoration: const InputDecoration(
                                    labelText: 'Obtain GPA',
                                    hintText: 'e.g. 3.5',
                                    border: OutlineInputBorder(),
                                  ),
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  controller: _courses[index].totalGradeController,
                                  decoration: const InputDecoration(
                                    labelText: 'Credit Hours',
                                    hintText: 'e.g. 3',
                                    border: OutlineInputBorder(),
                                  ),
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text(
                    'Your CGPA',
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    _cgpa.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _addCourse,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Subject'),
                ),
                ElevatedButton.icon(
                  onPressed: _calculateCGPA,
                  icon: const Icon(Icons.calculate),
                  label: const Text('Calculate'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
