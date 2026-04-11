import 'package:flutter/material.dart';
import '../services/db_service.dart';
import '../screens/add_medicine_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final db = DBService();
  List medicines = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    medicines = await db.getMedicines();
    setState(() {});
  }

  void deleteItem(int id) async {
    await db.deleteMedicine(id);
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Medicine Reminder")),
      body: medicines.isEmpty
          ? const Center(child: Text("No medicines added"))
          : ListView.builder(
              itemCount: medicines.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(medicines[index]['name']),
                    subtitle: Text(
                        "${medicines[index]['dosage']} - ${medicines[index]['time']} (${medicines[index]['days']} days)"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () =>
                          deleteItem(medicines[index]['id']),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => AddMedicineScreen()),
          );
          loadData();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}