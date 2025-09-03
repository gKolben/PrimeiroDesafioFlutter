import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Task {
  String name;
  String status;

  Task({required this.name, required this.status});
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tarefas',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: TaskScreen(),
    );
  }
}

class TaskScreen extends StatefulWidget {
  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final List<Task> tasks = [];
  final TextEditingController nameController = TextEditingController();
  String selectedStatus = 'Pendente';

  void _addTask() {
    if (nameController.text.isNotEmpty) {
      setState(() {
        tasks.add(Task(
          name: nameController.text,
          status: selectedStatus,
        ));
        nameController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Tarefas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Nome da Tarefa',
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: selectedStatus,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedStatus = newValue!;
                      });
                    },
                    items: <String>['Pendente', 'Concluída']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: _addTask,
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(tasks[index].name),
                    subtitle: Text('Status: ${tasks[index].status}'),
                    trailing: tasks[index].status == 'Pendente'
                        ? Icon(Icons.hourglass_empty)
                        : Icon(Icons.check_circle),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}