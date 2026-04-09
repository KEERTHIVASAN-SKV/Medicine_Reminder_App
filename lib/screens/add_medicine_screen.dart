import 'package:flutter/material.dart';
import '../services/db_service.dart';
import '../services/notification_service.dart';

class AddMedicineScreen extends StatefulWidget {
  @override
  _AddMedicineScreenState createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final nameController = TextEditingController();
  final dosageController = TextEditingController();
  final timeController = TextEditingController();

  final db = DBService();

  void saveMedicine() async {
    if (nameController.text.isEmpty ||
        dosageController.text.isEmpty ||
        timeController.text.isEmpty) return;

    await db.insertMedicine({
      'name': nameController.text,
      'dosage': dosageController.text,
      'time': timeController.text,
    });

    // simple notification (instant)
    await NotificationService().showNotification(
      "Medicine Reminder",
      "Take ${nameController.text}",
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Medicine")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Medicine Name"),
            ),
            TextField(
              controller: dosageController,
              decoration: const InputDecoration(labelText: "Dosage"),
            ),
            TextField(
              controller: timeController,
              decoration: const InputDecoration(labelText: "Time (HH:MM)"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveMedicine,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}