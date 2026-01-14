import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class UpdateTaskScreen extends StatelessWidget {
  final Task task;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  DateTime? selectedDate;
  final CollectionReference tasksCollection = FirebaseFirestore.instance.collection('tasks');

  UpdateTaskScreen({required this.task})
      : titleController = TextEditingController(text: task.title),
        descriptionController = TextEditingController(text: task.description),
        selectedDate = task.dueDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Task')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: InputDecoration(labelText: 'Title')),
            TextField(controller: descriptionController, decoration: InputDecoration(labelText: 'Description')),
            SizedBox(height: 10),
            Row(
              children: [
                Text(selectedDate == null ? "No Due Date" : "Due: ${selectedDate!.toLocal().toString().split(' ')[0]}"),
                Spacer(),
                ElevatedButton(
                  child: Text("Pick Date"),
                  onPressed: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) selectedDate = picked;
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Update Task'),
              onPressed: () {
                tasksCollection.doc(task.id).update({
                  'title': titleController.text,
                  'description': descriptionController.text,
                  'dueDate': selectedDate?.toIso8601String(),
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
