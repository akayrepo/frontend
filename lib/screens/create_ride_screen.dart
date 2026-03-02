import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CreateRideScreen extends StatefulWidget {
  @override
  _CreateRideScreenState createState() => _CreateRideScreenState();
}

class _CreateRideScreenState extends State<CreateRideScreen> {

  final pickupController = TextEditingController();
  final dropController = TextEditingController();
  final peopleController = TextEditingController();
  final api = ApiService();

  bool isPublicRide = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Ride"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// Pickup
            TextField(
              controller: pickupController,
              decoration: const InputDecoration(
                labelText: "Pickup Location",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            /// Drop
            TextField(
              controller: dropController,
              decoration: const InputDecoration(
                labelText: "Drop Location",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            /// People Count
            TextField(
              controller: peopleController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Number of People",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// Public / Private
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Public Ride",
                  style: TextStyle(fontSize: 18),
                ),
                Switch(
                  value: isPublicRide,
                  onChanged: (value) {
                    setState(() {
                      isPublicRide = value;
                    });
                  },
                )
              ],
            ),

            const SizedBox(height: 30),

            /// Create Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {

                  print("BUTTON CLICKED");

                  final pickup = pickupController.text;
                  final drop = dropController.text;
                  final people = int.parse(peopleController.text);

                  await api.createRide(
                    pickup,
                    drop,
                    people,
                    isPublicRide,
                  );

                  Navigator.pop(context);
                },
                child: const Text(
                  "CREATE RIDE",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}