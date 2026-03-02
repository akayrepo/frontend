import 'package:flutter/material.dart';
import 'create_ride_screen.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List rides = [];
  final api = ApiService();

  @override
  void initState() {
    super.initState();
    loadRides();
  }

  void loadRides() async {
    rides = await api.getRides();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RideMate 🚕"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Available Rides",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: rides.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.directions_car,
                            size: 70,
                            color: Colors.grey),
                        SizedBox(height: 10),
                        Text(
                          "No rides available",
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: rides.length,
                    itemBuilder: (context, index) {
                      final ride = rides[index];
                      return Card(
                        child: ListTile(
                          title: Text(
                              "${ride['pickup']} → ${ride['dropLocation']}"),
                          subtitle: Text(
                              "Seats: ${ride['availableSeats']}"),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreateRideScreen(),
            ),
          );

          if (result == true) {
            loadRides();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}