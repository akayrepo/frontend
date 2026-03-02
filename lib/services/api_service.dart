import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

 static const baseUrl = "http://localhost:8080";

 Future<List> getRides() async {
   final res = await http.get(Uri.parse("$baseUrl/rides"));
   return jsonDecode(res.body);
 }


 Future joinRide(int id) async {
   await http.post(Uri.parse("$baseUrl/rides/$id/join"));
 }

 Future<void> createRide(
    String pickup,
    String drop,
    int people,
    bool isPublic) async {

  await http.post(
    Uri.parse("$baseUrl/rides"),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
            "driverName": "Amrit",
      "source": pickup,
      "destination": drop,
      "totalSeats": 4
    }),
  );
}
}