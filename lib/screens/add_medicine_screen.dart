import 'package:flutter/material.dart';
import '../services/db_service.dart';
import '../services/notification_service.dart';

class AddMedicineScreen extends StatefulWidget {
  @override
  _AddMedicineScreenState createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final db = DBService();
  final nameController = TextEditingController();
  final dosageController = TextEditingController();
  TimeOfDay? selectedTime;
  int selectedDays = 1;

  void _selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (time != null) {
      setState(() => selectedTime = time);
    }
  }

  void saveMedicine() async {
    if (nameController.text.isEmpty ||
        dosageController.text.isEmpty ||
        selectedTime == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text("Saving medicine..."),
            ],
          ),
        );
      },
    );

    try {
      final medicineName = nameController.text;
      final dosage = dosageController.text;
      final time = selectedTime!.format(context);
      
      await db.insertMedicine({
        'name': medicineName,
        'dosage': dosage,
        'time': time,
        'days': selectedDays,
      });

      // Schedule daily notification at the specified time
      // Use medicine name as unique ID (hashCode)
      final notificationId = medicineName.hashCode.abs() % 10000;
      
      await NotificationService().scheduleMedicineNotification(
        id: notificationId,
        medicineName: medicineName,
        dosage: dosage,
        time: time,
        description: 'Time to take $medicineName',
      );

      // Close loading dialog
      if (mounted) {
        Navigator.pop(context); // Close loading dialog
      }

      // Wait a moment then go back to home
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (mounted) {
        Navigator.pop(context); // Go back to home screen
        
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("$medicineName saved! Notification scheduled for $time daily."),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      // Close loading dialog
      if (mounted) {
        Navigator.pop(context);
      }

      // Show error message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error saving medicine: $e"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Medicine")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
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
              const SizedBox(height: 16),
              
              // TIME PICKER
              GestureDetector(
                onTap: _selectTime,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(selectedTime != null
                          ? selectedTime!.format(context)
                          : "Select Time"),
                      const Icon(Icons.access_time),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // DAYS SELECTOR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Number of Days:"),
                  DropdownButton<int>(
                    value: selectedDays,
                    items: List.generate(30, (i) => i + 1)
                        .map((d) => DropdownMenuItem(
                              value: d,
                              child: Text('$d days'),
                            ))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => selectedDays = value ?? 1),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              ElevatedButton(
                onPressed: saveMedicine,
                child: const Text("Save"),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    dosageController.dispose();
    super.dispose();
  }
}