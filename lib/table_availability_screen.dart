import 'package:flutter/material.dart';

class TableAvailabilityScreen extends StatelessWidget {
  final List<Map<String, dynamic>> tables = [
    {"id": 1, "type": "Standard", "status": "Available", "capacity": 4},
    {"id": 2, "type": "VIP", "status": "Booked", "capacity": 2},
    {"id": 3, "type": "Family", "status": "Available", "capacity": 8},
    {"id": 4, "type": "Couple", "status": "Available", "capacity": 2},
    {"id": 5, "type": "Standard", "status": "Booked", "capacity": 4},
    {"id": 6, "type": "VIP", "status": "Available", "capacity": 6},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Table Availability"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.2,
          ),
          itemCount: tables.length,
          itemBuilder: (context, index) {
            final table = tables[index];
            bool isAvailable = table['status'] == "Available";
            return Card(
              elevation: 4,
              color: isAvailable ? Colors.green[50] : Colors.red[50],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.table_restaurant,
                    size: 40,
                    color: isAvailable ? Colors.green : Colors.red,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Table ${table['id']}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text("${table['type']} - ${table['capacity']} Seats"),
                  SizedBox(height: 4),
                  Text(
                    table['status'],
                    style: TextStyle(
                      color: isAvailable ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
