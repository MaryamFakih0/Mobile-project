import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/event.dart';
import '../screens/add_event_screen.dart';
import '../screens/edit_event_screen.dart';

class EventsScreen extends StatefulWidget {
  final String userId;
  const EventsScreen({super.key, required this.userId});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  List<Event> events = [];

  @override
  void initState() {
    super.initState();
    loadEvents();
  }

  void loadEvents() async {
    final data = await ApiService.getEvents();
    setState(() {
      events = data.map((e) => Event.fromJson(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local Events"), centerTitle: true, backgroundColor: Colors.blue.shade900,),
      body: events.isEmpty
          ? const Center(
        child: Text(
          "No events yet.\nTap + to add one!",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return ListTile(
            title: Text(event.title),
            subtitle: Text(event.location),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                //  EDIT BUTTON
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blueGrey),
                  onPressed: () async {
                    final updated = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditEventScreen(event: event),
                      ),
                    );

                    if (updated == true) {
                      loadEvents();
                    }
                  },
                ),

                //  DELETE BUTTON
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.blueAccent),
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Delete Event"),
                        content:
                        const Text("Are you sure you want to delete this event?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text("Delete"),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      final success =
                      await ApiService.deleteEvent(event.id);
                      if (success) {
                        loadEvents();
                      }
                    }
                  },
                ),
              ],
            ),
          );


        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          print("FAB PRESSED");

          final added = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddEventScreen(userId: widget.userId),
            ),
          );

          print("RETURNED FROM ADD EVENT: $added");

          if (added == true) {
            print("CALLING loadEvents()");
            loadEvents();
          }
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.grey.shade500,
      ),


    );
  }
}
