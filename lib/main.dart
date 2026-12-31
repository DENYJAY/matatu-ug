import 'package:flutter/material.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final routes = [
      ['Kampala - Entebbe', 'Old Taxi Park', 'UGX 5,000'],
      ['Kampala - Mukono', 'New Taxi Park', 'UGX 3,000'],
      ['Kampala - Wakiso', 'Old Taxi Park', 'UGX 2,500'],
      ['Kampala - Jinja', 'Namayiba Bus Park', 'UGX 15,000'],
      ['Kampala - Mbarara', 'Namayiba Bus Park', 'UGX 35,000'],
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Matatu UG'), backgroundColor: Colors.amber),
        body: ListView.builder(
          itemCount: routes.length,
          itemBuilder: (c, i) => Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.directions_bus, color: Colors.orange),
              title: Text(routes[i][0], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Stage: ${routes[i][1]}'),
              trailing: Text(routes[i][2]),
            ),
          ),
        ),
      ),
    );
  }
}
