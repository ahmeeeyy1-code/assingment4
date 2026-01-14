import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_task_screen.dart';
import 'update_task_screen.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  final CollectionReference tasksCollection = FirebaseFirestore.instance.collection('tasks');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager')),
      body: StreamBuilder(
        stream: tasksCollection.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          var docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              Task task = Task.fromMap(docs[index].id, docs[index].data() as Map<String, dynamic>);
              return TaskTile(
                task: task,
                onChanged: (value) {
                  tasksCollection.doc(task.id).update({'isCompleted': value});
                },
                onDelete: () {
                  tasksCollection.doc(task.id).delete();
                },
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => UpdateTaskScreen(task: task)));
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddTaskScreen()));
        },
      ),
    );
  }
}
