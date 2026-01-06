import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "http://secondphase.atwebpages.com";

  // 🔐 LOGIN
  static Future<Map<String, dynamic>?> login(
      String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      body: {
        "email": email,
        "password": password,
      },
    );

    if (response.statusCode == 200 &&
        response.body != "error") {
      return json.decode(response.body);
    }
    return null;
  }

  // GET EVENTS
  static Future<List<dynamic>> getEvents() async {
    final response =
    await http.get(Uri.parse("$baseUrl/get_events.php"));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    return [];
  }

  // ADD EVENT
  static Future<bool> addEvent(
      String title,
      String description,
      String location,
      String eventDate,
      String creatorId,
      ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/add_events.php"),
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      },
      body: {
        "title": title,
        "description": description,
        "location": location,
        "event_date": eventDate,
        "creator_id": creatorId,
      },
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      try {
        final data = jsonDecode(response.body);

        if(data is Map && data["success"] == true){
          return true;
        } else{
          print("server error: ${data["error"]}");
          return false;
        }

      } catch(e) {
        //this prevents app crash
        print("JSON parse error: $e");
        print("Raw response: ${response.body}");
        return false;
      }
    }

    return false;
  }
// delete event
  static Future<bool> deleteEvent(String eventId) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/delete_events.php"),
        body: {
          "event_id": eventId,
        },
      );

      final data = jsonDecode(response.body);
      return data["success"] == true;
    } catch (e) {
      print("Delete error: $e");
      return false;
    }
  }
// edit event
  static Future<bool> updateEvent(
      String id,
      String title,
      String description,
      String location,
      String eventDate,
      ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/update_events.php"),
        body: {
          "id": id,
          "title": title,
          "description": description,
          "location": location,
          "event_date": eventDate,
        },
      );

      final data = jsonDecode(response.body);
      return data["success"] == true;
    } catch (e) {
      print("Update error: $e");
      return false;
    }
  }

}



